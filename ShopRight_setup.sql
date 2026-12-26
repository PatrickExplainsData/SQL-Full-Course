-- ShopRight practice database
-- SQL Full Course, Patrick Explains Data
--
-- How to use it (SQL Server, SSMS):
--   1. Click New Query.
--   2. Paste this whole file.
--   3. Press Execute (F5).
--   4. Right-click Databases > Refresh. You should see ShopRight with 7 tables.
--
-- Some rows are messy on purpose (extra spaces, NULLs, a duplicate). Don't fix them.
--
-- Want to start again? Run these 3 lines first, without the dashes.
-- Warning: they delete the ShopRight database and everything you added to it.
--   USE master;
--   ALTER DATABASE ShopRight SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
--   DROP DATABASE ShopRight;
CREATE DATABASE ShopRight;
GO
USE ShopRight;
GO

CREATE TABLE customers (
  customer_id   INT          PRIMARY KEY,
  first_name    VARCHAR(50)  NOT NULL,
  last_name     VARCHAR(50)  NOT NULL,
  email         VARCHAR(100),
  phone         VARCHAR(20),
  state         VARCHAR(5),
  signup_date   DATE         NOT NULL,
  loyalty_tier  VARCHAR(10)
);

CREATE TABLE products (
  product_id    INT           PRIMARY KEY,
  product_name  VARCHAR(50)   NOT NULL,
  category      VARCHAR(20)   NOT NULL,
  price         DECIMAL(10,2) NOT NULL,
  cost          DECIMAL(10,2) NOT NULL,
  stock_qty     INT           NOT NULL,
  is_active     BIT           NOT NULL
);

CREATE TABLE employees (
  employee_id   INT           PRIMARY KEY,
  first_name    VARCHAR(50)   NOT NULL,
  last_name     VARCHAR(50)   NOT NULL,
  job_title     VARCHAR(50)   NOT NULL,
  department    VARCHAR(30)   NOT NULL,
  manager_id    INT           NULL REFERENCES employees(employee_id),
  hire_date     DATE          NOT NULL,
  salary        DECIMAL(10,2) NOT NULL,
  birth_date    DATE          NOT NULL
);

CREATE TABLE orders (
  order_id      INT          PRIMARY KEY,
  customer_id   INT          NOT NULL REFERENCES customers(customer_id),
  employee_id   INT          NOT NULL REFERENCES employees(employee_id),
  order_date    DATE         NOT NULL,
  created_at    DATETIME2(0) NOT NULL,
  ship_date     DATE         NULL,
  status        VARCHAR(20)  NOT NULL
);

CREATE TABLE order_items (
  order_id      INT           NOT NULL REFERENCES orders(order_id),
  product_id    INT           NOT NULL REFERENCES products(product_id),
  quantity      INT           NOT NULL,
  unit_price    DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (order_id, product_id)
);

CREATE TABLE legacy_orders (
  legacy_id     INT,
  customer_id   INT,
  order_date    DATE,
  amount        DECIMAL(10,2)
);

CREATE TABLE newsletter_signups (
  signup_id     INT,
  email         VARCHAR(100),
  signup_date   DATE
);

INSERT INTO customers VALUES
 (1, 'Jake',   'Miller',  'jake.miller@gmail.com',     '(512) 555-0101', 'TX',  '2025-01-15', 'Gold'),
 (2, 'Emily',  'Carter',  'emily.carter@yahoo.com',    '415-555-0102',   'CA',  '2025-03-02', 'Silver'),
 (3, 'Mike',   'Johnson', 'mike.j@outlook.com',        '212.555.0103',   'NY',  '2025-06-20', 'Bronze'),
 (4, 'Sarah',  'Davis',   'sarah.davis@gmail.com',     '(214) 555-0104', 'TX',  '2025-08-11', 'Gold'),
 (5, 'Tyler',  'Brooks',  'tyler.brooks@gmail.com',    '310-555-0105',   'CA',  '2026-01-05', 'Silver'),
 (6, 'Megan',  'Clark',   '  megan.clark@gmail.com ',  '305 555 0106',   'fl ', '2026-02-14', 'Bronze'),
 (7, 'Chris',  'Lee',     'chris.lee@gmail.com',       NULL,             NULL,  '2026-04-01', NULL),
 (8, 'Ashley', 'Moore',   'ashley.moore@icloud.com',   '206-555-0108',   'WA',  '2026-07-19', 'Bronze');

INSERT INTO products VALUES
 (101, 'Blender',       'Kitchen',  49.99,  30.00,  25, 1),
 (102, 'Air Fryer',     'Kitchen',  89.00,  55.00,  12, 1),
 (103, 'Coffee Maker',  'Kitchen', 120.00,  70.00,   8, 1),
 (104, 'Desk Lamp',     'Home',     25.50,  12.00,  40, 1),
 (105, 'Desk Chair',    'Office',  199.00, 120.00,   5, 1),
 (106, 'Notebook',      'Office',    3.99,   1.20, 300, 1),
 (107, 'Throw Pillow',  'Home',     19.99,   8.00,  60, 1),
 (108, 'Standing Desk', 'Office',  449.00, 300.00,   0, 0);

