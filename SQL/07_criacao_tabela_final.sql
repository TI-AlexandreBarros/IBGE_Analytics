
-- Projeto: IBGE_Analytics
-- Objetivo: Consolidar os dados populacionais de 2010 e 2022.

USE IBGE_Analytics;
GO

SELECT
    P22.Municipio,
    P22.UF,
    P10.Populacao_2010,
    P22.Populacao_2022
INTO dbo.FT_Populacao_Municipios
FROM dbo.STG_Populacao_Sudeste_2022 P22
INNER JOIN dbo.STG_Populacao_Sudeste_2010 P10
    ON P22.Municipio = P10.Municipio
    AND P22.UF = P10.UF;
GO
