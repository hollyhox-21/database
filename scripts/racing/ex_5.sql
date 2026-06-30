-- Задача 5

WITH car_stats AS (
    SELECT c.name           AS car_name,
           c.class          AS car_class,
           AVG(r.position)  AS average_position,
           COUNT(*)         AS race_count
    FROM racing.Cars c
    JOIN racing.Results r ON r.car = c.name
    GROUP BY c.name, c.class
),
class_stats AS (
    SELECT car_class,
           SUM(race_count) AS total_races,        -- общее количество гонок класса
           COUNT(*)        AS low_position_count   -- количество автомобилей класса
    FROM car_stats
    GROUP BY car_class
)
SELECT cs.car_name,
       cs.car_class,
       cs.average_position,
       cs.race_count,
       cl.country AS car_country,
       cls.total_races,
       cls.low_position_count
FROM car_stats cs
JOIN class_stats cls   ON cls.car_class = cs.car_class
JOIN racing.Classes cl ON cl.class = cs.car_class
WHERE cs.average_position > 3.0
ORDER BY cls.low_position_count DESC, cs.car_class, cs.car_name;
