
-- Projeto: IBGE_Analytics
-- Objetivo: Selecionar os municípios da Região Sudeste
-- com base nos dados populacionais de 2022.

USE IBGE_Analytics;
GO

SELECT
    Municipio,
    UF,
    Populacao_2022
INTO dbo.STG_Populacao_Sudeste_2022
FROM dbo.STG_Populacao_2022
WHERE UF IN ('ES', 'MG', 'RJ', 'SP');
GO
