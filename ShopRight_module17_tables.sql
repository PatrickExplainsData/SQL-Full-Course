-- Extra tables for Module 17 (Real-World SQL Problem Solving)
-- Run ShopRight_setup.sql first. Then run this file once, before Module 17.

USE ShopRight;
GO

CREATE TABLE account_transactions (
  txn_id INT PRIMARY KEY, customer_id INT, txn_time DATETIME2(0),
  amount DECIMAL(10,2), txn_type VARCHAR(20), city VARCHAR(50)
);
INSERT INTO account_transactions VALUES
 (1, 1, '2026-11-01 09:00',  500.00, 'deposit',  'Austin'),
 (2, 1, '2026-11-02 12:10',  -49.99, 'purchase', 'Austin'),
 (3, 1, '2026-11-05 18:30',  -89.00, 'purchase', 'Austin'),
 (4, 1, '2026-11-06 10:00',   20.00, 'refund',   'Austin'),
 (5, 4, '2026-11-01 08:00', 1000.00, 'deposit',  'Dallas'),
 (6, 4, '2026-11-03 14:00', -120.00, 'purchase', 'Dallas'),
 (7, 4, '2026-11-10 02:01', -199.00, 'purchase', 'Dallas'),
 (8, 4, '2026-11-10 02:04', -449.00, 'purchase', 'Miami'),
 (9, 4, '2026-11-10 02:07', -199.00, 'purchase', 'Seattle'),
 (10, 2, '2026-11-02 11:00', 300.00, 'deposit',  'San Francisco'),
 (11, 2, '2026-11-04 16:45', -76.50, 'purchase', 'San Francisco'),
 (12, 2, '2026-11-08 13:20', -19.99, 'purchase', 'San Francisco');

CREATE TABLE daily_logins (customer_id INT, login_date DATE);
INSERT INTO daily_logins VALUES
 (1, '2026-11-01'), (1, '2026-11-02'), (1, '2026-11-03'), (1, '2026-11-05'), (1, '2026-11-06'), (1, '2026-11-09'),
 (2, '2026-11-02'), (2, '2026-11-03'), (2, '2026-11-04'), (2, '2026-11-05'),
 (4, '2026-11-07'), (4, '2026-11-09');

CREATE TABLE customer_address_history (
  customer_id INT, state VARCHAR(5), valid_from DATE, valid_to DATE NULL
);
INSERT INTO customer_address_history VALUES
 (1, 'TX', '2025-01-15', '2026-03-31'),
 (1, 'CO', '2026-04-01', NULL),
 (2, 'CA', '2025-03-02', NULL),
 (4, 'TX', '2025-08-11', NULL);
GO

CREATE VIEW dbo.v_completed_orders AS
SELECT o.order_id, o.customer_id, o.employee_id, o.order_date,
       SUM(oi.quantity * oi.unit_price) AS order_value
FROM dbo.orders AS o
JOIN dbo.order_items AS oi ON oi.order_id = o.order_id
WHERE o.status = 'completed'
GROUP BY o.order_id, o.customer_id, o.employee_id, o.order_date;
GO

-- Check: you should see 11 rows and a total of 1179.86
SELECT COUNT(*) AS total_orders, SUM(order_value) AS total_revenue FROM dbo.v_completed_orders;
