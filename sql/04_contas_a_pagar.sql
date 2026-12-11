-- ============================================================================
-- 04_contas_a_pagar.sql
-- Atrasos e contas em aberto.
-- Pergunta de negócio: quanto temos vencido e não pago, e quais fornecedores
-- concentram os atrasos?
-- Data-base da análise: 2025-12-31 (fixa, para o resultado ser sempre igual).
-- ============================================================================

-- 1) Contas em aberto e vencidas na data-base, com dias de atraso.
--    julianday converte uma data em número, então a subtração dá dias.
--    Conta em aberto = sem data de pagamento (vazia ou NULL).
SELECT
    c.id_conta,
    f.nome                                        AS fornecedor,
    c.data_vencimento,
    c.valor,
    CAST(julianday('2025-12-31') - julianday(c.data_vencimento) AS INTEGER) AS dias_em_atraso
FROM contas_pagar AS c
JOIN fornecedores AS f ON f.id_fornecedor = c.id_fornecedor
WHERE (c.data_pagamento IS NULL OR c.data_pagamento = '')
  AND c.data_vencimento < '2025-12-31'
ORDER BY dias_em_atraso DESC;

-- 2) Valor em aberto por faixa de atraso (aging).
--    CASE funciona como um "se... então..." dentro do SQL.
WITH em_aberto AS (
    SELECT
        valor,
        CAST(julianday('2025-12-31') - julianday(data_vencimento) AS INTEGER) AS dias
    FROM contas_pagar
    WHERE (data_pagamento IS NULL OR data_pagamento = '')
      AND data_vencimento < '2025-12-31'
)
SELECT
    CASE
        WHEN dias <= 30 THEN '1 a 30 dias'
        WHEN dias <= 60 THEN '31 a 60 dias'
        ELSE 'mais de 60 dias'
    END                         AS faixa_de_atraso,
    COUNT(*)                    AS qtd_contas,
    ROUND(SUM(valor), 2)        AS valor_em_aberto
FROM em_aberto
GROUP BY faixa_de_atraso
ORDER BY MIN(dias);

-- 3) Contas pagas com atraso, por fornecedor.
--    Pagou depois do vencimento = data_pagamento > data_vencimento.
SELECT
    f.nome                                                        AS fornecedor,
    COUNT(*)                                                      AS contas_pagas_com_atraso,
    ROUND(AVG(julianday(c.data_pagamento) - julianday(c.data_vencimento)), 1) AS atraso_medio_dias,
    ROUND(SUM(c.valor), 2)                                        AS valor_total
FROM contas_pagar AS c
JOIN fornecedores AS f ON f.id_fornecedor = c.id_fornecedor
WHERE c.data_pagamento IS NOT NULL
  AND c.data_pagamento <> ''
  AND c.data_pagamento > c.data_vencimento
GROUP BY f.nome
ORDER BY contas_pagas_com_atraso DESC, valor_total DESC;
