\set ON_ERROR_STOP on

BEGIN;

CREATE SCHEMA IF NOT EXISTS bronze;

DROP TABLE IF EXISTS bronze.orderdetails CASCADE;
DROP TABLE IF EXISTS bronze.orders CASCADE;
DROP TABLE IF EXISTS bronze.products CASCADE;
DROP TABLE IF EXISTS bronze.categories CASCADE;
DROP TABLE IF EXISTS bronze.suppliers CASCADE;
DROP TABLE IF EXISTS bronze.customers CASCADE;
DROP TABLE IF EXISTS bronze.employees CASCADE;
DROP TABLE IF EXISTS bronze.shippers CASCADE;

CREATE TABLE bronze.categories (
    categoryid INT PRIMARY KEY,
    categoryname VARCHAR(50),
    description TEXT
);

CREATE TABLE bronze.customers (
    customerid INT PRIMARY KEY,
    customername VARCHAR(100),
    contactname VARCHAR(100),
    address VARCHAR(150),
    city VARCHAR(50),
    postalcode VARCHAR(20),
    country VARCHAR(50)
);

CREATE TABLE bronze.employees (
    employeeid INT PRIMARY KEY,
    lastname VARCHAR(50),
    firstname VARCHAR(50),
    birthdate TIMESTAMP,
    photo VARCHAR(50),
    notes TEXT
);

CREATE TABLE bronze.shippers (
    shipperid INT PRIMARY KEY,
    shippername VARCHAR(50),
    phone VARCHAR(30)
);

CREATE TABLE bronze.suppliers (
    supplierid INT PRIMARY KEY,
    suppliername VARCHAR(100),
    contactname VARCHAR(100),
    address VARCHAR(150),
    city VARCHAR(50),
    postalcode VARCHAR(20),
    country VARCHAR(50),
    phone VARCHAR(30)
);

CREATE TABLE bronze.products (
    productid INT PRIMARY KEY,
    productname VARCHAR(100),
    supplierid INT,
    categoryid INT,
    unit VARCHAR(50),
    price NUMERIC(10, 2)
);

CREATE TABLE bronze.orders (
    orderid INT PRIMARY KEY,
    customerid INT,
    employeeid INT,
    orderdate TIMESTAMP,
    shipperid INT
);

CREATE TABLE bronze.orderdetails (
    orderdetailid INT PRIMARY KEY,
    orderid INT,
    productid INT,
    quantity INT
);

\copy bronze.categories FROM 'ingestion/data/categories.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8')
\copy bronze.customers FROM 'ingestion/data/customers.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8')
\copy bronze.employees FROM 'ingestion/data/employees.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8')
\copy bronze.shippers FROM 'ingestion/data/shippers.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8')
\copy bronze.suppliers FROM 'ingestion/data/suppliers.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8')
\copy bronze.products FROM 'ingestion/data/products.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8')
\copy bronze.orders FROM 'ingestion/data/orders.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8')
\copy bronze.orderdetails FROM 'ingestion/data/orderdetails.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8')

COMMIT;
