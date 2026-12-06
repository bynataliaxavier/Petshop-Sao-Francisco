CREATE DATABASE IF NOT EXISTS petshop_sao_francisco
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE petshop_sao_francisco;

CREATE TABLE IF NOT EXISTS tutores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    telefone VARCHAR(20) NOT NULL,
    email VARCHAR(120),
    cep VARCHAR(9)
);

CREATE TABLE IF NOT EXISTS animais (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(80) NOT NULL,
    especie VARCHAR(40) NOT NULL,
    raca VARCHAR(60),
    idade INT NOT NULL,
    peso DECIMAL(6,2),
    tutor_id INT NOT NULL,
    CONSTRAINT fk_animal_tutor FOREIGN KEY (tutor_id)
        REFERENCES tutores(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- Relacionamento 1:N: um tutor pode ter vários animais.
