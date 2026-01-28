-- ============================================================
-- TABELA: TblInsumo
-- DESCRIÇÃO: Armazena peças e materiais utilizados em serviços
-- ============================================================

CREATE TABLE TblInsumo(
    nome varchar(50) not null constraint pk_insumo PRIMARY KEY,
    tipo varchar(4)
        constraint ck_TipoInsumo check(tipo in('O','V','PA','PN')),
    quantidade int not null,
    cod_servico int
);

-- Inserindo dados
INSERT INTO TblInsumo VALUES('Vela de ignição','V',3,1);
INSERT INTO TblInsumo VALUES('oleo de direção','O',1,2);
INSERT INTO TblInsumo VALUES('porca','PN',30,3);
INSERT INTO TblInsumo VALUES('pneu','PA',4,4);
INSERT INTO TblInsumo VALUES('radiador','V',1,5);
INSERT INTO TblInsumo VALUES('pastilha de freio','PN',8,6);
INSERT INTO TblInsumo VALUES('óleo sintético','O',3,7);
INSERT INTO TblInsumo VALUES('amortecedor','PA',2,8);
INSERT INTO TblInsumo VALUES('vela aquecedora','V',2,9);
INSERT INTO TblInsumo VALUES('bateria','PA',1,10);

GO
