# Modelagem de Banco de Dados - Concessionária

**Projeto Acadêmico** | Banco de Dados II | UNIESP - Sistemas para Internet

---

## Sumário

1. [Diagrama de Tabelas](#diagrama-de-tabelas)
2. [Modelo Relacional](#modelo-relacional)
3. [Scripts SQL](#scripts-sql)
4. [Consultas SQL](#consultas-sql)
5. [Stored Procedures](#stored-procedures)
6. [Triggers](#triggers)
7. [Views](#views)

---

## Diagrama de Tabelas

### Diagrama do Modelo Conceitual

![Modelo Conceitual](./img/diagrama_conceitual.png)


### Diagrama do Modelo Lógico

![Modelo Logico](./img/diagrama_logico.png)


---



## Modelo Relacional

### 1. Tabela `TblEndereco`


| Atributo | Tipo | Nulo | Chave | Descrição |
|----------|------|------|-------|-----------|
| `codEndereco` | SMALLINT | NÃO | PK | Código único do endereço |
| `nomeCidade` | VARCHAR(50) | SIM | - | Nome da cidade |
| `cep` | VARCHAR(9) | NÃO | - | CEP do endereço |
| `estado` | VARCHAR(20) | NÃO | - | Estado (UF) |

**Relacionamentos:** 1:N com `TblCliente`

---

### 2. Tabela `TblCliente`


| Atributo | Tipo | Nulo | Chave | Descrição |
|----------|------|------|-------|-----------|
| `CPF` | VARCHAR(12) | NÃO | PK | CPF do cliente (identificador único) |
| `nome` | VARCHAR(50) | NÃO | - | Nome completo do cliente |
| `RG` | CHAR(9) | NÃO | - | Registro Geral |
| `telefone` | VARCHAR(30) | SIM | - | Telefone para contato |
| `codEndereco` | SMALLINT | NÃO | FK | Referência a endereço |

**Relacionamentos:** 
- 1:N com `TblPedido`
- 1:N com `TblFinanciamento`
- 1:N com `TblTesteDrive`

---

### 3. Tabela `TblFinanciamento`



| Atributo | Tipo | Nulo | Chave | Descrição |
|----------|------|------|-------|-----------|
| `cod_carro` | INT | NÃO | PK | Código do veículo financiado |
| `CPF` | VARCHAR(12) | NÃO | FK | Cliente que financiou |
| `dataParcela` | DATE | SIM | - | Data da parcela |
| `entrada` | DATE | NÃO | - | Data da entrada |
| `parcelas` | INT | NÃO | - | Número de parcelas |

**Relacionamentos:** N:1 com `TblCliente`

---

### 4. Tabela `TblTesteDrive`



| Atributo | Tipo | Nulo | Chave | Descrição |
|----------|------|------|-------|-----------|
| `cod_TesteDrive` | INT | NÃO | PK | Código do teste drive |
| `CPF` | VARCHAR(12) | NÃO | FK | Cliente que realizou teste |
| `tipo` | CHAR(2) | NÃO | - | Tipo de veículo (C/M/V) |
| `cod_serviço` | INT | NÃO | - | Código do serviço |
| `quantidade` | INT | SIM | - | Quantidade de testes |

**Domínio:** Tipo ∈ {C=Carro, M=Moto, V=Van}

**Relacionamentos:** N:1 com `TblCliente`

---

### 5. Tabela `TblVendedor`



| Atributo | Tipo | Nulo | Chave | Descrição |
|----------|------|------|-------|-----------|
| `cod_vendedor` | INT | NÃO | PK | Código único do vendedor |
| `nome` | VARCHAR(50) | NÃO | - | Nome do vendedor |
| `CEP` | VARCHAR(10) | SIM | - | CEP do vendedor |
| `salario` | DECIMAL(10,2) | SIM | - | Salário mensal |

**Relacionamentos:**
- 1:N com `TblPedido`
- 1:N com `TblRelatorioVendas`
- 1:N com `TblVeiculo`

---

### 6. Tabela `TblRelatorioVendas`



| Atributo | Tipo | Nulo | Chave | Descrição |
|----------|------|------|-------|-----------|
| `cod_relatorio` | INT | NÃO | PK | Código do relatório |
| `cod_vendedor` | INT | NÃO | FK | Vendedor responsável |
| `numero_vendas` | INT | SIM | - | Quantidade de vendas |
| `datas` | DATE | SIM | - | Data do relatório |
| `valor_total` | DECIMAL(10,2) | NÃO | - | Valor total de vendas |

**Relacionamentos:** N:1 com `TblVendedor`

---

### 7. Tabela `TblPedido`


| Atributo | Tipo | Nulo | Chave | Descrição |
|----------|------|------|-------|-----------|
| `cod_venda` | INT | NÃO | PK | Código do pedido |
| `CPF` | VARCHAR(12) | NÃO | FK | Cliente que fez o pedido |
| `cod_vendedor` | INT | NÃO | FK | Vendedor que atendeu |
| `data` | DATE | SIM | - | Data da venda |
| `preco` | DECIMAL(10,2) | NÃO | - | Preço total |
| `pagamento` | VARCHAR(2) | NÃO | - | Forma de pagamento |

**Domínio:** Pagamento ∈ {D=Débito, C=Crédito, P=PIX}

**Relacionamentos:** 
- N:1 com `TblCliente`
- N:1 com `TblVendedor`

---

### 8. Tabela `TblModelo`



| Atributo | Tipo | Nulo | Chave | Descrição |
|----------|------|------|-------|-----------|
| `cod_modelo` | INT | NÃO | PK | Código do modelo |
| `nome` | VARCHAR(20) | SIM | - | Nome do modelo |
| `marca` | VARCHAR(20) | SIM | - | Marca do fabricante |
| `categoria` | VARCHAR(20) | SIM | - | Categoria (SUV, Sedan, etc) |

**Relacionamentos:** 1:N com `TblVeiculo`

---

### 9. Tabela `TblEstoque`

| Atributo | Tipo | Nulo | Chave | Descrição |
|----------|------|------|-------|-----------|
| `cod_estoque` | INT | NÃO | PK | Código do local de estoque |
| `localizacao` | VARCHAR(50) | SIM | - | Endereço do estoque |
| `dataEntrega` | DATE | NÃO | - | Data de entrega |
| `status` | VARCHAR(20) | SIM | - | Status do pedido |

**Relacionamentos:**
- 1:N com `TblVeiculo`
- 1:N com `TblFornecedor`

---

### 10. Tabela `TblVeiculo`

| Atributo | Tipo | Nulo | Chave | Descrição |
|----------|------|------|-------|-----------|
| `CRV` | VARCHAR(20) | NÃO | PK | Certificado de Registro Veicular |
| `cod_modelo` | INT | NÃO | FK | Modelo do veículo |
| `cor` | VARCHAR(20) | SIM | - | Cor do veículo |
| `quilometragem` | INT | SIM | - | Km rodados |
| `ano` | INT | SIM | - | Ano de fabricação |
| `cod_estoque` | INT | NÃO | FK | Localização em estoque |
| `codVendedor` | INT | NÃO | FK | Vendedor responsável |

**Relacionamentos:**
- N:1 com `TblModelo`
- N:1 com `TblEstoque`
- N:1 com `TblVendedor`
- 1:N com `TblServico`

---

### 11. Tabela `TblFornecedor`



| Atributo | Tipo | Nulo | Chave | Descrição |
|----------|------|------|-------|-----------|
| `CNPJ` | VARCHAR(12) | NÃO | PK | CNPJ do fornecedor |
| `cod_estoque` | INT | NÃO | FK | Estoque fornecido |
| `CEF` | VARCHAR(50) | NÃO | - | Cadastro Econômico Federal |
| `cod_produto` | INT | SIM | - | Código do produto |
| `nome` | VARCHAR(50) | NÃO | - | Nome do fornecedor |

**Relacionamentos:** N:1 com `TblEstoque`

---

### 12. Tabela `TblServico`



| Atributo | Tipo | Nulo | Chave | Descrição |
|----------|------|------|-------|-----------|
| `OS` | INT | NÃO | PK | Ordem de Serviço |
| `CRV` | VARCHAR(20) | NÃO | FK | Veículo atendido |
| `tipo` | VARCHAR(4) | SIM | - | Tipo de serviço |
| `preco` | DECIMAL(10,2) | SIM | - | Valor do serviço |
| `data` | DATE | SIM | - | Data do serviço |

**Domínio:** Tipo ∈ {R=Revisão, A=Alinhamento, B=Balanceamento, T=Troca de óleo}

**Relacionamentos:**
- N:1 com `TblVeiculo`
- 1:N com `TblInsumo` (através de `TblUso`)

---

### 13. Tabela `TblInsumo`


| Atributo | Tipo | Nulo | Chave | Descrição |
|----------|------|------|-------|-----------|
| `nome` | VARCHAR(50) | NÃO | PK | Nome do insumo |
| `tipo` | VARCHAR(4) | SIM | - | Tipo de material |
| `quantidade` | INT | NÃO | - | Quantidade em estoque |
| `cod_servico` | INT | SIM | - | Serviço associado |

**Domínio:** Tipo ∈ {O=Óleo, V=Vela, PA=Parafuso, PN=Porca/Pino}

**Relacionamentos:** 1:N com `TblUso`

---

### 14. Tabela `TblUso`



| Atributo | Tipo | Nulo | Chave | Descrição |
|----------|------|------|-------|-----------|
| `OS` | INT | NÃO | PK/FK | Ordem de Serviço |
| `nome` | VARCHAR(50) | NÃO | PK/FK | Insumo utilizado |

**Chave Primária Composta:** (OS, nome)

**Relacionamentos:**
- N:1 com `TblServico`
- N:1 com `TblInsumo`

---

### 15. Tabela `TblAgendamento`


| Atributo | Tipo | Nulo | Chave | Descrição |
|----------|------|------|-------|-----------|
| `codagendamento` | INT | NÃO | PK | Código do agendamento |
| `nome` | VARCHAR(50) | SIM | - | Nome do agendamento |
| `data` | DATE | NÃO | - | Data agendada |
| `status` | VARCHAR(20) | NÃO | - | Status (Confirmado/Aguardando) |

---

### 16. Tabela `TblDepartamento`


| Atributo | Tipo | Nulo | Chave | Descrição |
|----------|------|------|-------|-----------|
| `coddepart` | INT | NÃO | PK | Código do departamento |
| `nome` | VARCHAR(50) | SIM | - | Nome do departamento |
| `localização` | VARCHAR(50) | NÃO | - | Endereço do departamento |
| `tipodepart` | VARCHAR(20) | NÃO | - | Tipo de serviço |

---

## Scripts SQL

### Criação do Banco de Dados

```sql
CREATE DATABASE Concessionaria;
USE Concessionaria;
```

### Tabela TblEndereco

```sql
CREATE TABLE TblEndereco(
    codEndereco smallint not null constraint pk_endereco PRIMARY KEY,
    nomeCidade varchar(50),
    cep varchar(9) not null,
    estado varchar(20) not null
);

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
```

### Tabela TblCliente

```sql
CREATE TABLE TblCliente(
    CPF varchar(12) not null constraint pk_cliente PRIMARY KEY,
    nome varchar(50) not null,
    RG char(9) not null,
    telefone varchar(30),
    codEndereco smallint not null
        constraint fk_TblCliente_codEndereco FOREIGN KEY references TblEndereco(codEndereco)
);

INSERT INTO TblCliente VALUES('12345678901','João','123456789','83981199616',1345);
INSERT INTO TblCliente VALUES('95249247067','Osvaldo','996824463','83981194421',1257);
INSERT INTO TblCliente VALUES('95530615082','Ana','935626689','83934572134',1800);
INSERT INTO TblCliente VALUES('11122233344','Carlos','111222333','83988887777',2001);
INSERT INTO TblCliente VALUES('55566677788','Mariana','444555666','83991234567',2002);
INSERT INTO TblCliente VALUES('99988877766','Fernanda','222111444','83998776543',2003);
INSERT INTO TblCliente VALUES('10111213141','Pedro','333555777','83995554433',2004);
INSERT INTO TblCliente VALUES('22233344455','José','777888999','83994443322',2005);
INSERT INTO TblCliente VALUES('33344455566','Juliana','555666777','83993332211',2006);
INSERT INTO TblCliente VALUES('44455566677','Letícia','888444222','83992221100',2007);
```

### Tabela TblFinanciamento

```sql
CREATE TABLE TblFinanciamento(
    cod_carro int not null constraint pk_financiamento PRIMARY KEY,
    CPF varchar(12) not null
        constraint fk_TblFinanciamento_CPF FOREIGN KEY references TblCliente(CPF),
    dataParcela date,
    entrada date not null,
    parcelas int not null
);

INSERT INTO TblFinanciamento VALUES(1,'12345678901','2002-12-10','2003-01-10',80);
INSERT INTO TblFinanciamento VALUES(2,'95249247067','2002-12-14','2003-01-11',90);
INSERT INTO TblFinanciamento VALUES(3,'95530615082','2005-12-24','2003-01-11',30);
INSERT INTO TblFinanciamento VALUES(4,'11122233344','2004-03-11','2004-01-05',48);
INSERT INTO TblFinanciamento VALUES(5,'55566677788','2005-08-22','2005-07-15',60);
INSERT INTO TblFinanciamento VALUES(6,'99988877766','2006-10-12','2006-09-01',72);
INSERT INTO TblFinanciamento VALUES(7,'10111213141','2007-11-10','2007-10-01',30);
INSERT INTO TblFinanciamento VALUES(8,'22233344455','2003-09-07','2003-08-20',24);
INSERT INTO TblFinanciamento VALUES(9,'33344455566','2009-02-12','2009-01-10',36);
INSERT INTO TblFinanciamento VALUES(10,'44455566677','2010-05-11','2010-04-20',48);
```

### Tabela TblTesteDrive

```sql
CREATE TABLE TblTesteDrive(
    cod_TesteDrive int not null constraint pk_TesteDrive PRIMARY KEY,
    CPF varchar(12) not null
        constraint fk_TblTesteDrive_CPF FOREIGN KEY references TblCliente(CPF),
    tipo char(2) not null constraint ck_TblTesteDrive_tipo check (tipo in('C','M','V')),
    cod_serviço int not null,
    quantidade int
);

INSERT INTO TblTesteDrive VALUES(2,'12345678901','C',1,2);
INSERT INTO TblTesteDrive VALUES(3,'95249247067','M',2,7);
INSERT INTO TblTesteDrive VALUES(4,'95530615082','V',3,5);
INSERT INTO TblTesteDrive VALUES(5,'11122233344','C',4,1);
INSERT INTO TblTesteDrive VALUES(6,'55566677788','M',5,2);
INSERT INTO TblTesteDrive VALUES(7,'99988877766','V',6,3);
INSERT INTO TblTesteDrive VALUES(8,'10111213141','C',7,4);
INSERT INTO TblTesteDrive VALUES(9,'22233344455','M',8,5);
INSERT INTO TblTesteDrive VALUES(10,'33344455566','V',9,3);
INSERT INTO TblTesteDrive VALUES(11,'44455566677','C',10,2);
```

### Tabela TblVendedor

```sql
CREATE TABLE TblVendedor(
    cod_vendedor int not null constraint pk_vendedor PRIMARY KEY,
    nome varchar(50) not null,
    CEP varchar(10),
    salario decimal(10,2)
);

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
```

### Tabela TblRelatorioVendas

```sql
CREATE TABLE TblRelatorioVendas(
    cod_relatorio int not null constraint pk_relatorioVendas PRIMARY KEY,
    cod_vendedor int not null
        constraint fk_TblRelatorioVendas_vendedor FOREIGN KEY references TblVendedor(cod_vendedor),
    numero_vendas int,
    datas date,
    valor_total decimal(10,2) not null
);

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
```

### Tabela TblPedido

```sql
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
```

### Tabela TblModelo

```sql
CREATE TABLE TblModelo(
    cod_modelo int not null constraint pk_modelo PRIMARY KEY,
    nome varchar(20),
    marca varchar(20),
    categoria varchar(20)
);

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
```

### Tabela TblEstoque

```sql
CREATE TABLE TblEstoque(
    cod_estoque int not null constraint pk_estoque PRIMARY KEY,
    localizacao varchar(50),
    dataEntrega date not null,
    status varchar(20)
);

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
```

### Tabela TblVeiculo

```sql
CREATE TABLE TblVeiculo(
    CRV varchar(20) not null constraint pk_veiculo PRIMARY KEY,
    cod_modelo int not null
        constraint fk_TblVeiculo_cod_modelo FOREIGN KEY references TblModelo(cod_modelo),
    cor varchar(20),
    quilometragem int,
    ano int,
    cod_estoque int not null
        constraint fk_TblVeiculo_cod_estoque FOREIGN KEY references TblEstoque(cod_estoque),
    codVendedor int not null
        constraint fk_TblVeiculo_codVendedor FOREIGN KEY references TblVendedor(cod_vendedor)
);

INSERT INTO TblVeiculo VALUES('0987654321',1,'Vermelho',100000,2000,1,1);
INSERT INTO TblVeiculo VALUES('0483198456',2,'Laranja',200000,2002,2,2);
INSERT INTO TblVeiculo VALUES('5690325465',3,'Cinza',300000,2006,3,3);
INSERT INTO TblVeiculo VALUES('1111111111',4,'Preto',50000,2005,4,4);
INSERT INTO TblVeiculo VALUES('2222222222',5,'Branco',30000,2010,5,5);
INSERT INTO TblVeiculo VALUES('3333333333',6,'Prata',45000,2015,6,6);
INSERT INTO TblVeiculo VALUES('4444444444',7,'Azul',20000,2018,7,7);
INSERT INTO TblVeiculo VALUES('5555555555',8,'Verde',15000,2019,8,8);
INSERT INTO TblVeiculo VALUES('6666666666',9,'Grafite',80000,2012,9,9);
INSERT INTO TblVeiculo VALUES('7777777777',10,'Amarelo',120000,2011,10,10);
```

### Tabela TblFornecedor

```sql
CREATE TABLE TblFornecedor(
    CNPJ varchar(12) not null constraint pk_fornecedor PRIMARY KEY,
    cod_estoque int not null
        constraint fk_TblFornecedor_cod_estoque FOREIGN KEY references TblEstoque(cod_estoque),
    CEF varchar(50) not null,
    cod_produto int,
    nome varchar(50) not null
);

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
```

### Tabela TblServico

```sql
CREATE TABLE TblServico(
    OS int not null constraint pk_servico PRIMARY KEY,
    CRV varchar(20) not null
        constraint fk_TblServico_CRV FOREIGN KEY references TblVeiculo(CRV),
    tipo varchar(4)
        constraint ck_TipoServico check (tipo in ('R', 'A', 'B', 'T')),
    preco decimal(10,2),
    data date
);

INSERT INTO TblServico VALUES(1,'0987654321','A',111000.00,'2003-06-11');
INSERT INTO TblServico VALUES(2,'0483198456','R',212000.00,'2003-07-30');
INSERT INTO TblServico VALUES(3,'5690325465','B',333000.00,'2003-04-24');
INSERT INTO TblServico VALUES(4,'1111111111','T',150000.00,'2004-04-10');
INSERT INTO TblServico VALUES(5,'2222222222','A',180000.00,'2005-05-11');
INSERT INTO TblServico VALUES(6,'3333333333','R',190000.00,'2006-06-19');
INSERT INTO TblServico VALUES(7,'4444444444','B',220000.00,'2007-07-20');
INSERT INTO TblServico VALUES(8,'5555555555','A',250000.00,'2008-08-25');
INSERT INTO TblServico VALUES(9,'6666666666','T',300000.00,'2009-09-15');
INSERT INTO TblServico VALUES(10,'7777777777','R',280000.00,'2010-10-22');
```

### Tabela TblInsumo

```sql
CREATE TABLE TblInsumo(
    nome varchar(50) not null constraint pk_insumo PRIMARY KEY,
    tipo varchar(4)
        constraint ck_TipoInsumo check(tipo in('O','V','PA','PN')),
    quantidade int not null,
    cod_servico int
);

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
```

### Tabela TblUso

```sql
CREATE TABLE TblUso(
    OS int not null
        constraint fk_TblUso_OS FOREIGN KEY references TblServico(OS),
    nome varchar(50) not null
        constraint fk_TblUso_nome FOREIGN KEY references TblInsumo(nome),
    constraint pk_uso PRIMARY KEY (OS, nome)
);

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
```

### Tabela TblAgendamento

```sql
CREATE TABLE TblAgendamento(
    codagendamento int not null constraint pk_agendamento PRIMARY KEY,
    nome varchar(50),
    data date not null,
    status varchar(20) not null
);

INSERT INTO TblAgendamento VALUES(1,'João','2003-05-10','Confirmado');
INSERT INTO TblAgendamento VALUES(2,'Paulo','2003-05-12','Aguardando');
INSERT INTO TblAgendamento VALUES(3,'Ana','2003-05-15','Confirmado');
INSERT INTO TblAgendamento VALUES(4,'Lucas','2003-06-10','Cancelado');
INSERT INTO TblAgendamento VALUES(5,'Marcos','2003-06-12','Aguardando');
INSERT INTO TblAgendamento VALUES(6,'Juliana','2003-07-01','Confirmado');
INSERT INTO TblAgendamento VALUES(7,'Renato','2003-07-10','Aguardando');
INSERT INTO TblAgendamento VALUES(8,'Carla','2003-07-20','Confirmado');
INSERT INTO TblAgendamento VALUES(9,'Fernanda','2003-08-01','Cancelado');
INSERT INTO TblAgendamento VALUES(10,'Pedro','2003-08-10','Confirmado');
```

### Tabela TblDepartamento

```sql
CREATE TABLE TblDepartamento(
    coddepart int not null constraint pk_departamento PRIMARY KEY,
    nome varchar(50),
    localização varchar(50) not null,
    tipodepart varchar(20) not null
);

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
```

---

## Consultas SQL

### 1. Clientes com Endereços Completos

**Finalidade:** Obter informações de contato completas dos clientes incluindo cidade, CEP e estado.

```sql
SELECT 
    c.nome AS NomeCliente,
    c.CPF,
    c.telefone,
    e.nomeCidade,
    e.cep,
    e.estado
FROM TblCliente c
INNER JOIN TblEndereco e ON c.codEndereco = e.codEndereco;
```

### 2. Relatório de Vendas com Desempenho

**Finalidade:** Analisar o desempenho de vendas de cada vendedor.

```sql
SELECT 
    v.nome AS NomeVendedor,
    v.salario,
    rv.numero_vendas AS QtdVendas,
    rv.datas AS DataRelatorio,
    rv.valor_total AS ValorTotal
FROM TblVendedor v
INNER JOIN TblRelatorioVendas rv ON v.cod_vendedor = rv.cod_vendedor
ORDER BY rv.valor_total DESC;
```

### 3. Veículos em Estoque com Localização

**Finalidade:** Gerenciar inventário de veículos disponíveis.

```sql
SELECT 
    v.CRV,
    m.nome AS Modelo,
    m.marca,
    m.categoria,
    v.cor,
    v.ano,
    v.quilometragem,
    e.localizacao AS LocalEstoque,
    e.status AS StatusEntrega
FROM TblVeiculo v
INNER JOIN TblModelo m ON v.cod_modelo = m.cod_modelo
INNER JOIN TblEstoque e ON v.cod_estoque = e.cod_estoque;
```

### 4. Test Drives por Tipo de Veículo

**Finalidade:** Analisar interesse dos clientes por categoria.

```sql
SELECT 
    c.nome AS NomeCliente,
    c.telefone,
    CASE td.tipo
        WHEN 'C' THEN 'Carro'
        WHEN 'M' THEN 'Moto'
        WHEN 'V' THEN 'Van'
    END AS TipoVeiculo,
    td.quantidade AS QtdTestDrives,
    e.nomeCidade,
    e.estado
FROM TblTesteDrive td
INNER JOIN TblCliente c ON td.CPF = c.CPF
INNER JOIN TblEndereco e ON c.codEndereco = e.codEndereco;
```

### 5. Insumos Utilizados em Serviços

**Finalidade:** Controlar o consumo de peças e materiais.

```sql
SELECT 
    i.nome AS NomeInsumo,
    CASE i.tipo
        WHEN 'O' THEN 'Óleo'
        WHEN 'V' THEN 'Vela'
        WHEN 'PA' THEN 'Parafuso'
        WHEN 'PN' THEN 'Porca/Pino'
    END AS TipoInsumo,
    i.quantidade AS Quantidade,
    u.OS AS OrdemServico,
    s.preco AS ValorServico,
    s.data AS DataServico
FROM TblInsumo i
INNER JOIN TblUso u ON i.nome = u.nome
INNER JOIN TblServico s ON u.OS = s.OS;
```

### 6. Desempenho de Vendedores

**Finalidade:** Avaliar performance individual de cada vendedor.

```sql
SELECT 
    v.nome AS NomeVendedor,
    COUNT(p.cod_venda) AS TotalVendas,
    SUM(p.preco) AS ValorTotalVendido,
    AVG(p.preco) AS TicketMedio,
    MIN(p.preco) AS MenorVenda,
    MAX(p.preco) AS MaiorVenda
FROM TblVendedor v
LEFT JOIN TblPedido p ON v.cod_vendedor = p.cod_vendedor
GROUP BY v.cod_vendedor, v.nome
ORDER BY ValorTotalVendido DESC;
```

### 7. Veículos de Marcas Específicas

**Finalidade:** Consultar disponibilidade de marcas populares.

```sql
SELECT 
    m.marca,
    m.nome AS Modelo,
    v.cor,
    v.ano,
    v.quilometragem,
    e.localizacao AS LocalEstoque,
    e.status
FROM TblVeiculo v
INNER JOIN TblModelo m ON v.cod_modelo = m.cod_modelo
INNER JOIN TblEstoque e ON v.cod_estoque = e.cod_estoque
WHERE m.marca IN ('Chevrolet', 'Honda', 'Fiat')
ORDER BY m.marca, v.ano DESC;
```

### 8. Veículos por Período de Fabricação

**Finalidade:** Buscar veículos dentro de faixa de ano específica.

```sql
SELECT 
    v.CRV,
    m.nome AS Modelo,
    m.marca,
    v.ano,
    v.cor,
    v.quilometragem,
    vend.nome AS VendedorResponsavel
FROM TblVeiculo v
INNER JOIN TblModelo m ON v.cod_modelo = m.cod_modelo
INNER JOIN TblVendedor vend ON v.codVendedor = vend.cod_vendedor
WHERE v.ano BETWEEN 2000 AND 2004
ORDER BY v.ano;
```

### 9. Veículos por Faixa de Quilometragem

**Finalidade:** Buscar veículos com quilometragem específica.

```sql
SELECT 
    v.CRV,
    m.nome AS Modelo,
    m.marca,
    m.categoria,
    v.quilometragem,
    v.ano,
    v.cor,
    e.localizacao AS LocalEstoque
FROM TblVeiculo v
INNER JOIN TblModelo m ON v.cod_modelo = m.cod_modelo
INNER JOIN TblEstoque e ON v.cod_estoque = e.cod_estoque
WHERE v.quilometragem BETWEEN 100000 AND 250000
ORDER BY v.quilometragem;
```

### 10. Análise de Interesse por Categoria

**Finalidade:** Medir interesse dos clientes por categoria de veículo.

```sql
SELECT 
    CASE td.tipo
        WHEN 'C' THEN 'Carro'
        WHEN 'M' THEN 'Moto'
        WHEN 'V' THEN 'Van'
    END AS TipoVeiculo,
    COUNT(td.cod_TesteDrive) AS QuantidadeTestDrives,
    COUNT(DISTINCT td.CPF) AS ClientesUnicos,
    SUM(td.quantidade) AS TotalRealizacoes,
    AVG(td.quantidade) AS MediaPorCliente
FROM TblTesteDrive td
GROUP BY td.tipo
ORDER BY QuantidadeTestDrives DESC;
```

---

## Stored Procedures

### 1. Exibir Detalhes de Pedidos

**Finalidade:** Mostrar informações completas de cada venda realizada.

```sql
GO
CREATE PROCEDURE SpExibePedidosConcessionaria
AS
BEGIN
    SELECT 
        p.cod_venda AS [CodigoPedido],
        c.nome AS [Cliente],
        c.telefone AS [TelefoneCliente],
        v.nome AS [Vendedor],
        p.preco AS [Valor Venda],
        p.data AS [Data Venda],
        CASE p.pagamento
            WHEN 'D' THEN 'Dinheiro'
            WHEN 'C' THEN 'Cartão'
            WHEN 'P' THEN 'Parcelado'
        END AS [FormaPagamento],
        e.nomeCidade AS [CidadeCliente],
        e.estado AS [Estado]
    FROM TblPedido p
    INNER JOIN TblCliente c ON p.CPF = c.CPF
    INNER JOIN TblVendedor v ON p.cod_vendedor = v.cod_vendedor
    INNER JOIN TblEndereco e ON c.codEndereco = e.codEndereco
    ORDER BY p.cod_venda;
END;
GO
```

### 2. Relatório de Vendas por Período

**Finalidade:** Gerar relatório de desempenho de um vendedor em período específico.

```sql
GO
CREATE PROCEDURE sp_RelatorioVendasVendedor
    @codVendedor INT,
    @dataInicio DATE,
    @dataFim DATE
AS
BEGIN
    SELECT 
        v.nome AS NomeVendedor,
        v.salario,
        COUNT(p.cod_venda) AS QuantidadeVendas,
        SUM(p.preco) AS ValorTotalVendido,
        AVG(p.preco) AS TicketMedio,
        MIN(p.preco) AS MenorVenda,
        MAX(p.preco) AS MaiorVenda
    FROM TblVendedor v
    LEFT JOIN TblPedido p ON v.cod_vendedor = p.cod_vendedor
    WHERE v.cod_vendedor = @codVendedor
      AND (p.data BETWEEN @dataInicio AND @dataFim OR p.data IS NULL)
    GROUP BY v.cod_vendedor, v.nome, v.salario;
END;
GO
```

---

## Triggers

### 1. Trigger INSERT - Atualizar Relatório de Vendas

**Objetivo:** Atualizar automaticamente o total de vendas do vendedor quando um pedido é inserido.

```sql
CREATE TRIGGER trg_Insert_Pedido
ON TblPedido
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE rv
    SET 
        rv.numero_vendas = rv.numero_vendas + 1,
        rv.valor_total = rv.valor_total + i.preco
    FROM TblRelatorioVendas rv
    INNER JOIN inserted i 
        ON rv.cod_vendedor = i.cod_vendedor;
END;
GO
```

### 2. Trigger UPDATE - Histórico de Quilometragem

**Objetivo:** Salvar alterações na quilometragem do veículo em histórico.

```sql
CREATE TRIGGER trg_Update_Veiculo
ON TblVeiculo
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO TblVeiculoHistorico
        (CRV, quilometragem_antiga, quilometragem_nova, data_alteracao)
    SELECT
        d.CRV,
        d.quilometragem,
        i.quilometragem,
        GETDATE()
    FROM deleted d
    INNER JOIN inserted i
        ON d.CRV = i.CRV
    WHERE d.quilometragem <> i.quilometragem;
END;
GO
```

### 3. Trigger DELETE - Backup de Clientes

**Objetivo:** Guardar dados de clientes excluídos em tabela de arquivo.

```sql
CREATE TRIGGER trg_Delete_Cliente
ON TblCliente
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO TblCliente_Archive
        (CPF, nome, telefone, data_exclusao)
    SELECT 
        CPF,
        nome,
        telefone,
        GETDATE()
    FROM deleted;
END;
GO
```

---

## Views

### 1. View - Listar Clientes

**Finalidade:** Visualização de informações dos clientes.

```sql
CREATE VIEW C_ListarClientes
AS
(
    SELECT 
        c.nome AS NomeCliente, 
        c.CPF, 
        c.telefone, 
        e.nomeCidade, 
        e.cep, 
        e.estado
    FROM TblCliente c
    INNER JOIN TblEndereco e ON c.codEndereco = e.codEndereco
);
```

### 2. View - Relatório de Vendas

**Finalidade:** Listar desempenho de vendas dos vendedores.

```sql
CREATE VIEW V_RelatorioVendas
AS
(
    SELECT 
        v.nome AS NomeVendedor, 
        v.salario, 
        rv.numero_vendas AS QtdVendas, 
        rv.datas AS DataRelatorio, 
        rv.valor_total AS ValorTotal
    FROM TblVendedor v
    INNER JOIN TblRelatorioVendas rv ON v.cod_vendedor = rv.cod_vendedor
);
```

### 3. View - Identificador de Veículo

**Finalidade:** Informações do inventário de veículos.

```sql
CREATE VIEW I_IdentificadorVeiculo
AS
(
    SELECT 
        v.CRV, 
        m.nome AS Modelo, 
        m.marca, 
        m.categoria, 
        v.cor, 
        v.ano, 
        v.quilometragem,
        e.localizacao AS LocalEstoque, 
        e.status AS StatusEntrega
    FROM TblVeiculo v
    INNER JOIN TblModelo m ON v.cod_modelo = m.cod_modelo
    INNER JOIN TblEstoque e ON v.cod_estoque = e.cod_estoque
);
```

### 4. View - Insumos dos Serviços

**Finalidade:** Insumos utilizados nos serviços de manutenção.

```sql
CREATE VIEW S_InsumoServicos
AS
(
    SELECT 
        i.nome AS NomeInsumo,
        CASE i.tipo
            WHEN 'O' THEN 'Óleo'
            WHEN 'V' THEN 'Vela'
            WHEN 'PA' THEN 'Parafuso'
            WHEN 'PN' THEN 'Porca/Pino'
        END AS TipoInsumo,
        i.quantidade AS Quantidade,
        u.OS AS OrdemServico,
        s.preco AS ValorServico,
        s.data AS DataServico
    FROM TblInsumo i
    INNER JOIN TblUso u ON i.nome = u.nome
    INNER JOIN TblServico s ON u.OS = s.OS
);
```

---

## Considerações Finais

Este projeto de Banco de Dados para Concessionária demonstra a importância da modelagem adequada de dados. A abordagem conceitual estabelece uma visão clara e estruturada da realidade que se deseja representar no sistema, garantindo coerência com as regras de negócio.

A implementação do modelo físico com scripts SQL no SQL Server permite:

- **Integridade de dados** através de constraints e triggers
- **Eficiência nas consultas** por meio de índices e relacionamentos bem definidos
- **Automatização de processos** através de triggers
- **Facilidade de manutenção** através de views e stored procedures
- **Auditoria e rastreabilidade** de operações críticas

O sistema está pronto para ser integrado com uma aplicação backend e oferece toda a estrutura necessária para gerenciar operações de uma concessionária de forma segura e eficiente.

---

**Autores:** Alexander Augusto de Figueiredo Baxendale | Pedro Neto Amâncio de Lima | Rodrigo Santos Costa

**Data:** Segundo semestre de 2025 | **Instituição:** UNIESP - Sistemas para Internet