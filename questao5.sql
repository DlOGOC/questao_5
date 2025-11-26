--criação do banco de dados

CREATE DATABASE academia;
USE academia;

CREATE TABLE aluno(
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(45) NOT NULL,
    telefone VARCHAR(12) NOT NULL,
    email VARCHAR(55) NOT NULL UNIQUE
);

CREATE TABLE plano(
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(45) NOT NULL,
    valor DECIMAL(9,2) NOT NULL,
    duracao VARCHAR(10) NOT NULL
);

CREATE TABLE matriula(
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    data_inicio DATETIME NOT NULL,
    data_fim DATETIME NOT NULL,
    aluno_id INT NOT NULL,
    plano_id INT NOT NULL,
    FOREIGN KEY (aluno_id) REFERENCES aluno (id),
    FOREIGN KEY (plano_id) REFERENCES plano (id)
);

-- atividades:

--inserir dados {
INSERT INTO aluno(nome, telefone, email)
VALUES ("Lobato", "135487964234", "lobato@gmail.com"),
("João", "135496346482", "joao@gmail.com"),
("Júlia", "438734568432", "julia@gmail.com");

INSERT INTO plano(nome, valor, duracao)
VALUES("anual", 1600.00, "2080h"),
("mensal", 600, "220h"),
("semanl", 150, "44h");

INSERT INTO matriula(data_inicio, data_fim, aluno_id, plano_id)
VALUES (now(), "2026-11-26 08:23:15", 1, 1),
(now(), "2025-12-26 09:25:20", 2,2),
(now(), "2025-12-02 10:27:25", 3, 3);
--}

--atualizar dados {
UPDATE matricula
SET plano_id = 1
WHERE aluno_id = 2;

UPDATE matricula
SET data_fim = "2026-11-26 09:25:20"
WHERE aluno_id = 2;
--}

--deletar dados {
DELETE matricula
WHERE aluno_id = 3;
--}