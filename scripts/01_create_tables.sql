-- 01_create_tables.sql
-- Modelo lógico da Frutaria do Paulo (MySQL)

CREATE TABLE Fruta (
    id_fruta INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    tipo VARCHAR(30),
    preco_kg DECIMAL(10,2) CHECK (preco_kg >= 0),
    estoque INT DEFAULT 0 CHECK (estoque >= 0)
);

CREATE TABLE Fornecedor (
    id_fornecedor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    cnpj CHAR(14) UNIQUE,
    telefone VARCHAR(20),
    email VARCHAR(100)
);

CREATE TABLE Cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(100),
    rua VARCHAR(100),
    numero VARCHAR(20),
    complemento VARCHAR(50),
    bairro VARCHAR(50),
    cidade VARCHAR(50),
    estado VARCHAR(30),
    cep VARCHAR(10)
);

CREATE TABLE Venda (
    id_venda INT AUTO_INCREMENT PRIMARY KEY,
    data_venda DATE NOT NULL,
    id_cliente INT,
    valor_total DECIMAL(10,2) DEFAULT 0 CHECK (valor_total >= 0),
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE ItemVenda (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    id_venda INT NOT NULL,
    id_fruta INT NOT NULL,
    quantidade INT NOT NULL CHECK (quantidade > 0),
    preco_unitario DECIMAL(10,2) NOT NULL CHECK (preco_unitario >= 0),
    subtotal DECIMAL(10,2) AS (quantidade * preco_unitario) PERSISTENT,
    FOREIGN KEY (id_venda) REFERENCES Venda(id_venda)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_fruta) REFERENCES Fruta(id_fruta)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE Fornecimento (
    id_fornecimento INT AUTO_INCREMENT PRIMARY KEY,
    id_fornecedor INT NOT NULL,
    id_fruta INT NOT NULL,
    data_entrega DATE NOT NULL,
    quantidade INT NOT NULL CHECK (quantidade >= 0),
    preco_lote DECIMAL(10,2) CHECK (preco_lote >= 0),
    data_validade DATE,
    FOREIGN KEY (id_fornecedor) REFERENCES Fornecedor(id_fornecedor)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (id_fruta) REFERENCES Fruta(id_fruta)
        ON DELETE RESTRICT ON UPDATE CASCADE
);