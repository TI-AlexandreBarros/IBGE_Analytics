
-- Projeto: IBGE_Analytics
-- Objetivo: Documentar a estrutura e as validações
-- da tabela de variação populacional de 2010 a 2022.

USE IBGE_Analytics;
GO

-- Estrutura utilizada na importação dos dados.

CREATE TABLE dbo.STG_Variacao_2010_2022
(
    Municipio NVARCHAR(50) NOT NULL,
    UF NVARCHAR(50) NOT NULL,
    Variacao_2010_2022 INT NOT NULL
);
GO

-- Validação da quantidade de registros.

SELECT COUNT(*) AS Total_Registros
FROM dbo.STG_Variacao_2010_2022;
GO

-- Verificação de variações negativas.

SELECT COUNT(*) AS Total_Variacoes_Negativas
FROM dbo.STG_Variacao_2010_2022
WHERE Variacao_2010_2022 < 0;
GO
