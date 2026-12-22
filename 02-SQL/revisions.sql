
CREATE DATABASE social_media_db;

USE social_media_db;

-- 1. Users
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    gender VARCHAR(10),
    age INT,
    city VARCHAR(50),
    created_at DATE
);

-- 2. Posts
CREATE TABLE posts (
    post_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    content VARCHAR(500),
    post_date DATE,
    likes_count INT DEFAULT 0,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 3. Comments
CREATE TABLE comments (
    comment_id INT PRIMARY KEY AUTO_INCREMENT,
    post_id INT,
    user_id INT,
    comment_text VARCHAR(300),
    comment_date DATE,
    FOREIGN KEY (post_id) REFERENCES posts(post_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 4. Likes
CREATE TABLE likes (
    like_id INT PRIMARY KEY AUTO_INCREMENT,
    post_id INT,
    user_id INT,
    like_date DATE,
    FOREIGN KEY (post_id) REFERENCES posts(post_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    UNIQUE (post_id, user_id)
);

-- 5. Followers
CREATE TABLE followers (
    follower_id INT,
    following_id INT,
    followed_at DATE,
    PRIMARY KEY (follower_id, following_id),
    FOREIGN KEY (follower_id) REFERENCES users(user_id),
    FOREIGN KEY (following_id) REFERENCES users(user_id)
);

-- 6. Messages
CREATE TABLE messages (
    message_id INT PRIMARY KEY AUTO_INCREMENT,
    sender_id INT,
    receiver_id INT,
    message_text VARCHAR(500),
    sent_at DATETIME,
    FOREIGN KEY (sender_id) REFERENCES users(user_id),
    FOREIGN KEY (receiver_id) REFERENCES users(user_id)
);

-- ---------------------------------------------------------------------------------------------------------------------------------
-- USERS (15 records)
INSERT INTO users (username, email, gender, age, city, created_at) VALUES
('arun', 'arun@gmail.com', 'Male', 24, 'Chennai', '2024-01-10'),
('priya', 'priya@gmail.com', 'Female', 22, 'Bangalore', '2024-02-15'),
('rahul', 'rahul@gmail.com', 'Male', 28, 'Mumbai', '2024-03-20'),
('divya', 'divya@gmail.com', 'Female', 25, 'Chennai', '2024-04-05'),
('karthik', 'karthik@gmail.com', 'Male', 30, 'Hyderabad', '2024-05-12'),
('sneha', 'sneha@gmail.com', 'Female', 23, 'Bangalore', '2024-06-18'),
('vijay', 'vijay@gmail.com', 'Male', 27, 'Chennai', '2024-07-22'),
('meena', 'meena@gmail.com', 'Female', 26, 'Mumbai', '2024-08-09'),
('ajay', 'ajay@gmail.com', 'Male', 21, 'Pune', '2024-09-14'),
('kavya', 'kavya@gmail.com', 'Female', 29, 'Hyderabad', '2024-10-01'),
('suresh', 'suresh@gmail.com', 'Male', 32, 'Chennai', '2024-11-11'),
('nisha', 'nisha@gmail.com', 'Female', 24, 'Pune', '2024-12-03'),
('rohit', 'rohit@gmail.com', 'Male', 26, 'Mumbai', '2025-01-08'),
('ananya', 'ananya@gmail.com', 'Female', 20, 'Bangalore', '2025-02-17'),
('manoj', 'manoj@gmail.com', 'Male', 35, 'Hyderabad', '2025-03-25');

-- POSTS (20 records)
INSERT INTO posts (user_id, content, post_date, likes_count) VALUES
(1, 'My first post!', '2025-01-01', 10),
(2, 'Beautiful day!', '2025-01-02', 25),
(3, 'Learning MySQL', '2025-01-03', 15),
(1, 'Hello everyone', '2025-01-05', 30),
(4, 'Travel memories', '2025-01-06', 45),
(5, 'Weekend vibes', '2025-01-07', 12),
(6, 'Good morning', '2025-01-08', 18),
(7, 'Coding is fun', '2025-01-09', 50),
(8, 'Food lover', '2025-01-10', 35),
(9, 'New beginnings', '2025-01-11', 8),
(10, 'Nature photography', '2025-01-12', 60),
(11, 'Working hard', '2025-01-13', 20),
(12, 'Stay positive', '2025-01-14', 40),
(13, 'Movie night', '2025-01-15', 22),
(14, 'Fitness journey', '2025-01-16', 55),
(15, 'Tech updates', '2025-01-17', 17),
(2, 'Coffee time', '2025-01-18', 28),
(3, 'Database practice', '2025-01-19', 33),
(4, 'Beach day', '2025-01-20', 42),
(5, 'Good evening', '2025-01-21', 19);

-- COMMENTS (15 records)
INSERT INTO comments (post_id, user_id, comment_text, comment_date) VALUES
(1, 2, 'Nice post!', '2025-01-02'),
(1, 3, 'Great!', '2025-01-02'),
(2, 1, 'Beautiful!', '2025-01-03'),
(3, 4, 'Keep learning!', '2025-01-04'),
(4, 5, 'Awesome!', '2025-01-06'),
(5, 6, 'Amazing view!', '2025-01-07'),
(6, 7, 'Nice vibes!', '2025-01-08'),
(7, 8, 'Good morning!', '2025-01-09'),
(8, 9, 'Keep coding!', '2025-01-10'),
(9, 10, 'Yummy!', '2025-01-11'),
(10, 11, 'All the best!', '2025-01-12'),
(11, 12, 'Beautiful shot!', '2025-01-13'),
(12, 13, 'True words!', '2025-01-14'),
(13, 14, 'Enjoy!', '2025-01-15'),
(14, 15, 'Stay fit!', '2025-01-16');

-- LIKES (20 records)
INSERT INTO likes (post_id, user_id, like_date) VALUES
(1, 2, '2025-01-02'),
(1, 3, '2025-01-02'),
(2, 1, '2025-01-03'),
(2, 3, '2025-01-03'),
(3, 4, '2025-01-04'),
(3, 5, '2025-01-04'),
(4, 6, '2025-01-06'),
(4, 7, '2025-01-06'),
(5, 8, '2025-01-07'),
(5, 9, '2025-01-07'),
(6, 10, '2025-01-08'),
(6, 11, '2025-01-08'),
(7, 12, '2025-01-09'),
(7, 13, '2025-01-09'),
(8, 14, '2025-01-10'),
(8, 15, '2025-01-10'),
(9, 1, '2025-01-11'),
(9, 2, '2025-01-11'),
(10, 3, '2025-01-12'),
(10, 4, '2025-01-12');

-- FOLLOWERS (15 records)
INSERT INTO followers (follower_id, following_id, followed_at) VALUES
(1, 2, '2025-01-01'),
(1, 3, '2025-01-02'),
(2, 1, '2025-01-03'),
(2, 4, '2025-01-04'),
(3, 1, '2025-01-05'),
(3, 5, '2025-01-06'),
(4, 2, '2025-01-07'),
(4, 6, '2025-01-08'),
(5, 1, '2025-01-09'),
(5, 7, '2025-01-10'),
(6, 3, '2025-01-11'),
(7, 4, '2025-01-12'),
(8, 1, '2025-01-13'),
(9, 2, '2025-01-14'),
(10, 5, '2025-01-15');

-- MESSAGES (15 records)
INSERT INTO messages (sender_id, receiver_id, message_text, sent_at) VALUES
(1, 2, 'Hello Priya!', '2025-01-01 10:00:00'),
(2, 1, 'Hi Arun!', '2025-01-01 10:05:00'),
(1, 3, 'How are you?', '2025-01-02 11:00:00'),
(3, 1, 'I am good!', '2025-01-02 11:10:00'),
(4, 5, 'Good morning!', '2025-01-03 09:00:00'),
(5, 4, 'Morning!', '2025-01-03 09:10:00'),
(6, 7, 'Are you free?', '2025-01-04 14:00:00'),
(7, 6, 'Yes, tell me.', '2025-01-04 14:05:00'),
(8, 9, 'Check my post.', '2025-01-05 15:00:00'),
(9, 8, 'Sure!', '2025-01-05 15:10:00'),
(10, 11, 'How is work?', '2025-01-06 16:00:00'),
(11, 10, 'Going well!', '2025-01-06 16:10:00'),
(12, 13, 'Hey!', '2025-01-07 17:00:00'),
(13, 12, 'Hello!', '2025-01-07 17:05:00'),
(14, 15, 'Lets connect!', '2025-01-08 18:00:00');

-- ---------------------------------------------------------------------------------------------------------------------
-- Question 1: SELECT
-- Write a MySQL query to retrieve all columns and all records from the users table.
select * from users;

-- Question 2 – WHERE clause
-- Write a MySQL query to retrieve all details of users who live in Chennai.
select * from users
where city = 'chennai';

-- Question 3 – Comparison operator
-- Retrieve all details of users whose age is greater than 25.
select * from users
where age > 25;

-- Question 4 – AND operator
-- Retrieve all details of users who: Live in Chennai, Have an age greater than 25
select * from users
where city = 'chennai' and age > 25;

-- Question 5 – OR operator
-- Retrieve all details of users who live in Chennai OR Bangalore.
select * from users
where city = 'chennai' or city = 'bangalore';

-- Question 6 – ORDER BY
-- Retrieve all users and sort them by age in descending order (oldest to youngest).
select * from users
order by age desc;

-- Question 7 – LIMIT
-- Retrieve the 5 youngest users from the users table.
select * from users
order by age limit 5;

-- Question 8 – DISTINCT
-- Retrieve a list of unique cities from the users table.
select distinct city from users;

-- Question 9 – BETWEEN
-- Retrieve all details of users whose age is between 23 and 29 (inclusive).
select * from users
where age between 23 and 29;

-- Question 10 – IN operator
-- Retrieve all details of users who live in Chennai, Mumbai, or Hyderabad.
select * from users
where city in ( 'chennai' , 'mumbai' , 'hyderabad');

-- Question 11 – LIKE operator
-- Retrieve all users whose username starts with the letter 'a'.
select * from users
where username like 'a%';

-- Question 12 – Aggregate function: COUNT
-- Write a query to find the total number of users in the users table.
select count(*) from users;

-- Question 13 – Aggregate function: AVG
-- Write a query to find the average age of all users in the users table.
select avg(age) from users;

-- Question 14 – Aggregate function: MAX
-- Write a query to find the maximum age among all users.
select max(age) from users;

-- Question 15 – Aggregate function: GROUP BY
-- Write a query to find the number of users in each city.
select count(*) as total_users, city from users
group by city;

-- Question 16 – GROUP BY + ORDER BY
-- Find the number of users in each city, and sort the results by total_users in descending order.
select count(*) as total_users, city from users
group by city
order by total_users desc;

-- Question 17 – HAVING clause
-- Find cities that have more than 2 users.
select count(*) as total_users, city from users
group by city
having total_users > 2;

-- Question 18 – IS NULL
-- Retrieve all users whose gender value is NULL.
select * from users
where gender is null;

-- Question 19 – UPDATE
-- Update the city of the user whose user_id = 9 to Chennai.
update users set city = 'chennai'
where user_id = 9;

-- Question 20 – DELETE
-- Delete the user record whose user_id = 15 from the users table.
delete from users
where user_id = 15;

-- Question 21 – JOIN (INNER JOIN)
-- Retrieve the following details for every post: post_id, content, username.
select p.post_id, u.username, p.content 
from users u
inner join posts p
on u.user_id = p.user_id;

-- Question 22 – LEFT JOIN
-- Retrieve all users and their post details, including users who have not created any posts.
select u.user_id, u.username, p.post_id, p.content
from users u 
left join posts p
on u.user_id = p.user_id;

-- Question 23 – JOIN + WHERE
-- Retrieve the following details of posts created by users living in Chennai: username, content, post_date. Tables: users, posts.
select u.username, p.content, p.post_date 
from users u
join posts p
on u.user_id = p.user_id
where u.city = 'chennai';

-- Question 24 – Multiple JOINs
-- Retrieve the following details for every comment: comment_id, comment_text, username of the person who commented, content of the post being commented on.
-- Tables: comments, users, posts
SELECT
    c.comment_id,
    c.comment_text,
    u.username,
    p.content
FROM comments c
JOIN users u
    ON c.user_id = u.user_id
JOIN posts p
    ON c.post_id = p.post_id;

-- Question 25 – JOIN + GROUP BY + COUNT
-- Find the total number of posts created by each user.
select username, count(*) as total_posts
from users u
join posts p
on u.user_id = p.user_id
group by username;

-- Question 26 – JOIN + GROUP BY + HAVING
-- Find users who have created more than 1 post.
select username, count(*) as total_post
from users u
join posts p
on u.user_id = p.user_id
group by username
having total_post > 1
ORDER BY total_post DESC;

-- Question 27 – Subquery
-- Find users whose age is greater than the average age of all users.
select username, age from users
where age > (select avg(age) as average_age from users );

-- Question 28 – Subquery + IN
-- Find users who have created at least one post with more than 40 likes.
select username, city from users
where user_id in (
	select user_id from posts
	where likes_count > 40
    );
-- Question 29 – Correlated Subquery
-- Find users whose age is greater than the average age of users in their own city.
SELECT username, city, age
FROM users u1
WHERE age > (
    SELECT AVG(age)
    FROM users u2
    WHERE u2.city = u1.city
);
/*
Question 30 – JOIN + Multiple Aggregations
Find the total number of likes received by each user across all their posts.
Expected columns: username, total_likes, Sort by total_likes in descending order.
Tables: users, posts, likes
*/
select u.username, sum(p.likes_count)as total_likes
from users u
join posts p
on u.user_id = p.user_id
join likes l
on u.user_id = l.user_id
group by username
order by total_likes desc;
