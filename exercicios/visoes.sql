-- Visão simples de segurança (CREATE VIEW): Crie uma visão chamada cardapio_cliente contendo apenas nome_item, preco_unit e categoria da tabela item_consumo (escondendo id_item e descricao dos clientes).

create view cardapio_cliente as
	select nome_item, preco_unit, categoria
	from item_consumo;

-- Visão com junção (JOIN): Crie uma visão chamada resumo_pedidos que mostre o idpedido, a dtpedido, a situacao e o nomecliente (cruzando pedido e cliente).

create view resumo_pedidos as
	select idpedido, dtpedido, situacao, nomecliente
	from pedido p join cliente c on p.idcliente = c.idcliente;

-- Consulta sobre visão (SELECT na VIEW): Usando a visão resumo_pedidos que você acabou de criar, escreva um SELECT para listar apenas os pedidos com situacao = 'fechado'.

select *
from resumo_pedidos
where situacao = 'fechado';

-- Visão com agregação (GROUP BY): Crie uma visão chamada faturamento_categoria mostrando cada categoria de item_consumo, a quantidade de itens (COUNT(*)) e a média de preço (AVG(preco_unit)).

create view faturamento_categoria as
	select categoria, count(*), avg(preco_unit)
	from item_consumo
	group by categoria;

-- Questão teórica — Atualização de Visões (UPDATE): Com base nas regras dos slides, explique por que é possível rodar um UPDATE na visão cardapio_cliente (se ela incluir id_item), mas não é possível atualizar dados através das visões
-- resumo_pedidos e faturamento_categoria.   
-- R: Porque visões são sempre atualizadas garantidas pelo sgbd, diferente das outras que não possuem acesso direto aos seus respectivos de unicidade


-- Exclusão (DROP VIEW): Escreva o comando para apagar a visão faturamento_categoria.

drop view faturamento_categoria;