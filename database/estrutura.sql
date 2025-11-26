CREATE TABLE genero(
  id SERIAL PRIMARY KEY,
  nome VARCHAR(60) NOT NULL
);

CREATE TABLE filme(
  id SERIAL PRIMARY KEY NOT NULL,
  titulo VARCHAR(60) NOT NULL,
  ano DATE NOT NULL,
  id_genero INTEGER NOT NULL,
  FOREIGN KEY(id_genero) REFERENCES genero(id)
);


CREATE TABLE diretor(
  id SERIAL PRIMARY KEY NOT NULL,
  nome VARCHAR(60) NOT NULL,
  nacionalidade VARCHAR(20) NOT NULL
);

CREATE TABLE filme_diretor(
  id SERIAL PRIMARY KEY NOT NULL,
  id_filme INTEGER NOT NULL,
  id_diretor INTEGER NOT NULL,
  
  FOREIGN KEY(id_filme) REFERENCES filme(id),
  FOREIGN KEY(id_diretor) REFERENCES diretor(id)
);

CREATE TABLE cliente(
  id SERIAL PRIMARY KEY NOT NULL,
  nome VARCHAR(40) NOT NULL,
  email VARCHAR(50) NOT NULL,
  telefone VARCHAR(20) NOT NULL
);


CREATE TABLE aluguel(
  id SERIAL PRIMARY KEY,
  id_filme INTEGER NOT NULL,
  id_cliente INTEGER NOT NULL,
  data_retirada TIMESTAMP NOT NULL,
  data_devolucao TIMESTAMP NOT NULL,
  valor INTEGER NOT NULL,
  status VARCHAR(20) NOT NULL,
  
  FOREIGN KEY(id_filme) REFERENCES filme(id),
  FOREIGN KEY(id_cliente) REFERENCES cliente(id)

);

INSERT INTO genero (nome) VALUES
('Ação'), ('Comédia'), ('Drama'), ('Terror'), ('Ficção Científica');

INSERT INTO filme (titulo, ano, id_genero) VALUES
('O Iluminado', '2015-01-01', 4),
('Terrifier 2', '2023-01-01', 4),
('Interestelar', '2014-01-01', 5),
('As Branquelas', '2004-01-01', 2),
('Django Livre', '2012-01-01', 1);

INSERT INTO diretor (nome, nacionalidade) VALUES
('Stanley Kubrick', 'Americano'),
('Damien Leone', 'Americano'),
('Christopher Nolan', 'Britânico'),
('Keenen Ivory Wayans', 'Americano'),
('Quentin Tarantino', 'Americano');

INSERT INTO filme_diretor (id_filme, id_diretor) VALUES
(1, 1),
(2, 2),
(3, 3), 
(4, 4),
(5, 5); 



INSERT INTO cliente(nome, email, telefone) VALUES 
('Symon','simpson@gmail.com','5554991922921'),
('Bruno','brunin@gmail.com','5554991922991'),
('João Pedro', 'joao@gmail.com', '31966666666'),
('Ana Lima', 'ana@gmail.com', '41955555555');

