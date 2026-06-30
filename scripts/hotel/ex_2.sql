-- Задача 2

WITH customer_stats AS (
    SELECT cu.ID_customer,
           cu.name,
           COUNT(*)                     AS total_bookings,
           COUNT(DISTINCT h.ID_hotel)   AS unique_hotels,
           SUM(r.price)                 AS total_spent
    FROM hotel.Customer cu
    JOIN hotel.Booking b ON b.ID_customer = cu.ID_customer
    JOIN hotel.Room r    ON r.ID_room = b.ID_room
    JOIN hotel.Hotel h   ON h.ID_hotel = r.ID_hotel
    GROUP BY cu.ID_customer, cu.name
)
SELECT ID_customer,
       name,
       total_bookings,
       total_spent,
       unique_hotels
FROM customer_stats
WHERE total_bookings > 2          -- условие первого запроса
  AND unique_hotels > 1           -- более чем в одном отеле
  AND total_spent > 500           -- условие второго запроса
ORDER BY total_spent ASC;
