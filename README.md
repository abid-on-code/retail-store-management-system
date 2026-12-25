# Retail Store Management System

A relational database project developed using MySQL to
manage customers, products, orders, and order items.

## Project Features

- Customer management
- Product and inventory tracking
- Order and order item management
- Order status tracking
- Order total calculations
- SQL filtering and reporting

## Technologies

- MySQL
- SQL

## Database Structure

| Table | Purpose |
|-------|---------|
| customer | Stores customer information |
| product | Stores product and inventory information |
| orders | Stores customer orders |
| order_item | Stores products and quantities per order |

## Database Relationships

- Customer → Orders: One-to-Many
- Orders → Order Items: One-to-Many
- Product → Order Items: One-to-Many

## SQL Concepts Applied

- Primary and Foreign Keys
- UNIQUE and CHECK Constraints
- AUTO_INCREMENT
- ENUM
- INNER JOIN and LEFT JOIN
- COUNT() and SUM()
- GROUP BY, WHERE, and LIKE

## How to Run

1. Install MySQL Server and MySQL Workbench.
2. Open the project in MySQL Workbench.
3. Run `schema.sql`.
4. Run `sample_data.sql`.
5. Run `queries.sql` to view the results.

## Learning Outcomes

This project demonstrates relational database design,
data integrity, table relationships, and practical
SQL queries for retail store operations.

## Author

MD. ABID KHAN