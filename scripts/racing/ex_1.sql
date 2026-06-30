-- Задача 1


WITH car_stats AS (
    SELECT c.name              AS car_name,
           c.class             AS car_class,
           AVG(r.position)     AS avg_position,
           COUNT(*)            AS races_count
    FROM racing.Cars c
    JOIN racing.Results r ON r.car = c.name
    GROUP BY c.name, c.class
),
ranked AS (
    SELECT car_stats.*,
           RANK() OVER (PARTITION BY car_class ORDER BY avg_position) AS rnk
    FROM car_stats
)
SELECT car_name,
       car_class,
       avg_position,
       races_count
FROM ranked
WHERE rnk = 1
ORDER BY avg_position;
