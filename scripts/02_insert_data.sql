-- 02_insert_data.sql
-- Dados de exemplo para Frutaria do Paulo

INSERT INTO Fornecedor (nome, cnpj, telefone, email) VALUES
('Agricola Verde', '12345678000190', '11999990000', 'contato@agverde.com'),
('Frutas do Sul', '98765432000155', '11988880000', 'vendas@frutasul.com');

INSERT INTO Fruta (nome, tipo, preco_kg, estoque) VALUES
('Maçã', 'Nacional', 8.00, 50),
('Banana', 'Nacional', 5.00, 80),
('Manga', 'Nacional', 7.50, 40),
('Abacaxi', 'Nacional', 6.00, 20),
('Laranja', 'Nacional', 4.50, 60);

INSERT INTO Cliente (nome, telefone, email, rua, numero, bairro, cidade, estado, cep) VALUES
('João Silva', '11911112222', 'joao@mail.com', 'Rua A', '123', '', 'Centro', 'SP', '01000-000'),
('Maria Oliveira', '11933334444', 'maria@mail.com', 'Rua B', '45', 'Apto 2', 'Vila', 'SP', '02000-000');

INSERT INTO Venda (data_venda, id_cliente, valor_total) VALUES
('2025-10-01', 1, 0),
('2025-10-02', 2, 0);

INSERT INTO ItemVenda (id_venda, id_fruta, quantidade, preco_unitario) VALUES
(1, 1, 2, 8.00),
(1, 2, 1, 5.00),
(2, 3, 3, 7.50);

-- Atualizar valor_total a partir dos subtotais (exemplo)
UPDATE Venda v
SET valor_total = (
  SELECT IFNULL(SUM(i.subtotal),0) FROM ItemVenda i WHERE i.id_venda = v.id_venda
);