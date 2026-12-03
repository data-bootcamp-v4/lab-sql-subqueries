USE sakila;

-- Exercise 1 - determine the number of copies of the film "Hunchback Impossible" that exist in the inventory system.
SELECT COUNT(*) AS number_of_copies
FROM inventory
WHERE film_id = (
    SELECT film_id
    FROM film
    WHERE title = 'HUNCHBACK IMPOSSIBLE'
);

-- Exercise 2 - List all films whose length is longer than the average length of all the films in the Sakila database.
SELECT *
FROM film
WHERE length > (
    SELECT AVG(length)
    FROM film
);

-- Exercise 3 - Use a subquery to display all actors who appear in the film "Alone Trip".
SELECT *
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

