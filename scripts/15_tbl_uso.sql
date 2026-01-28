-- ============================================================
-- TABELA: TblUso
-- DESCRIÇÃO: Tabela associativa - Relaciona Serviços com Insumos
-- RELACIONAMENTOS: FK para TblServico, TblInsumo
-- CHAVE PRIMÁRIA COMPOSTA: (OS, nome)
-- ============================================================

CREATE TABLE TblUso(
    OS int not null
        constraint fk_TblUso_OS FOREIGN KEY references TblServico(OS),
    nome varchar(50) not null
        constraint fk_TblUso_nome FOREIGN KEY references TblInsumo(nome),
    constraint pk_uso PRIMARY KEY (OS, nome)
);

-- Inserindo dados
INSERT INTO TblUso VALUES(1,'Vela de ignição');
INSERT INTO TblUso VALUES(2,'oleo de direção');
INSERT INTO TblUso VALUES(3,'porca');
INSERT INTO TblUso VALUES(4,'pneu');
INSERT INTO TblUso VALUES(5,'radiador');
INSERT INTO TblUso VALUES(6,'pastilha de freio');
INSERT INTO TblUso VALUES(7,'óleo sintético');
INSERT INTO TblUso VALUES(8,'amortecedor');
INSERT INTO TblUso VALUES(9,'vela aquecedora');
INSERT INTO TblUso VALUES(10,'bateria');

GO
