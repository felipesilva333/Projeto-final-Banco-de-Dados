-- ============================================================================
-- 02_dml_inserts.sql
-- Carga Inicial de Dados, Updates e Deletes Exemplares
-- Cenário: Plataforma de Delivery Integrada
-- SGBD: MySQL 8.0+
-- ============================================================================

USE bd_plataforma_delivery;

-- Desativa temporariamente a verificação de chaves para permitir uma carga limpa
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE chamados_suporte;
TRUNCATE TABLE detalhes_pedido;
TRUNCATE TABLE pedidos;
TRUNCATE TABLE cardapio_produtos;
TRUNCATE TABLE estabelecimentos;
TRUNCATE TABLE motoristas_parceiros;
TRUNCATE TABLE clientes;
SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================================
-- 1. POPULANDO A TABELA: clientes (20 Clientes)
-- ============================================================================
INSERT INTO clientes (id_cliente, nome_completo, email_acesso, senha_hash, num_cpf, num_telefone) VALUES
(1, 'Matheus Costa', 'mcosta.dev@email.com', 'HashSenha123', '12111111111', '(11) 97777-1111'),
(2, 'Sofia Mendes', 'sofia.mendes@email.com', 'SenhaSof!', '23222222222', '(11) 97777-2222'),
(3, 'Leonardo Farias', 'leofarias@email.com', 'NovaSenha26', '34333333333', '(21) 96666-3333'),
(4, 'Camila Duarte', 'camila.duarte@email.com', 'Camila2026', '45444444444', '(21) 96666-4444'),
(5, 'Henrique Batista', 'hbatista@email.com', 'Henrique99', '56555555555', '(31) 95555-5555'),
(6, 'Lorena Silva', 'lorena.silva@email.com', 'Lore_2026', '67666666666', '(31) 95555-6666'),
(7, 'Tiago Monteiro', 'tmonteiro@email.com', 'Tiago1020', '78777777777', '(51) 94444-7777'),
(8, 'Carolina Rocha', 'carol.rocha@email.com', 'Carol@Rocha', '89888888888', '(51) 94444-8888'),
(9, 'Arthur Nogueira', 'arthur.nog@email.com', 'ArthurPass', '90999999999', '(61) 93333-9999'),
(10, 'Aline Peixoto', 'aline.peixoto@email.com', 'Aline#Peix', '01000000000', '(61) 93333-0000'),
(11, 'Vitor Macedo', 'vmacedo@email.com', 'Vitor88', '13345678910', '(11) 92222-1111'),
(12, 'Renata Castro', 'renata.castro@email.com', 'Re_Castro', '24456789012', '(11) 92222-2222'),
(13, 'Igor Fernandes', 'igor.fernandes@email.com', 'IgorP@ss', '35567890123', '(21) 91111-3333'),
(14, 'Vanessa Lima', 'vanessa.lima@email.com', 'VanL2026', '46678901234', '(21) 91111-4444'),
(15, 'Fábio Moraes', 'fabio.moraes@email.com', 'FabMor1', '57789012345', '(31) 99999-5555'),
(16, 'Alice Pires', 'alice.pires@email.com', 'Alice_Pir!', '68889012356', '(31) 99999-6666'),
(17, 'Breno Teixeira', 'breno.teixeira@email.com', 'BrenoT9', '79990123467', '(51) 98888-7777'),
(18, 'Paula Nunes', 'paula.nunes@email.com', 'Paula@Nun', '80001234578', '(51) 98888-8888'),
(19, 'Diego Sampaio', 'diego.sampaio@email.com', 'DiegoS2026', '91112345689', '(61) 97777-9999'),
(20, 'Marina Goulart', 'marina.goulart@email.com', 'Mari_Goul', '02223456790', '(61) 97777-0000');

