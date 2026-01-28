-- ============================================================
-- TABELA: TblPedido
-- DESCRIÇÃO: Armazena pedidos/vendas de veículos
-- RELACIONAMENTOS: FK para TblCliente, TblVendedor
-- ============================================================

CREATE TABLE TblPedido(
    cod_venda int not null constraint pk_pedido PRIMARY KEY,
    CPF varchar(12) not null
        constraint fk_TblPedido_CPF FOREIGN KEY references TblCliente(CPF),
    cod_vendedor int not null
        constraint fk_TblPedido_cod_vendedor FOREIGN KEY references TblVendedor(cod_vendedor),
    data date,
    preco decimal(10,2) not null,
    pagamento varchar(2) not null
        constraint ck_TblPedido_tipo check (pagamento in('D','C','P'))
);

-- Inserindo dados
INSERT INTO TblPedido VALUES(1,'12345678901',1,'2003-01-10',12000.00,'P');
INSERT INTO TblPedido VALUES(2,'95249247067',2,'2003-01-11',22000.00,'D');
INSERT INTO TblPedido VALUES(3,'95530615082',3,'2003-01-12',45000.00,'C');
INSERT INTO TblPedido VALUES(4,'11122233344',4,'2004-02-10',15000.00,'P');
INSERT INTO TblPedido VALUES(5,'55566677788',5,'2005-03-11',18000.00,'D');
INSERT INTO TblPedido VALUES(6,'99988877766',6,'2006-04-09',25000.00,'C');
INSERT INTO TblPedido VALUES(7,'10111213141',7,'2007-05-15',35000.00,'P');
INSERT INTO TblPedido VALUES(8,'22233344455',8,'2008-06-20',26000.00,'D');
INSERT INTO TblPedido VALUES(9,'33344455566',9,'2009-07-25',27000.00,'C');
INSERT INTO TblPedido VALUES(10,'44455566677',10,'2010-08-30',30000.00,'P');

GO
