-- CRIAÇÃO E DEFINIÇÃO - DDL --
-- MariaDB --

CREATE DATABASE IF NOT EXISTS teste3;

-- TABELAS --

CREATE TABLE IF NOT EXISTS usuarios(
    id_usuario INT PRIMARY KEY AUTO_INCREMENT,
    nome_usuario VARCHAR(255) NOT NULL,
    email_usuario VARCHAR(255) NOT NULL UNIQUE,
    senha_usuario VARCHAR(255) NOT NULL,
    usuario_ativo BOOLEAN NOT NULL DEFAULT TRUE
    criacao_usuario TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    );

    CREATE TABLE IF NOT EXISTS categorias(
    id_categoria INT PRIMARY KEY AUTO_INCREMENT,
    nome_categoria VARCHAR(255) NOT NULL,
    descricao_categoria VARCHAR(255)
    );

    CREATE TABLE IF NOT EXISTS categoria_estabelecimento(
    id_categoria_estabelecimento INT PRIMARY KEY AUTO_INCREMENT,
    id_estabelecimento INT,
    id_categoria INT,
    FOREIGN KEY (id_estabelecimento) REFERENCES estabelecimento(id_estabelecimento),
    FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
    );

    CREATE TABLE IF NOT EXISTS estabelecimento(
    id_estabelecimento INT PRIMARY KEY AUTO_INCREMENT,
    nome_estabelecimento VARCHAR(255) NOT NULL,
    email_estabelecimento VARCHAR(255),
    telefone_estabelecimento VARCHAR(20),
    endereco_estabelecimento JSON,
    categoria_estabelecimento INT,
    FOREIGN KEY (categoria_estabelecimento) REFERENCES categoria_estabelecimento(id_categoria_estabelecimento
);


/* CREATE TABLE IF NOT EXISTS instituicao(
    id_instituicao INT PRIMARY KEY AUTO_INCREMENT,
    nome_instituicao VARCHAR(255) NOT NULL,
    email_instituicao VARCHAR(255),
    telefone_instituicao VARCHAR(20),
    endereco_instituicao JSON
); */

CREATE TABLE IF NOT EXISTS cartao()

-- CREATE TABLE IF NOT EXISTS t4() --

CREATE TABLE IF NOT EXISTS faturas()

CREATE TABLE IF NOT EXISTS despesas()