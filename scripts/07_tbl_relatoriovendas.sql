-- ============================================================
-- TABELA: TblRelatorioVendas
-- DESCRIÇÃO: Armazena relatórios de vendas por vendedor
-- RELACIONAMENTOS: FK para TblVendedor
-- ============================================================

CREATE TABLE TblRelatorioVendas(
    cod_relatorio int not null constraint pk_relatorioVendas PRIMARY KEY,
    cod_vendedor int not null
        constraint fk_TblRelatorioVendas_vendedor FOREIGN KEY references TblVendedor(cod_vendedor),
    numero_vendas int,
    datas date,
    valor_total decimal(10,2) not null
);

-- Inserindo dados
INSERT INTO TblRelatorioVendas VALUES(1,1,100,'2005-03-10',10000.00);
INSERT INTO TblRelatorioVendas VALUES(2,2,150,'2005-05-15',15000.00);
INSERT INTO TblRelatorioVendas VALUES(3,3,250,'2005-06-17',25000.00);
INSERT INTO TblRelatorioVendas VALUES(4,4,120,'2005-07-20',18000.00);
INSERT INTO TblRelatorioVendas VALUES(5,5,140,'2005-08-25',21000.00);
INSERT INTO TblRelatorioVendas VALUES(6,6,160,'2005-09-18',19000.00);
INSERT INTO TblRelatorioVendas VALUES(7,7,300,'2005-10-12',35000.00);
INSERT INTO TblRelatorioVendas VALUES(8,8,220,'2005-11-03',28000.00);
INSERT INTO TblRelatorioVendas VALUES(9,9,180,'2005-12-01',24000.00);
INSERT INTO TblRelatorioVendas VALUES(10,10,260,'2006-01-11',30000.00);

GO
