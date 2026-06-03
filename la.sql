CREATE DATABASE livraria;
USE livraria;

CREATE TABLE pedido(
    id INT PRIMARY KEY AUTO_INCREMENT,
    livro VARCHAR(100) NOT NULL,
    genero VARCHAR(50) NOT NULL,
    cliente VARCHAR(50) NOT NULL,
    quantidade INT NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    cidade VARCHAR(50) NOT NULL,
    data_pedido DATE NOT NULL
);

INSERT INTO pedido (livro, genero, cliente, quantidade, preco, cidade, data_pedido)
VALUES
('Dom Casmurro', 'Romance', 'Ana', 2, 45.00, 'São Paulo', '2026-03-01'),
('1984', 'Ficção', 'Carlos', 1, 60.00, 'Rio de Janeiro', '2026-03-02'),
('O Hobbit', 'Fantasia', 'Julia', 3, 75.00, 'Curitiba', '2026-03-03'),
('A Revolução dos Bichos', 'Ficção', 'Marcos', 2, 40.00, 'Campinas', '2026-03-04'),
('Harry Potter', 'Fantasia', 'Ana', 1, 90.00, 'São Paulo', '2026-03-05'),
('Percy Jackson', 'Fantasia', 'Carlos', 4, 55.00, 'Rio de Janeiro', '2026-03-06'),
('It: A Coisa', 'Terror', 'Julia', 2, 80.00, 'Curitiba', '2026-03-07'),
('Drácula', 'Terror', 'Marcos', 1, 50.00, 'Campinas', '2026-03-08'),
('Orgulho e Preconceito', 'Romance', 'Ana', 5, 35.00, 'São Paulo', '2026-03-09'),
('O Iluminado', 'Terror', 'Carlos', 2, 70.00, 'Rio de Janeiro', '2026-03-10'),
('Senhor dos Anéis', 'Fantasia', 'Julia', 1, 120.00, 'Curitiba', '2026-03-11'),
('Verity', 'Suspense', 'Marcos', 3, 65.00, 'Campinas', '2026-03-12'),
('Código Da Vinci', 'Suspense', 'Ana', 2, 58.00, 'São Paulo', '2026-03-13'),
('A Cabana', 'Drama', 'Carlos', 1, 48.00, 'Rio de Janeiro', '2026-03-14'),
('Coraline', 'Fantasia', 'Julia', 2, 52.00, 'Curitiba', '2026-03-15');

select * from pedido
where preco between 50 and 80;

select * from pedido
where cidade = "São Paulo";

select * from pedido
where genero = "Fantasia" and preco >60;

select * from pedido
where data_pedido between "2026-03-05" and "2026-03-12";

select cliente,quantidade from pedido
where quantidade >2;

select cliente, sum(quantidade) as vendidos from pedido group by cliente;

select cliente, sum(quantidade) as vendidos from pedido group by cliente having sum(quantidade) >5;

select genero, avg(preco) as media from pedido group by genero;

select genero, avg(preco) as media from pedido group by genero having avg(preco) > 60;

select cidade, sum(quantidade * preco) as faturamento from pedido group by cidade;

select cidade, sum(quantidade * preco) as faturamento from pedido group by cidade having faturamento >500;

select genero, count(quantidade) as vendidos from pedido group by genero;

select genero, count(quantidade) as vendidos from pedido group by genero having vendidos >3;

select genero, max(preco) as vendidos from pedido group by genero;

SELECT cliente, SUM(preco) AS gastos FROM pedido GROUP BY cliente HAVING SUM(preco) BETWEEN 400 AND 600;

SELECT cliente, COUNT(*) AS quantidade_total_comprada, SUM(preco) AS valor_total_gasto FROM pedido GROUP BY cliente HAVING COUNT(*) > 2 AND SUM(preco) > 150 ORDER BY valor_total_gasto DESC;