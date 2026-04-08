-- Database creation
CREATE DATABASE SocialMediaDB;
USE SocialMediaDB;


-- Drop all existing tables
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS Connections;
DROP TABLE IF EXISTS Likes;
DROP TABLE IF EXISTS Comments;
DROP TABLE IF EXISTS Posts;
DROP TABLE IF EXISTS Users;

SET FOREIGN_KEY_CHECKS = 1;


-- Table creation
-- USERS TABLE
CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    password VARCHAR(100),
    join_date DATE
);

-- POSTS TABLE
CREATE TABLE Posts (
    post_id INT PRIMARY KEY,
    user_id INT,
    content TEXT,
    post_date DATE,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

-- COMMENTS TABLE
CREATE TABLE Comments (
    comment_id INT PRIMARY KEY,
    post_id INT,
    user_id INT,
    comment_text TEXT,
    comment_date DATE,
    FOREIGN KEY (post_id) REFERENCES Posts(post_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

-- LIKES TABLE
CREATE TABLE Likes (
    like_id INT PRIMARY KEY,
    user_id INT,
    post_id INT,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (post_id) REFERENCES Posts(post_id)
);

-- CONNECTIONS TABLE
CREATE TABLE Connections (
    connection_id INT PRIMARY KEY,
    user_id INT,
    connection_name VARCHAR(100),
    status VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);


-- Data Insertion
-- INSERT INTO USERS
INSERT INTO Users VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', 'pass123', '2024-01-10'),
(2, 'Priya Verma', 'priya@gmail.com', 'pass123', '2024-02-15'),
(3, 'Amit Singh', 'amit@gmail.com', 'pass123', '2024-03-05'),
(4, 'Neha Gupta', 'neha@gmail.com', 'pass123', '2024-04-12'),
(5, 'Arjun Mehta', 'arjun@gmail.com', 'pass123', '2024-05-01'),
(6, 'Sneha Kapoor', 'sneha@gmail.com', 'pass123', '2024-06-20'),
(7, 'Vikram Das', 'vikram@gmail.com', 'pass123', '2024-07-08'),
(8, 'Anjali Roy', 'anjali@gmail.com', 'pass123', '2024-08-14'),
(9, 'Rohit Sen', 'rohit@gmail.com', 'pass123', '2024-09-03'),
(10, 'Karan Malhotra', 'karan@gmail.com', 'pass123', '2024-10-11');

-- INSERT INTO POSTS
INSERT INTO Posts VALUES
(1, 1, 'Enjoying a sunny day at the park', '2024-02-01'),
(2, 2, 'Just finished reading a great book', '2024-02-20'),
(3, 3, 'Workout completed', '2024-03-10'),
(4, 4, 'Cooking my favorite dish today', '2024-04-18'),
(5, 5, 'Traveling to Goa', '2024-05-05'),
(6, 6, 'Watching a new movie', '2024-06-25'),
(7, 7, 'Learning SQL is fun', '2024-07-12'),
(8, 8, 'Had a great coffee today', '2024-08-20'),
(9, 9, 'Morning run done', '2024-09-10'),
(10, 10, 'Weekend vibes', '2024-10-15');

-- INSERT INTO COMMENTS
INSERT INTO Comments VALUES
(1, 1, 2, 'Looks amazing', '2024-02-02'),
(2, 2, 3, 'Which book', '2024-02-21'),
(3, 3, 4, 'Great job', '2024-03-11'),
(4, 4, 5, 'Recipe please', '2024-04-19'),
(5, 5, 6, 'Enjoy your trip', '2024-05-06'),
(6, 6, 7, 'Which movie', '2024-06-26'),
(7, 7, 8, 'Totally agree', '2024-07-13'),
(8, 8, 9, 'Nice place', '2024-08-21'),
(9, 9, 10, 'Keep it up', '2024-09-11'),
(10, 10, 1, 'Enjoy your weekend', '2024-10-16');

-- INSERT INTO LIKES
INSERT INTO Likes VALUES
(1, 2, 1),
(2, 3, 2),
(3, 4, 3),
(4, 5, 4),
(5, 6, 5),
(6, 7, 6),
(7, 8, 7),
(8, 9, 8),
(9, 10, 9),
(10, 1, 10);

-- INSERT INTO CONNECTIONS
INSERT INTO Connections VALUES
(1, 1, 'Priya Verma', 'accepted'),
(2, 2, 'Amit Singh', 'accepted'),
(3, 3, 'Neha Gupta', 'pending'),
(4, 4, 'Arjun Mehta', 'accepted'),
(5, 5, 'Sneha Kapoor', 'pending'),
(6, 6, 'Vikram Das', 'accepted'),
(7, 7, 'Anjali Roy', 'accepted'),
(8, 8, 'Rohit Sen', 'pending'),
(9, 9, 'Karan Malhotra', 'accepted'),
(10, 10, 'Rahul Sharma', 'accepted');


-- viewing data from each tables
SELECT * FROM Users;

SELECT * FROM Posts;

SELECT * FROM Comments;

SELECT * FROM Likes;

SELECT * FROM Connections;


-- Queries 

-- CRUD Operations
-- Add a new user to the system (CREATE)
INSERT INTO Users VALUES (11, 'Riya Das', 'riya@gmail.com', 'pass123', '2025-01-01');
SELECT * FROM Users;

-- Update content of a specific post (UPDATE)
UPDATE Posts
SET content = 'Updated post content'
WHERE post_id = 1;
SELECT * FROM Posts;

-- Delete a like record (DELETE)
DELETE FROM Likes
WHERE like_id = 10;
SELECT * FROM Likes;


-- Join Queries
-- Show users along with their posts
SELECT Users.name, Posts.content
FROM Users
JOIN Posts ON Users.user_id = Posts.user_id;

-- Show comments with user names
SELECT Users.name, Comments.comment_text
FROM Comments
JOIN Users ON Comments.user_id = Users.user_id;

-- Show user name, their post, and related comments
SELECT Users.name, Posts.content, Comments.comment_text
FROM Users
JOIN Posts ON Users.user_id = Posts.user_id
JOIN Comments ON Posts.post_id = Comments.post_id;


-- Aggregation Queries
-- Count number of posts per user
SELECT user_id, COUNT(*) AS total_posts
FROM Posts
GROUP BY user_id;

-- Count number of likes per post
SELECT post_id, COUNT(*) AS total_likes
FROM Likes
GROUP BY post_id;

-- Advanced Queries
-- Find top 3 most liked posts with user names
SELECT Users.name, Posts.post_id, COUNT(Likes.like_id) AS total_likes
FROM Posts
JOIN Users ON Posts.user_id = Users.user_id
LEFT JOIN Likes ON Posts.post_id = Likes.post_id
GROUP BY Posts.post_id, Users.name
ORDER BY total_likes DESC
LIMIT 3;

-- Find users who received likes on their posts
SELECT DISTINCT u.name
FROM Users u
JOIN Posts p ON u.user_id = p.user_id
JOIN Likes l ON p.post_id = l.post_id;

-- Find users who have never commented
SELECT name
FROM Users
WHERE user_id NOT IN (
    SELECT user_id FROM Comments
);

