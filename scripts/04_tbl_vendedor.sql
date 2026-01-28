-- ============================================================
-- TABELA: TblVendedor
-- DESCRIÇÃO: Armazena informações dos vendedores
-- ============================================================

CREATE TABLE TblVendedor(
    cod_vendedor int not null constraint pk_vendedor PRIMARY KEY,
    nome varchar(50) not null,
    CEP varchar(10),
    salario decimal(10,2)
);

-- Inserindo dados
INSERT INTO TblVendedor VALUES(1,'Carlos','54534310',1800.00);
INSERT INTO TblVendedor VALUES(2,'Jonathan','678942389',3700.00);
INSERT INTO TblVendedor VALUES(3,'Jack','124572781',4600.00);
INSERT INTO TblVendedor VALUES(4,'Paulo','55221144',3500.00);
INSERT INTO TblVendedor VALUES(5,'Fernanda','66778855',4200.00);
INSERT INTO TblVendedor VALUES(6,'Lucas','99887766',2800.00);
INSERT INTO TblVendedor VALUES(7,'Roberta','88776655',3900.00);
INSERT INTO TblVendedor VALUES(8,'Thiago','11447788',5000.00);
INSERT INTO TblVendedor VALUES(9,'Mateus','22446688',2900.00);
INSERT INTO TblVendedor VALUES(10,'Helena','77441122',3100.00);

GO