INSERT INTO employees VALUES
 (1, 'Linda',   'Harris', 'CEO',                'Management', NULL, '2015-03-01', 250000, '1970-05-12'),
 (2, 'Robert',  'King',   'Sales Director',     'Sales',      1,    '2017-06-15', 150000, '1978-11-02'),
 (3, 'Karen',   'Wright', 'Operations Manager', 'Operations', 1,    '2018-01-10', 120000, '1982-02-28'),
 (4, 'David',   'Scott',  'Sales Rep',          'Sales',      2,    '2020-09-01',  65000, '1992-07-19'),
 (5, 'Jessica', 'Young',  'Sales Rep',          'Sales',      2,    '2022-04-18',  62000, '1995-12-05'),
 (6, 'Brian',   'Adams',  'Warehouse Lead',     'Operations', 3,    '2019-11-25',  58000, '1988-03-30'),
 (7, 'Nicole',  'Turner', 'Sales Rep',          'Sales',      2,    '2025-02-03',  60000, '1999-08-21');

INSERT INTO orders VALUES
 (1001, 1, 4, '2025-09-02', '2025-09-02 10:15:00', '2025-09-04', 'completed'),
 (1002, 2, 5, '2025-09-03', '2025-09-03 14:40:00', '2025-09-08', 'completed'),
 (1003, 3, 4, '2025-10-03', '2025-10-03 09:05:00', '2025-10-06', 'returned'),
 (1004, 4, 7, '2025-11-05', '2025-11-05 19:30:00', '2025-11-07', 'completed'),
 (1005, 5, 5, '2026-01-06', '2026-01-06 11:00:00', NULL,         'cancelled'),
 (1006, 1, 4, '2026-01-08', '2026-01-08 08:45:00', '2026-01-09', 'completed'),
 (1007, 2, 5, '2026-02-10', '2026-02-10 16:20:00', '2026-02-13', 'completed'),
 (1008, 6, 7, '2026-02-11', '2026-02-11 21:55:00', '2026-02-12', 'completed'),
 (1009, 7, 4, '2026-03-12', '2026-03-12 13:10:00', '2026-03-16', 'completed'),
 (1010, 4, 7, '2026-09-14', '2026-09-14 10:00:00', '2026-09-15', 'completed'),
 (1011, 1, 5, '2026-09-20', '2026-09-20 23:40:00', '2026-09-23', 'completed'),
 (1012, 2, 4, '2026-10-02', '2026-10-02 12:30:00', '2026-10-05', 'completed'),
 (1013, 3, 7, '2026-10-15', '2026-10-15 17:05:00', '2026-10-17', 'completed');

INSERT INTO order_items VALUES
 (1001, 101, 1,  49.99), (1001, 106, 2,   3.99),
 (1002, 102, 2,  89.00),
 (1003, 104, 1,  25.50),
 (1004, 103, 1, 120.00), (1004, 107, 2,  19.99),
 (1005, 105, 1, 199.00),
 (1006, 102, 1,  89.00),
 (1007, 104, 3,  25.50),
 (1008, 101, 1,  49.99),
 (1009, 106, 5,   3.99),
 (1010, 105, 1, 199.00), (1010, 104, 1,  25.50),
 (1011, 103, 1, 115.00),
 (1012, 101, 2,  49.99), (1012, 107, 1,  19.99),
 (1013, 102, 1,  89.00);

INSERT INTO legacy_orders VALUES
 (1,  2, '2024-11-20',  64.00),
 (2, 99, '2024-12-01', 150.00),
 (3,  3, '2024-12-15',  42.50),
 (4,  3, '2024-12-15',  42.50);

INSERT INTO newsletter_signups VALUES
 (1, ' Jake.Miller@gmail.com',  '2025-02-01'),
 (2, 'jake.miller@gmail.com',   '2025-05-10'),
 (3, 'emily.carter@yahoo.com',  '2025-03-05'),
 (4, 'ashley.moore@icloud.com', '2026-07-20'),
 (5, 'kevin.ross@gmail.com',    '2026-08-02');

-- Check: you should see 8, 8, 7, 13, 17, 4, 5
SELECT 'customers' AS table_name, COUNT(*) AS total_rows FROM customers
UNION ALL SELECT 'products',           COUNT(*) FROM products
UNION ALL SELECT 'employees',          COUNT(*) FROM employees
UNION ALL SELECT 'orders',             COUNT(*) FROM orders
UNION ALL SELECT 'order_items',        COUNT(*) FROM order_items
UNION ALL SELECT 'legacy_orders',      COUNT(*) FROM legacy_orders
UNION ALL SELECT 'newsletter_signups', COUNT(*) FROM newsletter_signups;