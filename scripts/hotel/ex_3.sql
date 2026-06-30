-- Задача 3

WITH hotel_category AS (
    SELECT h.ID_hotel,
           h.name AS hotel_name,
           CASE
               WHEN AVG(r.price) < 175 THEN 'Дешевый'
               WHEN AVG(r.price) <= 300 THEN 'Средний'
               ELSE 'Дорогой'
           END AS category
    FROM hotel.Hotel h
    JOIN hotel.Room r ON r.ID_hotel = h.ID_hotel
    GROUP BY h.ID_hotel, h.name
),
customer_hotels AS (
    SELECT DISTINCT cu.ID_customer,
                    cu.name,
                    hc.hotel_name,
                    hc.category
    FROM hotel.Customer cu
    JOIN hotel.Booking b   ON b.ID_customer = cu.ID_customer
    JOIN hotel.Room r      ON r.ID_room = b.ID_room
    JOIN hotel_category hc ON hc.ID_hotel = r.ID_hotel
),
preferences AS (
    SELECT ID_customer,
           name,
           CASE
               WHEN BOOL_OR(category = 'Дорогой') THEN 'Дорогой'
               WHEN BOOL_OR(category = 'Средний') THEN 'Средний'
               ELSE 'Дешевый'
           END                                AS preferred_hotel_type,
           STRING_AGG(DISTINCT hotel_name, ', ') AS visited_hotels
    FROM customer_hotels
    GROUP BY ID_customer, name
)
SELECT ID_customer,
       name,
       preferred_hotel_type,
       visited_hotels
FROM preferences
ORDER BY CASE preferred_hotel_type
             WHEN 'Дешевый' THEN 1
             WHEN 'Средний' THEN 2
             WHEN 'Дорогой' THEN 3
         END,
         ID_customer;
