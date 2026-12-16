USE sakila;





# 1. Determine the number of copies of the film "Hunchback Impossible" that exist in the inventory system

SELECT COUNT(*) total_copies FROM inventory
WHERE film_id=(SELECT film_id FROM film
WHERE title LIKE '%Hunchback Impossible%');










# 2. List all films whose length is longer than the average length of all the films in the Sakila database

SELECT title,length as duration 
FROM film
WHERE length > (Select avg(length) FROM film)
ORDER BY duration DESC;







# 3. Use a subquery to display all actors who appear in the film "Alone Trip"

SELECT film_id,title FROM film
WHERE title LIKE '%Alone Trip%';

SELECT actor_id 
from film_actor 
WHERE film_ID IN (SELECT film_id FROM film
WHERE title LIKE '%Alone Trip%');

SELECT actor_id,first_name,last_name
FROM actor
WHERE actor_id IN (SELECT actor_id from film_actor WHERE film_ID IN (SELECT film_id FROM film
WHERE title LIKE '%Alone Trip%'));









