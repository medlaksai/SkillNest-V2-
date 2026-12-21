# SkillNest database
 
MySQL database for the SkillNest online course catalogue.
 
| File | Role |
|---|---|
| `schema.sql` | Creates the database and tables |
| `seed.sql` | Adds 6 categories and 28 courses |
| `crud.sql` | Inserts, updates, deletes and constraint tests |
| `queries.sql` | Catalogue searches and statistics |
| `erd.dbml` | ERD source for dbdiagram.io |

## Run the project
Start the container 
```bash 
docker run --name skillnest-db -e MYSQL_ROOT_PASSWORD=root -p 3306:3306 -v skillnest_data:/var/lib/mysql -d mysql:8.4
```
## First, we verify that the container is running: 
```bash
$ docker ps
```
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
  description text
  created_at date [default: `CURRENT_DATE`]
}

Table courses {
  id int [pk, increment]
  title varchar(200) [not null, unique]
  short_description text [not null]
  trainer varchar(200) [not null]
  level enum('beginner', 'intermediate', 'advanced') [not null]
  language enum('ar', 'fr', 'en') [not null, default: 'fr']
  duration int [not null, note: 'CHECK (duration > 0)']
  price decimal(10,2) [default: 0, note: 'CHECK (price >= 0)']
  rating decimal(2,1) [note: 'CHECK (rating BETWEEN 0 AND 5)']
  subscribers int [default: 0, note: 'CHECK (subscribers >= 0)']
  status enum('published', 'draft') [default: 'draft']
  published_at datetime
  categories_id int [not null]
}
```

