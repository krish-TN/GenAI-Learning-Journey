-- DML 
-- 1. CREATE
create database demo_db1;
use demo_db1;

create table customer(
id int,
name varchar(30),
address varchar(30),
email varchar(30)
);

desc customer;

-- 2. ALTER
alter table customer add m_number int;
alter table customer modify name varchar(50);
alter table customer drop column email;

-- 3. RENAME
rename table customer to customer_table;

-- EXAMPLE WITH SWIGGY DB

create database swiggy_db;
use swiggy_db;

create table orders(
c_id int,
o_id int,
food_item varchar(30),
amount int);

desc orders;

insert into orders values 
(1,100,"briyani",100),
(2,101,"juice",50),
(3,102,"noodels",100),
(4,103,"grill",250),
(5,104,"chicken_parotta",120),
(1,105,"butter masala",200),
(2,106,"icecream",100),
(2,107,"naan",100),
(3,108,"chicken65",200),
(4,109,"chickenfriedrice",150);

select * from orders;

update orders set food_item = "bbq" where c_id = 4;

set sql_safe_updates = 0;

update orders set food_item = "grill" where o_id = 109;

delete from orders where c_id = 5;

delete from orders where o_id = 102;

select c_id, food_item from orders;

select * from orders where amount > 100;

insert into orders values
(1,110,"bbq",500);

select * from orders where food_item = "bbq";

select * from orders order by amount desc;