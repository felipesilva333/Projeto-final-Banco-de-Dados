-- ============================================================================
-- Procedures (Procedimentos Armazenados)
-- Cenário: Plataforma de Delivery Integrada
-- SGBD: MySQL 8.0+
-- ============================================================================

USE bd_plataforma_delivery;

DROP PROCEDURE IF EXISTS sp_cadastrar_cliente;
DROP PROCEDURE IF EXISTS sp_cadastrar_motorista;
DROP PROCEDURE IF EXISTS sp_cadastrar_produto;
DROP PROCEDURE IF EXISTS sp_cadastrar_pedido;

DELIMITER $$

-- 1. Cadastro de Clientes (Usa validação e criptografia interna)
CREATE PROCEDURE sp_cadastrar_cliente(
    IN p_nome VARCHAR(100), 
    IN p_email VARCHAR(100), 
    IN p_senha VARCHAR(255), 
    IN p_cpf VARCHAR(20), 
    IN p_telefone VARCHAR(20)
)
BEGIN
    -- Utiliza a UDF de validação de senha criada anteriormente
    IF fn_validar_senha(p_senha) = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Erro: Senha fraca. Use mínimo 8 caracteres com letras e números.';
    END IF;
    
    INSERT INTO clientes (nome_completo, email_acesso, senha_hash, num_cpf, num_telefone)
    VALUES (p_nome, p_email, fn_encriptar_senha(p_senha), fn_formatar_cpf(p_cpf), p_telefone);
END$$

-- 2. Cadastro de Motoristas Parceiros (Formatação automática de CPF)
CREATE PROCEDURE sp_cadastrar_motorista(
    IN p_nome VARCHAR(100), 
    IN p_cpf VARCHAR(20), 
    IN p_cnh VARCHAR(20), 
    IN p_veiculo_tipo VARCHAR(30), 
    IN p_veiculo_placa VARCHAR(10)
)
BEGIN
    INSERT INTO motoristas_parceiros (nome_completo, num_cpf, num_cnh, categoria_veiculo, placa_veiculo, is_disponivel)
    VALUES (p_nome, fn_formatar_cpf(p_cpf), p_cnh, p_veiculo_tipo, p_veiculo_placa, TRUE);
END$$

-- 3. Cadastro de Produtos no Cardápio (Validação de preços de venda)
CREATE PROCEDURE sp_cadastrar_produto(
    IN p_id_estabelecimento INT, 
    IN p_nome VARCHAR(100), 
    IN p_preco DECIMAL(10,2), 
    IN p_categoria VARCHAR(50), 
    IN p_estoque INT
)
BEGIN
    IF p_preco <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Erro: Preço inválido. Deve ser maior que zero.';
    END IF;
    
    INSERT INTO cardapio_produtos (id_estabelecimento, nome_item, preco_venda, categoria_item, qtd_estoque)
    VALUES (p_id_estabelecimento, p_nome, p_preco, p_categoria, p_estoque);
END$$

-- 4. Cadastro de Pedido Completo (Verifica estoque, calcula total e dá baixa automatizada)
CREATE PROCEDURE sp_cadastrar_pedido(
    IN p_id_cliente INT, 
    IN p_id_estabelecimento INT, 
    IN p_id_item INT, 
    IN p_quantidade INT, 
    IN p_custo_entrega DECIMAL(10,2), 
    IN p_taxa_plataforma DECIMAL(10,2)
)
BEGIN
    DECLARE v_estoque_atual INT;
    DECLARE v_preco_unitario DECIMAL(10,2);
    DECLARE v_valor_total DECIMAL(10,2);
    DECLARE v_id_pedido INT;

    -- Captura dados atuais do produto no cardápio
    SELECT qtd_estoque, preco_venda INTO v_estoque_atual, v_preco_unitario
    FROM cardapio_produtos WHERE id_item = p_id_item;

    -- Validações de consistência de estoque
    IF v_estoque_atual IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Erro: Produto não encontrado.';
    END IF;
    
    IF v_estoque_atual < p_quantidade THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Erro: Estoque insuficiente para realizar a venda.';
    END IF;

    -- Regra de Negócio: Total do Pedido = (Preço do Item * Quantidade) + Custos Adicionais
    SET v_valor_total = (v_preco_unitario * p_quantidade) + p_custo_entrega + p_taxa_plataforma;

    -- Insere o registro principal na tabela de pedidos (Capa)
    INSERT INTO pedidos (id_cliente, id_estabelecimento, id_motorista, status_pedido, custo_entrega, taxa_plataforma, valor_final)
    VALUES (p_id_cliente, p_id_estabelecimento, NULL, 'Pendente', p_custo_entrega, p_taxa_plataforma, v_valor_total);
    
    -- Recupera o ID gerado para o pedido acima
    SET v_id_pedido = LAST_INSERT_ID();

    -- Insere o item correspondente na tabela detalhada (Corpo)
    INSERT INTO detalhes_pedido (id_pedido, id_item, quantidade_solicitada, preco_pago)
    VALUES (v_id_pedido, p_id_item, p_quantidade, v_preco_unitario);

    -- Executa a baixa automatizada no estoque do estabelecimento
    UPDATE cardapio_produtos SET qtd_estoque = qtd_estoque - p_quantidade
    WHERE id_item = p_id_item;
END$$

DELIMITER ;