-- Criar tabela com restrição de domínio (CREATE TABLE + CHECK): Crie a tabela cupom com idcupom (inteiro, chave primária), codigo (texto de até 15 caracteres, único e obrigatório), 
-- desconto_perc (inteiro obrigatório) e ativo (texto fixo de 3 caracteres para 'SIM' ou 'NAO', obrigatório).
create table cupom(
idcupom integer not null,
codigo varchar(15) not null,
desconto_perc integer not null,
ativo char(3) not null check(ativo = 'NAO' or ativo = 'SIM'),
primary key (idcupom),
unique(codigo)
);

-- Alterar estrutura (ALTER TABLE): Adicione a coluna observacao (texto variável até 100 caracteres, opcional) na tabela pedidoitem. 
-- Em seguida, altere o tamanho dessa mesma coluna para varchar(200) (ALTER COLUMN ... TYPE).
alter table pedidoitem add column observacao varchar(100) null;
alter table pedidoitem alter column observacao type varchar(200);


-- Inserção múltipla (INSERT): Cadastre 3 cupons na tabela cupom usando um único comando INSERT INTO (separando os registros por vírgula).
insert into cupom values (1, 'PROMO10', 1, 'SIM'), (2, 'BEMVINDO', 2, 'NAO'), (3, 'TRINTA', 3, 'SIM');

-- Atualização condicional (UPDATE): Aumente em 8% (preco_unit * 1.08) o preço apenas das bebidas (categoria = 'bebida') que custam menos de 5 reais.
update item_consumo set preco_unit = preco_unit*1.08 where categoria = 'bebida' and preco_unit < 5.0;

-- Exclusão segura (DELETE): Remova apenas os pedidos cancelados (situacao = 'cancelado') que não possuem motivo de cancelamento preenchido (IS NULL).
delete from pedido where situacao = 'cancelado' and motivocancel is null;

-- Filtros combinados (LIKE, NOT LIKE e IS NOT NULL): Liste o idpedido, a dtpedido e o motivocancel de todos os pedidos que possuem motivo preenchido, 
-- exceto aqueles cujo motivo contenha a palavra 'errado' (lembrando de tratar maiúsculas e minúsculas).
select idpedido, dtpedido, motivocancel 
from pedido p
where p.motivocancel is not null 
except 
select idpedido, dtpedido, motivocancel
from pedido p
where p.motivocancel like '%ERRADO%' or p.motivocancel like '%errado%'; 

-- tem um jeito mais fácil
select idpedido, dtpedido, motivocancel 
from pedido p
where p.motivocancel is not null and p.motivocancel not like '%ERRADO%' and p.motivocancel not like '%errado%';

-- Concatenação e Cálculo (|| e AS): Liste o nome_item concatenado com a categoria entre parênteses (ex: Pastel (comida)) com o apelido produto_categoria, 
-- ao lado do preço com 15% de desconto (AS preco_promocional), ordenados do menor para o maior preço.
select nome_item || ' (' || categoria ||')' as produto_categoria, preco_unit - preco_unit * 0.15 as preco_promocional
from item_consumo
order by preco_unit asc;


-- Agregação com filtro de grupo (GROUP BY + HAVING): Mostre cada situacao da tabela pedido e a quantidade total de pedidos (COUNT(*)) em cada situação, 
-- exibindo apenas as situações que tenham 2 ou mais pedidos registrados.
select situacao, count(*) as quantidadeTotalPedidos
from pedido
group by situacao
having count (*) >= 2;

-- Subconsulta (WHERE aninhado): Liste o nome_item e o preco_unit de todos os itens que custam acima da média de preços do cardápio inteiro (preco_unit > (SELECT AVG(preco_unit) ...)).
select nome_item, preco_unit
from item_consumo
where preco_unit > (select avg(preco_unit) from item_consumo);

-- Junção Externa (LEFT JOIN): Liste o idmesa de todas as mesas cadastradas e os respectivos idpedido associados a elas, garantindo que mesas sem nenhum pedido apareçam com NULL no pedido.

select m.idmesa, idpedido
from mesa m left join pedido p on m.idmesa = p.idmesa;

-- Junção em Cadeia (JOIN múltiplo): Liste o nomecliente, o numeronota e o idmesa apenas dos clientes que possuem nota fiscal emitida, cruzando as tabelas cliente, pedido, nota e mesa.
select nomecliente, numeronota, idmesa
from cliente c join pedido p on c.idcliente = p.idcliente
join nota n on n.idpedido = p.idpedido;


-- Operação de Conjuntos (EXCEPT): Liste o id_item e o nome_item de todos os produtos cadastrados em item_consumo, exceto os itens que já foram pedidos alguma vez na tabela pedidoitem.

select id_item, nome_item
from item_consumo
except
select id_item, nome_item
from item_consumo i, pedidoitem p
where i.id_item = p.iditem;




