-- ============================================================
-- TABELA: TblServico
-- DESCRIÇÃO: Ordem de Serviço - Serviços prestados em veículos
-- RELACIONAMENTOS: FK para TblVeiculo
-- ============================================================

CREATE TABLE TblServico(
    OS int not null constraint pk_servico PRIMARY KEY,
    CRV varchar(20) not null
        constraint fk_TblServico_CRV FOREIGN KEY references TblVeiculo(CRV),
    tipo varchar(4)
        constraint ck_TipoServico check (tipo in ('R', 'A', 'B', 'T')),
    preco decimal(10,2),
    data date
);

-- Inserindo dados
INSERT INTO TblServico VALUES(1,'0987654321','A',111000.00,'2003-06-11');
INSERT INTO TblServico VALUES(2,'0483198456','R',212000.00,'2003-07-30');
INSERT INTO TblServico VALUES(3,'5690325465','B',333000.00,'2003-04-24');
INSERT INTO TblServico VALUES(4,'1111111111','T',150000.00,'2004-04-10');
INSERT INTO TblServico VALUES(5,'2222222222','A',180000.00,'2005-05-11');
INSERT INTO TblServico VALUES(6,'3333333333','R',190000.00,'2006-06-19');
INSERT INTO TblServico VALUES(7,'4444444444','B',220000.00,'2007-07-20');
INSERT INTO TblServico VALUES(8,'5555555555','A',250000.00,'2008-08-25');
INSERT INTO TblServico VALUES(9,'6666666666','T',300000.00,'2009-09-15');
INSERT INTO TblServico VALUES(10,'7777777777','R',280000.00,'2010-10-22');

GO
