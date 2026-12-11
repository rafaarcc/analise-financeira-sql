-- ============================================================================
-- 05_ranking_de_clientes.sql
-- Ranking de clientes por receita e concentração.
-- Pergunta de negócio: quais clientes mais contribuem para a receita e
-- quanto da receita está concentrada neles?
-- ============================================================================

-- Receita por cliente, participação no total e ranking.
-- RANK() numera as linhas segundo uma ordem; SUM(...) OVER () calcula o
-- total geral sem precisar agrupar de novo.
WITH receita_cliente AS (
    SELECT
        c.id_cliente,
        c.nome,
        c.segmento,
        SUM(v.quantidade * v.preco_unitario) AS receita
    FROM vendas AS v
    JOIN clientes AS c ON c.id_cliente = v.id_cliente
    GROUP BY c.id_cliente, c.nome, c.segmento
)
SELECT
    RANK() OVER (ORDER BY receita DESC)                          AS posicao,
    nome,
    segmento,
    ROUND(receita, 2)                                            AS receita,
    ROUND(100.0 * receita / SUM(receita) OVER (), 1)             AS participacao_pct,
    ROUND(100.0 * SUM(receita) OVER (ORDER BY receita DESC
                                     ROWS UNBOUNDED PRECEDING)
                / SUM(receita) OVER (), 1)                       AS participacao_acumulada_pct
FROM receita_cliente
ORDER BY posicao;

-- Receita por segmento de cliente.
SELECT
    c.segmento,
    COUNT(DISTINCT c.id_cliente)                 AS qtd_clientes,
    ROUND(SUM(v.quantidade * v.preco_unitario), 2) AS receita
FROM vendas AS v
JOIN clientes AS c ON c.id_cliente = v.id_cliente
GROUP BY c.segmento
ORDER BY receita DESC;