select * from clientes;
-- ============================================================================
-- 2. POPULANDO A TABELA: motoristas_parceiros (20 Motoristas)
-- ============================================================================
INSERT INTO motoristas_parceiros (id_motorista, nome_completo, num_cpf, num_cnh, categoria_veiculo, placa_veiculo, is_disponivel) VALUES
(1, 'Cleber Santos', '12322233344', '11122233344', 'Motocicleta', 'RTY1D23', TRUE),
(2, 'Jonathan Pires', '23433344455', '22233344455', 'Motocicleta', 'UIO9X87', TRUE),
(3, 'Wesley Pedal', '34544455566', '33344455566', 'Bicicleta', NULL, TRUE),
(4, 'Carlos Auto', '45655566677', '44455566677', 'Automóvel', 'PML5M41', TRUE),
(5, 'Edson Motoca', '56766677788', '55566677788', 'Motocicleta', 'GHJ2P34', TRUE),
(6, 'Lucas Bike', '67877788899', '66677788899', 'Bicicleta', NULL, TRUE),
(7, 'Antonio Marcos', '78988899900', '77788899900', 'Motocicleta', 'ZXC7R89', TRUE),
(8, 'Douglas Silva', '89099900011', '88899900011', 'Automóvel', 'VBN4T56', TRUE),
(9, 'Maicon Souza', '90100011122', '99900011122', 'Motocicleta', 'LKH1U23', FALSE),
(10, 'Severino Ramos', '01211122233', '00011122233', 'Motocicleta', 'TRE9O87', TRUE),
(11, 'Julio Cesar', '13412312312', '12312312312', 'Bicicleta', NULL, TRUE),
(12, 'Renato Augusto', '24523423423', '23423423423', 'Motocicleta', 'FRG5F67', TRUE),
(13, 'Willian Costa', '35634534534', '34534534534', 'Motocicleta', 'BHT2R99', TRUE),
(14, 'Denis Carvalho', '46745645645', '45645645645', 'Automóvel', 'JHG8H12', TRUE),
(15, 'Silvio Santos', '57856756756', '56756756756', 'Motocicleta', 'MNB3B45', TRUE),
(16, 'Marcio Garcia', '68967867867', '67867867867', 'Bicicleta', NULL, TRUE),
(17, 'Rodrigo Faro', '79078978978', '78978978978', 'Motocicleta', 'PLO4G88', TRUE),
(18, 'Gugu Liberato', '80189089089', '89089089089', 'Motocicleta', 'WQA1A22', FALSE),
(19, 'Celso Portiolli', '91290190190', '90190190190', 'Automóvel', 'EDC7V34', TRUE),
(20, 'Fausto Silva', '02301201201', '01201201201', 'Motocicleta', 'RFV0C11', TRUE);

select * from motoristas_parceiros;
-- ============================================================================
-- 3. POPULANDO A TABELA: estabelecimentos (20 Lojas)
-- ============================================================================
INSERT INTO estabelecimentos (id_estabelecimento, nome_comercial, razao_social, num_cnpj, zona_atendimento, data_fundacao) VALUES
(1, 'Suprema Hamburgueria', 'Suprema Alimentos LTDA', '11111111000111', 'Zona Sul', '2019-02-10'),
(2, 'Burger da Praça', 'Praca Burguers SA', '22222222000122', 'Centro', '2016-06-15'),
(3, 'Rei do Lanche', 'Rei Lanches Brasil SA', '33333333000133', 'Zona Norte', '2018-09-20'),
(4, 'Grelhados Nobres', 'Nobres Franquias SA', '44444444000144', 'Zona Oeste', '2015-12-05'),
(5, 'Shake & Cia', 'Shake Cia Alimentos', '55555555000155', 'Zona Sul', '2017-04-25'),
(6, 'Sanduba do Zé', 'Sandubas Brasil LTDA', '66666666000166', 'Centro', '2020-10-18'),
(7, 'Pizzaria Bella Napoli', 'Bella Napoli S.A.', '77777777000177', 'Zona Norte', '2014-01-30'),
(8, 'Dragão Chinês', 'Dragao Foods LTDA', '88888888000188', 'Zona Oeste', '2016-08-11'),
(9, 'Tenda Árabe', 'Tenda Comercio de Alimentos', '99999999000199', 'Centro', '2012-11-08'),
(10, 'Texas Steakhouse', 'Texas Resto SA', '00000000000100', 'Zona Sul', '2013-05-22'),
(11, 'Sushi Prime', 'Prime Sushi Alimentos ME', '12345678000190', 'Zona Oeste', '2022-07-14'),
(12, 'Bistrô do Chef', 'Chef Industria e Comercio', '23456789000101', 'Zona Sul', '2021-10-10'),
(13, 'Galo Frito', 'Galo Franchising Eireli', '34567890001112', 'Zona Norte', '2019-01-05'),
(14, 'Nona Massas', 'Nona Comercio de Alimentos', '45678901000123', 'Centro', '2017-03-25'),
(15, 'Maré Frutos do Mar', 'Mare Restaurantes LTDA', '56789012000134', 'Zona Sul', '2010-09-15'),
(16, 'Pizza Express', 'Express Restos LTDA', '67890123000145', 'Zona Oeste', '2018-04-12'),
(17, 'Café Colonial', 'Colonial Cafe Brasil S.A.', '77890123000156', 'Centro', '2020-06-20'),
(18, 'Doce Pecado', 'Doce Franquias LTDA', '88901234000167', 'Zona Norte', '2021-03-18'),
(19, 'Tratoria Italiana', 'Tratoria SA', '99012345000178', 'Zona Oeste', '2016-10-10'),
(20, 'Temaki & Cia', 'Temaki Gastronomia', '00123456000189', 'Zona Sul', '2017-08-28');

