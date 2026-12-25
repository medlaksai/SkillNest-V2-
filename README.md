# SkillNest — V2
 
Online course catalogue: MySQL database + PHP site (PDO, sessions), run with Docker Compose.
 
## Project structure
```
skillnest/
├── docker-compose.yml     # web (PHP-Apache) + db (MySQL)
├── Dockerfile             # PHP 8.3 + Apache + pdo_mysql
├── Screenshots            # Querys Screens
├── database/
│   ├── schema.sql         # creates the database and the 5 tables
│   ├── seed.sql           # populates it (loaded on first startup)
│   ├── crud.sql           # INSERT / UPDATE / DELETE + constraint tests
│   └── queries.sql        # SELECT queries (V1 + joins V2)
├── docs/
│   ├── main.dbml           # ERD for dbdiagram.io
│   └── use_cases.png       # use case diagram (PlantUML)
└── src/                   # web root
    ├── config/database.php    # the single PDO connection
    ├── includes/              # helpers, header, footer
    ├── index.php              # catalogue + category filter
    ├── course.php             # one course + its lessons + enroll button
    ├── register.php / login.php / logout.php
    ├── enroll.php / my_courses.php
    └── admin/add_course.php   # admins only

```
## Run the project
Start the container 
```bash 
docker run --name skillnest-db -e MYSQL_ROOT_PASSWORD=root -p 3306:3306 -v skillnest_data:/var/lib/mysql -d mysql:8.4
```
## First, we verify that the container is running: 
```bash
$ docker ps
```
Open <http://localhost:8080>.

## Connect MySQL 
```bash
docker exec -it skillnest-db mysql -u root -p --default-character-set=utf8mb4

```
## CHECK DATABASE 
```bash
SHOW DATABASES;
```
## Run the file in terminal 
```bash
Get-Content schema.sql -Encoding UTF8 | docker exec -i skillnest-db mysql -u root -proot --default-character-set=utf8mb4
```
## SELECT DB 
```bash 
USE skillnest;
```
## SHOW TABLES 
```bash 
SHOW TABLES
```
## STRUCTURE OF THE TABLE 
```bash
DESCRIBE TABLE_NAME
```

## ERD
```mermaid
Table categories {
  id int [pk, increment]
  name varchar(100) [not null, unique]
  description varchar(255)
  created_at date [not null, default: `CURRENT_DATE`]
}

Table courses {
  id int [pk, increment]
  title varchar(150) [not null]
  short_description varchar(255) [not null]
  trainer varchar(100) [not null]
  level varchar(20) [not null, note: 'beginner, intermediate, advanced']
  language varchar(2) [not null, default: 'fr', note: 'fr, ar, en']
  duration_hours int [not null, note: 'greater than 0']
  price decimal(8,2) [not null, default: 0, note: 'in DH, never negative']
  rating decimal(2,1) [note: 'optional, 0 to 5']
  subscribers int [not null, default: 0, note: 'never negative']
  status varchar(20) [not null, default: 'draft', note: 'draft, published']
  published_at date
  category_id int [not null]
}

Ref fk_courses_category: categories.id < courses.category_id [delete: restrict, update: cascade]

// ---------------- V2 ----------------

Table users {
  id int [pk, increment]
  name varchar(100) [not null]
  email varchar(150) [not null, unique]
  password_hash varchar(255) [not null, note: 'result of password_hash()']
  role varchar(20) [not null, default: 'learner', note: 'learner, admin']
  created_at datetime [not null, default: `CURRENT_TIMESTAMP`]
}

Table lessons {
  id int [pk, increment]
  course_id int [not null]
  title varchar(150) [not null]
  position int [not null, note: 'greater than 0']
  duration_minutes int [not null, note: 'greater than 0']

  indexes {
    (course_id, position) [unique, name: 'uq_lessons_course_position']
  }
}

Table enrollments {
  user_id int [not null]
  course_id int [not null]
  enrolled_at date [not null, default: `CURRENT_DATE`]
  progress int [not null, default: 0, note: '0 to 100']

  indexes {
    (user_id, course_id) [pk]
  }
}

Ref fk_lessons_course: courses.id < lessons.course_id [delete: cascade, update: cascade]
Ref fk_enrollments_user: users.id < enrollments.user_id [delete: cascade, update: cascade]
Ref fk_enrollments_course: courses.id < enrollments.course_id [delete: restrict, update: cascade]

```

