-- Criando o banco de dados do Rh
create database db_escola;
-- Chamando o banco criado
use db_escola;
-- Criando a tabela com pelo menos 5 atributos
create table tb_alunos(
registro bigint auto_increment,
nome varchar(225) not null,
nota1 decimal(4,2),
nota2 decimal(4,2),
media decimal (4,2) GENERATED ALWAYS AS ((COALESCE(nota1,0) + COALESCE(nota2,0)) / 2) STORED,
primary key(registro)
);

-- Inserindo 8 registros - como coloquei para calcular a media automaticamente não é preciso inserir ela no insert
INSERT INTO tb_alunos (nome, nota1, nota2) VALUES
('Ana Silva', 8.5, 7.0),
('Bruno Souza', 6.0, null),
('Carla Mendes', 9.0, 9.5),
('Diego Pereira', 7.5, 8.0),
('Eduarda Ramos', 5.0, 6.5),
('Felipe Costa', 10.0, 9.0),
('Gabriela Lima', 8.0, 8.0),
('Henrique Alves', 4.5, 7.0); 

-- Verificando se todos os dados foram adicionados 
select * from tb_alunos;
-- Selecionando todos os dados dos alunos com média acima de 7.0
select * from tb_alunos where media>7.0;
-- Selecionando o registro,nome e media dos alunos com média abaixo de 7.0
select registro,nome,media from tb_alunos where media<7.0;

-- Mostrando os dados do bruno atual 
select * from tb_alunos where nome = "Bruno Souza";
-- Fazendo o update do dado de um produto
Update tb_alunos
set nota2=10.0
where nome="Bruno Souza";
-- Verificar se houve mudança, rodar de novo linha 34

