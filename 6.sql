-- ============================================================================
-- 6. CRIAÇÃO DE VIEWS (Relatórios Gerenciais)
-- SGBD: MySQL 8.0+
-- ============================================================================

USE bd_plataforma_delivery;

DROP VIEW IF EXISTS vw_relatorio_regional;

CREATE VIEW vw_relatorio_regional AS
SELECT 
    e.zona_atendimento AS Regiao_Estabelecimento,
    DATE_FORMAT(p.data_criacao, '%Y-%m') AS Periodo,
    cp.categoria_item AS Tipo_Item,
    SUM(p.valor_final) AS Faturamento_Total,
    COUNT(p.id_pedido) AS Quantidade_Pedidos
FROM pedidos p
JOIN estabelecimentos e ON p.id_estabelecimento = e.id_estabelecimento
JOIN detalhes_pedido dp ON p.id_pedido = dp.id_pedido
JOIN cardapio_produtos cp ON dp.id_item = cp.id_item
GROUP BY e.zona_atendimento, DATE_FORMAT(p.data_criacao, '%Y-%m'), cp.categoria_item;

-- ============================================================================
-- EXECUÇÃO DA VIEW
-- ============================================================================
SELECT * FROM vw_relatorio_regional 
ORDER BY Periodo DESC, Faturamento_Total DESC;