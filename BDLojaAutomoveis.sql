create database bancodedadosteste;

create table estoque ( 
idcarro int primary key,
carro varchar(100),
ano int,
km int,
cor varchar(100),
pneu varchar(100),
estadogeral varchar(100),
cautelar varchar(100),
valor varchar(100),
problemas varchar(100),
cambio varchar(100)
);

create table cliente (
cpf varchar(100) primary key,
nome varchar(100),
idade int
);

create table empresa (
cpnj varchar(100) primary key
);

create table funcionario(
cpf varchar(100) primary key, 
salario float,
cargo varchar(100),
contratacao date
);

create table garantia (	
garantiaid int,
idcarro int,
constraint fk_carro foreign key (idcarro) references estoque(idcarro) 
);

CREATE TABLE venda (
    idvenda INT PRIMARY KEY,
    idcarro INT NOT NULL,
    cpf_cliente VARCHAR(100) NOT NULL,
    cpf_funcionario VARCHAR(100) NOT NULL,
    data_venda DATE NOT NULL,
    valor_venda DECIMAL(10,2) NOT NULL,
    forma_pagamento VARCHAR(50),
    CONSTRAINT fk_venda_carro FOREIGN KEY (idcarro) REFERENCES estoque(idcarro),
    CONSTRAINT fk_venda_cliente FOREIGN KEY (cpf_cliente) REFERENCES cliente(cpf),
    CONSTRAINT fk_venda_funcionario FOREIGN KEY (cpf_funcionario) REFERENCES funcionario(cpf)
);

CREATE TABLE fornecedor (
    idfornecedor INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cnpj VARCHAR(20),
    telefone VARCHAR(20),
    endereco VARCHAR(200)
);

CREATE TABLE compra (
    idcompra INT PRIMARY KEY,
    idcarro INT NOT NULL,
    idfornecedor INT NOT NULL,
    data_compra DATE NOT NULL,
    valor_compra DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_compra_carro FOREIGN KEY (idcarro) REFERENCES estoque(idcarro),
    CONSTRAINT fk_compra_fornecedor FOREIGN KEY (idfornecedor) REFERENCES fornecedor(idfornecedor)
);

CREATE TABLE manutencao (
    idmanutencao INT PRIMARY KEY,
    idcarro INT NOT NULL,
    descricao VARCHAR(200),
    custo DECIMAL(10,2),
    data_manutencao DATE,
    CONSTRAINT fk_manutencao_carro FOREIGN KEY (idcarro) REFERENCES estoque(idcarro)
);

CREATE TABLE financiamento (
    idfinanciamento INT PRIMARY KEY,
    idvenda INT NOT NULL,
    banco VARCHAR(100),
    parcelas INT,
    valor_parcela DECIMAL(10,2),
    taxa_juros DECIMAL(5,2),
    CONSTRAINT fk_financiamento_venda FOREIGN KEY (idvenda) REFERENCES venda(idvenda)
);


