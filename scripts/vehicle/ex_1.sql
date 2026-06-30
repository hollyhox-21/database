-- Задача 1

SELECT v.maker,
       m.model
FROM vehicles.Motorcycle m
JOIN vehicles.Vehicle v ON v.model = m.model
WHERE m.horsepower > 150
  AND m.price < 20000
  AND m.type = 'Sport'
ORDER BY m.horsepower DESC;
