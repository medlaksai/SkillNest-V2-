USE skillnest;

-- SHOW THE WHOLE COURSES 
SELECT * FROM courses;

-- Essentials 
SELECT title , trainer , price FROM courses;

-- Published COURSES
SELECT title , trainer , price , published_at FROM courses
WHERE status = 'published';

-- Free Courses 
SELECT title , trainer , level , language , FROM courses
WHERE status = 'published' AND price = 0;

-- Beginner Courses 
SELECT title , trainer , duration , price 
FROM courses WHERE level = 'beginner' AND language = 'fr' AND status = 'published'

-- Courses between 100 - 300 
SELECT title , trainer , level , language 
FROM courses WHERE status = 'published' AND price BETWEEN 100 AND 300;

-- JS courses
SELECT title , trainer , price , level , language 
FROM courses WHERE status = 'published' AND title LIKE '%JavaScript%';

-- Arabic AND English Courses
SELECT title , trainer , price , level , language 
FROM courses WHERE status = 'published' AND language IN('ar' , 'en');

-- Newset to older
SELECT title , trainer , published_at 
FROM courses WHERE status = 'published' ORDER BY published_at DESC;

-- TOP 5 
SELECT title , trainer , rating , subscribers FROM courses 
WHERE status = 'published' ORDER BY rating DESC LIMIT = 5;

-- List of trainers without duplications
SELECT DISTINCT trainer FROM courses ORDER BY trainer;

-- Courses Whithout a rating 
SELECT title , trainer , status FROM courses WHERE rating IS NULL;

-- Number of courses published 
SELECT COUNT(*) FROM courses AS published_courses WHERE status = 'published';

-- Avrage price of paid courses 
SELECT ROUND(AVG(price), 2) FROM courses AS avrage_price WHERE status ='published';

-- Max price
SELECT MAX(price) AS high_price FROM courses WHERE status = 'published';

-- Min Price 
SELECT MIN(price) AS min_price FROM courses WHERE status = 'published';

-- TOTAL Subs 
SELECT SUM(subscribers) AS total_subs FROM courses; 

-- Theoretical Revenue
SELECT SUM(price * subscribers) AS theoretical_revenue FROM courses;

-- Number of courses per level
SELECT level , COUNT(*) AS total_courses FROM courses GROUP BY level;

-- Number of susbscribers per
SELECT trainer , SUM(susbscribers) AS total_susbcribers FROM courses GROUP BY trainer ORDER BY total_susbcribers DESC;

-- Trainer with 3 courses 
SELECT trainer , COUNT(*) AS published_courses FROM courses WHERE status = 'published' GROUP BY trainer HAVING COUNT(*) >= 3 ORDER BY published_courses DESC;