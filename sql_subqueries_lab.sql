USE sakila;

-- 1. Determine the number of copies of the film "Hunchback Impossible" that exist in the inventory system.
SELECT f.title, COUNT(i.inventory_id) AS copy_count
FROM film AS f
JOIN inventory AS i
ON f.film_id = i.film_id
WHERE f.title = 'Hunchback Impossible';


-- 2. List all films whose length is longer than the average length of all the films in the Sakila database.
-- finding average length.
SELECT AVG (f.length) AS avg_length FROM film AS f;

-- etracting all the films whose length is greater than the average length.
SELECT f.film_id, f.title, f.length FROM film as f
WHERE f.length > (SELECT AVG(f.length) FROM film AS f)
ORDER BY f.length ASC;


-- 3. Use a subquery to display all actors who appear in the film "Alone Trip".
SELECT a.actor_id, a.first_name, a.last_name FROM actor AS a
WHERE a.actor_id IN (SELECT fa.actor_id FROM film_actor AS fa
JOIN film as f
ON fa.film_id = f.film_id
WHERE f.title = 'Alone Trip'
);

