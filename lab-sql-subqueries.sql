USE sakila;

-- 1.
SELECT COUNT(title)
FROM film AS f
JOIN inventory AS i
ON f.film_id = i.film_id
WHERE f.title = "Hunchback Impossible";

-- 2.
SELECT title, length
FROM film as f
WHERE length > (
	SELECT AVG(length)
    FROM film);
    
-- 3.
SELECT first_name, last_name
FROM actor
WHERE actor_id IN (
	SELECT actor_id 
	FROM film_actor
    WHERE film_id IN (
		SELECT film_id
        FROM film
        WHERE title = "Alone Trip"));