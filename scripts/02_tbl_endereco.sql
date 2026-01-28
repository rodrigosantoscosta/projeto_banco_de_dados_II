-- ============================================================
-- TABELA: TblEndereco
-- DESCRIÇÃO: Armazena informações de endereços/cidades
-- ============================================================

CREATE TABLE TblEndereco(
    codEndereco smallint not null constraint pk_endereco PRIMARY KEY,
    nomeCidade varchar(50),
    cep varchar(9) not null,
    estado varchar(20) not null
);

-- Inserindo dados
INSERT INTO TblEndereco VALUES (1345,'João Pessoa','580333370','Paraíba');
INSERT INTO TblEndereco VALUES (1257,'Anta Gorda','580344570','Rio Grande do Sul');
INSERT INTO TblEndereco VALUES (1800,'Coxixola','550555270','Paraíba');
INSERT INTO TblEndereco VALUES (2001,'Campina Grande','580112200','Paraíba');
INSERT INTO TblEndereco VALUES (2002,'Natal','590445500','Rio Grande do Norte');
INSERT INTO TblEndereco VALUES (2003,'Recife','520204000','Pernambuco');
INSERT INTO TblEndereco VALUES (2004,'Fortaleza','600152300','Ceará');
INSERT INTO TblEndereco VALUES (2005,'Aracajú','490002200','Sergipe');
INSERT INTO TblEndereco VALUES (2006,'Maceió','570105030','Alagoas');
INSERT INTO TblEndereco VALUES (2007,'Salvador','400102220','Bahia');

GO
