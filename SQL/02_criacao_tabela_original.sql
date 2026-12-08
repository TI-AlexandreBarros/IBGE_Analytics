
-- Projeto: IBGE_Analytics
-- Objetivo: Documentar a importação dos dados originais
-- de população dos municípios brasileiros em 2022.
--
-- IMPORTANTE:
-- A tabela dbo.IBGE_Populacao_2022_Original
-- foi criada por meio do assistente Import Flat File
-- do SQL Server Management Studio (SSMS).
--
-- A estrutura abaixo representa as colunas importadas.

USE IBGE_Analytics;
GO

-- Estrutura da tabela original:
--
-- Municipio NVARCHAR(50) NOT NULL
-- UF NVARCHAR(50) NOT NULL
-- Populacao_2022 INT NOT NULL

-- Validação da quantidade de registros importados.

SELECT COUNT(*) AS Total_Registros
FROM dbo.IBGE_Populacao_2022_Original;
GO
