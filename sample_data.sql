USE retail_store;

-- Customers
INSERT INTO customer
    (customer_name, phone, email, address)
VALUES
('Rahim Uddin', '01711000001', 'rahim@example.com', 'Dhaka'),
('Nusrat Jahan', '01711000002', 'nusrat@example.com', 'Chattogram'),
('Karim Hossain', '01711000003', NULL, 'Rajshahi'),
('Sumaiya Akter', '01711000004', 'sumaiya@example.com', 'Dhaka'),
('Tanvir Ahmed', '01711000005', NULL, 'Sylhet');

-- Products
INSERT INTO product
    (product_name, product_type, product_price, stock_quantity)
VALUES
('Laptop', 'electronics', 67000, 10),
('Mobile', 'electronics', 23500, 25),
('Watch', 'electronics', 8650, 15),
('Notebook', 'stationery', 120, 200),
('Pen', 'stationery', 15, 500),
('Coca-Cola', 'beverage', 35, 300),
('Seven-Up', 'beverage', 55, 250),
('Biscuit', 'food', 40, 5);

-- Orders
INSERT INTO orders
    (customer_id, order_date, order_status)
VALUES
(1, '2026-11-02 10:30:00', 'delivered'),
(2, '2026-11-15 14:00:00', 'delivered'),
(1, '2026-11-28 09:15:00', 'pending'),
(4, '2026-12-01 16:45:00', 'pending'),
(3, '2026-12-05 11:20:00', 'cancelled');

-- Order items
INSERT INTO order_item
    (order_id, product_no, quantity)
VALUES
(1, 1, 1),
(1, 5, 3),
(2, 2, 1),
(2, 6, 4),
(3, 3, 2),
(3, 4, 5),
(4, 7, 6),
(4, 4, 2),
(5, 5, 10);