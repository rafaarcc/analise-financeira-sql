-- ============================================================================
-- 01_consultas_basicas.sql
-- Primeiros comandos: SELECT, WHERE, ORDER BY, COUNT e SUM.
-- Pergunta de negócio: qual é o tamanho da nossa base de vendas?
-- ============================================================================

-- 1) Ver as 10 primeiras vendas.
--    SELECT escolhe as colunas, FROM diz de qual tabela, LIMIT limita as linhas.
SELECT *
FROM vendas
LIMIT 10;

-- 2) Quantas vendas existem no ano?
SELECT COUNT(*) AS total_de_vendas
FROM vendas;

-- 3) Vendas da categoria "Servicos", da mais recente para a mais antiga.
--    WHERE filtra as linhas; ORDER BY ordena; DESC = ordem decrescente.
SELECT id_venda, data_venda, id_cliente, quantidade, preco_unitario
FROM vendas
WHERE categoria = 'Servicos'
ORDER BY data_venda DESC;

-- 4) Receita total do ano.
--    Receita de uma venda = quantidade x preço unitário.
SELECT ROUND(SUM(quantidade * preco_unitario), 2) AS receita_total
FROM vendas;

-- 5) Receita por categoria, da maior para a menor.
--    GROUP BY agrupa as linhas para somar dentro de cada grupo.
SELECT
    categoria,
    ROUND(SUM(quantidade * preco_unitario), 2) AS receita
FROM vendas
GROUP BY categoria
ORDER BY receita DESC;