select * from estabelecimentos;
-- ============================================================================
-- 4. POPULANDO A TABELA: cardapio_produtos (23 Itens)
-- ============================================================================
INSERT INTO cardapio_produtos (id_item, id_estabelecimento, nome_item, preco_venda, categoria_item, qtd_estoque) VALUES
(1, 1, 'Supremo Burger Duplo', 36.50, 'Burgers', 60),
(2, 1, 'Porção de Batata com Cheddar', 18.90, 'Acompanhamentos', 80),
(3, 2, 'Mega Lanche Completo', 28.50, 'Burgers', 150),
(4, 2, 'Batata Sorriso', 12.50, 'Acompanhamentos', 300),
(5, 2, 'Sorvete de Baunilha', 9.00, 'Sobremesas', 100),
(6, 3, 'Lanche do Rei', 29.90, 'Burgers', 200),
(7, 3, 'Anéis de Cebola', 15.50, 'Acompanhamentos', 120),
(8, 4, 'Bife a Cavalo', 32.00, 'Pratos', 50),
(9, 4, 'Pudim de Leite', 12.00, 'Sobremesas', 30),
(10, 5, 'Milkshake de Morango 500ml', 18.00, 'Bebidas', 250),
(11, 5, 'Sanduíche Natural de Frango', 20.00, 'Sanduiches', 100),
(12, 6, 'Baguete de Rosbife', 24.50, 'Sanduiches', 90),
(13, 7, 'Pizza Calabresa Família', 65.00, 'Pizzas', 40),
(14, 8, 'Frango Xadrez com Arroz', 35.50, 'Comida Oriental', 70),
(15, 9, 'Kibe Frito Tradicional', 6.50, 'Salgados', 800),
(16, 10, 'Costela ao Molho Barbecue', 95.00, 'Carnes', 25),
(17, 11, 'Barco de Sushi 30 Peças', 85.00, 'Comida Oriental', 45),
(18, 12, 'Risoto de Funghi', 48.00, 'Pratos', 60),
(19, 13, 'Porção de Frango Empanado', 45.00, 'Frangos', 100),
(20, 14, 'Nhoque à Bolonhesa', 38.00, 'Massas', 150),
(21, 15, 'Moqueca de Peixe', 135.00, 'Frutos do Mar', 15),
(22, 16, 'Pizza Marguerita Média', 48.50, 'Pizzas', 50),
(23, 17, 'Capuccino Italiano', 15.00, 'Cafeteria', 200);

select * from cardapio_produtos;
-- ============================================================================
-- 5. POPULANDO A TABELA: pedidos (20 Pedidos)
-- ============================================================================
INSERT INTO pedidos (id_pedido, id_cliente, id_estabelecimento, id_motorista, status_pedido, custo_entrega, taxa_plataforma, valor_final) VALUES
(1, 1, 1, 1, 'Concluído', 6.00, 2.50, 45.00),
(2, 2, 2, 2, 'Concluído', 8.50, 2.00, 50.00),
(3, 3, 3, 4, 'Concluído', 5.00, 1.50, 51.90),
(4, 4, 4, 5, 'Em Transito', 7.00, 3.00, 42.00),
(5, 5, 5, 7, 'Preparando', 4.00, 1.00, 43.00),
(6, 6, 6, 8, 'Pendente', 6.50, 2.00, 33.00),
(7, 7, 7, 10, 'Concluído', 10.00, 3.50, 78.50),
(8, 8, 8, 12, 'Cancelado', 5.50, 1.50, 42.50),
(9, 9, 9, 13, 'Concluído', 3.00, 1.00, 10.50),
(10, 10, 10, 14, 'Concluído', 15.00, 5.50, 115.50),
(11, 11, 11, 15, 'Em Transito', 8.00, 2.50, 95.50),
(12, 12, 12, 17, 'Preparando', 7.50, 3.00, 58.50),
(13, 13, 13, 19, 'Pendente', 9.00, 2.00, 56.00),
(14, 14, 14, 1, 'Concluído', 4.50, 1.50, 44.00),
(15, 15, 15, 2, 'Concluído', 12.00, 6.00, 153.00),
(16, 16, 16, 4, 'Concluído', 7.00, 2.50, 58.00),
(17, 17, 17, 5, 'Cancelado', 4.00, 1.50, 20.50),
(18, 1, 1, 7, 'Concluído', 6.00, 2.50, 63.90),
(19, 2, 2, 8, 'Concluído', 8.50, 2.00, 39.00),
(20, 3, 3, 10, 'Concluído', 5.00, 1.50, 36.40);

