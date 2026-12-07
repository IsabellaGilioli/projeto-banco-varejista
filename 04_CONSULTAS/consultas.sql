
-- CONSULTA 1: Quantidade de lojas por cidade

SELECT
    cidade,
    COUNT(*) AS quantidade_lojas
FROM loja
WHERE tipo_loja = 'fisica'
GROUP BY cidade;


-- CONSULTA 2: Quantidade de pedidos em cada loja

SELECT
    l.nome AS loja,
    COUNT(p.id_pedido) AS quantidade_pedidos
FROM loja l
LEFT JOIN pedido p
    ON l.id_loja = p.id_loja
GROUP BY l.id_loja, l.nome;


-- CONSULTA 3: Produtos mais vendidos

SELECT
    pr.nome AS produto,
    SUM(ip.quantidade) AS total_vendido
FROM item_pedido ip
INNER JOIN produto pr
    ON ip.id_produto = pr.id_produto
GROUP BY pr.id_produto, pr.nome
ORDER BY total_vendido DESC;


-- CONSULTA 4: Quantidade de produtos oferecidos por loja

SELECT
    l.nome AS loja,
    COUNT(e.id_produto) AS quantidade_produtos
FROM loja l
LEFT JOIN estoque e
    ON l.id_loja = e.id_loja
GROUP BY l.id_loja, l.nome
ORDER BY quantidade_produtos DESC;
