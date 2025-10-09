-- Criação do banco de dados
CREATE DATABASE db_pizzaria_legal;

-- Selecionando o banco de dados
USE db_pizzaria_legal;

-- tabela de categorias
CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    tipo VARCHAR(100) NOT NULL,
    descricao VARCHAR(255)
);

-- tabela de pizzas
CREATE TABLE tb_pizzas (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    ingredientes VARCHAR(255) NOT NULL,
    tamanho VARCHAR(50) NOT NULL,
    preco DECIMAL(6,2) NOT NULL,
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

-- inserindo os dados da tabela categoria
INSERT INTO tb_categorias (nome, tipo, descricao) VALUES
('Tradicional', 'Salgada', 'Pizzas clássicas com ingredientes tradicionais.'),
('Premium', 'Salgada', 'Pizzas gourmet com ingredientes selecionados.'),
('Doce', 'Doce', 'Pizzas doces e sobremesas especiais.'),
('Vegetariana', 'Salgada', 'Pizzas sem carne, com vegetais e queijos.'),
('Especial da Casa', 'Salgada', 'Receitas exclusivas da pizzaria.');

-- inserindo os dados da tabela pizzas
INSERT INTO tb_pizzas (nome, ingredientes, tamanho, preco, categoria_id) VALUES
('Calabresa', 'Calabresa, queijo mussarela, cebola e orégano', 'Grande', 42.00, 1),
('Margherita', 'Molho de tomate, queijo mussarela, tomate e manjericão', 'Média', 45.00, 1),
('Portuguesa', 'Presunto, ovo, cebola, azeitona e queijo mussarela', 'Grande', 48.00, 1),
('Quatro Queijos', 'Mussarela, gorgonzola, parmesão e catupiry', 'Grande', 55.00, 2),
('Frango com Catupiry', 'Frango desfiado, catupiry e orégano', 'Grande', 50.00, 2),
('Chocolate com Morango', 'Chocolate ao leite e morangos frescos', 'Média', 60.00, 3),
('Brigadeiro', 'Chocolate granulado e brigadeiro cremoso', 'Pequena', 40.00, 3),
('Vegetariana Suprema', 'Brócolis, milho, palmito e queijo mussarela', 'Grande', 47.00, 4);

-- Faça um SELECT que retorne todas as pizzas cujo valor seja maior do que R$ 45,00.
select * from tb_pizzas where preco>45.00;

-- Faça um SELECT que retorne todas as pizzas cujo valor esteja no intervalo R$ 50,00 e R$ 100,00.
select * from tb_pizzas where preco between 50.00 and 100.00;

-- Faça um SELECT utilizando o operador LIKE, buscando todas as pizzas que possuam a letra M no atributo nome.
select * from tb_pizzas where nome like "%m%";

-- Faça um SELECT utilizando a cláusula INNER JOIN, unindo os dados da tabela tb_pizzas com os dados da tabela tb_categorias.
select * from tb_pizzas p inner join tb_categorias c 
on p.categoria_id = c.id;

/* Faça um SELECT utilizando a cláusula INNER JOIN, unindo os dados da tabela tb_pizzas com os dados da tabela tb_categorias, onde traga apenas as pizzas 
que pertençam a uma categoria específica (Exemplo: Todas as pizzas que são doce).*/

select * from tb_pizzas p inner join tb_categorias c 
on p.categoria_id = c.id and c.nome = "Doce";
