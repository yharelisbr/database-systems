-- Yharelis Ribic 
-- Assignent 3: Finding Errors in the Data

-- 1. Create Database and Contents 
CREATE DATABASE hw3; -- creates brand new database named hw3 
USE hw3; -- this tells MySQL to use hw3 for the next commands
-- execute CREATE DATABASE hw3; then USE hw3; 

-- copy the actor, film and film_actor tables from sakila to this new database by using 
-- the create function to "create" the tables
-- execute table by table to successfully add tables to hw3 database

CREATE TABLE actor AS 
SELECT * FROM sakila.actor; 
-- actor table from sakila

CREATE TABLE film AS 
SELECT * FROM sakila.film; 
-- film table from sakila

CREATE TABLE film_actor AS 
SELECT * FROM sakila.film_actor; 
-- film_actor table from sakila

-- 2. Creating data for research into your queries 
-- modify these tables so that your tables contain instances of the following three situations:
--   a. create a duplicate actor, same person entered twice, same film/description
--   b. create two different actors with the same name, film and film description should be different. 
--   c. create a record that looks like it could be a duplicate but is not 


-- 2a. Inserting a duplicate of Penelope Guiness with the 
-- actor_id: 888

SELECT * 
FROM film_actor 
WHERE actor_id = 1;
-- find what movies Penelope Guiness is in so that we can add to her duplicate


INSERT INTO actor (actor_id, first_name, last_name, last_update)
VALUES (888, 'PENELOPE', 'GUINESS', NOW()); 
-- 888 is a random number i assigned as the actor_id 
-- inserting actor name into actor table

INSERT INTO film_actor (actor_id, film_id, last_update)
VALUES (888, 23, NOW());
-- inserting one film (film id 23) to the film actor table


-- 2b. Inserting two actors with the same name
INSERT INTO actor (actor_id, first_name, last_name, last_update)
VALUES (889, 'PEYTON', 'LIST', NOW()); 

INSERT INTO actor (actor_id, first_name, last_name, last_update) 
VALUES (890, 'PEYTON', 'LIST', NOW()); 

-- 889, 890 are random numbers I chose to be the new actor_id's
-- NOW() is to insert when this was updated

INSERT INTO film_actor (actor_id, film_id, last_update)
VALUES 
(889, 10, NOW()),  -- Peyton List #1 in film 10
(890, 20, NOW());  -- Peyton List #2 in film 20
-- linking the actor to a movie 


-- 2c. Inserting two records that look identical
-- Two different actors with similar actor_id's and same name spelled differently 
INSERT INTO actor (actor_id, first_name, last_name, last_update)
VALUES (999, 'KRIS', 'DURAN', NOW()); 

INSERT INTO actor (actor_id, first_name, last_name, last_update)
VALUES (998, 'CHRIS', 'DURAN', NOW()); 

INSERT INTO film_actor (actor_id, film_id, last_update)
VALUES 
(999, 30, NOW()),  -- KRIS DURAN
(998, 31, NOW());  -- CHRIS DURAN


-- 3. Answering a users request
-- If a user asks "Are these duplicate actors the same person or not?"
-- Here is a query that answers the user's question
-- 2a. Yes, these are duplicate actors 
-- 2b. No, these are two actors with the same name 
-- 2c. Maybe, similar name but different movies, needs more information

SELECT a.actor_id, a.first_name, a.last_name, f.title AS film_title
FROM actor a
LEFT JOIN film_actor fa ON a.actor_id = fa.actor_id 
LEFT JOIN film f ON fa.film_id = f.film_id 
	-- links actors to films, then joins to get film titles 
	-- LEFT JOIN = so that every matching actor shows up, even if they don’t have any films in the database.
WHERE 
	(a.first_name = 'PENELOPE' AND a.last_name = 'GUINESS'
	 AND fa.film_id IN (
         SELECT film_id
         FROM film_actor
         WHERE actor_id IN (1, 888)
         GROUP BY film_id
         HAVING COUNT(DISTINCT actor_id) > 1
     )) -- only includes films where PENELOPE GUINESS acted in the same film as both actor IDs 1 and 888. 
OR (a.first_name = 'PEYTON' AND a.last_name = 'LIST')
OR (a.last_name = 'DURAN')
ORDER BY a.last_name, a.first_name, a.actor_id; 

-- The query above answers the users question "Are these duplicate actors the same person or not?"
-- I used the query above to compare the actors names and the films they appear in. The results 
-- show whether the entries represent the same actor, different actor or uncertain data. 
-- For Penelope Guiness (actor_id's 1 and 888), the query only shows the film Anaconda Confessions, 
-- which is shared by both actor records. This provides clear evidence that these two entries 
-- represent the same person so the answer to the users question is YES. 
-- For Peyton List (actor id's 889 and 890) the two actors have the same name but appear in 
-- different films, showing they are distinct individuals. So the answer to the users question
-- for this actor is NO. 
-- Finally, for Chris Duran and Kris Duran (actor id's 998 and 999) the actors have very similarly 
-- spelled names but it is unclear whether they represent the same person because they appear in
-- different films and have slightly different spellings. There is no definitive evidence from 
-- the data alone so the answer to the users question for this actor is MAYBE. 






