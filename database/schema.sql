SET NAMES utf8mb4;

DROP DATABASE IF EXISTS skillnest;
CREATE DATABASE skillnest CHARACTER SET utf8mb4;
USE skillnest;
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT NULL,
    created_at DATE DEFAULT (CURRENT_DATE)
);
CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL UNIQUE,
    short_description TEXT NOT NULL,
    trainer VARCHAR(200) NOT NULL,
    level enum('beginner', 'intermediate' , 'advanced') NOT NULL,
    language enum('ar','fr','en') NOT NULL DEFAULT 'fr',
    duration INT NOT NULL CHECK(duration > 0),
    price DECIMAL(10,2) DEFAULT 0 CHECK (price >= 0),
    rating DECIMAL (2,1) CHECK (rating BETWEEN 0 AND 5),
    subscribers INT DEFAULT 0 CHECK ( subscribers >= 0),
    status enum('published','draft') DEFAULT 'draft', 
    published_at DATETIME NULL,
    categories_id INT NOT NULL,
    CONSTRAINT fk_courses_category
    FOREIGN KEY (categories_id) REFERENCES categories(id) 
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20)  NOT NULL DEFAULT 'learner' CHECK (role IN ('learner' , 'admin')),
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE lessons (
    id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT NOT NULL,
    title VARCHAR(150) NOT NULL,
    position INT NOT NULL CHECK (position > 0),
    duration_minutes INT NOT NULL CHECK (duration_minutes > 0),
    CONSTRAINT uq_lesson_course_position
        UNIQUE (course_id, position),
    CONSTRAINT fk_lessons_course
        FOREIGN KEY (course_id) REFERENCES courses (id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
CREATE TABLE enrollments (
    user_id INT NOT NULL,
    course_id INT NOT NULL,
    enrolled_at DATE NOT NULL DEFAULT(CURRENT_DATE),
    progress INT NOT NULL DEFAULT 0 CHECK (progress BETWEEN 0 AND 100),
    PRIMARY KEY(user_id , course_id),
    CONSTRAINT fk_enrollments_user 
    FOREIGN KEY (user_id) REFERENCES users (id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
    CONSTRAINT fk_enrollments_course
    FOREIGN KEY (course_id) REFERENCES courses (id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);