use sakila;
describe film;
describe inventory;

-- 1
select film_id
from film
where title = 'Hunchback Impossible';

select count(*)
from inventory
where film_id = (select film_id
from film
where title = 'Hunchback Impossible');

-- 2

select round(avg(length),2) as 'average'
from film;

select title, length
from film
where length > (select round(avg(length),2) as 'average' from film);

-- 3
select film_id
from film
where title = 'Alone Trip';

select actor_id, film_id
from film_actor
where film_id = (select film_id
from film
where title = 'Alone Trip');

select first_name, last_name
from actor
where actor_id in (select actor_id
from film_actor
where film_id = (select film_id
from film
where title = 'Alone Trip'));