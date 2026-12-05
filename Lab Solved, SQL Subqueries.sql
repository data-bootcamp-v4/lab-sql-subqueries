USE Sakila;

-- 1. Determine the number of copies of the film "HUNCHBACK impossible" in the inventory
SELECT COUNT(inventory_id) AS "number of copies" FROM inventory 
WHERE film_id = (SELECT film_id FROM film WHERE title = "Hunchback Impossible");

-- 2. List all films whose length is longer than the average length of all films.
SELECT title, length FROM film WHERE length > (SELECT AVG(length) FROM film)
ORDER BY length DESC;

-- 3. Use a subquery to display all actors who appear in the film "Alone Trip".
SELECT first_name, last_name
FROM actor WHERE actor_id IN (SELECT actor_id FROM film_actor WHERE film_id = (SELECT film_id FROM film WHERE title = 'Alone Trip')
);

- BONUS 4. Identify all movies categorized as family films.
SELECT title
FROM film
WHERE film_id IN (
    SELECT film_id 
    FROM film_category 
    WHERE category_id = (
        SELECT category_id 
        FROM category 
        WHERE name = 'Family'
    )
);

-- BONUS 5. Retrieve the name and email of customers from Canada (Using Subqueries).
SELECT first_name, last_name, email
FROM customer
WHERE address_id IN (
    SELECT address_id 
    FROM address 
    WHERE city_id IN (
        SELECT city_id 
        FROM city 
        WHERE country_id = (
            SELECT country_id 
            FROM country 
            WHERE country = 'Canada'
        )
    )
);

-- BONUS 6. Determine which films were starred by the most prolific actor.
SELECT title
FROM film
WHERE film_id IN (
    SELECT film_id 
    FROM film_actor 
    WHERE actor_id = (
        SELECT actor_id 
        FROM film_actor 
        GROUP BY actor_id
        ORDER BY COUNT(film_id) DESC
        LIMIT 1
    )
);

-- BONUS 7. Find the films rented by the most profitable customer.
SELECT DISTINCT f.title
FROM film f
INNER JOIN inventory i ON f.film_id = i.film_id
INNER JOIN rental r ON i.inventory_id = r.inventory_id
WHERE r.customer_id = (
    SELECT customer_id 
    FROM payment 
    GROUP BY customer_id
    ORDER BY SUM(amount) DESC
    LIMIT 1
);

-- BONUS 8. Retrieve client_id and total_amount_spent for clients who spent 
-- more than the average total_amount spent by each client.
SELECT customer_id, SUM(amount) AS total_amount_spent
FROM payment
GROUP BY customer_id
HAVING total_amount_spent > (
    SELECT AVG(total_spent)
    FROM (
        SELECT SUM(amount) AS total_spent
        FROM payment
        GROUP BY customer_id
    ) AS subquery_table
)
ORDER BY total_amount_spent DESC;
