# Dicionário de dados

Um dicionário de dados explica o que cada coluna significa. Ele ajuda quem lê o projeto a entender os números sem precisar adivinhar.

Todos os dados são fictícios. Datas no formato `AAAA-MM-DD`. Valores monetários em reais (R$).

## clientes

| Coluna | Tipo | Descrição |
|---|---|---|
| `id_cliente` | inteiro | Identificador único do cliente |
| `nome` | texto | Nome fictício do cliente |
| `segmento` | texto | Varejo, Industria ou Servicos |
| `cidade` | texto | Cidade do cliente |

## vendas

| Coluna | Tipo | Descrição |
|---|---|---|
| `id_venda` | inteiro | Identificador único da venda |
| `data_venda` | texto | Data da venda |
| `id_cliente` | inteiro | Cliente da venda (liga com `clientes`) |
| `categoria` | texto | Produtos, Servicos ou Assinaturas |
| `quantidade` | inteiro | Unidades vendidas |
| `preco_unitario` | decimal | Preço de venda por unidade |
| `custo_unitario` | decimal | Custo por unidade |

Cálculos usados nas consultas:

- Receita da venda = `quantidade` x `preco_unitario`
- Custo da venda = `quantidade` x `custo_unitario`
- Margem bruta = receita - custo

## orcamento

| Coluna | Tipo | Descrição |
|---|---|---|
| `mes` | texto | Mês no formato `AAAA-MM` |
| `categoria` | texto | Mesma lista de categorias de `vendas` |
| `receita_orcada` | decimal | Receita planejada para o mês e a categoria |

## fornecedores

| Coluna | Tipo | Descrição |
|---|---|---|
| `id_fornecedor` | inteiro | Identificador único do fornecedor |
| `nome` | texto | Nome fictício do fornecedor |
| `categoria` | texto | Tipo de gasto (Aluguel, Marketing, Tecnologia etc.) |

## contas_pagar

| Coluna | Tipo | Descrição |
|---|---|---|
| `id_conta` | inteiro | Identificador único da conta |
| `id_fornecedor` | inteiro | Fornecedor (liga com `fornecedores`) |
| `data_emissao` | texto | Data de emissão da cobrança |
| `data_vencimento` | texto | Data de vencimento (30 dias após a emissão) |
| `data_pagamento` | texto | Data do pagamento. Vazia quando a conta está em aberto |
| `valor` | decimal | Valor da conta |
| `centro_custo` | texto | Centro de custo da despesa |

Data-base das análises de atraso: 31/12/2025.

## Relacionamentos

- `vendas.id_cliente` liga com `clientes.id_cliente`
- `contas_pagar.id_fornecedor` liga com `fornecedores.id_fornecedor`
- `orcamento` se relaciona com `vendas` pelo mês e pela categoria
