CREATE DATABASE IF NOT EXISTS retail_store;
USE retail_store;

CREATE TABLE customer (
    customer_id INT NOT NULL AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(100),
    address VARCHAR(255) NOT NULL,
    PRIMARY KEY (customer_id),
    UNIQUE (phone)
);

CREATE TABLE product (
    product_no INT NOT NULL AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    product_type ENUM(
        'electronics', 'stationery', 'food', 'beverage'
    ) DEFAULT NULL,
    product_price DECIMAL(10,2) NOT NULL,
    stock_quantity SMALLINT NOT NULL DEFAULT 0,
    PRIMARY KEY (product_no),
    CHECK (product_price > 0),
    CHECK (stock_quantity >= 0)
);

CREATE TABLE orders (
    order_id INT NOT NULL AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status ENUM(
        'pending', 'delivered', 'cancelled'
    ) DEFAULT 'pending',
    PRIMARY KEY (order_id),
    FOREIGN KEY (customer_id)
        REFERENCES customer(customer_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE order_item (
    order_id INT NOT NULL,
    product_no INT NOT NULL,
    quantity SMALLINT NOT NULL,
    PRIMARY KEY (order_id, product_no),
    CHECK (quantity > 0),
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (product_no)
        REFERENCES product(product_no)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);