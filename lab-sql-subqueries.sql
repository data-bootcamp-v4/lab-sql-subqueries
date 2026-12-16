Use sakila;

-- Determine the number of copies of the film "Hunchback Impossible" that exist in the inventory system.

Select film_id, count(inventory_id) as number_of_copies
From inventory
Where film_id = (Select film_id From film Where title = 'Hunchback Impossible')
Group by film_id;

-- List all films whose length is longer than the average length of all the films in the Sakila database.

Select film_id, length, (Select AVG(length) From film) As average_length
From film
Where length > (Select AVG(length) From film);

-- Use a subquery to display all actors who appear in the film "Alone Trip".

Select first_name, last_name
From actor
Where actor_id In (Select actor_id From film_actor  Where film_id = (SELECT film_id FROM film WHERE title = 'Alone Trip'));














