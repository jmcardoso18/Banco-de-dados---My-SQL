-- Criando o banco de dados do ecommerce
-- drop database db_ecommerce;
create database db_ecommerce;
-- Chamando o banco criado
use db_ecommerce;
-- Criando a tabela com pelo menos 5 atributos
create table tb_produtos(
id bigint auto_increment,
descricao varchar(225) not null,
quantidade int not null,
garantia date,
preco decimal(6,2) not null,
primary key(id)
);
-- Alterando a estrutura da tabela 
alter table tb_produtos add data_compra date;

-- Inserindo 8 registros em cascata.
insert into tb_produtos (descricao, quantidade, data_compra, garantia, preco) values
('Fone de Ouvido Bluetooth JBL', 25, curdate(), date_add(curdate(), interval 12 month), 299.90),     
('Smartphone Samsung Galaxy A15', 10, curdate(), date_add(curdate(), interval 12 month), 1299.00),   
('Carregador Turbo USB-C 25W', 40, curdate(), date_add(curdate(), interval 6 month), 89.90),         
('Smart TV LG 50\" 4K UHD', 8, curdate(), date_add(curdate(), interval 24 month), 2599.00),          
('Mouse Gamer Redragon', 30, curdate(), date_add(curdate(), interval 12 month), 159.90),             
('Notebook Lenovo IdeaPad 3', 5, curdate(), date_add(curdate(), interval 24 month), 2899.00),        
('Caixa de Som Bluetooth Portátil', 15, Curdate(), Date_add(curdate(), Interval 6 Month), 249.90),   
('Teclado Mecânico RGB', 20, cUrdate(), dAte_add(curdate(), iNterval 12 mOnth), 549.00); 

-- Verificando se todos os dados foram adicionados 
select * from tb_produtos;
-- Selecionando todos os dados dos produtos com preco acima de 500
select * from tb_produtos where preco>500;
-- Selecionando o id, descricao e preco do produtos com preco abaixo de 500
select id,descricao,preco from tb_produtos where preco<500;

-- Mostrando a data atual da garantia 
select id, descricao,garantia from tb_produtos where id=5;
-- Fazendo o update do dado de um produto
Update tb_produtos
set garantia = date_add(curdate(),interval 6 month)
where id=5;
-- Verificar se houve mudança, rodar de novo linha 36

