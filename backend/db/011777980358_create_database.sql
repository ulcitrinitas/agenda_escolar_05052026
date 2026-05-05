CREATE DATABASE IF NOT EXISTS bdescolar
CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE bdescolar;

CREATE TABLE alunos(
    rm INT AUTO_INCREMENT PRIMARY KEY,
    nome_aluno VARCHAR(100),
    tel_aluno VARCHAR(20),
    email_aluno VARCHAR(100),
    end_aluno VARCHAR(150),
    bairro_aluno VARCHAR(50),
    cidade_aluno VARCHAR(50),
    estado_aluno VARCHAR(2),
    created_at DATETIME DEFAULT NOW()
);

-- Tabela professores
CREATE TABLE professores(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_professor VARCHAR(100),
    tel_professor VARCHAR(20),
    created_at DATETIME DEFAULT NOW()
);



