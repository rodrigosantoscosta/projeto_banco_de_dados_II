-- ============================================================
-- TABELA: TblFornecedor
-- DESCRIÇÃO: Armazena informações de fornecedores
-- RELACIONAMENTOS: FK para TblEstoque
-- ============================================================

CREATE TABLE TblFornecedor(
    CNPJ varchar(12) not null constraint pk_fornecedor PRIMARY KEY,
    cod_estoque int not null
        constraint fk_TblFornecedor_cod_estoque FOREIGN KEY references TblEstoque(cod_estoque),
    CEF varchar(50) not null,
    cod_produto int,
    nome varchar(50) not null
);

-- Inserindo dados
INSERT INTO TblFornecedor VALUES('12345678-90',1,'147890012',1,'Fabricio');
INSERT INTO TblFornecedor VALUES('32188335-45',2,'567344110',2,'Fernando');
INSERT INTO TblFornecedor VALUES('66524421-60',3,'909670542',3,'Flavio');
INSERT INTO TblFornecedor VALUES('11112222-33',4,'444555666',4,'Marcos');
INSERT INTO TblFornecedor VALUES('22223333-44',5,'555666777',5,'Paula');
INSERT INTO TblFornecedor VALUES('33334444-55',6,'666777888',6,'Roberto');
INSERT INTO TblFornecedor VALUES('44445555-66',7,'777888999',7,'Julia');
INSERT INTO TblFornecedor VALUES('55556666-77',8,'888999000',8,'Thiago');
INSERT INTO TblFornecedor VALUES('66667777-88',9,'999000111',9,'Sabrina');
INSERT INTO TblFornecedor VALUES('77778888-99',10,'000111222',10,'Alberto');

GO
