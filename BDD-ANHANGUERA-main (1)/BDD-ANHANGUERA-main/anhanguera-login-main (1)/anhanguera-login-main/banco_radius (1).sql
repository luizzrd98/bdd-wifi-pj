-- Criar banco
IF DB_ID('banco_radius') IS NULL
    CREATE DATABASE banco_radius;
GO

USE banco_radius;
GO

-- Tabela radcheck
IF OBJECT_ID('radcheck', 'U') IS NOT NULL
    DROP TABLE radcheck;

CREATE TABLE radcheck (
    id INT IDENTITY(1,1) NOT NULL,
    username VARCHAR(64) NOT NULL,
    attribute VARCHAR(64) NOT NULL,
    op VARCHAR(2) NOT NULL,
    value VARCHAR(253) NOT NULL,
    PRIMARY KEY (id)
);

-- Tabela conexoes
IF OBJECT_ID('conexoes', 'U') IS NOT NULL
    DROP TABLE conexoes;

CREATE TABLE conexoes (
    id INT IDENTITY(1,1) NOT NULL,
    user_id INT NOT NULL,
    ip_address VARCHAR(45) NULL,
    mac_address VARCHAR(17) NULL,
    data_inicio DATETIME NULL,
    data_fim DATETIME NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_conexoes_user FOREIGN KEY (user_id) REFERENCES radcheck(id)
);

-- Tabela logs_acesso
IF OBJECT_ID('logs_acesso', 'U') IS NOT NULL
    DROP TABLE logs_acesso;

CREATE TABLE logs_acesso (
    id INT IDENTITY(1,1) NOT NULL,
    user_id INT NOT NULL,
    ip_address VARCHAR(45) NULL,
    status_login VARCHAR(10) NULL,
    data_hora DATETIME NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_logs_user FOREIGN KEY (user_id) REFERENCES radcheck(id)
);