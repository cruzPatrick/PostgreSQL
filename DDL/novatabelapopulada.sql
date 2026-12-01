-- Monte a tabela Pedido entregue:

create table pedidoentregue(
identregue integer not null,
idpedido integer not null,
iditem integer not null,
entregue char(3) not null,
dtentrega date null,
hrentrega time null,
primary key (identregue),
foreign key (idpedido, iditem) references pedidoitem(idpedido, iditem)
);

select * from pedidoentregue;

select identregue, entregue from pedidoentregue where entregue = 'sim';

select * from pedidoitem;

insert into pedidoitem values (11, 8, 1);
insert into pedidoitem values (11, 6, 2);
insert into pedidoitem values (13, 2, 3);
insert into pedidoitem values (13, 3, 1);
insert into pedidoitem values (15, 7, 2);
insert into pedidoitem values (16, 1, 4);
insert into pedidoitem values (16, 5, 2);


-- Popule a tabela recem criada:
insert into pedidoentregue values (1, 11, 8, 'SIM', '2026-09-01', '12:35:00');
INSERT INTO pedidoentregue values (2, 11, 6, 'SIM', '2026-09-01', '12:20:00');
insert into pedidoentregue values (3, 13, 2, 'SIM', '2026-09-21', '19:15:00');
insert into pedidoentregue values (4, 13, 3, 'SIM', '2026-09-21', '19:10:00');
insert into pedidoentregue values (5, 15, 7, 'SIM', '2026-10-07', '20:05:00');
insert into pedidoentregue values (6, 16, 1, 'SIM', '2026-10-13', '21:00:00');
insert into pedidoentregue values (7, 16, 5, 'NÃO', null, null);

select * from pedidoentregue;
select * from pedidoentregue where entregue = 'SIM' or entregue = 'sim' or entregue = 'Sim'; 
select * from pedidoentregue where entregue <>'SIM';

