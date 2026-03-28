-- Questão 01: Criar a tabela pessoa com restrição CHECK de idade
IF OBJECT_ID('dbo.pessoa', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.pessoa (
        id INT PRIMARY KEY,
        nome VARCHAR(100),
        sobrenome VARCHAR(100),
        idade INT CHECK (idade >= 0)
    );
END
ELSE
BEGIN
    PRINT 'Tabela pessoa já existe';
END

-- Questão 02: Alterar a tabela pessoa e adicionar UNIQUE em (ID, nome, sobrenome)
IF NOT EXISTS (
    SELECT 1 FROM sys.key_constraints
    WHERE name = 'uq_pessoa_id_nome_sobrenome' AND type = 'UQ'
)
BEGIN
    ALTER TABLE dbo.pessoa
    ADD CONSTRAINT uq_pessoa_id_nome_sobrenome UNIQUE (id, nome, sobrenome);
END
ELSE
BEGIN
    PRINT 'Constraint UNIQUEnpessoa já existe';
END

-- Questão 03: Alterar coluna idade para NÃO ACEITAR NULL
IF EXISTS (
    SELECT 1 FROM sys.columns
    WHERE object_id = OBJECT_ID('dbo.pessoa') AND name = 'idade' AND is_nullable = 1
)
BEGIN
    ALTER TABLE dbo.pessoa
    ALTER COLUMN idade INT NOT NULL;
END
ELSE
BEGIN
    PRINT 'Coluna idade já é NOT NULL ou não existe';
END

-- Questão 04: Criar a tabela endereco, adicionar coluna endereco na tabela pessoa e criar integridade referencial
IF OBJECT_ID('dbo.endereco', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.endereco (
        id INT PRIMARY KEY,
        rua VARCHAR(255)
    );
END
ELSE
BEGIN
    PRINT 'Tabela endereco já existe';
END

IF NOT EXISTS (
    SELECT 1 FROM sys.columns
    WHERE object_id = OBJECT_ID('dbo.pessoa') AND name = 'endereco'
)
BEGIN
    ALTER TABLE dbo.pessoa
    ADD endereco INT;
END
ELSE
BEGIN
    PRINT 'Coluna endereco já existe em pessoa';
END

IF NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys
    WHERE name = 'fk_pessoa_endereco'
)
BEGIN
    ALTER TABLE dbo.pessoa
    ADD CONSTRAINT fk_pessoa_endereco FOREIGN KEY (endereco) REFERENCES dbo.endereco(id);
END
ELSE
BEGIN
    PRINT 'Constraint fk_pessoa_endereco já existe';
END
