-- Feito Por Lucas Verissimo
-- Grupo KodeForge
-- Versão 1.0
-- Data 23/12/2026
-- Material usado Apenas para estudo qualquer informação é totalmente falsa!

-- Usar o banco de dados que foi criado

DROP DATABASE IF EXISTS Firjan;
CREATE DATABASE Firjan;
USE Firjan;

-- Create

CREATE TABLE CURSO (
    id INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    area VARCHAR(125) NOT NULL,
    carga_horaria INTEGER NOT NULL
);

CREATE TABLE INSTRUTOR (
    matricula INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(125) NOT NULL UNIQUE,
    email VARCHAR(125) NOT NULL,
    especialidade VARCHAR(125) NOT NULL
);

CREATE TABLE ALUNO (
    matricula INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(125) NOT NULL,
    CPF VARCHAR(14) UNIQUE NOT NULL,
    data_nascimento DATE NOT NULL,
    telefone VARCHAR(12) NOT NULL
);

CREATE TABLE TURMA (
    id INTEGER AUTO_INCREMENT PRIMARY KEY,
    curso INTEGER NOT NULL,
    FOREIGN KEY (curso) REFERENCES CURSO (id),
    turno VARCHAR(10) NOT NULL,
    data_inicio DATE NOT NULL,
    instrutor VARCHAR(125) NOT NULL,
    FOREIGN KEY (instrutor) REFERENCES INSTRUTOR (nome)
);

CREATE TABLE MATRICULA (
    id INTEGER AUTO_INCREMENT PRIMARY KEY,
    id_aluno INTEGER NOT NULL,
    id_turma INTEGER NOT NULL,
    data_matricula DATE NOT NULL,
    situacao VARCHAR(50) NOT NULL,
    FOREIGN KEY (id_aluno) REFERENCES ALUNO (matricula),
    FOREIGN KEY (id_turma) REFERENCES TURMA (id)
);

-- Inserts

INSERT INTO CURSO (nome, area, carga_horaria) VALUES ('Automação', 'Tecnologia', 80);
INSERT INTO CURSO (nome, area, carga_horaria) VALUES ('TI', 'Tecnologia', 180);
INSERT INTO CURSO (nome, area, carga_horaria) VALUES ('Logística', 'Lógica', 100);

INSERT INTO INSTRUTOR (nome, email, especialidade) VALUES ('João', 'joao@gmail.com', 'Tecnologia');
INSERT INTO INSTRUTOR (nome, email, especialidade) VALUES ('Matheus', 'matheus@gmail.com', 'Tecnologia');
INSERT INTO INSTRUTOR (nome, email, especialidade) VALUES ('Maria', 'maria@gmail.com', 'Logística');

INSERT INTO TURMA (curso, turno, data_inicio, instrutor) VALUES (1, 'Tarde', '2027-02-10', 'João');
INSERT INTO TURMA (curso, turno, data_inicio, instrutor) VALUES (2, 'Tarde', '2027-02-10', 'Matheus');
INSERT INTO TURMA (curso, turno, data_inicio, instrutor) VALUES (3, 'Manhã', '2027-02-10', 'Maria');

INSERT INTO ALUNO (nome, CPF, data_nascimento, telefone) VALUES ('Geovanna', 'xxx.191.xxx-10', '2000-12-07', 'xxxxxxxxxxx');
INSERT INTO ALUNO (nome, CPF, data_nascimento, telefone) VALUES ('Lucas', 'xxx.122.xxx-23', '2005-12-17', 'xxxxxxxxxxx');
INSERT INTO ALUNO (nome, CPF, data_nascimento, telefone) VALUES ('Arthur', 'xxx.199.xxx-21', '2010-03-09', 'xxxxxxxxxxx');
INSERT INTO ALUNO (nome, CPF, data_nascimento, telefone) VALUES ('Ana', 'xxx.456.xxx-12', '2002-05-14', 'xxxxxxxxxxx');
INSERT INTO ALUNO (nome, CPF, data_nascimento, telefone) VALUES ('Pedro', 'xxx.789.xxx-34', '2001-08-20', 'xxxxxxxxxxx');

