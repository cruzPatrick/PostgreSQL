create table Item_Consumo(
id_item int not null,
nome_item varchar(30) not null,
preco_unit real not null,
categoria char(6) not null,
descricao varchar(200) null
);

--- drop table Item_Consumo; -> Ao executar apaga TUDO até mesmo os dados

alter table Item_Consumo add primary key(id_item);

create table cliente(
idcliente integer primary key not null,
nomecliente varchar(30) not null
);

--- Também pode ser feito assim e fica até melhor:
-- create table cliente(idcliente interger not null, nomecliente varchar(30) not null, primary key(idcliente));

create table telcliente(
idcliente integer not null,
telefone char(13) not null,
primary key(idcliente, telefone),
foreign key (idcliente) references cliente(idcliente)
);

create table mesa(
idmesa integer not null,
primary key(idmesa)
);

create table pedido(
idPedido integer not null,
dtPedido date not null,
situacao varchar(9) not null,
motivocancel varchar(140) not null,
idcliente integer not null,
idmesa integer not null,
foreign key (idcliente) references cliente(idcliente),
foreign key (idmesa) references mesa(idmesa)
);

alter table pedido add primary key(idPedido); --Esqueci de colocar no pedido :D

create table pedidoitem(
idpedido integer not null,
iditem int not null,
quantidade integer not null,
primary key (idpedido, iditem),
foreign key (idpedido) references pedido(idpedido),
foreign key (iditem) references Item_Consumo(id_item)
);
