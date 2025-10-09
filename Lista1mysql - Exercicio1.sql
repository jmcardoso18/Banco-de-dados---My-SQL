-- Criando o banco de dados do Rh
create database db_rh;
-- Chamando o banco criado
use db_rh;
-- Criando a tabela com pelo menos 5 atributos
create table tb_colaboradores(
id bigint AUTO_INCREMENT,
nome varchar(225) not null,
data_nascimento date,
cargo varchar(225) not null,
salario decimal(6.2) not null,
primary key(id)
);
-- Inserindo 5 registros
-- Demonstrando que é possível adicionar os dados sem declarar os atributos antes, mas obrigadoriamente tenho que entrar com o ID, que está AutoIncrementtb_colaboradorestb_colaboradores
insert into tb_colaboradores values (1,'Jamila M.Cardoso','1988-10-18','Desenvolvedora JR',4000.00);
insert into	tb_colaboradores (nome,data_nascimento,cargo,salario)values ('Leonardo Caurin',"2001-02-09","Estágiario",1980.00); 	
insert into	tb_colaboradores (nome,data_nascimento,cargo,salario) values ('Vitor Cristiano',"1996-02-09","Desenvolvedor pleno",6150.00);
insert into	tb_colaboradores (nome,data_nascimento,cargo,salario) values ('Lucila Porto',"1980-11-08","Psicóloga",5000.00);
-- Demonstrando como inserir com ordem diferente da estrutura
insert into	tb_colaboradores (cargo,salario,nome,data_nascimento) values ("Gerente",8000.00,'Camila Silva',"1983-05-14");

-- Verificando se todos os dados foram adicionados 
select * from tb_colaboradores;
-- Selecionando os colaboradores com salário acima de 2000
select id,nome,salario from tb_colaboradores where salario>2000;
-- Selecionando os colaboradores com salário abaixo de 2000
select id,nome,salario from tb_colaboradores where salario<2000;

-- Fazendo o update do dado de um colaborador
Update tb_colaboradores 
set cargo = "Desenvolvedora Pleno",salario=6150.00
where id=1;
-- Verificar se houve mudança
select * from tb_colaboradores where id=1;

