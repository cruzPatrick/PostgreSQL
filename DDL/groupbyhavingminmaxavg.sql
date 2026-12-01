-- Interseção (INTERSECT): Listar o ID e o nome dos clientes que tiveram pedidos 'fechado' e também pedidos 'cancelado'.
select c.idcliente, nomecliente 
from cliente c join  pedido p on c.idcliente = p.idcliente
where p.situacao = 'fechado'
intersect
select c.idcliente, nomecliente
from cliente c join  pedido p on c.idcliente = p.idcliente
where p.situacao = 'cancelado';

-- União mantendo duplicatas (UNION ALL): Listar o nome dos clientes que têm pedidos 'fechado' juntando com os que têm pedidos 'cancelado'.

select c.idcliente, nomecliente
from cliente c join pedido p on c.idcliente = p.idcliente
where situacao = 'fechado'
union all
select c.idcliente, nomecliente
from cliente c join pedido p on c.idcliente = p.idcliente
where situacao= 'cancelado';

-- Diferença (EXCEPT): Listar o nome dos clientes que tiveram pedidos 'fechado', exceto aqueles que também tiveram algum pedido 'cancelado'.

select c.idcliente, nomecliente
from cliente c join pedido p on c.idcliente = p.idcliente
where situacao = 'fechado'
except
select c.idcliente, nomecliente
from cliente c join pedido p on c.idcliente = p.idcliente
where situacao = 'cancelado';

--Ordenação (ORDER BY):
--Listar o nome dos itens ordenados alfabeticamente.
select nome_item
from item_consumo
order by nome_item;

-- Listar categoria e nome do item, ordenando primeiro por categoria e depois por nome.
select categoria, nome_item
from item_consumo
order by categoria, nome_item;

-- Listar nome do item e preço unitário do maior para o menor (DESC).
select nome_item, preco_unit
from item_consumo
order by preco_unit desc;

-- Listar nome e preço apenas das bebidas, ordenadas do maior para o menor preço.
select nome_item, preco_unit
from item_consumo
where categoria = 'bebida'
order by preco_unit desc;

-- Concatenação e Projeção Generalizada:
-- Juntar (||) o nome do item com um espaço e a descrição, dando um apelido (AS) para a coluna gerada.
select nome_item || ' ' || descricao as ColunaGerada
from item_consumo;

-- Listar nome do item, preço original e uma coluna calculada com aumento de 10% (preco_unit * 1.1).
select nome_item, preco_unit, preco_unit*1.1 as dezporcento
from item_consumo;

-- Filtros de Texto e Nulos (LIKE, IS NULL, IS NOT NULL):
-- Listar ID do pedido e motivo de cancelamento onde o motivo contenha a palavra 'atraso' (usando %atraso% e tratando maiúscula/minúscula).
select idpedido, motivocancel
from pedido
where motivocancel like '%atraso%' or motivocancel like '%ATRASO%';

-- Listar os pedidos cujo motivo não contenha 'atraso' (NOT LIKE).
select idpedido, motivocancel
from pedido
where motivocancel not like '%atraso%' and motivocancel not like '%ATRASO%';

--Listar ID do pedido, situação e motivo apenas dos pedidos que não têm motivo cadastrado (IS NULL) e depois apenas dos que têm (IS NOT NULL).
select idpedido, situacao, motivocancel
from pedido
where motivocancel is null;

select idpedido, situacao, motivocancel
from pedido
where motivocancel is not null;

-- Contar (COUNT(*)) quantos pedidos possuem motivo de cancelamento preenchido.
select count(*)
from pedido
where motivocancel is not null;

-- Agregação, Agrupamento e Subconsulta (MIN, MAX, AVG, GROUP BY, HAVING):
-- Buscar em uma única linha o menor preço, o maior preço e a média de preços dos itens.
select min(preco_unit), max(preco_unit), avg(preco_unit)
from item_consumo;

-- Agrupar por categoria (GROUP BY) para mostrar o maior preço de cada categoria.
select categoria, max(preco_unit)
from item_consumo
group by categoria;

-- Filtrar esse agrupamento (HAVING) para exibir apenas as categorias cujo maior preço seja maior que 10.
select categoria, max(preco_unit)
from item_consumo
group by categoria
having max(preco_unit) > 10;


-- Apresentar o nome do produto e o preço do item que tem o menor valor 

select nome_item, preco_unit
from item_consumo
where preco_unit = (
select min(preco_unit)
from item_consumo
);		