# IBGE_Analytics
Projeto de análise do crescimento populacional dos municípios da Região Sudeste entre 2010 e 2022, utilizando SQL Server e dados do IBGE.

## Sobre o projeto

Este projeto tem como objetivo analisar a evolução populacional dos municípios da Região Sudeste do Brasil, comparando os dados dos anos de 2010 e 2022.

A análise contempla os estados do Espírito Santo (ES), Minas Gerais (MG), Rio de Janeiro (RJ) e São Paulo (SP).

O desenvolvimento envolve a organização, o tratamento, a integração e a validação dos dados utilizando SQL Server, com o objetivo de identificar o crescimento populacional absoluto e percentual dos municípios e da região.

## Tecnologias utilizadas

- **SQL Server:** armazenamento, tratamento, integração e validação dos dados.
- **SQL Server Management Studio (SSMS):** execução dos comandos SQL e gerenciamento do banco de dados.
- **Microsoft Excel:** apoio na preparação e conferência dos arquivos de dados.
- **GitHub:** versionamento e documentação do projeto.

## Fonte dos dados

Os dados utilizados neste projeto foram obtidos por meio do Instituto Brasileiro de Geografia e Estatística (IBGE).

Foram utilizadas duas bases de dados:

- **População dos municípios em 2022:** contém os valores populacionais dos municípios brasileiros, conforme os dados do Censo Demográfico de 2022.
- **Variação populacional absoluta (2010–2022):** contém a diferença absoluta da população municipal entre os Censos de 2010 e 2022.

A população de 2010 foi reconstruída por meio da seguinte operação:

**População 2010 = População 2022 − Variação populacional (2010–2022)**

Os valores negativos de variação foram preservados, pois representam municípios que apresentaram redução populacional no período.

## Abrangência da análise

O projeto contempla os municípios dos quatro estados que compõem a Região Sudeste do Brasil:

| Estado | Sigla |
|---|---|
| Espírito Santo | ES |
| Minas Gerais | MG |
| Rio de Janeiro | RJ |
| São Paulo | SP |

**Total de municípios analisados:** 1.668.

**Período de comparação:** 2010 a 2022.
