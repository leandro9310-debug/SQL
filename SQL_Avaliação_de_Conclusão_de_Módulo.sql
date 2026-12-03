use vendas_lab2_db;
-- Tarefa 1. Obtenha todos os pedidos de produtos que custam mais de R$ 25, exibindo id_pedido, id_produto, quantidade e total:
SELECT pedidos.id_pedido, pedidos.id_produto, pedidos.quantidade, pedidos.total
FROM pedidos
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
WHERE produtos.preco > 25.00;
-- Tarefa 2. Liste cada cliente e a quantidade total de produtos solicitados, ordenados pela maior quantidade total:
SELECT clientes.nome_cliente,
    SUM(pedidos.quantidade) AS quantidade_total
FROM pedidos
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
GROUP BY clientes.id_cliente, clientes.nome_cliente
ORDER BY quantidade_total DESC;
-- Tarefa 3. Exiba o nome de cada produto, seu total de vendas e classifique-o como “Receita Alta” se o total de vendas exceder R$ 300, caso contrário, “Receita Baixa”:
SELECT produtos.nome_produto,
    SUM(pedidos.total) AS total_vendas,
    CASE WHEN SUM(pedidos.total) > 300.00 
    THEN 'Receita Alta'
	ELSE 'Receita Baixa'
    END AS categoria_receita
FROM pedidos
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
GROUP BY produtos.id_produto, produtos.nome_produto;
-- Tarefa 4. Encontre clientes que fizeram pelo menos dois pedidos em dezembro de 2023, com cada pedido totalizando mais de R$ 100. Exiba seus nomes e o número de pedidos qualificados:
SELECT clientes.nome_cliente,
	COUNT(pedidos.id_pedido) AS total_pedidos
FROM pedidos
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
WHERE pedidos.data_pedido >= '2023-12-01'
  AND pedidos.data_pedido < '2024-01-01'
  AND pedidos.total > 100.00
GROUP BY clientes.id_cliente, clientes.nome_cliente
HAVING COUNT(pedidos.id_pedido) >= 2;
-- Tarefa 5. Liste cada pedido com os três primeiros caracteres do nome do cliente, o nome do produto e o valor total do pedido:
SELECT pedidos.id_pedido,
LEFT(clientes.nome_cliente, 3) AS nome_cliente_abreviado, produtos.nome_produto, pedidos.total
FROM pedidos
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
ORDER BY produtos.nome_produto ASC, pedidos.id_pedido ASC;
-- Tarefa 6. Agrupe os pedidos pelo nome do produto, converta os nomes dos produtos para minúsculas e mostre a quantidade total pedida para cada produto, ordenando pelo nome do produto:
SELECT LOWER(produtos.nome_produto) AS nome_produto_minusculo,
	SUM(pedidos.quantidade) AS quantidade_total_pedida
FROM pedidos
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
GROUP BY produtos.id_produto, produtos.nome_produto
ORDER BY nome_produto_minusculo ASC;