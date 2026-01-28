-- ======================================================
-- TABELA: TblVeiculo
-- DESCRIÇÃO: Armazena inform dos veículos
-- RELACIONAMENTOS: FK para TblModelo, TblEstoque, TblVendedor
-- ======================================================

CREATE TABLE TblVeiculo(
    CRV varchar(20) not null constraint pk_veiculo PRIMARY KEY,
    cod_modelo int not null
        constraint fk_TblVeiculo_cod_modelo FOREIGN KEY references TblModelo(cod_modelo),
    cor varchar(20),
    quilometragem int,
    ano int,
    cod_estoque int not null
        constraint fk_TblVeiculo_cod_estoque FOREIGN KEY references TblEstoque(cod_estoque),
    codVendedor int not null
        constraint fk_TblVeiculo_codVendedor FOREIGN KEY references TblVendedor(cod_vendedor)
);

-- Inserindo dados
INSERT INTO TblVeiculo VALUES('0987654321',1,'Vermelho',100000,2000,1,1);
INSERT INTO TblVeiculo VALUES('0483198456',2,'Laranja',200000,2002,2,2);
INSERT INTO TblVeiculo VALUES('5690325465',3,'Cinza',300000,2006,3,3);
INSERT INTO TblVeiculo VALUES('1111111111',4,'Preto',50000,2005,4,4);
INSERT INTO TblVeiculo VALUES('2222222222',5,'Branco',30000,2010,5,5);
INSERT INTO TblVeiculo VALUES('3333333333',6,'Prata',45000,2015,6,6);
INSERT INTO TblVeiculo VALUES('4444444444',7,'Azul',20000,2018,7,7);
INSERT INTO TblVeiculo VALUES('5555555555',8,'Verde',15000,2019,8,8);
INSERT INTO TblVeiculo VALUES('6666666666',9,'Grafite',80000,2012,9,9);
INSERT INTO TblVeiculo VALUES('7777777777',10,'Amarelo',120000,2011,10,10);

GO
