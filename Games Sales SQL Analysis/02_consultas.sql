USE games; 

/* ----------------
	NÍVEL BÁSICO
   ----------------*/
-- 1. Quais são todos os jogos cadastrados?
SELECT * FROM jogos; 

-- 2. Quais jogos possuem score maior ou igual a 90?
SELECT NomeJogo, Score FROM jogos 
WHERE Score >= 90;

-- 3. Quais jogos pertencem ao gênero RPG?
SELECT NomeJogo, Genero FROM jogos 
WHERE Genero = 'RPG';

-- 4. Quais são os jogos mais bem avaliados, em ordem decrescente?
SELECT NomeJogo, Score 
FROM jogos
ORDER BY Score ASC;

-- 5. Quais jogos foram lançados primeiro?
SELECT NomeJogo, DataLancamento 
FROM jogos 
ORDER BY DataLancamento ASC;

/* ---------------------
	NÍVEL INTERMEDIÁRIO
   ---------------------*/
   
-- 6. Quantos jogos existem em cada gênero?
SELECT Genero, COUNT(*) as 'Quantidade Jogos'
FROM jogos
GROUP BY Genero;


-- 7. Qual é a média de score de cada gênero?
SELECT Genero, ROUND(AVG (Score), 0) as 'Média Score'
FROM jogos
GROUP BY Genero; 

-- 8. Quantos jogos estão disponíveis em cada plataforma?
SELECT 
    p.NomePlataforma,
    COUNT(DISTINCT jp.IdJogo) as 'Quantidade Jogos'
FROM Plataforma p
JOIN JogoPlataforma jp
    ON p.IdPlataforma = jp.IdPlataforma
GROUP BY p.NomePlataforma;

-- 9. Quais plataformas estão disponíveis para cada jogo?
SELECT 
    j.NomeJogo,
    p.NomePlataforma
FROM Jogos j
JOIN JogoPlataforma jp
    ON j.IdJogo = jp.IdJogo
JOIN Plataforma p
    ON jp.IdPlataforma = p.IdPlataforma;

-- 10. Qual é o total de vendas de cada jogo?
SELECT
    j.NomeJogo, 
    SUM(v.QuantidadeVendas) as 'Total Vendas'
FROM Jogos j
JOIN Vendas v 
	on j.IdJogo = v.Idjogo
GROUP BY j.NomeJogo;


/* -----------------
	NÍVEL DIFÍCIL
   -----------------*/
   
-- 11. Qual plataforma possui o maior número total de vendas?
SELECT
    p.NomePlataforma,
    SUM(v.QuantidadeVendas) as 'Total Vendas'
FROM Plataforma p
JOIN Vendas v
    ON p.IdPlataforma = v.IdPlataforma
GROUP BY p.NomePlataforma
ORDER BY 'Tota lVendas' DESC
LIMIT 1;

-- 12. Qual gênero possui a maior quantidade total de vendas?
SELECT
    j.Genero,
    SUM(v.QuantidadeVendas) as 'Total Vendas'
FROM Jogos j
JOIN Vendas v
    ON j.IdJogo = v.IdJogo
GROUP BY j.Genero
ORDER BY 'Total Vendas' DESC
LIMIT 1;

-- 13. Quais são os jogos que estão disponíveis em mais de uma plataforma?
SELECT
    j.NomeJogo,
    COUNT(jp.IdPlataforma) as 'Quantidade Plataformas'
FROM Jogos j
JOIN JogoPlataforma jp
    ON j.IdJogo = jp.IdJogo
GROUP BY j.NomeJogo
HAVING COUNT(jp.IdPlataforma) > 1;

-- 14. Quais jogos possuem score acima da média geral dos jogos?
SELECT
    j.NomeJogo,
    j.Score
FROM Jogos j
WHERE j.Score > (
    SELECT AVG(Score)
    FROM Jogos
);

-- 15. Existe relação entre score e quantidade de vendas?
SELECT
    j.NomeJogo,
    j.Score,
    SUM(v.QuantidadeVendas) AS 'Total Vendas'
FROM Jogos j
JOIN Vendas v
    ON j.IdJogo = v.IdJogo
GROUP BY j.NomeJogo, j.Score
ORDER BY j.Score DESC;





