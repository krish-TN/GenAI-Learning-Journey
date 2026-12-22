create database hotel_db;
use hotel_db;


-- Customers
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);
-- Restaurants
CREATE TABLE Restaurants (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(50),
    cuisine VARCHAR(50),
    city VARCHAR(50)
);
-- Orders
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    order_amount DECIMAL(10,2),
    order_date DATE,
    order_status VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id)
);

show tables;

-- Customers
INSERT INTO Customers VALUES
(1,'Arun','Chennai'),
(2,'Bala','Coimbatore'),
(3,'Charan','Chennai'),
(4,'Divya','Madurai'),
(5,'Ezhil','Bangalore'),
(6,'Farah','Chennai');
-- Restaurants
INSERT INTO Restaurants VALUES
(101,'A2B','South Indian','Chennai'),
(102,'Dominos','Pizza','Chennai'),
(103,'SS Hyderabad','Biryani','Coimbatore'),
(104,'Burger King','Fast Food','Bangalore'),
(105,'Anjappar','Chettinad','Madurai');
-- Orders
INSERT INTO Orders VALUES
(1001,1,101,250,'2026-11-01','Delivered'),
(1002,1,102,450,'2026-11-02','Delivered'),
(1003,2,103,600,'2026-11-03','Delivered'),
(1004,2,103,300,'2026-11-04','Cancelled'),
(1005,3,101,350,'2026-11-05','Delivered'),
(1006,3,102,700,'2026-11-06','Delivered'),
(1007,4,105,500,'2026-11-07','Pending'),
(1008,4,105,400,'2026-11-08','Delivered'),
(1009,5,104,800,'2026-11-09','Delivered'),
(1010,5,104,250,'2026-11-10','Delivered'),
(1011,6,101,150,'2026-11-11','Cancelled'),
(1012,6,102,550,'2026-11-12','Delivered');

select * from orders;

-- CTE 
with cus_delivered as ( select * from orders where status = 'delivered' )
select * from cus_delivered;

-- calculate using cte & groupby total delivered amount by each customer


-- CTE WITH join
with cus_delivered as ( 
		select * from orders where status = 'delivered'
        ),
	cus_spend as ( 
		select customer_id, status, sum(order_amount) as total 
		from orders 
		where status = 'delivered' 
		group by customer_id
		) 
select c.customer_id, c.customer_name, cs.total
from customers c
join cus_spend cs
on c.customer_id = cs.customer_id;

-- multiple CTE


-- find restauarant having more than one order using cte and groupby
with res_details as (
	select restaurant_id, count(order_id) from orders group by restaurant_id having count(order_id) > 1
    )
select * from res_details;

select *, sum(order_amount) over() as tot_amount from orders;
select sum(order_amount) as tot_amo from orders;

select *,sum(order_amount) over (partition by customer_id, order_status) as total_amo,avg(order_amount) over (partition by customer_id, order_status) as tomo from orders;

select *, sum(order_amount) over (partition by customer_id) as finds from orders;




