
-- Projeto: IBGE_Analytics
-- Objetivo: Criar a tabela para armazenar os dados originais
-- de população dos municípios brasileiros em 2022.

USE IBGE_Analytics;
GO

CREATE TABLE dbo.IBGE_Populacao_2022_Original
(
    Municipio NVARCHAR(50) NOT NULL,
    UF NVARCHAR(50) NOT NULL,
    Populacao_2022 INT NOT NULL
);
GO
