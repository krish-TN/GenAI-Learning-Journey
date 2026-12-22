-- STEP 1 CREATE & USE DATABASE
create database flowershop;
use flowershop;

-- STEP 2 CREATE TABLES FOR CUSTOMER, FLOWERS, ORDERS.

-- FLOWER TABLE (F_ID, F_NAME, COLOUR, PRICE, STOCK).
create table flower(
f_id int,
f_name varchar(30),
colour varchar(30),
price int,
stock int);

desc flower;

insert into flower values
(1,'jasmin', 'white', 200,10),
(2,'rose', 'red', 300,15),
(3,'lilly', 'white', 300,5),
(4,'lotus', 'rose', 100,20),
(5,'sunflower', 'yellow', 500,25);

select * from flower;

-- CUSTOMER TABLE (id, name, city, ph)

create table customer(
c_id int,
c_name varchar(30),
city varchar(30),
ph_number varchar(30));

desc customer;

insert into customer values
(101,'rajini', 'adyar', 6542387942),
(102,'suriya', 'tambaram', 9456347842),
(103,'AK', 'guindy', 7536489512),
(104,'kamal', 'marina', 7536984253),
(105,'SRK', 'velachery', 6842365715);

select * from customer;

-- ORDERS TABLE (o_id, c_id, f_id, quantity, t_amount)
create table orders(
o_id int,
f_id int,
c_id int,
quantity int,
t_amount int);

desc orders;

insert into orders values
(201,24, 123,2,400),
(202,42, 21, 4,320),
(203,22, 30, 7,150),
(204,44, 52, 5,400),
(205,33, 27, 7,200);

select * from orders;

-- 1. DISPLAY ALL THE TABLES
show tables;

-- 2. DISPLAY ALL TABEL STRUCTURE
describe customer;
desc flower;
desc orders;

-- 3. retrive all records for the table
SELECT * FROM customer;
SELECT * FROM flower;
SELECT * FROM orders;

-- 4. SHOW F_PRICE AND F_NAME
select price, f_name from flower;

-- 5. DISPLAY THE FLOWER DATA WHO PRICE IS OVER 100
select * from flower where price > 100;

-- 6. SHOW THE RED COLOUR FLOWERS
select * from flower where colour = 'red';

-- 7. DISPLAY FLOWERS DATA WHOSE STOCK > 50 
select * from flower where stock > 2;

-- 8. DISPLAY FLOWER BASED ON PRICE IN ASCE( ORDER BY)
select * from flower order by price;

-- 9. UPDATE INCREASE THE PRICE OF ROSE TO 20 RUPEES
-- IF SAFE MODE ERROR
set sql_safe_updates = 0;
update flower set price = 20 where f_id = 2;
select * from flower;

-- 10. change customer city to trichy
select * from customer;
update customer set city = 'trichy' where c_id = 102;

-- 11. DELETE C_ID 4, F_ID 2
delete from customer where c_id = 4;
delete from flower where f_id = 2;
select * from customer, flower;

-- 12. ALTER ADD A NEW COLOUM NAME IN FLOWER TABLE : FLOWER TYPE
alter table flower add flower_type varchar(40);

-- 13. ALTER modify the flower name coloumn size to 100
alter table flower modify f_name varchar(100);
desc flower;
  
-- 14. RENAME THE FLOWER TABLE TO FLOWERTABLE
rename table flower to flowertable;
show tables;

-- 15. DISTINT query to show city, f_name, colour
select distinct city from customer;

-- 16. DISTINT query to show f_name, colour
select distinct f_name from flowertable;
select distinct colour from flowertable;

-- 17. LIMIT QUERY using to show first 2 data
select * from flowertable limit 2;

-- 18. SHOW PRICE DECS ORDER LIMIT 2
select * from flowertable order by price desc;
select * from flowertable order by price desc limit 2;
