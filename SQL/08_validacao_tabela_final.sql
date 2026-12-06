
-- Projeto: IBGE_Analytics
-- Objetivo: Validar a integridade da tabela final.

USE IBGE_Analytics;
GO

-- 1. Quantidade total de municípios.

SELECT COUNT(*) AS Total_Municipios
FROM dbo.FT_Populacao_Municipios;
GO

-- 2. Verificação de municípios duplicados.

SELECT Municipio, UF, COUNT(*) AS Quantidade
FROM dbo.FT_Populacao_Municipios
GROUP BY Municipio, UF
HAVING COUNT(*) > 1;
GO

-- 3. Verificação de valores nulos.

SELECT COUNT(*) AS Total_Nulos
FROM dbo.FT_Populacao_Municipios
WHERE Municipio IS NULL 
OR UF IS NULL
OR Populacao_2010 IS NULL
OR Populacao_2022 IS NULL;
GO

-- 4. Verificação de populações negativas.

SELECT COUNT(*) AS Total_Populacoes_Negativas
FROM dbo.FT_Populacao_Municipios
WHERE Populacao_2010 < 0
OR Populacao_2022 < 0;
GO

-- 5. Indicadores gerais da população.

SELECT COUNT(*) AS Total_Municipios,
SUM(Populacao_2010) AS Populacao_2010,
SUM(Populacao_2022) AS Populacao_2022,
SUM(Populacao_2022 - Populacao_2010) AS Crescimento_Absoluto
FROM dbo.FT_Populacao_Municipios;
GO
