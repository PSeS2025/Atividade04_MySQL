
-- ===========================================
-- ARQUIVO SQL COMPLETO PARA IMPORTAÇÃO NO SQLDBM
-- Inclui:
-- 1. Criação das tabelas (Modelo Lógico)
-- 2. Inserts para povoamento
-- 3. Consultas SELECT
-- 4. Updates e Deletes
-- ===========================================

-- =============================
-- 1. CREATE TABLES
-- =============================

CREATE TABLE USUARIO(
  id_usuario INT PRIMARY KEY,
  nome VARCHAR(100),
  cpf VARCHAR(11) UNIQUE,
  tipo VARCHAR(20),
  email VARCHAR(100),
  telefone VARCHAR(20),
  endereco VARCHAR(200),
  data_cadastro DATE
);

CREATE TABLE FUNCIONARIO(
  id_funcionario INT PRIMARY KEY,
  nome VARCHAR(100),
  matricula VARCHAR(20) UNIQUE,
  cargo VARCHAR(50),
  email VARCHAR(100)
);

CREATE TABLE EDITORA(
  id_editora INT PRIMARY KEY,
  nome VARCHAR(100),
  cnpj VARCHAR(14) UNIQUE
);

CREATE TABLE AUTOR(
  id_autor INT PRIMARY KEY,
  nome VARCHAR(100)
);

CREATE TABLE OBRA(
  id_obra INT PRIMARY KEY,
  titulo VARCHAR(200),
  ano INT,
  tipo_obra VARCHAR(20),
  isbn VARCHAR(20) UNIQUE,
  id_editora INT,
  FOREIGN KEY (id_editora) REFERENCES EDITORA(id_editora)
);

CREATE TABLE EXEMPLAR(
  id_exemplar INT PRIMARY KEY,
  id_obra INT,
  codigo_acesso VARCHAR(20) UNIQUE,
  status VARCHAR(20),
  FOREIGN KEY (id_obra) REFERENCES OBRA(id_obra)
);

CREATE TABLE OBRA_AUTOR(
  id_obra INT,
  id_autor INT,
  ordem_autoria INT,
  PRIMARY KEY (id_obra, id_autor),
  FOREIGN KEY (id_obra) REFERENCES OBRA(id_obra),
  FOREIGN KEY (id_autor) REFERENCES AUTOR(id_autor)
);

CREATE TABLE EMPRESTIMO(
  id_emprestimo INT PRIMARY KEY,
  id_usuario INT,
  id_exemplar INT,
  id_funcionario INT,
  data_emprestimo DATE,
  data_prevista_devolucao DATE,
  data_devolucao DATE,
  status VARCHAR(20),
  FOREIGN KEY (id_usuario) REFERENCES USUARIO(id_usuario),
  FOREIGN KEY (id_exemplar) REFERENCES EXEMPLAR(id_exemplar),
  FOREIGN KEY (id_funcionario) REFERENCES FUNCIONARIO(id_funcionario)
);

CREATE TABLE RESERVA(
  id_reserva INT PRIMARY KEY,
  id_usuario INT,
  id_obra INT,
  data_reserva DATE,
  status VARCHAR(20),
  FOREIGN KEY (id_usuario) REFERENCES USUARIO(id_usuario),
  FOREIGN KEY (id_obra) REFERENCES OBRA(id_obra)
);

CREATE TABLE MULTA(
  id_multa INT PRIMARY KEY,
  id_emprestimo INT,
  valor DECIMAL(10,2),
  motivo VARCHAR(200),
  paga BOOLEAN,
  FOREIGN KEY (id_emprestimo) REFERENCES EMPRESTIMO(id_emprestimo)
);

-- =============================
-- 2. INSERTS
-- =============================

