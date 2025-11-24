-- 03_select_queries.sql
-- Consultas exemplo

-- 1) Listar frutas em estoque ordenadas por estoque (desc)
SELECT nome, tipo, preco_kg, estoque FROM Fruta ORDER BY estoque DESC LIMIT 10;

-- 2) Vendas com cliente e valor_total
SELECT v.id_venda, v.data_venda, c.nome AS cliente, v.valor_total
FROM Venda v JOIN Cliente c ON v.id_cliente = c.id_cliente
ORDER BY v.data_venda DESC;

-- 3) Itens de uma venda específica (JOIN)
SELECT i.id_item, f.nome AS fruta, i.quantidade, i.preco_unitario, i.subtotal
FROM ItemVenda i JOIN Fruta f ON i.id_fruta = f.id_fruta
WHERE i.id_venda = 1;

-- 4) Total vendido por fruta (agregação)
SELECT f.nome, SUM(i.quantidade) AS total_kg_vendidos, SUM(i.subtotal) AS receita
FROM ItemVenda i JOIN Fruta f ON i.id_fruta = f.id_fruta
GROUP BY f.nome ORDER BY receita DESC;

-- 5) Fornecimentos mais recentes por fornecedor
SELECT fo.nome AS fornecedor, fr.nome AS fruta, fo2.data_entrega, fo2.quantidade
FROM Fornecedor fo
JOIN Fornecimento fo2 ON fo.id_fornecedor = fo2.id_fornecedor
JOIN Fruta fr ON fo2.id_fruta = fr.id_fruta
ORDER BY fo2.data_entrega DESC LIMIT 10;