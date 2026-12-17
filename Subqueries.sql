USE sakila;
#Determine the number of copies of the film "Hunchback Impossible" that exist in the inventory system.

SELECT * FROM film;
SELECT* FROM inventory;

SELECT COUNT(INV.store_id) AS copies  
FROM film F
JOIN inventory INV
ON F.film_id = INV.film_id
WHERE F.title = "Hunchback Impossible";

SELECT COUNT(*) AS copies FROM inventory
WHERE film_id = (SELECT film_id FROM film WHERE title = 'Hunchback Impossible');

#List all films whose length is longer than the average length of all the films in the Sakila database.
SELECT title AS longer_than_average, length, ROUND((SELECT avg (length) FROM film),2) AS average_length FROM film
WHERE length > (SELECT AVG(length) FROM film);

#Use a subquery to display all actors who appear in the film "Alone Trip".
SELECT * FROM film_actor; 
SELECT * FROM actor;
SELECT *FROM film;

#Correct

SELECT CONCAT(first_name, " ", last_name) AS full_name FROM actor
WHERE actor_id IN (SELECT actor_id FROM film_actor WHERE film_id = (SELECT film_id FROM film WHERE title = "Alone Trip"));

