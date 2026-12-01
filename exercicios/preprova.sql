create table avaliacao(
idavaliacao integer not null,
nota integer not null,
comentario varchar(150) null,
idpedido integer unique not null,
primary key (idavaliacao),
foreign key (idpedido) references pedido(idpedido)
);

alter table item_consumo add column tempopreparo integer null;
alter table item_consumo alter column tempopreparo set not null;


select * from avaliacao;
insert into avaliacao values (1, 5, 'Excelente', 11);
insert into avaliacao values (2, 4, null, 15);

-- Atualizar (UPDATE): Dê um desconto de 5% (* 0.95) apenas nos itens da categoria 'comida' que custam mais de 10 reais.
update item_consumo set preco_unit = preco_unit * 0.95 where categoria = 'comida' and preco_unit > 10;

-- Remover (DELETE): Exclua apenas as avaliações que não possuem comentário cadastrado (IS NULL).

delete from avaliacao where comentario is null;

select * from item_consumo;

-- Agregação e Agrupamento (GROUP BY + HAVING): Liste cada categoria da item_consumo e a média de preço (AVG) dela, exibindo apenas as categorias cuja média seja menor que 15.
select categoria, avg(preco_unit)
from item_consumo
group by categoria
having avg(preco_unit) < 15

-- Subconsulta (WHERE aninhado): Apresente o nome_item e o preco_unit do produto mais caro do restaurante (usando MAX dentro dos parênteses).
select nome_item, preco_unit
from item_consumo
where preco_unit = (select max(preco_unit) from item_consumo)


-- Junção Completa (JOIN em cadeia): Liste o nomecliente, o nome_item e a quantidade pedida de todos os itens que ainda não foram entregues (entregue = 'NÃO' na tabela pedidoentregue).
select nomecliente, nome_item, quantidade
from cliente c join pedido p on c.idcliente = p.idcliente
	join pedidoentregue e on e.idpedido = p.idpedido
		join item_consumo i on i.id_item = e.iditem
			join pedidoitem it on it.idpedido = p.idpedido and it.iditem = i.id_item
				where e.entregue = 'NÃO'
-- Outer Join (LEFT JOIN): Liste o nomecliente de todos os clientes do restaurante e o idpedido deles, garantindo que quem nunca fez pedido também apareça na lista com o pedido nulo.
select nomecliente, idpedido
from cliente c left join pedido p on c.idcliente = p.idcliente 
-- Conjuntos (EXCEPT): Liste o idmesa de todas as mesas cadastradas na tabela mesa, exceto as mesas que já tiveram algum pedido registrado na tabela pedido.
select idmesa
from mesa m
except
select m.idmesa
from mesa m, pedido p
where m.idmesa = p.idmesa









