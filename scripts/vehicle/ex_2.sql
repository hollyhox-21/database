-- Задача 2

SELECT v.maker,
       c.model,
       c.horsepower,
       c.engine_capacity,
       'Car' AS vehicle_type
FROM vehicles.Car c
JOIN vehicles.Vehicle v ON v.model = c.model
WHERE c.horsepower > 150
  AND c.engine_capacity < 3
  AND c.price < 35000

UNION ALL

-- Мотоциклы: мощность > 150, объём < 1.5 л, цена < 20 000 $
SELECT v.maker,
       m.model,
       m.horsepower,
       m.engine_capacity,
       'Motorcycle' AS vehicle_type
FROM vehicles.Motorcycle m
JOIN vehicles.Vehicle v ON v.model = m.model
WHERE m.horsepower > 150
  AND m.engine_capacity < 1.5
  AND m.price < 20000

UNION ALL

-- Велосипеды: количество передач > 18, цена < 4 000 $
SELECT v.maker,
       b.model,
       NULL AS horsepower,
       NULL AS engine_capacity,
       'Bicycle' AS vehicle_type
FROM vehicles.Bicycle b
JOIN vehicles.Vehicle v ON v.model = b.model
WHERE b.gear_count > 18
  AND b.price < 4000

ORDER BY horsepower DESC NULLS LAST;
