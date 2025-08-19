CREATE TABLE [Cliente] (
	[id_cliente_PK] int IDENTITY(1,1) NOT NULL UNIQUE,
	[nome] nvarchar(100) NOT NULL,
	[endereco] nvarchar(100) NOT NULL,
	[telefone] int NOT NULL,
	[email] nvarchar(100) NOT NULL,
	PRIMARY KEY ([id_cliente_PK])
);

CREATE TABLE [veiculo] (
	[id_veiculo_PK] int IDENTITY(1,1) NOT NULL UNIQUE,
	[modelo] nvarchar(50) NOT NULL,
	[placa] nvarchar(20) NOT NULL,
	[ano] int NOT NULL,
	[id_cliente_FK] int NOT NULL,
	PRIMARY KEY ([id_veiculo_PK])
);

CREATE TABLE [Ordem_de_Serviço_(OS)] (
	[id_os_PK] int IDENTITY(1,1) NOT NULL UNIQUE,
	[data_emissao] datetime NOT NULL,
	[data_conclusao] datetime NOT NULL,
	[valor_total] decimal(1,00) NOT NULL,
	[status] nvarchar(50) NOT NULL,
	[id_veiculo_FK] int NOT NULL,
	[id_equipe_FK] int NOT NULL,
	PRIMARY KEY ([id_os_PK])
);

CREATE TABLE [Equipe] (
	[id_equipe_PK] int IDENTITY(1,1) NOT NULL UNIQUE,
	[nome_equipe] nvarchar(100) NOT NULL,
	PRIMARY KEY ([id_equipe_PK])
);

CREATE TABLE [Mecanico] (
	[id_mecanico_PK] int IDENTITY(1,1) NOT NULL UNIQUE,
	[nome] nvarchar(100) NOT NULL,
	[endereco] nvarchar(200) NOT NULL,
	[especialidade] nvarchar(50) NOT NULL,
	[id_equipe_FK] int NOT NULL,
	PRIMARY KEY ([id_mecanico_PK])
);

CREATE TABLE [Servico] (
	[id_servico_PK] int IDENTITY(1,1) NOT NULL UNIQUE,
	[descricao] nvarchar(200) NOT NULL,
	[valor_mao_obra] decimal(1,00) NOT NULL,
	PRIMARY KEY ([id_servico_PK])
);

CREATE TABLE [Peca] (
	[id_peca_PK] int IDENTITY(1,1) NOT NULL UNIQUE,
	[descricao] nvarchar(200) NOT NULL,
	[valor] decimal(1,00) NOT NULL,
	PRIMARY KEY ([id_peca_PK])
);

ALTER TABLE [Cliente] ADD CONSTRAINT [Cliente_fk0] FOREIGN KEY ([id_cliente_PK]) REFERENCES [veiculo]([id_cliente_FK]);
ALTER TABLE [veiculo] ADD CONSTRAINT [veiculo_fk0] FOREIGN KEY ([id_veiculo_PK]) REFERENCES [Ordem_de_Serviço_(OS)]([id_veiculo_FK]);

ALTER TABLE [Equipe] ADD CONSTRAINT [Equipe_fk0] FOREIGN KEY ([id_equipe_PK]) REFERENCES [Ordem_de_Serviço_(OS)]([id_equipe_FK]);
ALTER TABLE [Mecanico] ADD CONSTRAINT [Mecanico_fk0] FOREIGN KEY ([id_mecanico_PK]) REFERENCES [Equipe]([id_equipe_PK]);
ALTER TABLE [Servico] ADD CONSTRAINT [Servico_fk0] FOREIGN KEY ([id_servico_PK]) REFERENCES [Ordem_de_Serviço_(OS)]([id_os_PK]);
ALTER TABLE [Peca] ADD CONSTRAINT [Peca_fk0] FOREIGN KEY ([id_peca_PK]) REFERENCES [Ordem_de_Serviço_(OS)]([id_os_PK]);