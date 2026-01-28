-- ============================================================
-- TABELA: TblDepartamento
-- DESCRIÇÃO: Armazena informações dos departamentos
-- ============================================================

CREATE TABLE TblDepartamento(
    coddepart int not null constraint pk_departamento PRIMARY KEY,
    nome varchar(50),
    localização varchar(50) not null,
    tipodepart varchar(20) not null
);

-- Inserindo dados
INSERT INTO TblDepartamento VALUES(1,'Departamento de Finanças','Rua Renato Lima, Torre','Financeiro');
INSERT INTO TblDepartamento VALUES(2,'Departamento de Atendimento','Rua Renato Lima, Torre','Atendimento');
INSERT INTO TblDepartamento VALUES(3,'Departamento de Materiais','Rua Renato Lima, Torre','Insumo');
INSERT INTO TblDepartamento VALUES(4,'RH','Rua das Flores, Centro','Pessoal');
INSERT INTO TblDepartamento VALUES(5,'TI','Rua Central, Bairro Novo','Tecnologia');
INSERT INTO TblDepartamento VALUES(6,'Marketing','Rua Azul, Centro','Publicidade');
INSERT INTO TblDepartamento VALUES(7,'Comercial','Rua Verde, Zona Sul','Vendas');
INSERT INTO TblDepartamento VALUES(8,'Almoxarifado','Rua Laranja, Distrito','Armazenagem');
INSERT INTO TblDepartamento VALUES(9,'Jurídico','Rua Rosa, Centro','Legal');
INSERT INTO TblDepartamento VALUES(10,'Logística','Rua Amarela, Zona Norte','Distribuição');

GO
