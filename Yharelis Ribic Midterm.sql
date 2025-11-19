/*
 * Yharelis Ribic 
 * midterm 
Midterm Fall 2025 3500-L01
Thursday, October 30, 2025

Create and populate the database and tables in this test, using sakila as a 
starting point, by choosing and re-purposing appropriate tables. 
Write the queries and statements per question.

Use this file to write your queries, statements and comments to answer 
the questions. I expect that you will submit valid comments and working
statements that I can run, so be sure that everything works. Code with 
typos and syntax errors or that does not work will receive points off.
Upload your completed test to Blackboard. You may leave when finished.


The absolute value of this test is 58 points. 
The point values for the questions are here for your reference.

The weighted value of this test is worth 500 points overall, 
which is the same weight as homeworks 1-5 together. 

1.  	4
2a. 	8 
2b. 	6
3a. 	6
3b.		6
3c.		6
4a.		6
4b.		6
4c.		10
*/

/*
The Hospital: A hospital has a database for its doctors and their
specialty.
*/


/*
1. Database: 4 points.
Write the statements that create the database called hospital 
but only after you are sure that there is no similarly named database. 
*/

DROP DATABASE IF EXIST Hospital; -- ensures that there is no database named Hospital or similar to
CREATE DATABASE Hospital; 
USE Hospital; 


/* 2. Specialties 
2a. DDL Specialty: 8 points.
The database keeps track of doctor's specialties, which include 
the following attributes:
code
name
description

The code will be the primary key and this value should default to 
a unique key without entering it specifically.

Next, write a statement to show the definition of your table. 
Copy your results into your submission, but be sure to put it into
comments so that I can run your script.
*/
 
-- Create Speciality Table 
CREATE TABLE Specialty ( 
	code INT AUTO_INCREMENT PRIMARY KEY, 
	name VARCHAR(100) NOT NULL, 
	description TEXT 
	); 

SHOW CREATE TABLE Specialty; -- statement to show the definition of Specialty table

-- OUTPUT: 
/* CREATE TABLE `Specialty` (
  `code` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` text,
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
*/


/* 
 * 2b. DML Populate the specialty table: 6 points.
 * 
 * Write a statement to copy the data from an appropriate sakila table 
 * into your specialty table. The specialty table should have exactly 20 
 * records when it is populated.
 * 
 * You should not copy in a primary key. The meaning of the content you copy 
 * does not need to show real specialties like cardiology or ophthalmology.
 * 
 */


INSERT INTO specialty (name, description)
SELECT title, description 
FROM sakila.film_text ft 
LIMIT 20; --  "exactly 20 records when it is populated"
-- using film_text because it provides useful text fields and has enough rows



/* 3. Doctors 
 3a. DDL Doctor: 6 points
The database keeps track of the doctors, which include the following attributes:
staff id
first name
last name
specialty: A doctor is not required to have a specialty.

Create the doctor table directly by first copying the text you got
from the specialty table definition in 2a and modifying the fields as needed
for this table. Pay attention to details that are appropriate in the 
specialty table that should be changed in the doctor table. 
Clean up any back ticks ` or extraneous table options that 
are not necessary to create this table. Rename any other table objects that 
are no longer appropriately named. Be sure that the data type for specialty
is correct and matches your answer in 2a.

In a separate statement in the next question we will add the foreign key.
Do not add the foreign key in this answer.
*/


CREATE TABLE Doctor ( 
	staff_id INT AUTO_INCREMENT PRIMARY KEY, 
	first_name VARCHAR(50) NOT NULL, 
	last_name VARCHAR(50) NOT NULL, 
	Specialty INT NULL 
	); 


/*
 3b. Foreign Key: 6 points
The specialty in the doctor table must be formally and rigorously connected 
to the specialty table from question 2 via a foreign key, and this field 
must be restricted on both update and delete explicitly. 

Add the foreign key constraint by altering the doctor table. 
*/

ALTER TABLE Doctor
	ADD CONSTRAINT fk_doctor_speciality
	FOREIGN KEY (Specialty)
	REFERENCES Specialty(code)
	ON UPDATE RESTRICT
	ON DELETE RESTRICT; 


/*
 * 3c. Populate the doctor table 6 points
 * 
 * Write a query that returns last 25 records from the sakila.customer table,
 * sorted the customer id. The fields to retrieve in your select are:
 * first name, 
 * last name, 
 * address_id 
 * The address_is not copied directly. Instead, change its value using 
 * MOD 20 plus 1. Here is the mysql reference for modulo if you need it:
 * https://dev.mysql.com/doc/refman/8.4/en/arithmetic-functions.html#operator_mod
 * 
 * Then, use that query as a subquery to insert that data into the doctor 
 * table. Do not explicitly enter the primary key.
 * 
 * Thirdly, write the statement that will change Dr. Sergio Stanfield's 
 * and Dr. Terrance Roush's specialty to null in the same statement.
 * 
 **/

