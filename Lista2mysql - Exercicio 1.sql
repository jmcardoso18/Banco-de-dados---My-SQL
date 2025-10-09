-- Criação do banco de dados
CREATE DATABASE Db_generation_game_online;

-- Seleciona o banco de dados
USE Db_generation_game_online;

-- tabela de classes
CREATE TABLE TB_classes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(255)
);

-- tabela de personagens
CREATE TABLE TB_PErsonagens (
    Id BIGINT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Poder_ataque INT NOT NULL,
    Poder_defesa INT NOT NULL,
    Nivel INT DEFAULT 1,
    Classe_id BIGINT,
    FOREIGN KEY (cLASsE_id) REFERENCES TB_CLasses(iD)
);

-- Inserindo registros na tabela tb_classes
INSERT INTO Tb_classes (nOme, Descricao) VALUES
('Guerreiro', 'Forte e resistente, especializado em combate corpo a corpo.'),
('Mago', 'Usuário de magia poderosa, com ataques de longo alcance.'),
('ARqueiro', 'Especialista em ataques à distância e alta precisão.'),
('ASSaSsino', 'RápIdo e furtivo, causa alto dano em ataques críticos.'),
('CavALeIro', 'ProteTor com alta defesa e habilidades de suporte.');

-- INserindo registros na tabela tb_personagens
INSERT INTO TB_PERSonagens (nome, pOder_Ataque, poder_Defesa, nivel, classe_id) VALUES
('THARIoN', 2000, 3000, 100, 1), 
('ELDAra', 3000, 3000, 110, 2),   
('CYra', 85, 50, 11, 3),     
('Draven', 100, 45, 13, 4),  
('SIR CaLen', 70, 90, 15, 5),
('KaEL', 88, 60, 9, 1),      
('Cira', 5000, 4000,180, 3),     
('Aldor', 4500,3800, 140, 2);    

-- Selecione os personagens com poder de ataque maior que 2000
Select * FROM tB_PERSonagens where poDER_Ataque >=2000;
/* 
FAça um SELECT utilizando a cláusula INNER JOIN, unindo os dados da tabela tb_personagens com os dados da tabela tb_classes, 
onde traga apenas os personagens que pertençam a uma classe específica (Exemplo: Todes os personagens da classe dos arqueiros).

 */
-- Selecione os personagens com poder de defesa maior que 2000
update tb_peRSONAGens
set poder_deFESa = 1500, niveL = 90
where iD=5;
SELECt * FroM TB_PeRsONAGens where poder_DEFESa between 1000 AND 2000;

-- SeLECIone os personagem com o a C no nome
select * froM TB_PeRsONAGens where nome lIKE "%c%";

-- junte todos os atributos das duas tabelas com inner join
select * froM TB_PeRsONAGens p inner join tB_CLAsSES c on 
p.classe_Id = c.id order by p.nOME;

-- JUnte as duas tabelas e traga todos os personagens arqueiros 

select * froM TB_PeRsONAGens p inner join tB_CLAsSES c on 
p.classe_Id = c.id and c.id=3;