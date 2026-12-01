--Adicione o campo valor_nutricional na tabela itemconsumo
alter table item_consumo add valor_nutricinal varchar(100) not null;

alter table item_consumo drop column valor_nutricinal

select * from item_consumo;

-- Insert no item_consumo:
insert into item_consumo (id_item, nome_item, preco_unit, categoria, descricao) values (1, 'rolinho primavera', 5.00, 'comida', null);

insert into item_consumo values (2, 'Pastel', 6.50, 'comida', 'com ou sem catupiry');

insert into item_consumo values (3, 'Suco de Maracujá', 3.00, 'bebida', '200ml');

insert into item_consumo values (4, 'Suco de Maracujá', 4, 'bebida', '300ml');

insert into item_consumo values (5, 'Guaravita', 2.99, 'bebida', null);

insert into item_consumo values (6, 'Refrigerante', 5.20, 'bebida', 'lata 350ml');

insert into item_consumo values (7, 'Joelho', 7.00, 'comida', 'diferentes sabores');

insert into item_consumo values (8, 'Frago Teriyaki', 28.00, 'comida', 'Com dois acompanhamentos');

alter table pedido alter column motivocancel drop not null;

-- Inserir em clientes
select * from cliente;

insert into cliente values (31, 'Fernando');
insert into cliente values (32, 'Bernardo');
insert into cliente values (33, 'Maria Clara');
insert into cliente values (34, 'Lucas');
insert into cliente values (35, 'Pedro');

-- Inserir telefones:
select * from telcliente;
insert into telcliente values (31, '9997-7788');
insert into telcliente values (31, '3689-9090');
insert into telcliente values (34, '8769-4040');
insert into telcliente values (33, '7890-5050'), (33, '2543-3030');

-- Inserir Mesas:
select * from mesa;

insert into mesa values (101), (102), (103), (104);

-- Inserir Pedidos:
select * from pedido;

insert into pedido values (11, '01/09/2026', 'fechado', null, 35, 104);
insert into pedido values (12, '10/09/2026', 'cancelado', 'atraso no pedido', 31, 101);
insert into pedido values (13, '21/09/2026', 'fechado', null, 33, 103);
insert into pedido values (14, '30/09/2026', 'cancelado', 'acompanhamento errado', 32, 104);
insert into pedido values (15, '07/10/2026', 'fechado', null, 31, 102);
insert into pedido values (16, '13/10/2026', 'aberto', null, 34, 102);

-- Aumentar todas os itens de consumo do restaurante em 20%:
select * from item_consumo;
update item_consumo set preco_unit = preco_unit * 1.2;
update item_consumo set preco_unit = preco_unit * 1.1 where categoria = 'bebida';
update item_consumo set nome_item = 'harumaki' where id_item = 1;
update item_consumo set preco_unit = preco_unit * 1.1 where id_item = 3 or id_item = 4;
update item_consumo set preco_unit = preco_unit * 1.1 where id_item in (3,4);


-- Excluir todos os item de item consumo, depois adiciona, depois excluir apenas os sucos com id 3 e 4 por fim excluir todas as bebidas
delete from item_consumo;

delete from item_consumo where id_item in (3,4);
delete from item_consumo where categoria = 'bebida';

-- Consultar Listar apenas o nome e preco de todos os item, listar nome, preco e descrição apenas das comidas, listar nome e preco das comidas que custam mais de 10 reais;

select nome_item, preco_unit from item_consumo;
select nome_item, preco_unit, descricao from item_consumo where categoria = 'bebida';
select nome_item, preco_unit from item_consumo where categoria = 'comida' and preco_unit > 10;

