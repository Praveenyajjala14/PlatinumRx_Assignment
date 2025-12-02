-- 1. For every user in the system, get the user_id and last booked room_no 
SELECT u.user_id, b.room_no FROM users u
LEFT JOIN ( SELECT user_id, room_no,
        ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY booking_date DESC) AS rn
    FROM booking
) b ON u.user_id = b.user_id AND b.rn = 1
ORDER BY u.user_id;

-- 2) booking_id and total billing amount for bookings in Nov 2021
SELECT bc.booking_id,
       SUM(bc.item_quantity * i.item_rate) AS total_amount
FROM booking_commercials bc
JOIN items i ON i.item_id = bc.item_id
WHERE bc.bill_date >= '2021-11-01' AND bc.bill_date < '2021-12-01'
GROUP BY bc.booking_id;

-- 3) bill_id and bill amount for bills in Oct 2021 having amount > 1000
SELECT bc.bill_id,
       SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON i.item_id = bc.item_id
WHERE bc.bill_date >= '2021-10-01' AND bc.bill_date < '2021-11-01'
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000;


