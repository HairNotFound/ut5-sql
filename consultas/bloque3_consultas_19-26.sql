USE steam;

-- 19. Devuelve la media de nota de todos aquellos juegos que sean para mayores de 18 años.
-- No cuento los juegos sin nota (0).
SELECT ROUND(AVG(Metacritic), 2) AS Media
FROM juegos
WHERE RequiredAge >= 18 AND Metacritic > 0;

-- 20. ¿Cuántos juegos hay asociados a cada tipo (mayor de 18, de 17...)?
SELECT RequiredAge, COUNT(*) AS Juegos
FROM juegos
GROUP BY RequiredAge
ORDER BY RequiredAge;

-- 21. Devuelve todos aquellos años en los que haya menos de 300 juegos.
SELECT ReleaseDate, COUNT(*) AS Juegos
FROM juegos
GROUP BY ReleaseDate
HAVING COUNT(*) < 300
ORDER BY ReleaseDate;

-- 22. Devuelve todos los juegos que estén para Mac pero no para Windows.
SELECT Nombre
FROM juegos
WHERE PlatformMac = 'True' AND PlatformWindows = 'False';

-- 23. Devuelve todos los juegos donde su precio final sea mayor a su precio inicial.
SELECT Nombre, PriceInitial, PriceFinal
FROM juegos
WHERE PriceFinal > PriceInitial;

-- 24. Devuelve todos los juegos que no estén valorados en dólares.
SELECT Nombre, PriceCurrency
FROM juegos
WHERE PriceCurrency <> 'USD';

-- 25. Devuelve todos los juegos que tengan una nota mayor que 0, pero que hayan suspendido.
-- Suspenso = menos de 50 sobre 100.
SELECT Nombre, Metacritic
FROM juegos
WHERE Metacritic > 0 AND Metacritic < 50;

-- 26. Devuelve el top 15 de juegos con mayor número de DLC.
SELECT Nombre, DLCCount
FROM juegos
ORDER BY DLCCount DESC
LIMIT 15;

