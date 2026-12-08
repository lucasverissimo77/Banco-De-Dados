-- Feito Por Lucas Verissimo
-- Grupo KodeForge
-- Versão 2.0
-- Data 08/12/2026


-- create
CREATE TABLE EMPLOYEE (
  empId INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  dept TEXT NOT NULL,
  idade INTEGER NOT NULL,
  usuario TEXT NOT NULL,
  senha TEXT NOT NULL
);

CREATE TABLE CLIENTES (
  clId INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  dept TEXT NOT NULL,
  idade INTEGER NOT NULL,
  usuario TEXT NOT NULL, 
  senha TEXT NOT NULL,
  cpf TEXT NOT NULL
);

-- insert
INSERT INTO EMPLOYEE VALUES (0001, 'Clark', 'Administrador', 20, 'Clark_Adm' , 'ijawd1');
INSERT INTO EMPLOYEE VALUES (0002, 'Dave', 'Administrador', 22, 'Dave_adm' , 'ejau');
INSERT INTO EMPLOYEE VALUES (0003, 'Ava', 'Administrador', 40, 'Ava_adm7', 'ahweuf');

INSERT INTO CLIENTES VALUES (0001, 'Kent', 'Clientes', 35, 'kent_pro', '183267uyu7', '81387163616478');
INSERT INTO CLIENTES VALUES (0002, 'Salles', 'Clientes', 47, 'salles_jh', '18fihau', '182673177831313');
INSERT INTO CLIENTES VALUES (0003, 'katty_yt', 'Clientes', 22, 'kent_pro', '183286jhgd7', '10238739719763');

-- fetch 
SELECT * FROM EMPLOYEE WHERE dept = 'Administrador';
SELECT * FROM CLIENTES WHERE dept = 'Clientes'
