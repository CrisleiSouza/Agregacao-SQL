USE locadora

SELECT * FROM cliente
SELECT * FROM dvd
SELECT * FROM estrela
SELECT * FROM filme
SELECT * FROM filme_estrela
SELECT * FROM locacao

-- Consultar, num_cadastro do cliente, nome do cliente, titulo do filme, data_fabricação do dvd,
-- valor da locação, dos dvds que tem a maior data de fabricação dentre todos os cadastrados.
SELECT cli.num_cadastro, cli.nome, fil.titulo, dvd.data_fabricacao, loc.valor
FROM cliente cli INNER JOIN locacao loc
ON cli.num_cadastro = loc.cliente_num_cadastro
INNER JOIN dvd
ON loc.dvd_num = dvd.num
INNER JOIN filme fil
ON dvd.filme_id = fil.id
WHERE dvd.data_fabricacao IN (
							SELECT MAX(data_fabricacao)
							FROM dvd INNER JOIN locacao loc
							ON loc.dvd_num = dvd.num
							)

-- Consultar Consultar, num_cadastro do cliente, nome do cliente, data de locação
-- (Formato DD/MM/AAAA) e a quantidade de DVD's alugados por cliente (Chamar essa
-- coluna de qtd), por data de locação
SELECT cli.num_cadastro, cli.nome,
								CONVERT(CHAR(10), loc.data_locacao, 103) AS data_locacao,
								COUNT(dvd.num) AS qtd
FROM cliente cli INNER JOIN locacao loc
ON cli.num_cadastro = loc.cliente_num_cadastro
INNER JOIN dvd
ON loc.dvd_num = dvd.num
GROUP BY cli.num_cadastro, cli.nome, loc.data_locacao
ORDER BY loc.data_locacao 

-- Consultar, num_cadastro do cliente, nome do cliente, data de locação
-- (Formato DD/MM/AAAA) e a valor total de todos os dvd ́s alugados (Chamar essa
-- coluna de valor_total), por data de locação

SELECT cli.num_cadastro, cli.nome, 
								CONVERT (CHAR(10), loc.data_locacao, 103) AS data_locacao,
								SUM(loc.valor) AS valor_total
FROM cliente cli INNER JOIN locacao loc
ON cli.num_cadastro = loc.cliente_num_cadastro
GROUP BY cli.num_cadastro, cli.nome, loc.data_locacao, loc.valor
ORDER BY data_locacao

-- Consultar, num_cadastro do cliente, nome do cliente, Endereço
-- concatenado de logradouro e numero como Endereco, data de locação (Formato
-- DD/MM/AAAA) dos clientes que alugaram mais de 2 filmes simultaneamente

SELECT cli.num_cadastro, cli.nome, 
								(cli.logradouro + ', ' + CAST(cli.num AS CHAR(5))) AS endereco,
								CONVERT (CHAR(10), loc.data_locacao, 103) AS data_locacao
FROM cliente cli INNER JOIN locacao loc
ON cli.num_cadastro = loc.cliente_num_cadastro
GROUP BY loc.data_locacao, cli.num_cadastro, cli.nome, cli.logradouro, cli.num
HAVING COUNT(loc.dvd_num) > 2