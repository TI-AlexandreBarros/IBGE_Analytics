
-- Projeto: IBGE_Analytics
-- Objetivo: Calcular a população de 2010 dos municípios
-- da Região Sudeste.

USE IBGE_Analytics;
GO

SELECT
    P.Municipio,
    P.UF,
    P.Populacao_2022 - V.Variacao_2010_2022
        AS Populacao_2010
INTO dbo.STG_Populacao_Sudeste_2010
FROM dbo.STG_Populacao_Sudeste_2022 P
INNER JOIN dbo.STG_Variacao_2010_2022 V
    ON P.Municipio = V.Municipio
    AND P.UF = V.UF;
GO
