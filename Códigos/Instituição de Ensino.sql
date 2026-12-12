-- Feito Por Lucas Verissimo
-- Grupo KodeForge
-- Versão 1.0
-- Data 10/12/2026
-- Material usado Apenas para estudo qualquer informação é totalmente falsa!

-- Usar o banco de dados que foi criado

DROP DATABASE IF EXISTS PRIMEIROSQL;
CREATE DATABASE PRIMEIROSQL;
USE PRIMEIROSQL;

-- CREATE DATABASE PRIMEIROSQL;
-- USE PRIMEIROSQL;
-- DROP DATABASE PRIMEIROSQL;
-- SHOW DATABASES;

-- CREATE, Criação de Tabelas

CREATE TABLE IF NOT EXISTS ALUNOS (
	id_aluno INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(125),
    data_nascimento DATE,
    endereco TEXT
);

CREATE TABLE IF NOT EXISTS DISCIPLINA (
	id_disciplina INTEGER AUTO_INCREMENT PRIMARY KEY,
    descricao TEXT,
    ementa TEXT
);

CREATE TABLE IF NOT EXISTS MATRICULA (
	id_matricula INTEGER AUTO_INCREMENT PRIMARY KEY,
    id_aluno INTEGER,
    FOREIGN KEY (id_aluno) REFERENCES ALUNOS(id_aluno),
    id_disciplina INTEGER,
    FOREIGN KEY (id_disciplina) REFERENCES DISCIPLINA(id_disciplina)
);

CREATE TABLE IF NOT EXISTS CURSO (
	id_curso INTEGER AUTO_INCREMENT PRIMARY KEY,
    descricao TEXT,
    portaria VARCHAR(20) UNIQUE
);

CREATE TABLE IF NOT EXISTS NOTA (
	id_nota INTEGER AUTO_INCREMENT PRIMARY KEY,
    id_aluno INTEGER,
    FOREIGN KEY (id_aluno) REFERENCES ALUNOS (id_aluno),
    id_disciplina INTEGER,
    FOREIGN KEY (id_disciplina) REFERENCES DISCIPLINA (id_disciplina),
    valor DECIMAL(10, 2) NOT NULL
);

-- Inserts, Para inserir valores dentro de uma tabela

INSERT INTO ALUNOS (nome, data_nascimento, endereco) VALUES ('Yuri', '2000-04-20', 'RUA A, Cidade B');
INSERT INTO ALUNOS (nome, data_nascimento, endereco) VALUES ('Lucas', '1967-03-30', 'RUA A, Cidade B');
INSERT INTO ALUNOS (nome, data_nascimento, endereco) VALUES ('Caio', '1998-05-24', 'RUA A, Cidade B');

INSERT INTO DISCIPLINA (descricao, ementa) VALUES ('Curso de Tecnologia', 'Tecnologia');
INSERT INTO DISCIPLINA (descricao, ementa) VALUES ('Curso de Confeitaria', 'Confeitaria');
INSERT INTO DISCIPLINA (descricao, ementa) VALUES ('Curso de Edição de Video', 'Edição');

INSERT INTO CURSO (descricao, portaria) VALUES ('Tecnologia', 'TEC101');
INSERT INTO CURSO (descricao, portaria) VALUES ('Confeitaria', 'CONF404');
INSERT INTO CURSO (descricao, portaria) VALUES ('Edição', 'EDI505');

INSERT INTO MATRICULA (id_aluno, id_disciplina) VALUES (1, 3);
INSERT INTO MATRICULA (id_aluno, id_disciplina) VALUES (2, 1);
INSERT INTO MATRICULA (id_aluno, id_disciplina) VALUES (3, 2);

INSERT INTO NOTA (id_aluno, id_disciplina, valor) VALUES (1, 3, 10);
INSERT INTO NOTA (id_aluno, id_disciplina, valor) VALUES (2, 1, 4.5);
INSERT INTO NOTA (id_aluno, id_disciplina, valor) VALUES (3, 2, 7.8);

-- Fetch, Selects para as tabelas aparecerem

-- SELECT * FROM ALUNOS;
SELECT * FROM CURSO;
SELECT * FROM NOTA;

-- Junção de tabelas
SELECT
	a.id_aluno,
    a.nome AS aluno,
    d.descricao AS disciplina,
    n.valor AS nota,
    m.id_disciplina
FROM MATRICULA m JOIN ALUNOS a ON a.id_aluno = m.id_aluno JOIN DISCIPLINA d ON d.id_disciplina = m.id_disciplina JOIN NOTA n ON n.id_aluno = m.id_aluno AND n.id_disciplina = m.id_disciplina
ORDER BY a.id_aluno ASC;

-- Alterações de Tabela
ALTER TABLE ALUNOS
ADD CONSTRAINT aluno_unico
UNIQUE (nome, data_nascimento);
