-- ============================================================
-- TABELA: TblFinanciamento
-- DESCRIÇÃO: Armazena dados de financiamento de veículos
-- RELACIONAMENTOS: FK para TblCliente
-- ============================================================

CREATE TABLE TblFinanciamento(
    cod_carro int not null constraint pk_financiamento PRIMARY KEY,
    CPF varchar(12) not null
        constraint fk_TblFinanciamento_CPF FOREIGN KEY references TblCliente(CPF),
    dataParcela date,
    entrada date not null,
    parcelas int not null
);

-- Inserindo dados
INSERT INTO TblFinanciamento VALUES(1,'12345678901','2002-12-10','2003-01-10',80);
INSERT INTO TblFinanciamento VALUES(2,'95249247067','2002-12-14','2003-01-11',90);
INSERT INTO TblFinanciamento VALUES(3,'95530615082','2005-12-24','2003-01-11',30);
INSERT INTO TblFinanciamento VALUES(4,'11122233344','2004-03-11','2004-01-05',48);
INSERT INTO TblFinanciamento VALUES(5,'55566677788','2005-08-22','2005-07-15',60);
INSERT INTO TblFinanciamento VALUES(6,'99988877766','2006-10-12','2006-09-01',72);
INSERT INTO TblFinanciamento VALUES(7,'10111213141','2007-11-10','2007-10-01',30);
INSERT INTO TblFinanciamento VALUES(8,'22233344455','2003-09-07','2003-08-20',24);
INSERT INTO TblFinanciamento VALUES(9,'33344455566','2009-02-12','2009-01-10',36);
INSERT INTO TblFinanciamento VALUES(10,'44455566677','2010-05-11','2010-04-20',48);

GO