select * from pedidos;
-- ============================================================================
-- 6. POPULANDO A TABELA: detalhes_pedido (Itens vinculados)
-- ============================================================================
INSERT INTO detalhes_pedido (id_pedido, id_item, quantidade_solicitada, preco_pago) VALUES
(1, 1, 1, 36.50),
(2, 3, 1, 28.50),
(2, 4, 1, 12.50),
(3, 6, 1, 29.90),
(3, 7, 1, 15.50),
(4, 8, 1, 32.00),
(5, 10, 1, 18.00),
(5, 11, 1, 20.00),
(6, 12, 1, 24.50),
(7, 13, 1, 65.00),
(8, 14, 1, 35.50),
(9, 15, 1, 6.50),
(10, 16, 1, 95.00),
(11, 17, 1, 85.00),
(12, 18, 1, 48.00),
(13, 19, 1, 45.00),
(14, 20, 1, 38.00),
(15, 21, 1, 135.00),
(16, 22, 1, 48.50),
(17, 23, 1, 15.00),
(18, 1, 1, 36.50),
(18, 2, 1, 18.90),
(19, 3, 1, 28.50),
(20, 6, 1, 29.90);

select * from detalhes_pedido;
-- ============================================================================
-- 7. EXEMPLOS DE UPDATES
-- ============================================================================

-- Update 1: Atualizar o status de um pedido que acaba de ser finalizado
UPDATE pedidos SET status_pedido = 'Concluído' WHERE id_pedido = 4;

-- Update 2: Mudar a disponibilidade do motorista para descanso
UPDATE motoristas_parceiros SET is_disponivel = FALSE WHERE id_motorista = 12;

-- Update 3: Ajuste de preço no cardápio de um dos estabelecimentos
UPDATE cardapio_produtos SET preco_venda = 38.00 WHERE id_item = 1;

-- Update 4: Cliente mudou de número de telefone
UPDATE clientes SET num_telefone = '(11) 95555-4444' WHERE id_cliente = 2;

-- Update 5: Entrada de estoque no sistema para um item específico
UPDATE cardapio_produtos SET qtd_estoque = qtd_estoque + 50 WHERE id_item = 4;

-- ============================================================================
-- 8. EXEMPLOS DE DELETES 
-- Criação de registros temporários e posterior exclusão para demonstrar o comando
-- ============================================================================

-- 1. Inserindo e deletando um Cliente (Ex: Cliente pediu exclusão de conta)
INSERT INTO clientes (id_cliente, nome_completo, email_acesso, senha_hash, num_cpf, num_telefone) 
VALUES (99, 'Rafael Augusto', 'rafael.augusto@email.com', 'Raf@123', '99988877766', '(11) 90000-0000');

DELETE FROM clientes WHERE id_cliente = 99;

-- 2. Inserindo e deletando um Produto (Ex: Produto cadastrado errado e removido)
INSERT INTO cardapio_produtos (id_item, id_estabelecimento, nome_item, preco_venda, categoria_item, qtd_estoque) 
VALUES (99, 1, 'Refrigerante Limão 2L', 12.00, 'Bebidas', 0);

DELETE FROM cardapio_produtos WHERE id_item = 99;

-- 3. Inserindo e deletando um Motorista (Ex: Motorista reprovado na análise)
INSERT INTO motoristas_parceiros (id_motorista, nome_completo, num_cpf, num_cnh, categoria_veiculo, placa_veiculo) 
VALUES (99, 'Sérgio Mendes', '88877766655', '00000000', 'Automóvel', NULL);

DELETE FROM motoristas_parceiros WHERE id_motorista = 99;

-- 4. Inserindo e deletando um Chamado de Suporte (Ex: Chamado aberto por engano)
INSERT INTO chamados_suporte (id_chamado, id_cliente, tipo_ticket, relato_usuario) 
VALUES (99, 3, 'Dúvida', 'Desconsidere, já consegui resolver.');

DELETE FROM chamados_suporte WHERE id_chamado = 99;

-- 5. Inserindo e deletando um Estabelecimento (Ex: Restaurante faliu antes de abrir)
INSERT INTO estabelecimentos (id_estabelecimento, nome_comercial, razao_social, num_cnpj, zona_atendimento, data_fundacao) 
VALUES (99, 'Cantina do Luiz', 'Cantina Luiz LTDA', '10200300000199', 'Centro', '2026-01-01');

DELETE FROM estabelecimentos WHERE id_estabelecimento = 99;