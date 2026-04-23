CREATE DATABASE course_db;

USE course_db;

CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    price INT
);

INSERT INTO courses (title, price) VALUES
('Khóa A', 500),
('Khóa B', 300),
('Khóa C', 400),
('Khóa D', 600),
('Khóa E', 200);

-- Sai vì AVG sẽ làm mất dữ liệu từng dòng
SELECT title, price, AVG(price)
FROM courses;

-- Sai vì GROUP BY làm AVG không còn ý nghĩa
SELECT title, price, AVG(price)
FROM courses
GROUP BY title, price;


SELECT 
    title,
    price,
    price - (SELECT AVG(price) FROM courses) AS Price_Difference
FROM courses;