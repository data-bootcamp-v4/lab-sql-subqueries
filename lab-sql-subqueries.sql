-- Write SQL queries to perform the following tasks using the Sakila database:

-- 1. Determine the number of copies of the film "Hunchback Impossible" that exist in the inventory system.
SELECT f.title, count(i.inventory_id) As inventory
FROM inventory as i
INNER JOIN film as f
ON i.film_id = f.film_id
WHERE f.title = "Hunchback Impossible"
GROUP BY f.title;



-- 2. List all films whose length is longer than the average length of all the films in the Sakila database.
SELECT title, length
FROM sakila.film
WHERE length > (SELECT ROUND(AVG(length)) AS 'average_length' FROM sakila.film);



-- 3. Use a subquery to display all actors who appear in the film "Alone Trip".
SELECT first_name, last_name
FROM actor 
WHERE actor_id
IN(
SELECT actor_id
FROM film_actor AS fa
INNER JOIN film AS f
ON (fa.film_id = f.film_id)
WHERE title = "Alone Trip");


-- **Bonus**:

-- 4. Sales have been lagging among young families, and you want to target family movies for a promotion. Identify all movies categorized as family films.
SELECT title
FROM film
WHERE film_id
IN (SELECT film_id
FROM film_category AS fc
INNER JOIN category AS c
ON(fc.category_id = c.category_id)
WHERE name = "family");


-- 5. Retrieve the name and email of customers from Canada using both subqueries and joins. To use joins, you will need to identify the relevant tables and their primary and foreign keys.
SELECT first_name, last_name, email
FROM customer
WHERE address_id
IN (SELECT address_id
FROM address AS a
INNER JOIN city AS c
ON (a.city_id = c.city_id)
INNER JOIN country AS co
ON (c.country_id = co.country_id)
WHERE country = 'canada');

-- 6. Determine which films were starred by the most prolific actor in the Sakila database. A prolific actor is defined as the actor who has acted in the most number of films. First, you will need to find the most prolific actor and then use that actor_id to find the different films that he or she starred in.

SELECT CONCAT(a.first_name," ",a.last_name) AS actor, f.title
FROM actor AS a
INNER JOIN film_actor as fa
ON a.actor_id = fa.actor_id
INNER JOIN film AS f
ON fa.film_id = f.film_id
WHERE fa.actor_id = (
SELECT actor_id
FROM film_actor
GROUP BY actor_id
ORDER BY count(f.film_id) DESC
LIMIT 1
);
 

-- 7. Find the films rented by the most profitable customer in the Sakila database. You can use the customer and payment tables to find the most profitable customer, i.e., the customer who has made the largest sum of payments.
SELECT distinct(f.title),CONCAT(c.first_name," ",c.last_name) AS customer
FROM film AS f
INNER JOIN inventory AS i
ON f.film_id = i.film_id
INNER JOIN rental AS r
ON i.inventory_id = r.inventory_id
INNER JOIN payment AS p
ON r.customer_id = p.customer_id
INNER JOIN customer AS c
ON p.customer_id = c.customer_id
WHERE p.customer_id = (
SELECT customer_id
FROM payment
GROUP BY customer_id
ORDER BY SUM(amount) DESC
LIMIT 1
);

-- 8. Retrieve the client_id and the total_amount_spent of those clients who spent more than the average of the total_amount spent by each client. You can use subqueries to accomplish this.



SELECT c.customer_id AS client_id, SUM(p.amount) AS total_amount_spent
FROM customer AS c
INNER JOIN payment AS p
ON c.customer_id = p.customer_id
GROUP BY c.customer_id
HAVING SUM(p.amount) > (SELECT AVG(total_amount_spent)
						FROM (
								SELECT SUM(amount) AS total_amount_spent
								FROM payment
								GROUP BY customer_id) AS avg_amount_client);
                                

