select * from item_consumo;

select nome_item, preco_unit from item_consumo where categoria in ('bebida', 'Bebida', 'BEBIDA');

select * from item_consumo limit 3;

select nome_item from item_consumo;

select distinct nome_item from item_consumo;

select nome_item, descricao from item_consumo;
select distinct nome_item, descricao from item_consumo;

--Usando o count
select count (*) from item_consumo;
select count(distinct nome_item) from item_consumo;

-- Cruzamento de tabelas (usando where)
select distinct nomecliente, telefone from cliente, telcliente where cliente.idcliente = telcliente.idcliente;

select nomecliente, idpedido, motivocancel from cliente C, pedido P where c.idcliente = p.idcliente and situacao in ('cancelado', 'Cancelado');

select nomecliente, telefone, idpedido, situacao from cliente c, pedido p, telcliente t where situacao in ('aberto', 'ABERTO') and c.idcliente = p.idcliente and p.idcliente = t.idcliente;

create table nota(
	numeronota integer not null,
	datapagamento date null,
	idpedido integer not null,
	primary key(numeronota),
	foreign key (idpedido) references pedido(idpedido)
);

insert into nota values (1001, '2026-09-01', 11);
insert into nota values (1002, '2026-09-21', 13);
insert into nota values (1003, '2026-10-07', 15);

select nomecliente, numeronota from cliente c, nota n, pedido p where c.idcliente = p.idcliente and p.idpedido = n.idpedido;

-- Usar join explícito:
select nomecliente, telefone from cliente c inner join telcliente t on c.idcliente = t.idcliente; 

-- Listar nome do cliente, ID do pedido e motivo para pedidos cancelados usando JOIN:
select nomecliente, idpedido, motivocancel from cliente c inner join pedido p on c.idcliente = p.idcliente and situacao in ('cancelado', 'Cancelado', 'CANCELADO');

-- Listar nome do cliente, telefone, ID do pedido e situação para pedidos abertos encadeando dois JOINs.
select nomecliente, telefone, idpedido, situacao
	from cliente c join pedido p on 
		c.idcliente = p.idcliente 
			join telcliente t on c.idcliente = t.idcliente
			where p.situacao = 'aberto';

-- Testar o NATURAL JOIN entre cliente e telcliente (funciona porque as duas colunas de ID têm o exato mesmo nome: idcliente).

select * 
	from cliente natural join telcliente;
-- Se tivessem nomes diferentes para chave primária e estrangeira não funcionaria
-- Left Join: Listar todos os clientes e seus telefones, mostrando inclusive os clientes que não têm telefone cadastrado (o telefone vem nulo).
select nomecliente, telefone
	from cliente c left join telcliente t
		on c.idcliente = t.idcliente;
-- Right Join: Listar todos os telefones e seus respectivos clientes (priorizando a tabela da direita).
select nomecliente, telefone
	from cliente c right join telcliente t
		on t.idcliente = c.idcliente;

-- Full Outer Join: Trazer todos os registros de ambas as tabelas, tenham correspondência entre si ou não.
select *
	from cliente c full join telcliente t
		on c.idcliente = t.idcliente;


select nomecliente, telefone, idpedido, motivocancel
	from cliente c join telcliente t on 
		c.idcliente = t.idcliente
			join pedido p
				on p.idcliente = c.idcliente
					where motivocancel is not null;