-- ============================================================
-- TABELA: TblCliente
-- DESCRIÇÃO: Armazena informações dos clientes
-- RELACIONAMENTOS: FK para TblEndereco
-- ============================================================

CREATE TABLE TblCliente(
    CPF varchar(12) not null constraint pk_cliente PRIMARY KEY,
    nome varchar(50) not null,
    RG char(9) not null,
    telefone varchar(30),
    codEndereco smallint not null
        constraint fk_TblCliente_codEndereco FOREIGN KEY references TblEndereco(codEndereco)
);

-- Inserindo dados
INSERT INTO TblCliente VALUES('12345678901','João','123456789','83981199616',1345);
INSERT INTO TblCliente VALUES('95249247067','Osvaldo','996824463','83981194421',1257);
INSERT INTO TblCliente VALUES('95530615082','Ana','935626689','83934572134',1800);
INSERT INTO TblCliente VALUES('11122233344','Carlos','111222333','83988887777',2001);
INSERT INTO TblCliente VALUES('55566677788','Mariana','444555666','83991234567',2002);
INSERT INTO TblCliente VALUES('99988877766','Fernanda','222111444','83998776543',2003);
INSERT INTO TblCliente VALUES('10111213141','Pedro','333555777','83995554433',2004);
INSERT INTO TblCliente VALUES('22233344455','José','777888999','83994443322',2005);
INSERT INTO TblCliente VALUES('33344455566','Juliana','555666777','83993332211',2006);
INSERT INTO TblCliente VALUES('44455566677','Letícia','888444222','83992221100',2007);

GO
