-- Задача 1

SELECT cu.name,
       cu.email,
       cu.phone,
       COUNT(*)                                       AS total_bookings,
       STRING_AGG(DISTINCT h.name, ', ')              AS hotels,
       AVG(b.check_out_date - b.check_in_date)        AS avg_duration_days
FROM hotel.Customer cu
JOIN hotel.Booking b ON b.ID_customer = cu.ID_customer
JOIN hotel.Room r    ON r.ID_room = b.ID_room
JOIN hotel.Hotel h   ON h.ID_hotel = r.ID_hotel
GROUP BY cu.ID_customer, cu.name, cu.email, cu.phone
HAVING COUNT(*) > 2
   AND COUNT(DISTINCT h.ID_hotel) > 1
ORDER BY total_bookings DESC;

