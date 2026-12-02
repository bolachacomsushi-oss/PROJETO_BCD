-- Active: 1794920545564@@127.0.0.1@3306@biblioteca_escolar
CREATE DATABASE IF NOT EXISTS BIBLIOTECA_ESCOLAR;
USE BIBLIOTECA_ESCOLAR;
DROP DATABASE BIBLIOTECA_ESCOLAR;

CREATE TABLE ALUNO (
    ID_ALUNO INT PRIMARY KEY AUTO_INCREMENT,
    ID_EMPRESTIMO INT NOT NULL,
    NOME_ALUNO VARCHAR(100) NOT NULL,
    MATRICULA CHAR(10),
    EMAIL_ALUNO VARCHAR(80) NOT NULL UNIQUE,
    TELEFONE VARCHAR(10),
    CONSTRAINT FK_ALUNO_EMPRESTIMO FOREIGN KEY (ID_EMPRESTIMO) REFERENCES EMPRESTIMO(ID_EMPRESTIMO)
)

CREATE TABLE LIVRO (
    ID_LIVRO INT PRIMARY KEY AUTO_INCREMENT
    TITULO VARCHAR(100) NOT NULL,
    ISBN CHAR(13) NOT NULL UNIQUE,
    AUTOR VARCHAR(120) NOT NULL,
    EDITORA VARCHAR(100),
    QUANTIDADE_ESTOQUE INT
)

CREATE TABLE EMPRESTIMO (
    ID_EMPRESTIMO INT PRIMARY KEY AUTO_INCREMENT,
    ID_USUARIO INT NOT NULL,
    ID_LIVRO INT NOT NULL,
    DATA_EMPRESTIMO DATETIME DEFAULT CURRENT_TIMESTAMP,
    DATA_PREVISTA DATE NOT NULL,
    DATA_DEVOLUCAO DATE,
    STATUS ENUM ('PENDENTE','DEVOLVIDO','ATIVO') DEFAULT STATUS AS 'ATIVO',
    CONSTRAINT FK_EMPRESTIMO_ALUNO FOREIGN KEY (ID_ALUNO) REFERENCES ALUNO(ID_ALUNO),
    CONSTRAINT FK_EMPRESTIMO_LIVRO FOREIGN KEY (ID_LIVRO) REFERENCES LIVRO(ID_LIVRO)
)

CREATE TABLE CATEGORIA (
    ID_CATEGORIA INT PRIMARY KEY AUTO_INCREMENT,
    ID_LIVRO INT NOT NULL,
    NOME_CATEGORIA VARCHAR(50) NOT NULL,
    CONSTRAINT FK_CATEGORIA_LIVRO FOREIGN KEY (ID_LIVRO) REFERENCES LIVRO(ID_LIVRO),
)

CREATE TABLE FORNECEDOR (
    ID_FORNECEDOR INT PRIMARY KEY AUTO_INCREMENT,
    ID_LIVRO INT NOT NULL,
    NOME_FORNECEDOR VARCHAR(100) NOT NULL,
    CNPJ CHAR(14),
    TELEFONE VARCHAR(10) NOT NULL,
    EMAIL VARCHAR(80)
    CONSTRAINT FK_FORNECEDOR_LIVRO FOREIGN KEY (ID_LIVRO) REFERENCES LIVRO(ID_LIVRO),
)

---------------------------------------------------------------------------------------------
INSERT INTO ALUNO (NOME_ALUNO, EMAIL_ALUNO) VALUES
('Adryan Costa','adryan@email.com'), ('Ana francisca','ana@email.com'),
('Anna Júlia','annaj@email.com'), ('Beatriz Barros','beatrizb@email.com'),
('Beatriz Santana','beatrizs@email.com'), ('Bruno Dias','bruno@email.com'),
('Cristopher da Costa','cristopher@email.com'), ('Davi Guerra','davi@email.com'),
('Gabriel Lucio','gabriel@email.com'), ('Gabriela Lima','gabriela@email.com'),
('Giovana Santana','giovana@email.com'), ('Gustavo Couto','gustavo@email.com'),
('Isabeli Sousa','isabeli@email.com'), ('Jacó de Souza','jaco@email.com'),
('João Moreira','joao@email.com'), ('John Pierre','john@email.com'),
('Jonas Dawid','jonas@email.com'), ('Juan Pablo','juan@email.com'),
('Júlia Fernanda','julia@email.com');