INSERT INTO MATRICULA (id_aluno, id_turma, data_matricula, situacao) VALUES (1, 1, '2026-12-22', 'Cursando');
INSERT INTO MATRICULA (id_aluno, id_turma, data_matricula, situacao) VALUES (2, 2, '2026-12-21', 'Cursando');
INSERT INTO MATRICULA (id_aluno, id_turma, data_matricula, situacao) VALUES (3, 3, '2026-12-21', 'Cursando');
INSERT INTO MATRICULA (id_aluno, id_turma, data_matricula, situacao) VALUES (4, 1, '2026-12-20', 'Cursando');
INSERT INTO MATRICULA (id_aluno, id_turma, data_matricula, situacao) VALUES (5, 2, '2026-12-20', 'Cursando');
INSERT INTO MATRICULA (id_aluno, id_turma, data_matricula, situacao) VALUES (1, 2, '2026-12-23', 'Cursando');
INSERT INTO MATRICULA (id_aluno, id_turma, data_matricula, situacao) VALUES (2, 3, '2026-12-23', 'Cursando');
INSERT INTO MATRICULA (id_aluno, id_turma, data_matricula, situacao) VALUES (3, 1, '2026-12-23', 'Cursando');

-- SELECT

-- SELECT * FROM CURSO;
-- SELECT * FROM INSTRUTOR;
-- SELECT * FROM ALUNO;
-- SELECT * FROM TURMA;
-- SELECT * FROM MATRICULA;

-- SELECT
--    a.nome AS aluno,
--    c.nome AS curso,
--    m.situacao AS situacao_matricula
-- FROM MATRICULA AS m
-- JOIN ALUNO AS a ON m.id_aluno = a.matricula
-- JOIN TURMA AS t ON m.id_turma = t.id
-- JOIN CURSO AS c ON t.curso = c.id
-- ORDER BY a.matricula ASC;

-- Teste de integridade:
-- Retire os dois traços da linha abaixo para testar.
-- O comando deve dar erro porque a turma 999 não existe.
-- INSERT INTO MATRICULA (id_aluno, id_turma, data_matricula, situacao)
-- VALUES (1, 999, '2026-12-23', 'Cursando');

-- ALTER TABLE

ALTER TABLE ALUNO
ADD email VARCHAR(125);

ALTER TABLE CURSO
MODIFY COLUMN nome VARCHAR(150) NOT NULL;

ALTER TABLE ALUNO
RENAME COLUMN telefone TO celular;

ALTER TABLE INSTRUTOR
DROP COLUMN especialidade;

ALTER TABLE CURSO
ADD CONSTRAINT chk_carga_horaria CHECK (carga_horaria >= 20);

ALTER TABLE MATRICULA
ALTER COLUMN situacao SET DEFAULT 'Cursando';

ALTER TABLE INSTRUTOR
ADD CONSTRAINT unq_email_instrutor UNIQUE (email);

ALTER TABLE TURMA
ADD vagas INTEGER NOT NULL DEFAULT 30;

ALTER TABLE MATRICULA
RENAME TO INSCRICAO;

-- Conferir as alterações

DESCRIBE ALUNO;
DESCRIBE CURSO;
DESCRIBE INSTRUTOR;
DESCRIBE TURMA;
DESCRIBE INSCRICAO;

-- SELECT depois das alterações

SELECT * FROM CURSO;
SELECT * FROM INSTRUTOR;
SELECT * FROM ALUNO;
SELECT * FROM TURMA;
SELECT * FROM INSCRICAO;

SELECT
    a.nome AS aluno,
    c.nome AS curso,
    i.situacao AS situacao_matricula
FROM INSCRICAO AS i
JOIN ALUNO AS a ON i.id_aluno = a.matricula
JOIN TURMA AS t ON i.id_turma = t.id
JOIN CURSO AS c ON t.curso = c.id
ORDER BY a.matricula ASC;
