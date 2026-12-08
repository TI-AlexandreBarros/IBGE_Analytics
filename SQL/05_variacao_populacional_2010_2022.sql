
-- Projeto: IBGE_Analytics
-- Objetivo: Documentar a estrutura e validar os dados
-- de variação populacional entre 2010 e 2022.
--
-- IMPORTANTE:
-- A tabela dbo.STG_Variacao_2010_2022 foi criada
-- por meio do assistente Import Flat File do SSMS.
-- Portanto, a estrutura abaixo é apenas uma referência.
-- Não executar este CREATE TABLE se a tabela já existir.

USE IBGE_Analytics;
GO

-- Estrutura de referência da tabela importada.

-- Municipio NVARCHAR(50) NOT NULL
-- UF NVARCHAR(50) NOT NULL
-- Variacao_2010_2022 INT NOT NULL

-- Validação da quantidade de registros.

SELECT COUNT(*) AS Total_Registros
FROM dbo.STG_Variacao_2010_2022;
GO

-- Verificação de variações negativas.

SELECT COUNT(*) AS Total_Variacoes_Negativas
FROM dbo.STG_Variacao_2010_2022
WHERE Variacao_2010_2022 < 0;
GO

-- Verificação de valores nulos.

SELECT COUNT(*) AS Total_Variacoes_Nulas
FROM dbo.STG_Variacao_2010_2022
WHERE Variacao_2010_2022 IS NULL;
GO
