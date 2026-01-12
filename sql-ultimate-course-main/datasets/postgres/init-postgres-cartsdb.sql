-- Enable dblink
CREATE EXTENSION IF NOT EXISTS dblink;

-- Drop and recreate the database
SELECT dblink_exec('dbname=postgres', 'DROP DATABASE IF EXISTS cartsdb');
SELECT dblink_exec('dbname=postgres', 'CREATE DATABASE cartsdb');

-- ======================================================   
-- Create tables in cartsdb
-- ======================================================

SELECT dblink_exec('dbname=cartsdb',
$cmd$

DROP SCHEMA IF EXISTS carts CASCADE;
CREATE SCHEMA carts;

CREATE TABLE carts.customers (
    id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    country VARCHAR(50),
    score INT
);

INSERT INTO carts.customers (id, first_name, country, score) VALUES
    (1, 'Maria', 'Germany', 350),
    (2, 'John', 'USA', 900),
    (3, 'Georg', 'UK', 750),
    (4, 'Martin', 'Germany', 500),
    (5, 'Peter', 'USA', 0);
-- ======================================================
-- orders table
-- ======================================================


CREATE TABLE carts.orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE,
    sales INT
);

INSERT INTO carts.orders (order_id, customer_id, order_date, sales) VALUES

    (1001, 1, '2021-01-11', 35),
    (1002, 2, '2021-04-05', 15),
    (1003, 3, '2021-06-18', 20),
    (1004, 6, '2021-08-31', 10);
$cmd$
);


-- SELECT dblink_exec('dbname=postgres', 'DROP DATABASE IF EXISTS cartsdb');
-- DROP DATABASE IF EXISTS cartsdb;

