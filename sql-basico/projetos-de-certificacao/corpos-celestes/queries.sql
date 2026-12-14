-- Banco universe | Consultas de estudo em PostgreSQL
-- 1. A qual planeta pertence cada lua?
SELECT m.name AS lua, p.name AS planeta
FROM moon AS m
JOIN planet AS p ON p.planet_id = m.planet_id;

-- 2. Qual estrela está associada ao planeta de cada lua?
SELECT m.name AS lua, p.name AS planeta, s.name AS estrela
FROM moon AS m
JOIN planet AS p ON p.planet_id = m.planet_id
JOIN star AS s ON s.star_id = p.star_id;

-- 3. Da lua à galáxia. No conjunto publicado, são 20 linhas.
SELECT m.name AS lua, p.name AS planeta, s.name AS estrela, g.name AS galaxia
FROM moon AS m
JOIN planet AS p ON p.planet_id = m.planet_id
JOIN star AS s ON s.star_id = p.star_id
JOIN galaxy AS g ON g.galaxy_id = s.galaxy_id
ORDER BY g.name, s.name, p.name, m.name;

-- 4. Quais planetas não têm luas cadastradas?
-- Mantive a coluna lua para observar o NULL nas seis linhas sem correspondência.
SELECT m.name AS lua, p.name AS planet
FROM planet AS p
LEFT JOIN moon AS m ON p.planet_id = m.planet_id
WHERE m.planet_id IS NULL;
