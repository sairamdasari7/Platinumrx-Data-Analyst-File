-- 02_Hotel_Queries.sql
-- Solutions for Hotel system questions

-- Q1: For every user in the system, get the user_id and last booked room_no
SELECT u.user_id, b.room_no, b.booking_date
FROM users u
LEFT JOIN (
  SELECT booking_id, user_id, room_no, booking_date,
         ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY booking_date DESC) AS rn
  FROM bookings
) b ON u.user_id = b.user_id AND b.rn = 1;

-- Q2: Get booking_id and total billing amount of every booking created in November, 2021
-- Assumes item_rate in items and item_quantity in booking_commercials
SELECT bc.booking_id,
       SUM(bc.item_quantity * i.item_rate) AS total_billing_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE bc.bill_date >= '2021-11-01' AND bc.bill_date < '2021-12-01'
GROUP BY bc.booking_id;

-- Q3: Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount > 1000
SELECT bill_id, SUM(item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE bc.bill_date >= '2021-10-01' AND bc.bill_date < '2021-11-01'
GROUP BY bill_id
HAVING SUM(item_quantity * i.item_rate) > 1000;

-- Q4: Determine the most ordered and least ordered item of each month of year 2021
WITH monthly AS (
  SELECT DATE_FORMAT(bc.bill_date, '%Y-%m') AS month,
         bc.item_id, SUM(bc.item_quantity) AS total_qty
  FROM booking_commercials bc
  WHERE YEAR(bc.bill_date) = 2021
  GROUP BY month, bc.item_id
),
ranked AS (
  SELECT m.*,
         RANK() OVER (PARTITION BY month ORDER BY total_qty DESC) AS r_desc,
         RANK() OVER (PARTITION BY month ORDER BY total_qty ASC) AS r_asc
  FROM monthly m
)
SELECT month, 'most_ordered' AS type, item_id, total_qty
FROM ranked WHERE r_desc = 1
UNION ALL
SELECT month, 'least_ordered' AS type, item_id, total_qty
FROM ranked WHERE r_asc = 1
ORDER BY month, type;

-- Q5: Find the customers with the second highest bill value of each month of year 2021
WITH bills AS (
  SELECT bc.bill_id, b.user_id,
         DATE_FORMAT(bc.bill_date, '%Y-%m') AS month,
         SUM(bc.item_quantity * i.item_rate) AS bill_amount
  FROM booking_commercials bc
  JOIN items i ON bc.item_id = i.item_id
  JOIN bookings b ON bc.booking_id = b.booking_id
  WHERE YEAR(bc.bill_date) = 2021
  GROUP BY bc.bill_id, b.user_id, month
),
ranked AS (
  SELECT month, user_id, bill_id, bill_amount,
         DENSE_RANK() OVER (PARTITION BY month ORDER BY bill_amount DESC) AS dr
  FROM bills
)
SELECT month, user_id, bill_id, bill_amount
FROM ranked
WHERE dr = 2;
