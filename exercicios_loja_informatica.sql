USE loja_informatica;
SELECT * FROM categorias;
SELECT * FROM cidades;
SELECT * FROM clientes;
SELECT * FROM facturas;
SELECT * FROM linhas_de_factura;
SELECT * FROM produtos;


-- qual a cidade com o codigo postal correspondente a 8500
SELECT cidade FROM cidades WHERE cod_postal = '8500';

-- o preco do produto mais caro
SELECT designacao, preco FROM produtos ORDER BY preco DESC LIMIT 1;

-- todos os produtos da categoria 2
SELECT * 
FROM categorias c
JOIN produtos p ON c.id = p.id_categoria
WHERE c.id = 2;

-- todos os clientes com Oliveira no nome
SELECT * FROM clientes WHERE nome LIKE '%Oliveira%';

-- todos os produtos existentes com a respectiva categoria
SELECT p.designacao, c.designacao
FROM categorias c
JOIN produtos p ON c.id = p.id_categoria;

-- numero de faturas por cada cliente
SELECT c.nome, COUNT(f.id) AS numero_de_faturas
FROM clientes c 
JOIN facturas f ON c.id = f.id_cliente
GROUP BY c.id, c.nome;

-- os 5 produtos mais caros
SELECT * FROM produtos ORDER BY preco DESC LIMIT 5;

-- todos os produtos comprados pelo cliente 5
SELECT * 
FROM clientes c
JOIN facturas f ON c.id = f.id_cliente
JOIN linhas_de_factura ldf ON f.id = ldf.id_factura
JOIN produtos p ON ldf.id_produto = p.id
WHERE c.id = 5;

-- todos os produtos da categoria 2 comprados pelo cliente 5
SELECT *
FROM clientes c
JOIN facturas f ON c.id = f.id_cliente
JOIN linhas_de_factura ldf ON f.id = ldf.id_factura
JOIN produtos p ON ldf.id_produto = p.id
WHERE c.id = 5 AND p.id_categoria = 2;

-- o dinheiro total gasto por cada cliente
SELECT c.id, c.nome, ROUND(SUM(ldf.valor)) AS total_gasto
FROM clientes c
JOIN facturas f ON c.id = f.id_cliente
JOIN linhas_de_factura ldf ON f.id = ldf.id_factura
GROUP BY c.id, c.nome;

-- a cidade que da mais lucro
SELECT cid.cidade, ROUND(SUM(ldf.valor)) AS total_lucro
FROM clientes c
JOIN facturas f ON c.id = f.id_cliente
JOIN linhas_de_factura ldf ON f.id = ldf.id_factura
JOIN cidades cid ON c.cod_postal = cid.cod_postal
GROUP BY cid.cidade
ORDER BY total_lucro DESC
LIMIT 1;

-- os 10 produtos mais vendidos
SELECT p.id, p.designacao, SUM(ldf.quantidade) AS total_vendido
FROM produtos p
JOIN linhas_de_factura ldf ON p.id = ldf.id_produto
GROUP BY p.id, p.designacao
ORDER BY total_vendido DESC 
LIMIT 10;

-- a data e valor pago de cada factura
SELECT f.id, f.data, ROUND(SUM(ldf.valor)) AS valor_total
FROM facturas f
JOIN linhas_de_factura ldf ON f.id = ldf.id_factura
GROUP BY f.id, f.data;

-- a media dos precos por categoria
SELECT c.designacao, ROUND(AVG(p.preco)) AS preco_medio
FROM categorias c
JOIN produtos p ON c.id = p.id_categoria
GROUP BY c.id, c.designacao;

-- as facturas com menos de 5 produtos
SELECT f.id, COUNT(ldf.id_produto) AS numero_de_produtos
FROM linhas_de_factura ldf
JOIN facturas f ON f.id = ldf.id_factura
GROUP BY f.id
HAVING numero_de_produtos < 5;

-- os productos que possuem RAM na designacao
SELECT * FROM produtos WHERE designacao LIKE '%RAM%';
