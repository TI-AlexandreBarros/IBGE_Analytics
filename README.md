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

## Estrutura do banco de dados

O banco de dados utilizado no projeto foi denominado `IBGE_Analytics`.

Foram criadas seis tabelas para organizar as etapas de armazenamento, preparação, tratamento e consolidação dos dados.

| Tabela | Finalidade |
|---|---|
| `IBGE_Populacao_2022_Original` | Armazenar os dados originais de população de 2022. |
| `STG_Populacao_2022` | Armazenar os dados de população de 2022 em estrutura de preparação. |
| `STG_Variacao_2010_2022` | Armazenar os dados de variação populacional entre 2010 e 2022. |
| `STG_Populacao_Sudeste_2022` | Armazenar os dados de 2022 filtrados para os estados do Sudeste. |
| `STG_Populacao_Sudeste_2010` | Armazenar a população de 2010 calculada para os municípios do Sudeste. |
| `FT_Populacao_Municipios` | Consolidar os dados de população de 2010 e 2022 para análise. |

A tabela `FT_Populacao_Municipios` representa a base final utilizada nas análises, contendo município, UF, população de 2010 e população de 2022.

## Tratamento e validação dos dados

Durante a preparação da base, foram realizadas as seguintes etapas:

1. Importação dos dados originais de população de 2022.
2. Transferência dos dados para uma tabela de preparação (`STG_Populacao_2022`).
3. Importação da base de variação populacional entre 2010 e 2022.
4. Verificação de registros duplicados utilizando município e UF como chave de identificação.
5. Verificação de valores nulos e inconsistências nos dados.
6. Filtragem dos municípios pertencentes à Região Sudeste.
7. Cálculo da população de 2010 a partir dos dados de 2022 e da variação populacional.
8. Integração das informações de 2010 e 2022 na tabela final `FT_Populacao_Municipios`.

### Validações realizadas

- 5.570 registros na base nacional de população de 2022.
- 5.570 registros na base nacional de variação populacional.
- 5.570 combinações únicas de município e UF na base de variação.
- 1.668 municípios na base consolidada da Região Sudeste.
- Nenhum valor nulo nas colunas de população da tabela final.
- Nenhuma população negativa na tabela final.

Os valores negativos da variação populacional foram mantidos, pois representam reduções reais de população entre os dois censos.

## Resultados gerais

A análise consolidada dos municípios da Região Sudeste apresentou os seguintes resultados:

| Indicador | Resultado |
|---|---:|
| Total de municípios | 1.668 |
| População em 2010 | 80.364.410 |
| População em 2022 | 84.840.113 |
| Crescimento absoluto | 4.475.703 |
| Crescimento percentual | 5,57% |

### Análise inicial

Entre 2010 e 2022, a Região Sudeste apresentou crescimento populacional absoluto de 4.475.703 habitantes, equivalente a aproximadamente 5,57% em relação à população de 2010.

Esses resultados representam o panorama geral da região e servirão como referência para análises mais detalhadas por estado e município.

## Consultas SQL

O SQL Server foi utilizado para realizar consultas e extrações de dados com o objetivo de validar as informações e produzir indicadores populacionais.

As consultas do projeto contemplam:

- Contagem de municípios analisados.
- Soma da população em 2010 e 2022.
- Cálculo do crescimento populacional absoluto.
- Cálculo do crescimento populacional percentual.
- Comparação dos indicadores entre os estados da Região Sudeste.
- Identificação dos municípios com maior crescimento e redução populacional.

As consultas foram desenvolvidas utilizando recursos SQL, como:

- `SELECT`
- `WHERE`
- `GROUP BY`
- `ORDER BY`
- `JOIN`
- `COUNT()`
- `SUM()`
- `CAST()`

## Resultados por estado — População em 2022

A distribuição populacional dos municípios analisados por estado apresentou os seguintes resultados:

| Estado | Municípios | População em 2022 |
|---|---:|---:|
| Espírito Santo (ES) | 78 | 3.833.712 |
| Minas Gerais (MG) | 853 | 20.539.989 |
| Rio de Janeiro (RJ) | 92 | 16.055.174 |
| São Paulo (SP) | 645 | 44.411.238 |
| **Total** | **1.668** | **84.840.113** |

Os resultados demonstram a distribuição da população entre os quatro estados da Região Sudeste, permitindo comparar a participação de cada estado no total populacional regional.

## Metodologia de cálculo

### População de 2010

A população de 2010 foi calculada utilizando a população de 2022 e a variação populacional absoluta informada pelo IBGE.

**Fórmula:**

`População 2010 = População 2022 - Variação populacional (2010–2022)`

### Crescimento populacional absoluto

Representa a diferença entre a população de 2022 e a população de 2010.

**Fórmula:**

`Crescimento absoluto = População 2022 - População 2010`

### Crescimento populacional percentual

Representa a variação percentual da população entre os dois períodos, considerando 2010 como base de comparação.

**Fórmula:**

`Crescimento percentual = ((População 2022 / População 2010) - 1) × 100`

Os cálculos foram realizados considerando os valores populacionais consolidados dos municípios analisados.

## Status do projeto

<escape>### </escape>Etapas concluídas

- [x] Coleta e importação dos dados do IBGE.
- [x] Criação e organização das tabelas no SQL Server.
- [x] Tratamento e validação dos dados.
- [x] Consolidação da população municipal de 2010 e 2022.
- [x] Cálculo dos indicadores gerais da Região Sudeste.
- [x] Documentação inicial do projeto no GitHub.

<escape>### </escape>Próximas etapas

- [ ] Desenvolver consultas SQL para análise por estado e município.
- [ ] Identificar municípios com maior crescimento e redução populacional.
- [ ] Construir dashboard interativo no Power BI.
- [ ] Documentar as consultas e os resultados das análises.
- [ ] Publicar os arquivos finais no GitHub.
