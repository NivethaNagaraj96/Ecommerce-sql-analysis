create database ecommerce_db;
use ecommerce_db;
create table customers (
customer_id int primary key,
customer_name varchar(100),
email varchar(20),
city varchar(50),
phone varchar(20)
);
select * from customers;
create table orders (
order_id int primary key,
customer_id varchar(100),
order_date date,
product_name varchar(100),
quantity int,
amount decimal(10.2),
status varchar(30)
);
select * from orders;
INSERT INTO customers VALUES(1, 'Anitha', 'anitha@gmail.com', 'Chennai',9097678909),
(2, 'Priya', 'priya@gmail.com', 'Bangalore',8907654321),
(3, 'Kavya', 'kavya@gmail.com', 'Coimbatore',7654389021),
(4, 'Divya', 'divya@gmail.com', 'Madurai',8765490345),
(5, 'Sneha', 'sneha@gmail.com', 'Chennai',8790654321);
select * from customers;
INSERT INTO orders VALUES(101, 1, '2026-01-05', 'Laptop',1, 55000, 'Delivered'),
(102, 2, '2026-01-10', 'Mobile', 1, 25000, 'Delivered'),
(103, 1, '2026-02-05', 'Headphones',2, 4000, 'Delivered'),
(104, 3, '2026-02-12', 'Shoes',2, 6000, 'Returned'),
(108, 1, '2026-03-15', 'Keyboard',1, 2500, 'Delivered'),
(107, 5, '2026-03-10', 'Bag',2, 5000, 'Delivered'),
(110, 4, '2026-03-25', 'Monitor',1, 12000, 'Delivered');
select * from orders;
select product_name,amount,order_id
from orders;
select 
 c.customer_name,   
 c.city,    
 o.product_name,   
 o.amount,   
 o.status
 from customers c
 join orders o
 on c.customer_id = o.customer_id;
SELECT    
c.customer_id,  
c.customer_name,   
SUM(o.amount) AS total_spent 
from customers c
 join orders o
 on c.customer_id = o.customer_id
 WHERE o.status <> 'Returned'
 GROUP BY c.customer_id, c.customer_name
 ORDER BY total_spent DESC;
SELECT   
DATE_FORMAT(order_date, '%Y-%m') AS month,
SUM(amount) AS monthly_revenue
FROM orders
WHERE status <> 'Returned'
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;
SELECT   
 product_name,    
 COUNT(*) AS return_count, 
 SUM(amount) AS returned_amount
 FROM orders
 WHERE status = 'Returned'
 GROUP BY product_name
 ORDER BY return_count DESC;
SELECT    
c.customer_name,    
SUM(o.amount) AS total_spent, 
RANK() OVER (ORDER BY SUM(o.amount) DESC) 
AS customer_rank
FROM customers c 
JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.status <> 'Returned'
GROUP BY c.customer_id, c.customer_name;

