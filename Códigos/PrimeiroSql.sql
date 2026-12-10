-- Feito Por Lucas Verissimo
-- Grupo KodeForge
-- Versão 5.0
-- Data 10/12/2026
-- Material usado Apenas para estudo qualquer informação é totalmente falsa!

-- create, Criação de Tabelas
CREATE TABLE ADMINISTRADOR (
  empId INT AUTO_INCREMENT PRIMARY KEY,
  nome TEXT NOT NULL,
  classe TEXT,
  idade INTEGER NOT NULL,
  usuario VARCHAR(125) NOT NULL,
  senha TEXT NOT NULL
);

CREATE TABLE CLIENTES (
  clId INT AUTO_INCREMENT PRIMARY KEY,
  nome TEXT NOT NULL,
  classe TEXT,
  idade INTEGER NOT NULL,
  usuario VARCHAR(125) NOT NULL, 
  senha TEXT NOT NULL,
  cpf TEXT NOT NULL
);

CREATE TABLE VENDEDORES (
  vdId INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(125) NOT NULL,
  classe TEXT,
  idade INTEGER NOT NULL,
  usuario VARCHAR(125) NOT NULL,
  senha TEXT NOT NULL,
  cpf TEXT NOT NULL
);

CREATE TABLE CATEGORIAS (
  ctId INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(125) NOT NULL
);

CREATE TABLE PRODUTOS (
  pdId INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(125) NOT NULL,
  categoria_Id INT,
  FOREIGN KEY (categoria_Id) REFERENCES CATEGORIAS(ctId),
  preco DECIMAL(10,2) NOT NULL,
  estoque INTEGER NOT NULL
);

CREATE TABLE PEDIDOS (
  pedidos_Id INT AUTO_INCREMENT PRIMARY KEY,
  cliente_Id INT,
  FOREIGN KEY (cliente_Id) REFERENCES CLIENTES(clId),
  categoria_Id INT,
  FOREIGN KEY (categoria_Id) REFERENCES CATEGORIAS(ctId),
  produtos_Id INT,
  FOREIGN KEY (produtos_Id) REFERENCES PRODUTOS(pdId)
);

-- insert, Inserir os dados necessários
INSERT INTO ADMINISTRADOR (nome, classe, idade, usuario, senha) VALUES ('Clark', 'Administrador', 20, 'Clark_Adm' , 'ijawd1');
INSERT INTO ADMINISTRADOR (nome, classe, idade, usuario, senha) VALUES ('Dave', 'Administrador', 22, 'Dave_adm' , 'ejau');
INSERT INTO ADMINISTRADOR (nome, classe, idade, usuario, senha) VALUES ('Ava', 'Administrador', 40, 'Ava_adm7', 'ahweuf');

INSERT INTO CLIENTES (nome, classe, idade, usuario, senha, cpf) VALUES ('Kent', 'Clientes', 35, 'kent_pro', '183267uyu7', '813.871.636-16');
INSERT INTO CLIENTES (nome, classe, idade, usuario, senha, cpf) VALUES ('Salles', 'Clientes', 47, 'salles_jh', '18fihau', '731.778.313-13');
INSERT INTO CLIENTES (nome, classe, idade, usuario, senha, cpf) VALUES ('katty_yt', 'Clientes', 22, 'kATTY_prto', '183286jhgd7', '387.397.197-63');

INSERT INTO VENDEDORES (nome, classe, idade, usuario, senha, cpf) VALUES ('Lucas', 'Vendedores', 16, 'lucas', '209188udsa', '917.128.213-12');
INSERT INTO VENDEDORES (nome, classe, idade, usuario, senha, cpf) VALUES ('Yuri', 'Vendedores', 22, 'Yuri', '209188udsa', '029.468.298-32');
INSERT INTO VENDEDORES (nome, classe, idade, usuario, senha, cpf) VALUES ('Caio', 'Vendedores', 87, 'Caio', '209188udsa', '921.828.113-78');

INSERT INTO CATEGORIAS (nome) VALUES ('Tecnologias');
INSERT INTO CATEGORIAS (nome) VALUES ('Periféricos');
INSERT INTO CATEGORIAS (nome) VALUES ('Softwares');
INSERT INTO CATEGORIAS (nome) VALUES ('Inteligência Artificial');
INSERT INTO CATEGORIAS (nome) VALUES ('Aplicativos');

