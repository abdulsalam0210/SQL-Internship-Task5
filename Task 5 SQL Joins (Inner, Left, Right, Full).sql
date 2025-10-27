-- Task 5: SQL Joins (Inner, Left, Right, Full)
-- Author: Abdul Salam (alexabdul413@gmail.com)

USE ecommerce;

-- 1️ INNER JOIN — Shows records present in both tables
SELECT u.user_id, u.username, o.order_id, o.total_amount
FROM users AS u
INNER JOIN orders AS o
ON u.user_id = o.user_id;

-- 2️ LEFT JOIN — Shows all users even if they don’t have orders
SELECT u.user_id, u.username, o.order_id, o.total_amount
FROM users AS u
LEFT JOIN orders AS o
ON u.user_id = o.user_id;

-- 3️ RIGHT JOIN — Shows all orders even if user data is missing
SELECT u.user_id, u.username, o.order_id, o.total_amount
FROM users AS u
RIGHT JOIN orders AS o
ON u.user_id = o.user_id;

-- 4️ FULL OUTER JOIN — Combines LEFT and RIGHT (all users + all orders)
SELECT u.user_id, u.username, o.order_id, o.total_amount
FROM users AS u
LEFT JOIN orders AS o ON u.user_id = o.user_id
UNION
SELECT u.user_id, u.username, o.order_id, o.total_amount
FROM users AS u
RIGHT JOIN orders AS o ON u.user_id = o.user_id;

-- 5️ JOINING MORE THAN TWO TABLES
SELECT u.username, o.order_id, p.payment_method, p.payment_status
FROM users AS u
JOIN orders AS o ON u.user_id = o.user_id
JOIN payments AS p ON o.order_id = p.order_id;

-- 6️ SELF JOIN — Compare users with same last name
SELECT a.username AS UserA, b.username AS UserB, a.last_name
FROM users AS a
JOIN users AS b
ON a.last_name = b.last_name AND a.user_id <> b.user_id;

-- 7️ CROSS JOIN — Cartesian product of all users and categories
SELECT u.username, c.name AS category
FROM users AS u
CROSS JOIN categories AS c;

-- ✅ End of Task 5 Script
