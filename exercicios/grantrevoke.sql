-- Concessão básica (GRANT): Como administrador (DBA), conceda ao usuário usr_garcom permissão apenas para consultar (SELECT) a tabela item_consumo e inserir (INSERT) registros nas tabelas pedido e pedidoitem.
--- grant usr_garcom select on item_consumo -> errado
grant select on item_consumo to usr_garcom;

--- grant usr_garcom insert on pedido, pedidoitem -> errado

grant insert on pedido, pedidoitem to usr_garcom;

-- Concessão em nível de coluna (GRANT UPDATE): Conceda ao usuário usr_cozinha permissão para atualizar (UPDATE) apenas a coluna entregue da tabela pedidoentregue (sem poder alterar data ou hora).
grant update on pedidoentregue(entregue) to usr_cozinha;


-- Propagação de privilégios (WITH GRANT OPTION): Conceda ao usuário usr_gerente permissão de SELECT e DELETE na tabela avaliacao, permitindo que ele repasse esses privilégios para outros usuários.
grant select, delete on avaliacao to usr_gerente with grant option


-- Revogação em cascata (REVOKE): Suponha que o usr_gerente repassou o SELECT de avaliacao para o usr_atendente. Escreva o comando para revogar o privilégio de SELECT de avaliacao do usr_gerente 
-- (e responda: o que acontece com o acesso do usr_atendente nesse caso?).
revoke select on avaliacao from usr_gerente;
-- Perde acesso em cascata 


-- Segurança usando Visões: Crie uma visão pedidos_cancelados_hoje com idpedido e motivocancel dos pedidos cancelados, e dê permissão de SELECT nessa visão para o usuário usr_auditor (sem dar acesso à tabela pedido inteira).

create view pedidos_cancelados_hoje as
	select idpedido, motivocancel
	from pedido
	where situacao ='cancelado';

grant select on pedidos_cancelados_hoje to usr_auditor;