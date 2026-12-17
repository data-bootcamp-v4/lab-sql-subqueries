#use sakila;
show full tables;
SELECT * FROM film;
SELECT * FROM inventory;

SELECT * FROM actor;
SELECT * FROM actor_info;
SELECT * FROM film_actor;



-- ==================== CHALLENGE ====================
-- Determine the number of copies of the film "Hunchback Impossible" that exist in the inventory system
SELECT COUNT(inventory_id), title
FROM inventory i
JOIN film f ON f.film_id=i.film_id
WHERE title LIKE "%Hunchback Impossible%"
GROUP BY f.title;

SELECT title 
FROM film
WHERE title LIKE "%Hunchback Impossible%";

# with subquery, nested subqueries, as instructions ask
SELECT
(SELECT title 
FROM film
WHERE title LIKE "%Hunchback Impossible%") AS title,
COUNT(inventory_id) AS copies
FROM inventory
WHERE film_id IN(SELECT film_id 
FROM film
WHERE title LIKE "%Hunchback Impossible%");


-- List all films whose length is longer than the average length of all the films in the Sakila database
SELECT AVG(length) FROM film;
SELECT AVG(length) AS average_length FROM film;

SELECT title  film_with_length_longer_than_AVG, length FROM film
WHERE length > (SELECT AVG(length) AS average_length FROM film);

-- Use a subquery to display all actors who appear in the film "Alone Trip"
SELECT first_name, last_name FROM actor_info
WHERE film_info LIKE ('%Alone Trip%');

SELECT * FROM actor;
SELECT * FROM actor_info;
SELECT * FROM film_actor;

SELECT film_id FROM film
WHERE title ='Alone Trip';

SELECT actor_id FROM actor
WHERE actor_id IN
(SELECT film_id FROM film
WHERE title ='Alone Trip');

SELECT first_name, last_name FROM actor
WHERE actor_id IN
(SELECT actor_id FROM film_actor
WHERE film_id IN
(SELECT film_id FROM film
WHERE title ='Alone Trip'));


-- ==================== BONUS ====================
-- Sales have been lagging among young families, and you want to target family movies for a promotion. Identify all movies categorized as family films.
-- Retrieve the name and email of customers from Canada using both subqueries and joins. To use joins, you will need to identify the relevant tables and their primary and foreign keys.
-- Determine which films were starred by the most prolific actor in the Sakila database. A prolific actor is defined as the actor who has acted in the most number of films. First, you will need to find the most prolific actor and then use that actor_id to find the different films that he or she starred in.
-- Find the films rented by the most profitable customer in the Sakila database. You can use the customer and payment tables to find the most profitable customer, i.e., the customer who has made the largest sum of payments.
-- Retrieve the client_id and the total_amount_spent of those clients who spent more than the average of the total_amount spent by each client. You can use subqueries to accomplish this.