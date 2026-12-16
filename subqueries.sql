USE sakila;

SELECT f.title, COUNT(*)
FROM film f
INNER JOIN inventory i
ON f.film_id = i.film_id
WHERE f.title = "Hunchback Impossible"
GROUP BY f.title;

SELECT title
FROM film 
WHERE length > (SELECT AVG(length) FROM film);

SELECT a.first_name, a.last_name 
FROM actor a
INNER JOIN film_actor fa
ON a.actor_id = fa.actor_id
WHERE fa.film_id = (SELECT film_id FROM film WHERE title = "Alone Trip");



