-- =====================================================
-- LAB | SQL Subqueries (Sakila)
-- Author: Ali Gasanov
-- =====================================================

USE sakila;

-- =====================================================
-- 1. Number of copies of the film "Hunchback Impossible" in the inventory
-- =====================================================
SELECT COUNT(*) AS number_of_copies
FROM inventory
WHERE film_id = (
    SELECT film_id
    FROM film
    WHERE title = 'HUNCHBACK IMPOSSIBLE'
);


-- =====================================================
-- 2. Films longer than the average length of all films
-- =====================================================
SELECT
    title,
    length
FROM film
WHERE length > (
    SELECT AVG(length)
    FROM film
)
ORDER BY length DESC;


-- =====================================================
-- 3. Actors who appear in the film "Alone Trip" (using subqueries)
-- =====================================================
SELECT
    first_name,
    last_name
FROM actor
WHERE actor_id IN (
    SELECT actor_id
    FROM film_actor
    WHERE film_id = (
        SELECT film_id
        FROM film
        WHERE title = 'ALONE TRIP'
    )
);


-- =====================================================
-- BONUS
-- =====================================================

-- 4. All movies categorized as family films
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
)
ORDER BY title;


-- 5a. Name and email of customers from Canada (using subqueries)
SELECT
    first_name,
    last_name,
    email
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

-- 5b. Name and email of customers from Canada (using joins)
-- customer.address_id -> address.address_id
-- address.city_id     -> city.city_id
-- city.country_id     -> country.country_id
SELECT
    cu.first_name,
    cu.last_name,
    cu.email
FROM customer AS cu
JOIN address AS a
    ON cu.address_id = a.address_id
JOIN city AS ci
    ON a.city_id = ci.city_id
JOIN country AS co
    ON ci.country_id = co.country_id
WHERE co.country = 'Canada';


-- 6. Films starred by the most prolific actor
-- Step 1: the most prolific actor (the actor with the most films)
SELECT
    actor_id,
    COUNT(film_id) AS number_of_films
FROM film_actor
GROUP BY actor_id
ORDER BY number_of_films DESC
LIMIT 1;

-- Step 2: films of that actor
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
)
ORDER BY title;


-- 7. Films rented by the most profitable customer
-- Step 1: the most profitable customer (largest sum of payments)
SELECT
    customer_id,
    SUM(amount) AS total_paid
FROM payment
GROUP BY customer_id
ORDER BY total_paid DESC
LIMIT 1;

-- Step 2: films rented by that customer
SELECT DISTINCT f.title
FROM film AS f
JOIN inventory AS i
    ON f.film_id = i.film_id
JOIN rental AS r
    ON i.inventory_id = r.inventory_id
WHERE r.customer_id = (
    SELECT customer_id
    FROM payment
    GROUP BY customer_id
    ORDER BY SUM(amount) DESC
    LIMIT 1
)
ORDER BY f.title;


-- 8. Clients who spent more than the average total amount spent per client
SELECT
    customer_id AS client_id,
    SUM(amount) AS total_amount_spent
FROM payment
GROUP BY customer_id
HAVING SUM(amount) > (
    SELECT AVG(total_per_client)
    FROM (
        SELECT SUM(amount) AS total_per_client
        FROM payment
        GROUP BY customer_id
    ) AS client_totals
)
ORDER BY total_amount_spent DESC;