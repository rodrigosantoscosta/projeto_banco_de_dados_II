-- ============================================================
-- TABELA: TblAgendamento
-- DESCRIÇÃO: Armazena agendamentos de serviços
-- ============================================================

CREATE TABLE TblAgendamento(
    codagendamento int not null constraint pk_agendamento PRIMARY KEY,
    nome varchar(50),
    data date not null,
    status varchar(20) not null
);

-- Inserindo dados
INSERT INTO TblAgendamento VALUES(1,'João','2003-05-10','Confirmado');
INSERT INTO TblAgendamento VALUES(2,'Paulo','2003-05-12','Aguardando');
INSERT INTO TblAgendamento VALUES(3,'Ana','2003-05-15','Confirmado');
INSERT INTO TblAgendamento VALUES(4,'Lucas','2003-06-10','Cancelado');
INSERT INTO TblAgendamento VALUES(5,'Marcos','2003-06-12','Aguardando');
INSERT INTO TblAgendamento VALUES(6,'Juliana','2003-07-01','Confirmado');
INSERT INTO TblAgendamento VALUES(7,'Renato','2003-07-10','Aguardando');
INSERT INTO TblAgendamento VALUES(8,'Carla','2003-07-20','Confirmado');
INSERT INTO TblAgendamento VALUES(9,'Fernanda','2003-08-01','Cancelado');
INSERT INTO TblAgendamento VALUES(10,'Pedro','2003-08-10','Confirmado');

GO