INSERT INTO PRODUTOS (nome, categoria_id, preco, estoque) VALUES ('Mouse', 2, 60.00, 100);
INSERT INTO PRODUTOS (nome, categoria_id, preco, estoque) VALUES ('Monitor', 2, 650.99, 50);
INSERT INTO PRODUTOS (nome, categoria_id, preco, estoque) VALUES ('Windows', 3, 1000.00, 1000);
INSERT INTO PRODUTOS (nome, categoria_id, preco, estoque) VALUES ('Linux', 3, 10.00, 90);
INSERT INTO PRODUTOS (nome, categoria_id, preco, estoque) VALUES ('CLAUDE', 4, 179.00, 64);
INSERT INTO PRODUTOS (nome, categoria_id, preco, estoque) VALUES ('CHATLGBT', 4, 199.99, 76);
INSERT INTO PRODUTOS (nome, categoria_id, preco, estoque) VALUES ('Tigrinho', 5, 5.00, 10000);
INSERT INTO PRODUTOS (nome, categoria_id, preco, estoque) VALUES ('Cassino', 5, 5.00, 900);
INSERT INTO PRODUTOS (nome, categoria_id, preco, estoque) VALUES ('Placa de Video', 1, 4500.00, 100);
INSERT INTO PRODUTOS (nome, categoria_id, preco, estoque) VALUES ('Placa Mãe', 1, 449.99, 20);
INSERT INTO PRODUTOS (nome, categoria_id, preco, estoque) VALUES ('XERECS', 1, 449.99, 20);

-- fetch 
-- SELECT * FROM ADMINISTRADOR WHERE classe = 'Administrador';
-- SELECT * FROM CLIENTES WHERE classe = 'Clientes';

-- Alteração de Tabelas

ALTER TABLE ADMINISTRADOR
ADD dataNC DATE;

UPDATE ADMINISTRADOR
SET dataNC = '2012-12-12'
WHERE empId = 0001;

UPDATE ADMINISTRADOR
SET dataNC = '2000-10-20'
WHERE empId = 0002;

UPDATE ADMINISTRADOR
SET dataNC = '1987-03-16'
WHERE empId = 0003;

-- Alterações Tabela Vendedores
ALTER TABLE VENDEDORES
ADD data_registro DATE;

UPDATE VENDEDORES
SET data_registro = CURRENT_DATE
WHERE vdId = 1;

UPDATE VENDEDORES
SET data_registro = CURRENT_DATE
WHERE vdId = 2;

UPDATE VENDEDORES
SET data_registro = CURRENT_DATE
WHERE vdId = 3;

-- Alterações Tabelas de Clientes
ALTER TABLE CLIENTES
ADD data_registro DATE;

UPDATE CLIENTES
SET data_registro = CURRENT_DATE
WHERE clId = 1;

UPDATE CLIENTES
SET data_registro = CURRENT_DATE
WHERE clId = 2;

UPDATE CLIENTES
SET data_registro = CURRENT_DATE
WHERE clId = 3;


-- Alteração da tabela PRODUTO
ALTER TABLE PRODUTOS
ADD pedidos_abertos INT;

UPDATE PRODUTOS
SET pedidos_abertos = 20
WHERE pdId = 1;

UPDATE PRODUTOS
SET pedidos_abertos = 49
WHERE pdId = 2;

UPDATE PRODUTOS
SET pedidos_abertos = 180
WHERE pdId = 3;

UPDATE PRODUTOS
SET pedidos_abertos = 23
WHERE pdId = 4 ;

UPDATE PRODUTOS
SET pedidos_abertos = 30
WHERE pdId = 5;

UPDATE PRODUTOS
SET pedidos_abertos = 76
WHERE pdId = 6;

UPDATE PRODUTOS
SET pedidos_abertos = 0
WHERE pdId = 7;

UPDATE PRODUTOS
SET pedidos_abertos = 0
WHERE pdId = 8;

UPDATE PRODUTOS
SET pedidos_abertos = 0
WHERE pdId = 9;

UPDATE PRODUTOS
SET pedidos_abertos = 0
WHERE pdId = 10;

UPDATE PRODUTOS
SET pedidos_abertos = 1000
WHERE pdId = 11;
-- fetch / Executar Tabela

SELECT * FROM CLIENTES;
SELECT * FROM ADMINISTRADOR;
SELECT * FROM VENDEDORES;

-- Adicionar uma Tabela dentro de Outra tabela
SELECT
  p.pdId,
  p.nome AS produto,
  c.nome AS categoria,
  p.preco,
  p.estoque,
  p.pedidos_abertos
FROM PRODUTOS p JOIN CATEGORIAS c ON p.categoria_Id = c.ctId
ORDER BY pdId ASC;
