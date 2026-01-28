-- ============================================================
-- TABELA: TblTesteDrive
-- DESCRIÇÃO: Armazena informações de testes de direção
-- RELACIONAMENTOS: FK para TblCliente
-- ============================================================

CREATE TABLE TblTesteDrive(
    cod_TesteDrive int not null constraint pk_TesteDrive PRIMARY KEY,
    CPF varchar(12) not null
        constraint fk_TblTesteDrive_CPF FOREIGN KEY references TblCliente(CPF),
    tipo char(2) not null constraint ck_TblTesteDrive_tipo check (tipo in('C','M','V')),
    cod_serviço int not null,
    quantidade int
);

-- Inserindo dados
INSERT INTO TblTesteDrive VALUES(2,'12345678901','C',1,2);
INSERT INTO TblTesteDrive VALUES(3,'95249247067','M',2,7);
INSERT INTO TblTesteDrive VALUES(4,'95530615082','V',3,5);
INSERT INTO TblTesteDrive VALUES(5,'11122233344','C',4,1);
INSERT INTO TblTesteDrive VALUES(6,'55566677788','M',5,2);
INSERT INTO TblTesteDrive VALUES(7,'99988877766','V',6,3);
INSERT INTO TblTesteDrive VALUES(8,'10111213141','C',7,4);
INSERT INTO TblTesteDrive VALUES(9,'22233344455','M',8,5);
INSERT INTO TblTesteDrive VALUES(10,'33344455566','V',9,3);
INSERT INTO TblTesteDrive VALUES(11,'44455566677','C',10,2);

GO
