-- Feito Por Lucas Verissimo
-- Grupo KodeForge
-- Versão 3.0
-- Data 08/12/2026


-- create
CREATE TABLE ADMINISTRADOR (
  empId INTEGER PRIMARY KEY,
  nome TEXT NOT NULL,
  classe TEXT,
  idade INTEGER NOT NULL,
  usuario TEXT NOT NULL,
  senha TEXT NOT NULL
);

CREATE TABLE CLIENTES (
  clId INTEGER PRIMARY KEY,
  nome TEXT NOT NULL,
  classe TEXT,
  idade INTEGER NOT NULL,
  usuario TEXT NOT NULL, 
  senha TEXT NOT NULL,
  cpf TEXT NOT NULL
);

-- insert
INSERT INTO ADMINISTRADOR VALUES (0001, 'Clark', 'Administrador', 20, 'Clark_Adm' , 'ijawd1');
INSERT INTO ADMINISTRADOR VALUES (0002, 'Dave', 'Administrador', 22, 'Dave_adm' , 'ejau');
INSERT INTO ADMINISTRADOR VALUES (0003, 'Ava', 'Administrador', 40, 'Ava_adm7', 'ahweuf');

INSERT INTO CLIENTES VALUES (0001, 'Kent', 'Clientes', 35, 'kent_pro', '183267uyu7', '81387163616478');
INSERT INTO CLIENTES VALUES (0002, 'Salles', 'Clientes', 47, 'salles_jh', '18fihau', '182673177831313');
INSERT INTO CLIENTES VALUES (0003, 'katty_yt', 'Clientes', 22, 'kent_pro', '183286jhgd7', '10238739719763');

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


-- fetch / Executar Tabela

SELECT * FROM CLIENTES;
SELECT * FROM ADMINISTRADOR;
