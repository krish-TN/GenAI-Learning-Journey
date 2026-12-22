create database netflixdb;
use netflixdb;

create table netflix(
show_id int primary key,
title varchar(100),
genre varchar(50),
country varchar(50),
release_year int,
rating decimal (3,1),
total_views int,
show_type varchar(20)
);

desc netflix;

INSERT INTO netflix VALUES
(1,  'Stranger Things', 'Sci-Fi',   'USA',     2016, 9.0, 500000, 'Series'),
(2,  'Dark',            'Sci-Fi',   'Germany', 2017, 8.7, 300000, 'Series'),
(3,  'Money Heist',     'Crime',    'Spain',   2018, 8.5, 700000, 'Series'),
(4,  'Extraction',      'Action',   'USA',     2020, 7.5, 800000, 'Movie'),
(5,  'Wednesday',       'Comedy',   'USA',     2022, 8.2, 600000, 'Series'),
(6,  'RRR',             'Action',   'India',   2022, 8.8, 900000, 'Movie'),
(7,  'Leo',             'Action',   'India',   2023, 7.8, 750000, 'Movie'),
(8,  'Lupin',           'Crime',    'France',  2021, 7.9, 400000, 'Series'),
(9,  'The Platform',    'Thriller', 'Spain',   2019, 7.0, 250000, 'Movie'),
(10, 'Dangal',          'Drama',    'India',   2016, 8.4, 650000, 'Movie');

select * from netflix;

-- count ==> occrences
select count(*) as total_rows from netflix;

-- to count only movies
select count(*) as total_movies from netflix where show_type = 'movie';

-- sum()
select sum(total_views) as total_views from netflix;

-- average as avg()
select avg(rating) as average_rating from netflix;

-- min()
select min(total_views) as min_total_views from netflix;

-- max()
select max(total_views) as max_total_views from netflix;

-- group by & count
select genre,
count(*) as total from netflix
group by genre;

-- group by & sum
select genre,
sum(total_views) as total_views_by_genre from netflix
group by genre;

-- group by & avg
select genre,
avg(rating) as avg_rating_by_genre from netflix
group by genre;

-- highet rated title in each genre
select genre,title,
max(rating) as high_rate_by_title_with_genre from netflix
group by genre,title;

-- find min & max views by genre
select genre,
max(rating) as max_by_genre,
min(rating) as min_by_genre from netflix
group by genre,title;

-- filter by having 
select genre,
count(*) as total_title from netflix
group by genre
having count(*) >=2;   -- if can we use count insted name

-- find country having more then one movie
select country,
count(*) as total_movies from netflix
where show_type = 'movie'
group by country
having count(*) > 1;

-- avg rating
select genre,
avg(rating) as avg_rate from netflix
group by genre
having avg(rating) >= 8;

-- order by rating show first 5 records
select rating from netflix order by rating limit 5;

-- retrive record using groupby show orderby
select genre,
count(*) from netflix
group by genre order by genre;

-- count no of movies by country
select country,
count(*) as total_movies from netflix
where show_type = 'movie'
group by country;

-- find movie and series total using case when
select 
sum(case when show_type= 'movie' then 1 else 0 end) as total_movies,
sum(case when show_type= 'series' then 1 else 0 end) as total_series
from netflix;

-- find movie and series total using case when by country
select country,
sum(case when show_type= 'movie' then 1 else 0 end) as total_movies,
sum(case when show_type= 'series' then 1 else 0 end) as total_series
from netflix
group by country;


