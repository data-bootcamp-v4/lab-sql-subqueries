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
SELECT a.first_name, a.last_name
FROM actor AS a
JOIN film_actor AS fa
ON a.actor_id = fa.actor_id
JOIN film AS f
ON fa.film_id = f.film_id
WHERE f.title = "Alone Trip";