INSERT INTO Fornecedor
(Nome_fornecedor, CNPJ, Telefone, Email) VALUES
('Editora Moderna', '12.345.678/0001-90', '1133334444', 'contato@moderna.com.br'),
('Editora Saraiva', '23.456.789/0001-01', '1144445555', 'contato@saraiva.com.br'),
('Companhia das Letras', '34.567.890/0001-12', '1155556666', 'contato@companhiadasletras.com.br'),
('Editora Rocco', '45.678.901/0001-23', '1166667777', 'contato@rocco.com.br');

INSERT INTO Categoria (Nome_categoria) VALUES
('Romance'), ('Aventura'), ('Fantasia'),
('Ficcao Cientifica'), ('Suspense'),
('Drama'), ('Historia'), ('Literatura Brasileira'), ('Biografia'), ('Infantojuvenil');

INSERT INTO Livro
(Autor, Quantidade_estoque, Titulo, Editora,
Ano_publicacao, ISBN, ID_Fornecedor, ID_Categoria)
VALUES
('Machado de Assis', 5, 'Dom Casmurro', 'Companhia das Letras', 1899, '9788546900001', 3, 8),
('J.K. Rowling', 8, 'Harry Potter e a Pedra Filosofal', 'Rocco', 1997, '9788532511010', 4, 3),
('Jules Verne', 4, 'Viagem ao Centro da Terra', 'Moderna', 1864, '9788572320001', 1, 2),
('George Orwell', 6, 'A Revolução dos Bichos', 'Companhia das Letras', 1945, '9788535909555', 3, 7),
('Rick Riordan', 7, 'O Ladrão de Raios', 'Intrínseca', 2005, '9788580575394', 2, 3),
('Stephen King', 3, 'O Iluminado', 'Suma', 1977, '9788581050480', 2, 5),
('Antoine de Saint-Exupery', 10, 'O Pequeno Principe', 'Agir', 1943, '9788522005230', 1, 10),
('Mary Shelley', 4, 'Frankenstein', 'DarkSide', 1818, '9788594541752', 2, 4),
('Jane Austen', 5, 'Orgulho e Preconceito', 'Martin Claret', 1813, '9788544001823', 3, 1),
('Paulo Coelho', 6, 'O Alquimista', 'Paralela', 1988, '9788575427583', 1, 6),
('Victor Hugo', 3, 'Os Miseraveis', 'Martin Claret', 1862, '9788544001687', 3, 6),
('Mauricio de Sousa', 12, 'Turma da Monica: Laços', 'Panini', 2013, '9788542601234', 4, 10);

INSERT INTO Emprestimo
(Data_emprestimo, Data_prevista, Data_devolucao, Status, ID_Aluno)
VALUES
('2026-12-01', '2026-12-15', NULL, 'EM ANDAMENTO', 1),
('2026-12-01', '2026-12-15', '2026-12-05', 'DEVOLVIDO', 2),
('2026-12-02', '2026-12-16', NULL, 'EM ANDAMENTO', 3),
('2026-12-02', '2026-12-16', NULL, 'EM ANDAMENTO', 4),
('2026-12-03', '2026-12-17', '2026-12-10', 'DEVOLVIDO', 5),
('2026-12-03', '2026-12-17', NULL, 'EM ANDAMENTO', 6);

INSERT INTO Emprestimo_Livro
(ID_Emprestimo, ID_Livro) VALUES
(1, 1), (1, 2), (2, 3),
(2, 4), (3, 5), (3, 7),
(4, 6), (4, 8), (5, 9),
(5, 10), (6, 11), (6, 12);


SELECT Titulo, Quantidade_estoque
FROM Livro
WHERE Quantidade_estoque > 0;

SELECT *
FROM Emprestimo
WHERE Status = 'EM ANDAMENTO';