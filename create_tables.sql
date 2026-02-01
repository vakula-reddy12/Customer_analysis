CREATE DATABASE customer_analysis;
USE customer_analysis;

-- creating  customer tables 
create table Customer(
customer_id int ,
customer_name varchar(20),
city varchar(23),
signup_date date );

-- creating products table 

create table Products(
product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- creating order tables

create table Orders( 
order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    order_date DATE,
    quantity INT,
    amount DECIMAL(10,2)
);