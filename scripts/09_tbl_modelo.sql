-- ============================================================
-- TABELA: TblModelo
-- DESCRIÇÃO: Armazena modelos de veículos
-- ============================================================

CREATE TABLE TblModelo(
    cod_modelo int not null constraint pk_modelo PRIMARY KEY,
    nome varchar(20),
    marca varchar(20),
    categoria varchar(20)
);

-- Inserindo dados
INSERT INTO TblModelo VALUES(1,'Onix','Chevrolet','SUV');
INSERT INTO TblModelo VALUES(2,'Scooter','Honda','PCX');
INSERT INTO TblModelo VALUES(3,'Ducato','Fiat','Cargo');
INSERT INTO TblModelo VALUES(4,'Gol','Volkswagen','Hatch');
INSERT INTO TblModelo VALUES(5,'HB20','Hyundai','Hatch');
INSERT INTO TblModelo VALUES(6,'Corolla','Toyota','Sedan');
INSERT INTO TblModelo VALUES(7,'Civic','Honda','Sedan');
INSERT INTO TblModelo VALUES(8,'Compass','Jeep','SUV');
INSERT INTO TblModelo VALUES(9,'S10','Chevrolet','Pickup');
INSERT INTO TblModelo VALUES(10,'Ranger','Ford','Pickup');

GO
