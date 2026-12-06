
-- Projeto: IBGE_Analytics
-- Objetivo: Carregar os dados da tabela original
-- para a tabela de preparação STG_Populacao_2022.

USE IBGE_Analytics;
GO

CREATE TABLE dbo.STG_Populacao_2022
(
    Municipio VARCHAR(150),
    UF CHAR(2),
    Populacao_2022 INT
);
GO

-- Transferência dos registros da tabela original.

INSERT INTO dbo.STG_Populacao_2022
    (Municipio, UF, Populacao_2022)
SELECT
    Municipio,
    UF,
    Populacao_2022
FROM dbo.IBGE_Populacao_2022_Original;
GO