INSERT INTO USUARIO VALUES
(1, 'Ana Souza', '11111111111', 'Aluno', 'ana@exemplo.com', '11999990001', 'Rua A, 100', '2025-01-10'),
(2, 'Carlos Lima', '22222222222', 'Professor', 'carlos@exemplo.com', '11999990002', 'Rua B, 200', '2025-01-11'),
(3, 'Mariana Alves', '33333333333', 'Aluno', 'mariana@exemplo.com', '11999990003', 'Rua C, 300', '2025-01-12');

INSERT INTO FUNCIONARIO VALUES
(1, 'Fernanda Silva', 'F001', 'Bibliotecária', 'fernanda@biblioteca.com'),
(2, 'Roberto Dias', 'F002', 'Assistente', 'roberto@biblioteca.com');

INSERT INTO EDITORA VALUES
(1, 'Companhia das Letras', '12345678000111'),
(2, 'Saraiva', '98765432000199');

INSERT INTO AUTOR VALUES
(1, 'Machado de Assis'),
(2, 'J. K. Rowling'),
(3, 'George Orwell');

INSERT INTO OBRA VALUES
(1, 'Dom Casmurro', 1899, 'Livro', '9780000000011', 1),
(2, 'Harry Potter e a Pedra Filosofal', 1997, 'Livro', '9780000000028', 2),
(3, '1984', 1949, 'Livro', '9780000000035', 1);

INSERT INTO EXEMPLAR VALUES
(1, 1, 'DC001', 'Disponível'),
(2, 1, 'DC002', 'Emprestado'),
(3, 2, 'HP001', 'Disponível'),
(4, 3, '1984001', 'Disponível');

INSERT INTO OBRA_AUTOR VALUES
(1, 1, 1),
(2, 2, 1),
(3, 3, 1);

INSERT INTO EMPRESTIMO VALUES
(1, 1, 2, 1, '2025-02-01', '2025-02-15', NULL, 'Ativo'),
(2, 2, 3, 2, '2025-02-05', '2025-02-19', '2025-02-18', 'Concluído');

INSERT INTO RESERVA VALUES
(1, 3, 1, '2025-02-10', 'Ativa'),
(2, 1, 3, '2025-02-11', 'Ativa');

INSERT INTO MULTA VALUES
(1, 1, 12.50, 'Atraso', FALSE),
(2, 2, 5.00, 'Dano leve', TRUE);

-- =============================
-- 3. SELECTS
-- =============================

SELECT nome, cpf, email FROM USUARIO ORDER BY nome ASC;

SELECT O.titulo, E.nome AS editora
FROM OBRA O JOIN EDITORA E ON O.id_editora = E.id_editora;

SELECT U.nome AS usuario, OB.titulo AS obra, EM.data_emprestimo
FROM EMPRESTIMO EM
JOIN USUARIO U ON EM.id_usuario = U.id_usuario
JOIN EXEMPLAR EX ON EM.id_exemplar = EX.id_exemplar
JOIN OBRA OB ON EX.id_obra = OB.id_obra
WHERE EM.status = 'Ativo';

SELECT R.id_reserva, O.titulo, R.data_reserva
FROM RESERVA R
JOIN OBRA O ON R.id_obra = O.id_obra
WHERE R.id_usuario = 3
ORDER BY R.data_reserva DESC;

SELECT M.id_multa, U.nome, M.valor, M.motivo
FROM MULTA M
JOIN EMPRESTIMO E ON M.id_emprestimo = E.id_emprestimo
JOIN USUARIO U ON E.id_usuario = U.id_usuario
WHERE M.paga = FALSE;

-- =============================
-- 4. UPDATES E DELETES
-- =============================

UPDATE EXEMPLAR SET status = 'Emprestado' WHERE id_exemplar = 1;
UPDATE USUARIO SET email = 'novoemail@exemplo.com' WHERE id_usuario = 1;
UPDATE RESERVA SET status = 'Cancelada' WHERE id_reserva = 2;

DELETE FROM MULTA WHERE paga = TRUE;
DELETE FROM RESERVA WHERE status = 'Cancelada';
DELETE FROM EXEMPLAR WHERE id_obra = 1 AND status = 'Disponível';
