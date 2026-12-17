
-- LAB 1 - SQL SUBQUERIES


USE sakila;


-- QUESTION 1
-- Determine the number of copies of Hunchback Impossible
-- that exist in the inventory system.

SELECT COUNT(*) AS number_of_copies
FROM inventory
WHERE film_id IN (
    SELECT film_id
    FROM film
    WHERE title = 'Hunchback Impossible'
);


-- QUESTION 2
-- List all films whose length is longer than
-- the average length of all films.

SELECT title, length
FROM film
WHERE length > (
    SELECT AVG(length)
    FROM film
);


-- QUESTION 3
-- Use a subquery to display all actors
-- who appear in the film Alone Trip.

SELECT actor_id, first_name, last_name
FROM actor
WHERE actor_id IN (
    SELECT actor_id
    FROM film_actor
    WHERE film_id IN (
        SELECT film_id
        FROM film
        WHERE title = 'Alone Trip'
    )
);