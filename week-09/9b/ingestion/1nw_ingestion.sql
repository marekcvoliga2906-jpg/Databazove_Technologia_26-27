-- Active: 1795888337912@@127.0.0.1@5432@northwind_elt
-- CREATE DATABASE northwind_elt;

CREATE SCHEMA IF NOT EXISTS bronze;
CREATE SCHEMA IF NOT EXISTS silver;
CREATE SCHEMA IF NOT EXISTS gold;

DROP TABLE IF EXISTS bronze.orderdetails CASCADE;
DROP TABLE IF EXISTS bronze.orders CASCADE;
DROP TABLE IF EXISTS bronze.products CASCADE;
DROP TABLE IF EXISTS bronze.categories CASCADE;
DROP TABLE IF EXISTS bronze.suppliers CASCADE;
DROP TABLE IF EXISTS bronze.customers CASCADE;
DROP TABLE IF EXISTS bronze.employees CASCADE;
DROP TABLE IF EXISTS bronze.shippers CASCADE;

CREATE TABLE bronze.categories (
    categoryid      INT PRIMARY KEY,
    categoryname    VARCHAR(50),
    description     TEXT
);

CREATE TABLE bronze.customers (
    customerid      INT PRIMARY KEY,
    customername    VARCHAR(100),
    contactname     VARCHAR(100),
    address         VARCHAR(150),
    city            VARCHAR(50),
    postalcode      VARCHAR(20),
    country         VARCHAR(50)
);

CREATE TABLE bronze.employees (
    employeeid      INT PRIMARY KEY,
    lastname        VARCHAR(50),
    firstname       VARCHAR(50),
    birthdate       DATE,
    photo           VARCHAR(50),
    notes           TEXT
);

CREATE TABLE bronze.shippers (
    shipperid       INT PRIMARY KEY,
    shippername     VARCHAR(50),
    phone           VARCHAR(30)
);

CREATE TABLE bronze.suppliers (
    supplierid      INT PRIMARY KEY,
    suppliername    VARCHAR(100),
    contactname     VARCHAR(100),
    address         VARCHAR(150),
    city            VARCHAR(50),
    postalcode      VARCHAR(20),
    country         VARCHAR(50),
    phone           VARCHAR(30)
);

CREATE TABLE bronze.products (
    productid       INT PRIMARY KEY,
    productname     VARCHAR(100),
    supplierid      INT,
    categoryid      INT,
    unit            VARCHAR(50),
    price           NUMERIC(10, 2)
);

CREATE TABLE bronze.orders (
    orderid         INT PRIMARY KEY,
    customerid      INT,
    employeeid      INT,
    orderdate       DATE,
    shipperid       INT
);

CREATE TABLE bronze.orderdetails (
    orderdetailid   INT PRIMARY KEY,
    orderid         INT,
    productid       INT,
    quantity        INT
);

COPY bronze.categories
FROM 'D:\Vysoká škola\2Rocnik\DBS\Databazove_Technologia_26-27\week-09\9b\data\categories.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');

COPY bronze.customers
FROM 'D:\Vysoká škola\2Rocnik\DBS\Databazove_Technologia_26-27\week-09\9b\data\customers.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');

COPY bronze.employees
FROM 'D:\Vysoká škola\2Rocnik\DBS\Databazove_Technologia_26-27\week-09\9b\data\employees.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');

COPY bronze.shippers
FROM 'D:\Vysoká škola\2Rocnik\DBS\Databazove_Technologia_26-27\week-09\9b\data\shippers.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');

COPY bronze.suppliers
FROM 'D:\Vysoká škola\2Rocnik\DBS\Databazove_Technologia_26-27\week-09\9b\data\suppliers.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');

COPY bronze.products
FROM 'D:\Vysoká škola\2Rocnik\DBS\Databazove_Technologia_26-27\week-09\9b\data\products.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');

COPY bronze.orders
FROM 'D:\Vysoká škola\2Rocnik\DBS\Databazove_Technologia_26-27\week-09\9b\data\orders.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');

COPY bronze.orderdetails
FROM 'D:\Vysoká škola\2Rocnik\DBS\Databazove_Technologia_26-27\week-09\9b\data\orderdetails.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');