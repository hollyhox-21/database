-- Задача 4

WITH car_stats AS (
    SELECT c.name           AS car_name,
           c.class          AS car_class,
           AVG(r.position)  AS car_avg_position,
           COUNT(*)         AS car_races_count
    FROM racing.Cars c
    JOIN racing.Results r ON r.car = c.name
    GROUP BY c.name, c.class
),
with_class_avg AS (
    SELECT cs.*,
           AVG(car_avg_position) OVER (PARTITION BY car_class) AS class_avg_position,
           COUNT(*)              OVER (PARTITION BY car_class) AS cars_in_class
    FROM car_stats cs
)
SELECT wca.car_name,
       wca.car_class,
       wca.car_avg_position,
       wca.car_races_count,
       cl.country
FROM with_class_avg wca
JOIN racing.Classes cl ON cl.class = wca.car_class
WHERE wca.cars_in_class >= 2
  AND wca.car_avg_position < wca.class_avg_position
ORDER BY wca.car_class, wca.car_avg_position;
