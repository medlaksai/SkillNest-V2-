

USE skillnest;

-- CHECK IF THE CATEGORY EXISTS 

SELECT id , name FROM categories WHERE id = 1;

-- ADDING A NEW COURSE 

INSERT INTO courses (title, short_description, trainer, level, language, duration, price, rating, subscribers, status,
published_at , categories_id) 
VALUES
    ('Next.js 15 Development Bootcamp', 'Master Next JS',
 'Youssef', 'beginner', 'en', 30 , 150, 4.8, 200, 'published', '2026-02-15', 1);

-- SELECTING ID 46 BEFORE UPDATING 

 SELECT id , status , published_at FROM courses WHERE id = 46 AND status = 'draft';

-- UPDATING STATUS TO PUBLISHED 
 UPDATE courses
 SET status = 'published' , published_at = CURRENT_DATE WHERE id = 46  AND status = 'draft';

-- CHECKING THE RESULT 

 SELECT id , title , status , published_at FROM courses WHERE id = 46;

-- CHECKING THE COURSE BEFORE UPDATING 

 SELECT id , title , subscribers FROM courses WHERE id = 26 AND status = 'published';

-- ADDING 1 SUBSCRIBER TO ID 26 

 UPDATE courses
 SET subscribers = subscribers + 1 FROM courses WHERE id = 26 AND status = 'published';

-- CHECKING THE RESULT

 SELECT id , title , subscribers FROM courses WHERE id = 26;

-- PROMOTION -20%  ON A COURSE IN A CATEGORY 

SELECT id , title , price , ROUND(price * 0.80 , 2) AS new_price FROM courses
WHERE categories_id = 3;

-- APPLYING THE PROMOTION 

UPDATE courses 
SET price = ROUND(price * 0.80 , 2) 
WHERE categories_id = 3;

-- CHECKING THE RESULT 

SELECT id , title , price FROM courses WHERE categories_id = 3;

-- DELETING A COURSE 

-- CHECKING IF THE COURSE IS SELECTED 

SELECT id , title , trainer FROM courses WHERE id = 47;

-- DELETING THE COURSE 

DELETE FROM courses WHERE id = 47;

-- CHECKING THE RESULT 

SELECT id , title , trainer FROM courses WHERE id = 47;


-- UPDATE CASCADE   

SELECT id , name FROM categories WHERE id = 5; 
SELECT id , tile , categories_id FROM courses WHERE categories_id = 5;

UPDATE categories SET id = 60 WHERE id = 5 ;

SELECT id, title , categories_id FROM courses WHERE categories_id = 60 ;

SELECT id , name FROM categories WHERE id = 60 ;
UPDATE categories SET id = 5 WHERE id = 60;

-- DELETING ERROR 
-- mysql> DELETE FROM categories WHERE id = 1 ;
-- ERROR 1451 (23000): Cannot delete or update a parent row: a foreign key constraint fails
-- (`skillnest`.`courses`, CONSTRAINT `courses_ibfk_1` FOREIGN KEY (`categories_id`) REFERENCES `categories` (`id`) 
-- ON DELETE RESTRICT ON UPDATE CASCADE)
-- why : we cant delete the courses beacuse they point to category 1 

-- INSERTING COURSE 
-- mysql> INSERT INTO courses (title, short_description, trainer, level, duration, categories_id)
-- VALUES ('Cours vide', 'Dure incorrecte', 'Karim Tazi', 'beginner', 0, 2);  VALUES ('Cours vide', 'Dure incorrecte', 'Karim Tazi', 'beginner', 0, 2);
-- ERROR 3819 (HY000): Check constraint 'courses_chk_1' is violated.
-- ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your 
-- MySQL server version for the right syntax to use near '('Cours vide', 'Dure incorrecte', 'Karim Tazi', 'beginner', 0, 2)' at line 1
-- VALUES MUST MEET THE CONDITIONS 

-- ADDING AN EXISTING CATWEGORY NAME 
-- mysql>  INSERT INTO categories (name) VALUES ('Database');
-- ERROR 1062 (23000): Duplicate entry 'Database' for key 'categories.name