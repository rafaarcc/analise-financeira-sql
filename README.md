# Análise Financeira com SQL

Consultas em SQL para responder perguntas de Controladoria e FP&A: receita e margem, orçado x realizado, contas a pagar em atraso e concentração de clientes.

> **Aviso:** todos os dados deste repositório são fictícios e foram criados apenas para estudo. Nenhum nome, valor ou data representa empresas ou pessoas reais.

## Problema de negócio

A área financeira de uma empresa comercial fictícia precisa responder, com dados de 2025:

1. Como a receita e a margem bruta evoluíram mês a mês?
2. Onde o resultado ficou acima ou abaixo do orçamento?
3. Quanto há de contas a pagar vencidas e quais fornecedores concentram os atrasos?
4. Quais clientes mais contribuem para a receita e qual o grau de concentração?

## Dados

Cinco tabelas em CSV, na pasta `dados/`, geradas pelo script `scripts/gerar_dados.py` com semente fixa (os dados saem sempre iguais).

| Tabela | Conteúdo | Linhas |
|---|---|---|
| `clientes` | Cadastro de clientes, com segmento e cidade | 20 |
| `vendas` | Vendas de 2025, com quantidade, preço e custo unitário | 404 |
| `orcamento` | Receita orçada por mês e categoria | 36 |
| `fornecedores` | Cadastro de fornecedores | 10 |
| `contas_pagar` | Contas a pagar, com vencimento e pagamento | 180 |

O significado de cada coluna está em [`docs/dicionario-de-dados.md`](docs/dicionario-de-dados.md).

## Ferramentas

- SQL (dialeto SQLite)
- [DB Browser for SQLite](https://sqlitebrowser.org/), gratuito e sem instalação de servidor
- Python 3 (opcional, apenas para gerar os dados)

## Como reproduzir

1. Instale o DB Browser for SQLite.
2. Abra o programa e crie um banco novo (New Database), por exemplo `financeiro.db`.
3. Em Execute SQL, abra e execute o arquivo `sql/00_criar_tabelas.sql`.
4. Importe cada CSV da pasta `dados/` em File, Import, Table from CSV file. Escolha a tabela de mesmo nome, marque Column names in first line e confirme.
5. Abra e execute, na ordem, os arquivos `sql/01_...` a `sql/05_...`. Cada arquivo tem comentários explicando cada comando.

Se quiser gerar os dados de novo: `python scripts/gerar_dados.py`.

## Estrutura do repositório

```text
analise-financeira-sql/
├── README.md
├── LICENSE
├── dados/                       arquivos CSV fictícios
├── docs/
│   └── dicionario-de-dados.md
├── scripts/
│   └── gerar_dados.py
└── sql/
    ├── 00_criar_tabelas.sql
    ├── 01_consultas_basicas.sql
    ├── 02_receita_mensal.sql
    ├── 03_orcado_x_realizado.sql
    ├── 04_contas_a_pagar.sql
    └── 05_ranking_de_clientes.sql
```

## Principais resultados

Resultados obtidos com os dados fictícios gerados pela semente 42.

| Indicador | Valor |
|---|---|
| Receita total de 2025 | R$ 1.273.941,29 |
| Receita orçada de 2025 | R$ 1.285.900,00 |
| Variação contra o orçamento | - R$ 11.958,71 (- 0,9%) |
| Margem bruta do ano | 50,6% |
| Contas vencidas e não pagas em 31/12/2025 | 27 contas, R$ 217.112,58 |

Receita por categoria contra o orçamento:

| Categoria | Orçado | Realizado | Variação |
|---|---|---|---|
| Serviços | R$ 633.500,00 | R$ 622.921,45 | - 1,7% |
| Produtos | R$ 530.900,00 | R$ 526.999,41 | - 0,7% |
| Assinaturas | R$ 121.500,00 | R$ 124.020,43 | + 2,1% |

Leitura: o ano fechou perto do orçado, com Serviços como principal fonte de desvio negativo em reais e Assinaturas acima do plano. Em contas a pagar, as 27 contas vencidas se distribuem em três faixas de atraso (10 contas de 1 a 30 dias, 8 de 31 a 60 e 9 com mais de 60 dias), e a consulta 3 do arquivo `04_contas_a_pagar.sql` mostra quais fornecedores mais recebem com atraso.

## Habilidades demonstradas

`SELECT`, `WHERE`, `ORDER BY`, `GROUP BY`, `JOIN`, `CASE`, `COALESCE`, expressões de tabela (`WITH`), funções de janela (`LAG`, `RANK`, `SUM() OVER`) e cálculo de indicadores financeiros.

## Próximos passos

- Conectar estas consultas a um dashboard em Power BI.
- Reproduzir as análises em Python com pandas.

## Autora

**Rafaela Campos** | Finanças, Controladoria e Data Analytics
[LinkedIn](https://www.linkedin.com/in/rafaela-campos-2839582aa)

## Licença

Distribuído sob a licença MIT. Veja o arquivo [LICENSE](LICENSE).
