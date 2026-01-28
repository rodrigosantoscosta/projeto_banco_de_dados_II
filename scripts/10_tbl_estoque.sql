-- ============================================================
-- TABELA: TblEstoque
-- DESCRIÇÃO: Armazena informações de estoques
-- ============================================================

CREATE TABLE TblEstoque(
    cod_estoque int not null constraint pk_estoque PRIMARY KEY,
    localizacao varchar(50),
    dataEntrega date not null,
    status varchar(20)
);

-- Inserindo dados
INSERT INTO TblEstoque VALUES(1,'Rua bela esperança da torre, centro','2003-04-15','Aguardando');
INSERT INTO TblEstoque VALUES(2,'Rua dourando lima, torre','2003-06-25','Concluído');
INSERT INTO TblEstoque VALUES(3,'Rua central da terras, centro','2003-03-03','Aguardando');
INSERT INTO TblEstoque VALUES(4,'Rua A, centro','2004-02-10','Concluído');
INSERT INTO TblEstoque VALUES(5,'Rua B, torre','2005-05-11','Aguardando');
INSERT INTO TblEstoque VALUES(6,'Rua C, bairro novo','2006-07-15','Concluído');
INSERT INTO TblEstoque VALUES(7,'Rua D, zona sul','2007-10-20','Aguardando');
INSERT INTO TblEstoque VALUES(8,'Rua E, zona norte','2008-12-22','Concluído');
INSERT INTO TblEstoque VALUES(9,'Rua F, centro','2009-09-17','Aguardando');
INSERT INTO TblEstoque VALUES(10,'Rua G, oeste','2010-11-05','Concluído');

GO