SELECT 
	c.first_name, 
	c.last_name, 
	MOD(c.address_id, 20) +1 AS Specialty -- MOD 20 plus 1
	FROM sakila.customer AS c
	ORDER BY c.customer_id DESC
	LIMIT 25; -- 25 RECORDS
	
INSERT INTO Doctor (first_name, last_name, Specialty)
SELECT c.first_name, c.last_name, MOD(c.address_id, 20) +1 
FROM sakila.customer AS c
ORDER BY c.customer_id DESC
LIMIT 25;

UPDATE Doctor 
	SET Specialty = NULL 
	WHERE (first_name, last_name) IN (('Sergio', 'Stanfield'), ('Terrance', 'Roush'))
	;


/*
 * 4. Doctors and Specialties: Working with the tables.
 * 
 */

/* 4a. 6 points
 * 
 * Write the query to show each doctor's name with the name of their 
 * specialty. Label all fields with end-user appropriate names.
 * Combine the doctor's first and last names into one field in your ouput.
 * 
 */

SELECT 
	CONCAT(d.first_name, ' ', d.last_name) AS 'Doctor Name', s.name AS 'Specialty Name'
	FROM Doctor d 
	LEFT JOIN Specialty s 
	ON d.Specialty = s.code
	;


/* 4b. 6 points
 * 
 * Write the query to show how many doctors practice each specialty.
 * Your output must show the code of the specialty, followed by the 
 * name the specialty, followed by the number of practitioners on staff.
 * Your output must include doctors that do not have a known specialty.
 * Rename all your fields to be end-user friendly.
 * Make sure all NULLs are replaced with user friendly text like 
 * "unknown specialty".
 */


SELECT 
	COALESCE(s.code, 'N/A') AS 'Specialty Code' , 
	COALESCE(s.name, 'Unknown Specialty') AS 'Specialty Name', 
	COUNT(d.staff_id) AS 'Number of Doctors'
FROM Doctor d
LEFT JOIN Specialty s
ON d.Specialty = s.code
GROUP BY s.code, s.name 
ORDER BY 'Number of Doctors' DESC
; 



/* 4c. 10 points
 * 
 * Repeat your specialty listing but this time split it into two queries.
 * One query will only show specialties in the first part of the alphabet,
 * from A through L. The second query will show the second part of the 
 * alphabet, from M through Z. Count the number of practioners for each.
 * This time, exclude practioners with no known specialty. Present your
 * table with specialties sorted by name. 
 * 
 * Thirdly, write the query to find all the specialties that are not 
 * practiced by anyone on staff currently. Include a column that says 
 * 'No practioners available' per record.
 */

UPDATE Specialty s
JOIN (
	SELECT actor_id, first_name
	FROM sakila.actor 
	ORDER BY first_name 
	LIMIT 20
	) 
	a ON s.code = a.actor_id
	SET s.name = a.first_name; 
-- replace movie titles with actor names to spread alphabet A–Z 


-- 1st Query: A - L

SELECT 
	s.code AS 'Specialty Code', 
	s.name AS 'Specialty Name', 
	COUNT(d.staff_id) AS 'Number of Doctors'
	FROM Specialty s
	JOIN Doctor d 
	ON d.Specialty = s.code 
	WHERE LEFT(UPPER(s.name), 1) BETWEEN 'A' AND 'L'
		GROUP BY s.code, s.name
		ORDER BY s.name; 

-- 2nd: M - Z
SELECT 
	s.code AS 'Specialty Code', 
	s.name AS 'Specialty Name', 
	COUNT(d.staff_id) AS 'Number of Doctors'
	FROM Specialty s
	JOIN Doctor d 
	ON d.Specialty = s.code 
	WHERE LEFT(UPPER(s.name), 1) BETWEEN 'M' AND 'Z'
		GROUP BY s.code, s.name
		ORDER BY s.name; 

-- 3rd: specialties that are not practiced by anyone on staff currently.


SELECT
    s.code AS 'Specialty Code',
    s.name AS 'Specialty Name',
    'No practitioners available' AS 'Status'
FROM Specialty s
LEFT JOIN Doctor d 
    ON d.Specialty = s.code
WHERE d.staff_id IS NULL
ORDER BY s.name;
