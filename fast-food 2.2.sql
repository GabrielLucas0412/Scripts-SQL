CREATE DATABASE fast_food;
USE fast_food;

CREATE TABLE restaurante_fast_food(
CNPJ CHAR(14) PRIMARY KEY NOT NULL,
padronizacao VARCHAR (100) NOT NULL,
capital VARCHAR (100) NOT NULL,
nome_restaurante VARCHAR (100) NOT NULL
);

CREATE TABLE rua_drive_thru(
id_pista BOOL PRIMARY KEY,
sinalizacao BOOL,
interfone BOOL,
faixas BOOL 
);

CREATE TABLE atendente(
N_carteira_trabalho INT PRIMARY KEY,
contato INT(9) NOT NULL,
endereco VARCHAR (100) NOT NULL,
nome_atendente VARCHAR (30)NOT NULL,
cargo VARCHAR (60) NOT NULL
);


CREATE TABLE gerente_administracao(
N_carteira_trabalho_fk INT,
nome_gerente VARCHAR (50) NOT NULL,
CPF_Gerente CHAR (11) PRIMARY KEY NOT NULL,
endereco VARCHAR (100) NOT NULL,
contato_gerente INT NOT NULL,

CONSTRAINT N_carteira_trabalho_fk
FOREIGN KEY (N_carteira_trabalho_fk) 
REFERENCES atendente(N_carteira_trabalho)
);

CREATE TABLE cozinha(
CNPJ_fk CHAR(14),
chapa VARCHAR (50)NOT NULL,
tostadeira VARCHAR(50)NOT NULL,
fritadeira VARCHAR(50)NOT NULL,
frizer VARCHAR(50)NOT NULL,
IDnome_cozinha CHAR (80) PRIMARY KEY NOT NULL,

CONSTRAINT CNPJ_fk
FOREIGN KEY (CNPJ_fk)
REFERENCES restaurante_fast_food(CNPJ)
);

CREATE TABLE estoque(
metodos_gestao VARCHAR (100) NOT NULL,
niveis_estrategico INT,
estatus_fisicos VARCHAR (50) NOT NULL,
funcao_operacional VARCHAR (100) NOT NULL,
IDcodigo_estoque INT PRIMARY KEY
);

CREATE TABLE comida(
ID_comidas INT PRIMARY KEY,
batatas BOOLEAN,
frango BOOLEAN,
canes_bovinos BOOLEAN,
paes BOOLEAN,
IDcodigo_estoquefk INT,

CONSTRAINT IDcodigo_estoquefk
FOREIGN KEY (IDcodigo_estoquefk)
REFERENCES estoque(IDcodigo_estoque)
);

