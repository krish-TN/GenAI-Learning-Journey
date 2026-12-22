use amazondb;

create table amazon_sales(
sale_id int,
category varchar(20),
product varchar(20),
sale_date date,
amount int
);

insert into amazon_sales values
(1, 'electronics', 'iphone 15', '2026-01-05', 80000),
(2, 'electronics', 'echo dot', '2026-01-12', 5000),
(3, 'electronics', 'kindle', '2026-01-20', 12000),
(4, 'electronics', 'fire tv stick', '2026-01-28', 5000),
(5, 'books', 'atomic habit', '2026-01-03', 500),
(6, 'books', 'deep work', '2026-01-15', 600),
(7, 'books', 'python crash course', '2026-01-25', 600),
(8, 'books', 'clean code', '2026-02-02', 900);

select * from amazon_sales;

select * from amazon_sales t1 
where exists (select 1 from amazon_sale t2 
where t2.amount = t1.amount);

-- find product who 

select *, row_number()
over(
order by amount desc)as r_no
from amazon_sales;

-- parti by category and find total 
select *, sum(amount) over (partition by category)as t_amount from amazon_sales;

select distinct category, count(*) over(partition by category) as no_of_count from amazon_sales;

-- min & max
select distinct category,
min(amount) over (partition by category) as min_value,
max(amount) over (partition by category) as max_value
from amazon_sales;


select distinct coloum_name,
min(coloum_name) over (partition by coloum_name) as min_value,
max(coloum_name) over (partition by coloum_name) as max_value
from table_name;


