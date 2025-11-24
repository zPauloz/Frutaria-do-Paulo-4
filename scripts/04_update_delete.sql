-- 04_update_delete.sql
-- Exemplos de UPDATE e DELETE

-- UPDATE 1: Ajustar preço de uma fruta
UPDATE Fruta SET preco_kg = 8.50 WHERE nome = 'Maçã';

-- UPDATE 2: Atualizar estoque após recebimento
UPDATE Fruta f
JOIN Fornecimento fo ON f.id_fruta = fo.id_fruta
SET f.estoque = f.estoque + fo.quantidade
WHERE fo.id_fornecedor = 1 AND fo.data_entrega = '2025-10-05';

-- UPDATE 3: Corrigir telefone de cliente
UPDATE Cliente SET telefone = '11977778888' WHERE id_cliente = 2;

-- DELETE 1: Remover venda cancelada (remover itens primeiro por restrição)
DELETE FROM ItemVenda WHERE id_venda = 2;
DELETE FROM Venda WHERE id_venda = 2;

-- DELETE 2: Remover fornecedor (se não houver fornecimentos)
DELETE FROM Fornecedor WHERE id_fornecedor = 99;

-- DELETE 3: Remover fruta obsoleta (somente se sem referências)
DELETE FROM Fruta WHERE id_fruta = 999;