-- ============================================================
-- PROJETO SQL: VIEWS, JOINS, EXPLAIN E FUNCOES
-- Banco de dados: restaurante
-- SGBD: MySQL
-- ============================================================

USE restaurante;


-- 1. Criacao da VIEW resumo_pedido
-- Reune informacoes dos pedidos, clientes, funcionarios e produtos.

CREATE OR REPLACE VIEW resumo_pedido AS
SELECT
    pe.id_pedido,
    pe.quantidade,
    pe.data_pedido,
    cl.nome AS nome_cliente,
    cl.email,
    fu.nome AS nome_funcionario,
    pr.nome AS nome_produto,
    pr.preco
FROM pedidos AS pe
JOIN clientes AS cl
    ON cl.id_cliente = pe.id_cliente
JOIN funcionarios AS fu
    ON fu.id_funcionario = pe.id_funcionario
JOIN produtos AS pr
    ON pr.id_produto = pe.id_produto;


-- 2. Consulta do total de cada pedido utilizando a VIEW.
-- O total e calculado multiplicando a quantidade pelo preco.
-- O SUM permite somar os itens quando um pedido possui mais de um produto.

SELECT
    id_pedido,
    nome_cliente,
    SUM(quantidade * preco) AS total_pedido
FROM resumo_pedido
GROUP BY
    id_pedido,
    nome_cliente
ORDER BY id_pedido;


-- 3. Atualizacao da VIEW: inclusao do total por item.
-- O campo total_pedido representa quantidade * preco em cada linha.
-- A soma por pedido sera feita nas consultas.

CREATE OR REPLACE VIEW resumo_pedido AS
SELECT
    pe.id_pedido,
    pe.quantidade,
    pe.data_pedido,
    cl.nome AS nome_cliente,
    cl.email,
    fu.nome AS nome_funcionario,
    pr.nome AS nome_produto,
    pr.preco,
    (pe.quantidade * pr.preco) AS total_pedido
FROM pedidos AS pe
JOIN clientes AS cl
    ON cl.id_cliente = pe.id_cliente
JOIN funcionarios AS fu
    ON fu.id_funcionario = pe.id_funcionario
JOIN produtos AS pr
    ON pr.id_produto = pe.id_produto;


-- 4. Consulta do total de cada pedido utilizando o campo da VIEW.

SELECT
    id_pedido,
    nome_cliente,
    SUM(total_pedido) AS total_pedido
FROM resumo_pedido
GROUP BY
    id_pedido,
    nome_cliente
ORDER BY id_pedido;


-- 5. EXPLAIN: analise do plano de execucao da consulta.
-- Permite observar como o MySQL executa a consulta e os JOINs
-- definidos dentro da VIEW.

EXPLAIN
SELECT
    id_pedido,
    nome_cliente,
    SUM(total_pedido) AS total_pedido
FROM resumo_pedido
GROUP BY
    id_pedido,
    nome_cliente;
    