INSERT INTO aluguel (id_filme, id_cliente, data_retirada, data_devolucao, valor, status) VALUES
(3, 1, '2024-07-21 12:00:00', '2024-08-05 12:00:00', 25, 'Devolvido'),
(3, 2, '2024-07-21 12:00:00', '2024-08-05 12:00:00', 25, 'Devolvido'),
(5, 1, '2024-05-01 12:00:00', '2024-05-05 12:00:00', 25, 'Devolvido'),
(4, 1, '2024-05-01 12:00:00', '2024-05-05 12:00:00', 25, 'Devolvido'),
(1, 1, '2024-11-01 10:00:00', '2024-11-05 10:00:00', 20, 'Devolvido'),
(2, 2, '2024-11-02 11:00:00', '2024-11-06 11:00:00', 18, 'Devolvido'),
(3, 3, '2024-11-03 09:30:00', '2024-11-07 09:30:00', 22, 'Atrasado'),
(4, 4, '2024-11-04 14:00:00', '2024-11-08 14:00:00', 25, 'Alugado'),
(5, 1, '2024-11-05 16:00:00', '2024-11-09 16:00:00', 30, 'Devolvido');
(1, 2, '2024-10-10 09:00:00', '2024-10-14 09:00:00', 20, 'Devolvido'),
(1, 3, '2024-09-20 15:00:00', '2024-09-24 15:00:00', 20, 'Devolvido'),
(2, 3, '2024-08-12 10:30:00', '2024-08-16 10:30:00', 18, 'Atrasado'),
(2, 1, '2024-07-05 11:00:00', '2024-07-09 11:00:00', 18, 'Devolvido'),
(3, 4, '2024-06-18 13:00:00', '2024-06-22 13:00:00', 22, 'Alugado'),
(1, 2, '2024-11-10 10:00:00', '2024-11-14 10:00:00', 20, 'Devolvido'),
(3, 2, '2024-10-25 15:00:00', '2024-10-29 15:00:00', 22, 'Devolvido'),
(4, 2, '2024-10-05 17:00:00', '2024-10-09 17:00:00', 25, 'Devolvido'),
(5, 2, '2024-09-12 13:30:00', '2024-09-16 13:30:00', 30, 'Atrasado'),
(2, 2, '2024-08-20 11:00:00', '2024-08-24 11:00:00', 18, 'Devolvido'),
(3, 2, '2024-07-28 09:00:00', '2024-08-01 09:00:00', 22, 'Devolvido'),
(1, 2, '2024-06-18 16:00:00', '2024-06-22 16:00:00', 20, 'Devolvido'),
(5, 2, '2024-05-10 10:00:00', '2024-05-14 10:00:00', 30, 'Devolvido'),
(4, 2, '2024-05-01 12:00:00', '2024-05-05 12:00:00', 25, 'Devolvido')


--1 
SELECT f.titulo, c.nome, a.status FROM aluguel a
INNER JOIN filme f on f.id = a.id_filme
INNER JOIN cliente c on c.id = a.id_cliente
WHERE  a.status = 'Alugado'

--2
SELECT d.nome as diretor, COUNT(fd.id_filme) as qtd_filmes FROM diretor d
LEFT JOIN filme_diretor fd ON fd.id_diretor = d.id
GROUP BY d.nome
ORDER BY qtd_filmes DESC;

--3
SELECT f.titulo, c.nome, a.data_retirada, a.data_devolucao, a.status FROM aluguel a
INNER JOIN filme f on f.id = a.id_filme
INNER JOIN cliente c on c.id = a.id_cliente
WHERE  c.id = '1'

--4
SELECT f.titulo, COUNT(a.data_retirada) AS total_alugueis FROM aluguel a
INNER JOIN filme f on f.id = a.id_filme
WHERE a.data_retirada > '2024-09-01 00:00:00'
GROUP by f.titulo 
ORDER BY total_alugueis DESC

--5
SELECT c.nome, COUNT(a.data_retirada) as total_alugueis FROM aluguel a
INNER JOIN cliente c on c.id = a.id_cliente
WHERE a.data_retirada > '2024-05-01 00:00:00'
GROUP BY nome HAVING COUNT (c.id) > '5' 
ORDER BY total_alugueis DESC

--6
SELECT d.nome, COUNT(a.status) as filmes_disponiveis FROM filme_diretor fd 
INNER JOIN diretor d ON fd.id_diretor = d.id
INNER JOIN filme f ON fd.id_filme = f.id
INNER JOIN aluguel a ON a.id_filme = f.id
WHERE a.status = 'Devolvido'
GROUP BY d.nome
HAVING COUNT(a.status) > 3; 

--7
SELECT f.titulo, COUNT(d.nome) FROM filme_diretor fd
INNER JOIN filme f ON fd.id_filme = f.id
INNER JOIN diretor d ON fd.id_diretor = d.id
GROUP BY f.titulo
HAVING COUNT(d.nome) > 1;

--8
SELECT c.nome, COUNT(a.status) as filmes_alugados FROM aluguel a
INNER JOIN cliente c ON a.id_cliente = c.id
WHERE a.status = 'Alugado'
GROUP BY c.nome
ORDER BY c.nome DESC;
 
