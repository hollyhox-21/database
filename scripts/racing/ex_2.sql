-- Задача 2

SELECT c.name           AS car_name,
       c.class          AS car_class,
       AVG(r.position)  AS avg_position,
       COUNT(*)         AS races_count,
       cl.country       AS country
FROM racing.Cars c
JOIN racing.Results r  ON r.car = c.name
JOIN racing.Classes cl ON cl.class = c.class
GROUP BY c.name, c.class, cl.country
ORDER BY avg_position, car_name
LIMIT 1;
