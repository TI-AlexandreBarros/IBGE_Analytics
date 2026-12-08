# Scripts SQL

Esta pasta reúne os scripts SQL desenvolvidos durante o projeto **IBGE_Analytics**.

Os scripts documentam as etapas de preparação, importação, tratamento, validação e consolidação dos dados populacionais dos municípios da Região Sudeste entre 2010 e 2022.

## Organização dos scripts

| Arquivo | Descrição |
|---|---|
| `01_criacao_banco_dados.sql` | Criação e seleção do banco de dados |
| `02_criacao_tabela_original.sql` | Documentação da importação dos dados originais de 2022 |
| `03_carga_stg_populacao_2022.sql` | Criação da tabela de preparação e transferência dos dados |
| `04_populacao_sudeste_2022.sql` | Seleção dos municípios da Região Sudeste |
| `05_variacao_populacional_2010_2022.sql` | Documentação da importação e validação da variação populacional |
| `06_calculo_populacao_2010.sql` | Cálculo da população municipal de 2010 |
| `07_criacao_tabela_final.sql` | Consolidação dos dados de 2010 e 2022 |
| `08_validacao_tabela_final.sql` | Validação da integridade e dos indicadores da tabela final |

## Observações sobre a importação

Os arquivos originais do IBGE foram importados utilizando o assistente **Import Flat File** do SQL Server Management Studio (SSMS).

Os scripts 02 e 05 documentam essas importações e suas estruturas, sem reproduzir comandos de criação das tabelas que foram geradas pelo assistente.

## Banco de dados

**Nome:** `IBGE_Analytics`

**SGBD:** Microsoft SQL Server

**Ferramenta:** SQL Server Management Studio (SSMS)

## Resultado da preparação

A tabela final `dbo.FT_Populacao_Municipios` contém 1.668 municípios da Região Sudeste, com dados populacionais de 2010 e 2022.

A preparação da base permitiu calcular um crescimento populacional absoluto de 4.475.703 habitantes no período analisado.
