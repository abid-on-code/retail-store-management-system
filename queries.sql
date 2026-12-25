USE retail_store;

-- 1. Display all customers
SELECT * FROM customer;

-- 2. Display all products
SELECT * FROM product;

-- 3. Find electronics products
SELECT * FROM product
WHERE product_type = 'electronics';

-- 4. Find customers whose names start with S
SELECT * FROM customer
WHERE customer_name LIKE 'S%';

-- 5. Count total products
SELECT COUNT(*) AS total_products
FROM product;

-- 6. Calculate total stock
SELECT SUM(stock_quantity) AS total_stock
FROM product;

-- 7. Display customer orders
SELECT
    customer.customer_name,
    orders.order_id,
    orders.order_date
FROM customer
INNER JOIN orders
    ON customer.customer_id = orders.customer_id;

-- 8. Display products in each order
SELECT
    orders.order_id,
    product.product_name,
    order_item.quantity
FROM orders
INNER JOIN order_item
    ON orders.order_id = order_item.order_id
INNER JOIN product
    ON order_item.product_no = product.product_no;

-- 9. Calculate total amount for each order
SELECT
    orders.order_id,
    SUM(product.product_price * order_item.quantity)
        AS total_amount
FROM orders
INNER JOIN order_item
    ON orders.order_id = order_item.order_id
INNER JOIN product
    ON order_item.product_no = product.product_no
GROUP BY orders.order_id;

-- 10. Display all customers, including those without orders
SELECT
    customer.customer_name,
    orders.order_id
FROM customer
LEFT JOIN orders
    ON customer.customer_id = orders.customer_id;