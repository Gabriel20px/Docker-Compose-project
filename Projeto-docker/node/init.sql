CREATE DATABASE IF NOT EXISTS academia;
USE academia;

-- Tabela de Instrutores
CREATE TABLE instrutores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    especialidade VARCHAR(100) NOT NULL
);

-- Tabela de Alunos
CREATE TABLE alunos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    idade INT,
    peso DECIMAL(5,2),
    altura DECIMAL(3,2),
    telefone VARCHAR(20)
);

-- Tabela de Treinos
CREATE TABLE treinos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    aluno_id INT,
    instrutor_id INT,
    tipo VARCHAR(100),
    dias_semana VARCHAR(50),

    FOREIGN KEY (aluno_id) REFERENCES alunos(id),
    FOREIGN KEY (instrutor_id) REFERENCES instrutores(id)
);

-- Inserindo Instrutores
INSERT INTO instrutores (nome, especialidade) VALUES
('Carlos Silva', 'Musculação'),
('Fernanda Souza', 'Crossfit'),
('Ricardo Lima', 'Funcional');

-- Inserindo Alunos
INSERT INTO alunos (nome, idade, peso, altura, telefone) VALUES
('Gabriel Lemos', 20, 78.5, 1.78, '61999990001'),
('Maria Oliveira', 24, 60.2, 1.65, '61999990002'),
('João Pedro', 28, 84.0, 1.82, '61999990003'),
('Ana Clara', 22, 57.3, 1.68, '61999990004'),
('Lucas Santos', 30, 91.4, 1.85, '61999990005');

-- Inserindo Treinos
INSERT INTO treinos (aluno_id, instrutor_id, tipo, dias_semana) VALUES
(1, 1, 'Hipertrofia', 'Seg, Qua, Sex'),
(2, 2, 'Crossfit', 'Ter, Qui'),
(3, 1, 'Musculação', 'Seg, Ter, Qui'),
(4, 3, 'Funcional', 'Qua, Sex'),
(5, 1, 'Emagrecimento', 'Seg a Sex');