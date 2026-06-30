-- Задача 3

WITH car_stats AS (
    SELECT c.name           AS car_name,
           c.class          AS car_class,
           AVG(r.position)  AS car_avg_position,
           COUNT(*)         AS car_races_count
    FROM racing.Cars c
    JOIN racing.Results r ON r.car = c.name
    GROUP BY c.name, c.class
),
class_stats AS (
    SELECT c.class          AS car_class,
           AVG(r.position)  AS class_avg_position,
           COUNT(*)         AS class_total_races
    FROM racing.Cars c
    JOIN racing.Results r ON r.car = c.name
    GROUP BY c.class
),
best_classes AS (
    SELECT car_class, class_avg_position, class_total_races
    FROM class_stats
    WHERE class_avg_position = (SELECT MIN(class_avg_position) FROM class_stats)
)
SELECT cs.car_name,
       bc.car_class,
       cs.car_avg_position,
       cs.car_races_count,
       cl.country,
       bc.class_total_races
FROM best_classes bc
JOIN car_stats cs      ON cs.car_class = bc.car_class
JOIN racing.Classes cl ON cl.class = bc.car_class
ORDER BY bc.class_avg_position, cs.car_name;
