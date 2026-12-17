USE sakila;

-- Determine the number of copies of the film "Hunchback Impossible" that exist in the inventory system.
 -- film -> inventory
-- path:  film (subquery) -> inventory (main query)
-- Logic Summary: First find the film_id for 'Hunchback Impossible' inside a subquery on the film table,
--  -->pass that ID into the outer query to count how many matching rows exist in inventory 

SELECT film_id
FROM film
WHERE title = 'Hunchback Impossible';

SELECT COUNT(inventory_id)
From inventory
WHERE  film_id = (
		SELECT film_id
		FROM film
		WHERE title = 'Hunchback Impossible'
        );
        
	-- List all films whose length is longer than the average length of all the films in the Sakila database.
-- Path: film (subquery) -> film (main query)
-- Logic: first  average length of all movies in the film table, then  WHERE clause to filter for films > length.
SELECT AVG(length)
FROM film;

-- avg length is 115.2720

SELECT title, length
FROM film
WHERE length > (
    SELECT AVG(length)
    FROM film
);

-- Use a subquery to display all actors who appear in the film "Alone Trip".
-- Path: film (inner subquery) -> film_actor (middle subquery) -> actor (main query)
-- Logic First find the film_id for 'Alone Trip' in film, --> into film_actor to get a list of matching actor_ids, 
-- and  filter the actor table using IN to display  names.

SELECT film_id
FROM film
WHERE title = 'Alone Trip'; --  Inner querry find the film id

SELECT actor_id
FROM film_actor
WHERE film_id = (
    SELECT film_id
    FROM film
    WHERE title = 'Alone Trip'
); -- Middle q., find all actor,,  in film_actor,  take every actor that is a match for inner q. 

SELECT first_name, last_name
FROM actor
WHERE actor_id IN (
    SELECT actor_id
    FROM film_actor
    WHERE film_id = (
        SELECT film_id
        FROM film
        WHERE title = 'Alone Trip'
    )
);  --  from actor  filter ,using WHERE .. In (beecause the prev gives a list, not one data only) then top it up
