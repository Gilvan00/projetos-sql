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

-- 6. Funcao BuscaIngredientesProduto
-- Recebe o ID de um produto e retorna seus ingredientes.

DROP FUNCTION IF EXISTS BuscaIngredientesProduto;

DELIMITER //

CREATE FUNCTION BuscaIngredientesProduto(produtoID INT)
RETURNS VARCHAR(200)
READS SQL DATA
BEGIN
    DECLARE listaIngredientes VARCHAR(200);

    SELECT ingredientes
    INTO listaIngredientes
    FROM info_produtos
    WHERE id_produto = produtoID
    LIMIT 1;

    RETURN listaIngredientes;
END //

DELIMITER ;


-- 7. Teste da funcao BuscaIngredientesProduto.

SELECT
    BuscaIngredientesProduto(10) AS ingredientes;


-- 8. Funcao mediaPedido
-- Compara o valor total de um pedido com a media dos valores
-- de todos os pedidos cadastrados.

DROP FUNCTION IF EXISTS mediaPedido;

DELIMITER //

CREATE FUNCTION mediaPedido(pedidoID INT)
RETURNS VARCHAR(50)
READS SQL DATA
BEGIN
    DECLARE totalPedido DECIMAL(10, 2);
    DECLARE mediaPedidos DECIMAL(10, 2);

    -- Calcula o valor total do pedido informado.
    SELECT
        SUM(pe.quantidade * pr.preco)
    INTO totalPedido
    FROM pedidos AS pe
    JOIN produtos AS pr
        ON pr.id_produto = pe.id_produto
    WHERE pe.id_pedido = pedidoID;

    -- Calcula a media dos valores totais dos pedidos.
    SELECT AVG(total_por_pedido)
    INTO mediaPedidos
    FROM (
        SELECT
            SUM(pe.quantidade * pr.preco) AS total_por_pedido
        FROM pedidos AS pe
        JOIN produtos AS pr
            ON pr.id_produto = pe.id_produto
        GROUP BY pe.id_pedido
    ) AS totais;

    -- Compara o pedido informado com a media geral.
    RETURN CASE
        WHEN totalPedido IS NULL THEN 'Pedido nao encontrado'
        WHEN totalPedido > mediaPedidos THEN 'Acima da media'
        WHEN totalPedido < mediaPedidos THEN 'Abaixo da media'
        ELSE 'Igual a media'
    END;
END //

DELIMITER ;


-- 9. Testes da funcao mediaPedido.

SELECT mediaPedido(5) AS comparacao_pedido_5;

SELECT mediaPedido(6) AS comparacao_pedido_6;


-- ============================================================
-- FIM DO PROJETO
-- ============================================================