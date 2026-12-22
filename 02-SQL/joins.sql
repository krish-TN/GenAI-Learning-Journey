-- inner- intersection, 
-- left, 
-- right, 
-- cross- all possible combination, 
-- self- its joins from its own single table.

create database joinss;
use joinss;

create table customers(
cus_id int,
cus_name varchar(20),
city varchar(30)
);

alter table customers modify cus_id int primary key;

insert into customers values 
(101,'krishna','trichy'),
(101,'Madhura','chennai'),
(102,'bheem',besent),
(504,105,'raju',');

create table orders(
ord_id int primary key,
cus_id int,
product varchar(20),
amount int,
foreign key(cus_id) references customers(cus_id));

desc orders;
desc customers;

insert into orders values 
(501,101,'Laptop',50000),
(502,101,'Mouse',1000),
(503,102,'Mobile',20000),
(504,105,'Keyboard',2000);

-- inner join
select * form customers c
inner join orders o 
on c.customer_id = o.customer_id;

-- cus who as placed order
select c.customer_name,
sum(o.amount) as total
from customer c
inner join orders o
on c.customer_id = o.customer
group by c.customer_name;

-- find the customer who dont place orders

