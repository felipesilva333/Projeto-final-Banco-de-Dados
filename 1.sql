-- ============================================================================
-- Criação do Banco de Dados e Estrutura de Tabelas (Esquema)
-- Cenário: Plataforma de Delivery Integrada
-- SGBD: MySQL 8.0+
-- ============================================================================

-- 1. CRIAÇÃO E SELEÇÃO DO BANCO DE DADOS
CREATE DATABASE IF NOT EXISTS bd_plataforma_delivery;
USE bd_plataforma_delivery;

-- Limpeza prévia das tabelas em ordem inversa das chaves estrangeiras
DROP TABLE IF EXISTS chamados_suporte;
DROP TABLE IF EXISTS detalhes_pedido;
DROP TABLE IF EXISTS pedidos;
DROP TABLE IF EXISTS cardapio_produtos;
DROP TABLE IF EXISTS estabelecimentos;
DROP TABLE IF EXISTS motoristas_parceiros;
DROP TABLE IF EXISTS clientes;

-- ============================================================================
-- 2. CRIAÇÃO DAS TABELAS
-- ============================================================================

-- TABELA: clientes (Antiga: usuarios)
CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT,
    nome_completo VARCHAR(120) NOT NULL,
    email_acesso VARCHAR(100) NOT NULL,
    senha_hash VARCHAR(255) NOT NULL, 
    num_cpf CHAR(11) NOT NULL,
    num_telefone VARCHAR(20),
    data_registro DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_clientes PRIMARY KEY (id_cliente),
    CONSTRAINT uk_clientes_email UNIQUE (email_acesso),
    CONSTRAINT uk_clientes_cpf UNIQUE (num_cpf)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- TABELA: motoristas_parceiros (Antiga: entregadores)
CREATE TABLE motoristas_parceiros (
    id_motorista INT AUTO_INCREMENT,
    nome_completo VARCHAR(120) NOT NULL,
    num_cpf CHAR(11) NOT NULL,
    num_cnh VARCHAR(20) NOT NULL,
    categoria_veiculo ENUM('Motocicleta', 'Automóvel', 'Bicicleta') NOT NULL,
    placa_veiculo CHAR(7) NULL,
    is_disponivel BOOLEAN DEFAULT TRUE,
    CONSTRAINT pk_motoristas PRIMARY KEY (id_motorista),
    CONSTRAINT uk_motoristas_cpf UNIQUE (num_cpf),
    CONSTRAINT uk_motoristas_cnh UNIQUE (num_cnh),
    CONSTRAINT uk_motoristas_placa UNIQUE (placa_veiculo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- TABELA: estabelecimentos (Antiga: restaurantes)
CREATE TABLE estabelecimentos (
    id_estabelecimento INT AUTO_INCREMENT,
    nome_comercial VARCHAR(100) NOT NULL,
    razao_social VARCHAR(100) NOT NULL,
    num_cnpj CHAR(14) NOT NULL,
    zona_atendimento VARCHAR(50) NOT NULL, 
    data_fundacao DATE NOT NULL,
    CONSTRAINT pk_estabelecimentos PRIMARY KEY (id_estabelecimento),
    CONSTRAINT uk_estabelecimentos_cnpj UNIQUE (num_cnpj)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- TABELA: cardapio_produtos (Antiga: produtos)
CREATE TABLE cardapio_produtos (
    id_item INT AUTO_INCREMENT,
    id_estabelecimento INT NOT NULL,
    nome_item VARCHAR(100) NOT NULL,
    preco_venda DECIMAL(10,2) NOT NULL,
    categoria_item VARCHAR(50) NOT NULL,
    qtd_estoque INT NOT NULL DEFAULT 0,
    CONSTRAINT pk_cardapio_produtos PRIMARY KEY (id_item),
    CONSTRAINT fk_cardapio_estabelecimentos FOREIGN KEY (id_estabelecimento) 
        REFERENCES estabelecimentos (id_estabelecimento) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- TABELA: pedidos
CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    id_estabelecimento INT NOT NULL,
    id_motorista INT NULL, 
    data_criacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    status_pedido ENUM('Pendente', 'Preparando', 'Em Transito', 'Concluído', 'Cancelado') DEFAULT 'Pendente',
    custo_entrega DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    taxa_plataforma DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    valor_final DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT pk_pedidos PRIMARY KEY (id_pedido),
    CONSTRAINT fk_pedidos_clientes FOREIGN KEY (id_cliente) 
        REFERENCES clientes (id_cliente) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_pedidos_estabelecimentos FOREIGN KEY (id_estabelecimento) 
        REFERENCES estabelecimentos (id_estabelecimento) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_pedidos_motoristas FOREIGN KEY (id_motorista) 
        REFERENCES motoristas_parceiros (id_motorista) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Índices para otimização de performance (Buscas frequentes)
CREATE INDEX idx_pedidos_data ON pedidos (data_criacao);
CREATE INDEX idx_estabelecimentos_zona ON estabelecimentos (zona_atendimento);

-- TABELA: detalhes_pedido (Antiga: itens_pedido)
CREATE TABLE detalhes_pedido (
    id_pedido INT NOT NULL,
    id_item INT NOT NULL,
    quantidade_solicitada INT NOT NULL,
    preco_pago DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_detalhes_pedido PRIMARY KEY (id_pedido, id_item),
    CONSTRAINT fk_detalhes_pedidos FOREIGN KEY (id_pedido) 
        REFERENCES pedidos (id_pedido) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_detalhes_itens FOREIGN KEY (id_item) 
        REFERENCES cardapio_produtos (id_item) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- TABELA: chamados_suporte (Antiga: sac_reclamacoes)
CREATE TABLE chamados_suporte (
    id_chamado INT AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    id_pedido INT NULL, 
    tipo_ticket ENUM('Dúvida', 'Reclamação', 'Elogio') NOT NULL,
    relato_usuario TEXT NOT NULL,
    data_registro DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_chamados_suporte PRIMARY KEY (id_chamado),
    CONSTRAINT fk_chamados_clientes FOREIGN KEY (id_cliente) 
        REFERENCES clientes (id_cliente) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_chamados_pedidos FOREIGN KEY (id_pedido) 
        REFERENCES pedidos (id_pedido) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;