-- LAB | SQL Subqueries (base de datos Sakila, MySQL)
USE sakila;

-- 1. Copias de "Hunchback Impossible" en el inventario
SELECT COUNT(*) AS number_of_copies
FROM inventory
WHERE film_id = (SELECT film_id
                 FROM film
                 WHERE title = 'HUNCHBACK IMPOSSIBLE');

-- 2. Películas más largas que la duración media
SELECT title, length
FROM film
WHERE length > (SELECT AVG(length) FROM film)
ORDER BY length DESC, title;

-- 3. Actores que aparecen en "Alone Trip"
SELECT actor_id, first_name, last_name
FROM actor
WHERE actor_id IN (SELECT actor_id
                   FROM film_actor
                   WHERE film_id = (SELECT film_id
                                    FROM film
                                    WHERE title = 'ALONE TRIP'))
ORDER BY last_name, first_name;

-- BONUS

-- 4. Películas de la categoría Family
SELECT title
FROM film
WHERE film_id IN (SELECT film_id
                  FROM film_category
                  WHERE category_id = (SELECT category_id
                                       FROM category
                                       WHERE name = 'Family'))
ORDER BY title;

-- 5a. Nombre y email de los clientes de Canadá (con subconsultas)
SELECT first_name, last_name, email
FROM customer
WHERE address_id IN (
    SELECT address_id
    FROM address
    WHERE city_id IN (
        SELECT city_id
        FROM city
        WHERE country_id = (SELECT country_id
                            FROM country
                            WHERE country = 'Canada')))
ORDER BY last_name, first_name;

-- 5b. Lo mismo con joins
SELECT cu.first_name, cu.last_name, cu.email
FROM customer AS cu
INNER JOIN address AS a  ON cu.address_id = a.address_id
INNER JOIN city    AS ci ON a.city_id = ci.city_id
INNER JOIN country AS co ON ci.country_id = co.country_id
WHERE co.country = 'Canada'
ORDER BY cu.last_name, cu.first_name;

-- 6. Películas del actor más prolífico
SELECT title
FROM film
WHERE film_id IN (SELECT film_id
                  FROM film_actor
                  WHERE actor_id = (SELECT actor_id
                                    FROM film_actor
                                    GROUP BY actor_id
                                    ORDER BY COUNT(*) DESC
                                    LIMIT 1))
ORDER BY title;

-- 7. Películas alquiladas por el cliente más rentable
SELECT DISTINCT f.title
FROM rental AS r
INNER JOIN inventory AS i ON r.inventory_id = i.inventory_id
INNER JOIN film      AS f ON i.film_id = f.film_id
WHERE r.customer_id = (SELECT customer_id
                       FROM payment
                       GROUP BY customer_id
                       ORDER BY SUM(amount) DESC
                       LIMIT 1)
ORDER BY f.title;

-- 8. Clientes que han gastado más que la media del gasto total por cliente
SELECT customer_id AS client_id,
       SUM(amount) AS total_amount_spent
FROM payment
GROUP BY customer_id
HAVING SUM(amount) > (SELECT AVG(total)
                      FROM (SELECT SUM(amount) AS total
                            FROM payment
                            GROUP BY customer_id) AS totals)
ORDER BY total_amount_spent DESC;
