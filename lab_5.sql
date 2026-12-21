USE sakila;

select count(*) copies
from inventory
where film_id = (select film_id from film where lower(title) = lower('Hunchback Impossible'));

select title, length
from film
where length > (select avg(length) from film);

select first_name, last_name
from actor
where actor_id in (
    select actor_id from film_actor
    where film_id = (select film_id from film where lower(title) = lower('Alone Trip'))
);

select title
from film
where film_id in (
    select film_id from film_category
    where category_id = (select category_id from category where lower(name) = lower('Family'))
);

select first_name, last_name, email
from customer
where address_id in (
    select address_id from address
    where city_id in (
        select city_id from city
        where country_id = (select country_id from country where lower(country) = lower('Canada'))
    )
);

select c.first_name, c.last_name, c.email
from customer c
join address a on c.address_id = a.address_id
join city ci on a.city_id = ci.city_id
join country co on ci.country_id = co.country_id
where lower(co.country) = lower('Canada');

select title
from film
where film_id in (
    select film_id from film_actor
    where actor_id = (
        select actor_id from film_actor
        group by actor_id
        order by count(film_id) desc
        limit 1
    )
);

select title
from film
where film_id in (
    select film_id from inventory
    where inventory_id in (
        select inventory_id from rental
        where customer_id = (
            select customer_id from payment
            group by customer_id
            order by sum(amount) desc
            limit 1
        )
    )
);

select customer_id client_id, sum(amount) total_amount_spent
from payment
group by customer_id
having sum(amount) > (
    select avg(total) from (
        select sum(amount) total from payment group by customer_id
    ) t
);