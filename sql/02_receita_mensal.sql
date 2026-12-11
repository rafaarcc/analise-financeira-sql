-- ============================================================================
-- 02_receita_mensal.sql
-- Receita, custo e margem bruta por mês.
-- Pergunta de negócio: como a receita e a margem evoluíram ao longo do ano?
-- ============================================================================

-- strftime('%Y-%m', data_venda) transforma '2025-03-17' em '2025-03' (ano-mês).
-- Margem bruta = receita - custo.
-- Margem bruta % = margem bruta / receita.
SELECT
    strftime('%Y-%m', data_venda)                              AS mes,
    ROUND(SUM(quantidade * preco_unitario), 2)                 AS receita,
    ROUND(SUM(quantidade * custo_unitario), 2)                 AS custo,
    ROUND(SUM(quantidade * (preco_unitario - custo_unitario)), 2) AS margem_bruta,
    ROUND(
        100.0 * SUM(quantidade * (preco_unitario - custo_unitario))
              / SUM(quantidade * preco_unitario), 1
    )                                                          AS margem_bruta_pct
FROM vendas
GROUP BY strftime('%Y-%m', data_venda)
ORDER BY mes;

-- Variação da receita contra o mês anterior.
-- A função LAG olha para a linha de cima (o mês anterior).
-- WITH cria uma tabela temporária com nome, para deixar a consulta mais legível.
WITH receita_mensal AS (
    SELECT
        strftime('%Y-%m', data_venda)          AS mes,
        SUM(quantidade * preco_unitario)       AS receita
    FROM vendas
    GROUP BY strftime('%Y-%m', data_venda)
)
SELECT
    mes,
    ROUND(receita, 2)                                         AS receita,
    ROUND(LAG(receita) OVER (ORDER BY mes), 2)                AS receita_mes_anterior,
    ROUND(
        100.0 * (receita - LAG(receita) OVER (ORDER BY mes))
              / LAG(receita) OVER (ORDER BY mes), 1
    )                                                         AS variacao_pct
FROM receita_mensal
ORDER BY mes;
