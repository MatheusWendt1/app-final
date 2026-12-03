-- BANCO COMPLETO DA BARBEARIA: rode este arquivo UMA vez no MySQL como root.
-- Cria o usuário, o banco, as tabelas e os dados iniciais.

-- Rode no MySQL como administrador (root). Cria um usuário só para o projeto.
CREATE USER IF NOT EXISTS 'barbearia'@'localhost' IDENTIFIED BY 'barbearia123';
GRANT ALL PRIVILEGES ON barbearia.* TO 'barbearia'@'localhost';
FLUSH PRIVILEGES;

CREATE DATABASE IF NOT EXISTS barbearia
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE barbearia;

CREATE TABLE IF NOT EXISTS cliente (
    id               BIGINT       NOT NULL AUTO_INCREMENT,
    nome             VARCHAR(100) NOT NULL,
    email            VARCHAR(150) NOT NULL,
    senha            VARCHAR(255) NOT NULL,
    telefone         VARCHAR(11)  NOT NULL,
    data_nascimento  DATE         NULL,
    PRIMARY KEY (id),
    UNIQUE KEY unico_cliente_email (email)
);

CREATE TABLE IF NOT EXISTS barbeiro (
    id               BIGINT       NOT NULL AUTO_INCREMENT,
    nome             VARCHAR(100) NOT NULL,
    email            VARCHAR(150) NOT NULL,
    senha            VARCHAR(255) NOT NULL,
    telefone         VARCHAR(11)  NOT NULL,
    data_nascimento  DATE         NULL,
    experiencia      VARCHAR(100) NULL,
    PRIMARY KEY (id),
    UNIQUE KEY unico_barbeiro_email (email)
);

CREATE TABLE IF NOT EXISTS servico (
    id               BIGINT        NOT NULL AUTO_INCREMENT,
    nome             VARCHAR(100)  NOT NULL,
    preco            DECIMAL(10,2) NOT NULL,
    duracao_minutos  INT           NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS agendamento (
    id               BIGINT       NOT NULL AUTO_INCREMENT,
    cliente_id       BIGINT       NOT NULL,
    barbeiro_id      BIGINT       NOT NULL,
    servico_id       BIGINT       NOT NULL,
    data_hora        DATETIME     NOT NULL,
    duracao_minutos  INT          NOT NULL,
    status           VARCHAR(20)  NOT NULL DEFAULT 'AGENDADO',
    PRIMARY KEY (id),
    FOREIGN KEY (cliente_id)  REFERENCES cliente (id),
    FOREIGN KEY (barbeiro_id) REFERENCES barbeiro (id),
    FOREIGN KEY (servico_id)  REFERENCES servico (id)
);

-- Rode DEPOIS do schema.sql. Sem isso as listas de serviços/barbeiros do app ficam vazias.
INSERT INTO servico (nome, preco, duracao_minutos) VALUES
 ('Cabelo', 40.00, 30), ('Barba', 30.00, 30), ('Completo', 65.00, 60);
INSERT INTO barbeiro (nome, email, senha, telefone, data_nascimento, experiencia) VALUES
 ('Nengue', 'nengue@barbearia.com', '123456', '11999990001', '1995-05-10', '10 anos'),
 ('Marcos', 'marcos@barbearia.com', '123456', '11999990002', '1998-03-20', '5 anos');
