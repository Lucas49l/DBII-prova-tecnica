CREATE DATABASE loja_pascotto;
USE loja_pascotto;

CREATE TABLE fornecedores(
	id_fornecedor int AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    CNPJ CHAR(14) NOT NULL UNIQUE,
    telefone VARCHAR(15),
    CPF CHAR(11) NOT NULL UNIQUE
);
    
CREATE TABLE produtos(
	id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    preco DECIMAL(9,2) NOT NULL,
    quantidade_estoque INT NOT NULL,
    id_fornecedor INT NOT NULL,
    CONSTRAINT fk_produto_fornecedor FOREIGN KEY (id_fornecedor) REFERENCES fornecedores(id_fornecedor)
);

CREATE TABLE colaborador (
	id_colaborador INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(125) NOT NULL,
    cargo VARCHAR(50) NULL,
    salario DECIMAL(9,2) NOT NULL
);

CREATE TABLE pedidos(
	id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    data DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL,
    id_colaborador INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    CONSTRAINT fk_pedido_colaborador FOREIGN KEY (id_colaborador) REFERENCES colaborador(id_colaborador),
    CONSTRAINT fk_pedido_produto FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);

ALTER TABLE fornecedores ADD COLUMN email VARCHAR(120) NOT NULL UNIQUE;
SELECT * FROM fornecedores;

CREATE TABLE categorias(
	id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(50) NOT NULL UNIQUE
);

SELECT * FROM produtos;
ALTER TABLE produtos ADD COLUMN id_categoria INT NOT NULL;
ALTER TABLE produtos ADD CONSTRAINT fk_produto_categoria FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria);

SELECT *FROM fornecedores;
INSERT INTO fornecedores (nome, CNPJ, telefone, CPF, email) VALUES
('Industria Materiais', '23476456786456', '11964557342', '75568764354', 'materiais@gmail.com'),
('Fábrica Artes e Telas', '96371856934502', '11978322215','98871683218','Artesetelas@gmail.com'),
('Industria Novas Cores','64112287654447','11944556187','89965288679','novascores@gmail.com');

SELECT *FROM categorias;
INSERT INTO categorias (nome_categoria) VALUES ('Telas'), ('Tintas'), ('Materiais');

SELECT *FROM produtos;
INSERT INTO produtos (nome, preco, quantidade_estoque, id_fornecedor, id_categoria) VALUES
('Tela Branca', '200.00', '65', '2', '1'), ('Tinta Vermelha', '150.00', '132', '3', '2'), ('Pincel ', '90.00', '108', '1', '3');

SELECT *FROM colaborador;
INSERT INTO colaborador (nome, cargo, salario) VALUES 
('Fernando', 'Administrador', '4000.00'), ('Leticia', 'Gerente de Vendas', '6500.00'), ('Joana', 'Atendente', '3000.00');

SELECT *FROM pedidos;
INSERT INTO pedidos (id_colaborador, id_produto, quantidade) VALUES 
('3', '2','10'), ('3', '1','5'), ('3', '3','10');

ALTER TABLE fornecedores DROP column CPF;

UPDATE colaborador SET salario = '7000.00' WHERE id_colaborador= '2';

SELECT fornecedores.nome, produtos.nome
FROM fornecedores
INNER JOIN produtos
WHERE produtos.id_fornecedor = fornecedores.id_fornecedor;