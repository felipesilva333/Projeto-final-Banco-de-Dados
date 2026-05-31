-- ============================================================================
-- 4. CRIAÇÃO DE TRIGGERS (Subsistema de Auditoria Completo)
-- Cenário: Plataforma de Delivery Integrada (bd_plataforma_delivery)
-- ============================================================================

USE bd_plataforma_delivery;

-- Desativa temporariamente a checagem para evitar erros se as tabelas já existirem
SET FOREIGN_KEY_CHECKS = 0;

-- CERTIFICANDO QUE AS TABELAS PRINCIPAIS EXISTAM ANTES DOS TRIGGERS
CREATE TABLE IF NOT EXISTS clientes (
    id_cliente INT PRIMARY KEY,
    nome_completo VARCHAR(100) NOT NULL,
    email_acesso VARCHAR(100) NOT NULL UNIQUE,
    senha_hash VARCHAR(255) NOT NULL,
    num_cpf VARCHAR(20) NOT NULL UNIQUE,
    num_telefone VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS motoristas_parceiros (
    id_motorista INT PRIMARY KEY,
    nome_completo VARCHAR(100) NOT NULL,
    num_cpf VARCHAR(20) NOT NULL UNIQUE,
    num_cnh VARCHAR(20) NOT NULL UNIQUE,
    categoria_veiculo VARCHAR(30) NOT NULL,
    placa_veiculo VARCHAR(10),
    is_disponivel BOOLEAN DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS estabelecimentos (
    id_estabelecimento INT PRIMARY KEY,
    nome_comercial VARCHAR(100) NOT NULL,
    razao_social VARCHAR(100) NOT NULL,
    num_cnpj VARCHAR(25) NOT NULL UNIQUE,
    zona_atendimento VARCHAR(50) NOT NULL,
    data_fundacao DATE
);

CREATE TABLE IF NOT EXISTS pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_estabelecimento INT NOT NULL,
    id_motorista INT,
    status_pedido VARCHAR(30) DEFAULT 'Pendente',
    custo_entrega DECIMAL(10,2) NOT NULL,
    taxa_plataforma DECIMAL(10,2) NOT NULL,
    valor_final DECIMAL(10,2) NOT NULL,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente) ON DELETE RESTRICT,
    FOREIGN KEY (id_estabelecimento) REFERENCES estabelecimentos(id_estabelecimento) ON DELETE RESTRICT,
    FOREIGN KEY (id_motorista) REFERENCES motoristas_parceiros(id_motorista) ON DELETE RESTRICT
);

-- Garantindo que a tabela de histórico exista para suportar os logs
CREATE TABLE IF NOT EXISTS historico_pedidos (
    id_auditoria INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT,
    id_cliente INT,
    id_estabelecimento INT,
    valor_final DECIMAL(10,2),
    acao VARCHAR(150),
    data_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Reativa a checagem de integridade das chaves
SET FOREIGN_KEY_CHECKS = 1;


-- ============================================================================
-- CRIAÇÃO INDIVIDUAL DOS GATILHOS (Evita o erro de sintaxe )
-- ============================================================================

-- 1. GATILHO DE INSERÇÃO
DROP TRIGGER IF EXISTS tg_auditoria_pedido_insert;
DELIMITER $$
CREATE TRIGGER tg_auditoria_pedido_insert
AFTER INSERT ON pedidos
FOR EACH ROW
BEGIN
    INSERT INTO historico_pedidos (id_pedido, id_cliente, id_estabelecimento, valor_final, acao)
    VALUES (NEW.id_pedido, NEW.id_cliente, NEW.id_estabelecimento, NEW.valor_final, 'INSERÇÃO: NOVO PEDIDO REGISTRADO NO SISTEMA');
END$$
DELIMITER ;


-- 2. GATILHO DE ATUALIZAÇÃO
DROP TRIGGER IF EXISTS tg_auditoria_pedido_update;
DELIMITER $$
CREATE TRIGGER tg_auditoria_pedido_update
AFTER UPDATE ON pedidos
FOR EACH ROW
BEGIN
    IF OLD.status_pedido <> NEW.status_pedido THEN
        INSERT INTO historico_pedidos (id_pedido, id_cliente, id_estabelecimento, valor_final, acao)
        VALUES (NEW.id_pedido, NEW.id_cliente, NEW.id_estabelecimento, NEW.valor_final, 
                CONCAT('ATUALIZAÇÃO: STATUS ALTERADO DE "', OLD.status_pedido, '" PARA "', NEW.status_pedido, '"'));
    END IF;
END$$
DELIMITER ;


-- 3. GATILHO DE EXCLUSÃO
DROP TRIGGER IF EXISTS tg_auditoria_pedido_delete;
DELIMITER $$
CREATE TRIGGER tg_auditoria_pedido_delete
AFTER DELETE ON pedidos
FOR EACH ROW
BEGIN
    INSERT INTO historico_pedidos (id_pedido, id_cliente, id_estabelecimento, valor_final, acao)
    VALUES (OLD.id_pedido, OLD.id_cliente, OLD.id_estabelecimento, OLD.valor_final, 'EXCLUSÃO: PEDIDO REMOVIDO DA BASE DE DADOS OPERACIONAL');
END$$
DELIMITER ;

select * from historico_pedidos