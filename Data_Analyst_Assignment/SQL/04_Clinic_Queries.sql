-- ----------------------------------------------------------
-- 04_Clinic_Queries.sql
-- All Queries for Clinic Management System
-- ----------------------------------------------------------

-- Q1: Total revenue per sales channel
SELECT 
    sales_channel,
    SUM(amount) AS revenue
FROM clinic_sales
GROUP BY sales_channel;


-- Q2: Top spending customer (UID + Name + Total Spent)
SELECT 
    c.uid,
    c.name,
    SUM(cs.amount) AS total_spent
FROM clinic_sales cs
JOIN customer c 
    ON cs.uid = c.uid
GROUP BY c.uid, c.name
ORDER BY total_spent DESC
LIMIT 1;


-- Q3: Monthly Profit / Loss (Revenue - Expense)
SELECT 
    DATE_FORMAT(cs.datetime, '%Y-%m') AS month,
    SUM(cs.amount) AS revenue,
    SUM(e.amount) AS expense,
    SUM(cs.amount) - SUM(e.amount) AS profit,
    CASE 
        WHEN SUM(cs.amount) - SUM(e.amount) > 0 THEN 'profitable'
        WHEN SUM(cs.amount) - SUM(e.amount) < 0 THEN 'loss'
        ELSE 'breakeven'
    END AS status
FROM clinic_sales cs
JOIN expenses e 
    ON DATE_FORMAT(cs.datetime, '%Y-%m') = DATE_FORMAT(e.datetime, '%Y-%m')
GROUP BY DATE_FORMAT(cs.datetime, '%Y-%m')
ORDER BY month;


-- Q4: Number of tickets closed per day per channel
-- FIXED for ONLY_FULL_GROUP_BY
SELECT 
    DATE(cs.datetime) AS date,
    cs.sales_channel,
    COUNT(*) AS total_tickets
FROM clinic_sales cs
GROUP BY 
    DATE(cs.datetime),
    cs.sales_channel
ORDER BY 
    DATE(cs.datetime),
    cs.sales_channel;


-- Q5: Number of tickets created per hour per channel
-- FIXED for ONLY_FULL_GROUP_BY
SELECT 
    DATE(cs.datetime) AS date,
    HOUR(cs.datetime) AS hour,
    cs.sales_channel,
    COUNT(*) AS total_created
FROM clinic_sales cs
GROUP BY 
    DATE(cs.datetime),
    HOUR(cs.datetime),
    cs.sales_channel
ORDER BY 
    DATE(cs.datetime),
    HOUR(cs.datetime),
    cs.sales_channel;
