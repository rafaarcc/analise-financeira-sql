-- ============================================================================
-- 03_orcado_x_realizado.sql
-- Comparação entre a receita orçada e a receita realizada.
-- Pergunta de negócio: em quais meses e categorias ficamos acima ou abaixo
-- do orçamento, e por quanto?
-- ============================================================================

-- Passo 1: calcular a receita realizada por mês e categoria.
-- Passo 2: juntar (JOIN) com o orçamento pelas mesmas chaves: mês e categoria.
-- Passo 3: calcular a variação em reais e em percentual.
WITH realizado AS (
    SELECT
        strftime('%Y-%m', data_venda)       AS mes,
        categoria,
        SUM(quantidade * preco_unitario)    AS receita_realizada
    FROM vendas
    GROUP BY strftime('%Y-%m', data_venda), categoria
)
SELECT
    o.mes,
    o.categoria,
    ROUND(o.receita_orcada, 2)                                   AS orcado,
    ROUND(COALESCE(r.receita_realizada, 0), 2)                   AS realizado,
    ROUND(COALESCE(r.receita_realizada, 0) - o.receita_orcada, 2) AS variacao_rs,
    ROUND(
        100.0 * (COALESCE(r.receita_realizada, 0) - o.receita_orcada)
              / o.receita_orcada, 1
    )                                                            AS variacao_pct
FROM orcamento AS o
LEFT JOIN realizado AS r
       ON r.mes = o.mes
      AND r.categoria = o.categoria
ORDER BY o.mes, o.categoria;

-- Resumo do ano por categoria.
-- COALESCE troca um valor vazio (NULL) por 0, para o cálculo não falhar.
WITH realizado AS (
    SELECT
        categoria,
        SUM(quantidade * preco_unitario) AS receita_realizada
    FROM vendas
    GROUP BY categoria
),
orcado AS (
    SELECT
        categoria,
        SUM(receita_orcada) AS receita_orcada
    FROM orcamento
    GROUP BY categoria
)
SELECT
    o.categoria,
    ROUND(o.receita_orcada, 2)                                        AS orcado_ano,
    ROUND(COALESCE(r.receita_realizada, 0), 2)                        AS realizado_ano,
    ROUND(COALESCE(r.receita_realizada, 0) - o.receita_orcada, 2)     AS variacao_rs,
    ROUND(
        100.0 * (COALESCE(r.receita_realizada, 0) - o.receita_orcada)
              / o.receita_orcada, 1
    )                                                                 AS variacao_pct
FROM orcado AS o
LEFT JOIN realizado AS r ON r.categoria = o.categoria
ORDER BY variacao_rs;
