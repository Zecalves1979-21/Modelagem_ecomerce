USE PROVISORIO
--QUERY SALDO 
--------------------------------------
--TRAZENDO TOTAL DE ENTRADA 
--------------------------------------
IF OBJECT_ID('tempdb.dbo.#ENTRADA', 'U') IS NOT NULL
BEGIN DROP TABLE #ENTRADA;
END

SELECT 
    COD_PRODUTO,
    SUM(QTD_MOV) AS TOTAL_ENTRADA

INTO #ENTRADA
FROM tb_movimentacao
WHERE TIPO = 'E'
GROUP BY COD_PRODUTO;

--------------------------------------
--TRAZENDO TOTAL DE SAIDA
--------------------------------------
IF OBJECT_ID('tempdb.dbo.#SAIDA', 'U') IS NOT NULL
BEGIN DROP TABLE #SAIDA;
END

SELECT 
    COD_PRODUTO,
    SUM(QTD_MOV) AS TOTAL_SAIDA

INTO #SAIDA
FROM tb_movimentacao
WHERE TIPO = 'S'
GROUP BY COD_PRODUTO;

--------------------------------------
--TRAZENDO TB FINAL 
--------------------------------------

	SELECT 
		A.DESCRICAO
		,COALESCE(B.TOTAL_ENTRADA, 0) - COALESCE(C.TOTAL_SAIDA, 0) AS SALDO
		

	FROM PRODUTOS A

		LEFT JOIN #ENTRADA B
		ON A.COD_PRODUTO = B.cod_produto

		LEFT JOIN #SAIDA C
		ON A.COD_PRODUTO = C.cod_produto