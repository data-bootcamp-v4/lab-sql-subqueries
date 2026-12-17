use sakila;


-- number of copies of the film "Hunchback Impossible" that exist in the inventory system
select * from film;
select * from inventory;

select count(i.inventory_id) as number_of_copies
from film as f
inner join inventory as i
on f.film_id = i.film_id
where f.title = "Hunchback Impossible";



select film_id from film
where title like "Hunchback Impossible";

select count(inventory_id) as number_of_copies
from inventory
where film_id = (select film_id from film
				 where title like "Hunchback Impossible");
                 
-- all films whose length is longer than the average length of all the films in the Sakila database

select avg(length) from film;

select film_id, title, length
from film
where length > (select avg(length) from film);

-- all actors who appear in the film alone trip

select film_id 
from film
where title like "%Alone Trip%";


select actor_id from film_actor
where film_id = (select film_id 
				from film
				where title like "%Alone Trip%");
                
                
select concat(a.first_name, " ", a.last_name) as actors_in_alone_trip
from film_actor as fa
left join actor as a
on fa.actor_id = a.actor_id
where fa.film_id = (select film_id 
				from film
				where title like "%Alone Trip%")
;

-- all movies categorized as family films

select category_id
from category
where name = "Family" ;

select film_id from film_category
where category_id = (select category_id
					from category
					where name = "Family");
                    
select title 
from film
where film_id in (select film_id 
				from film_category
				where category_id = (select category_id
									from category
									where name = "Family"));


-- name and email of customers from canada 
-- with subqueries

select country_id from country
where country = "Canada";

select city_id from city
where country_id = (select country_id from country
					where country = "Canada");

select address_id from address
where city_id in (select city_id from city
					where country_id = (select country_id from country
										where country = "Canada")) ;

-- this is the answer:
select concat(first_name, " ", last_name) as full_name, email
from customer
where address_id in (select address_id from address
					where city_id in (select city_id from city
									  where country_id = (select country_id from country
														  where country = "Canada")));


-- with joins
#select * from country;
#select * from city;
#select * from address;
#select * from customer;

select concat(cu.first_name, " ", cu.last_name) as full_name, email
from customer as cu
left join address as a
on cu.address_id = a.address_id
left join city as ci
on a.city_id = ci.city_id
left join country as co
on ci.country_id = co.country_id
where co.country = "Canada";

-- films that were starred by the most prolific actor 
select actor_id from film_actor
group by actor_id
order by count(film_id)desc
limit 1;

select film_id 
from film_actor
where actor_id = (select actor_id from film_actor
				  group by actor_id
				  order by count(film_id)desc
				  limit 1);

select film_id, title from film
where film_id in (select film_id 
				  from film_actor
				  where actor_id = (select actor_id from film_actor
									group by actor_id
									order by count(film_id)desc
									limit 1)) ;


-- films rented by the most profitable customer

select * from customer;
select * from payment;

select customer_id from payment
group by customer_id
order by sum(amount) desc
limit 1;

select customer_id, first_name, last_name from customer
where customer_id = (select customer_id from payment
					group by customer_id
					order by sum(amount) desc
					limit 1);

select * from rental;
select * from inventory;
select * from film;

select inventory_id from rental
where customer_id = (select customer_id from payment
					group by customer_id
					order by sum(amount) desc
					limit 1);
                    
select film_id from inventory
where inventory_id in (select inventory_id from rental
						where customer_id = (select customer_id from payment
											group by customer_id
											order by sum(amount) desc
											limit 1));

select title from film
where film_id in (select film_id from inventory
				  where inventory_id in (select inventory_id from rental
										 where customer_id = (select customer_id from payment
															  group by customer_id
															  order by sum(amount) desc
															  limit 1)));
                                                              

-- client_id and the total_amount_spent of those clients who spent more than the average of the total_amount spent by each client

select avg(total_spent) as avg_customer_spending
from (
	select sum(amount) as total_spent 
	from payment
	group by customer_id)
    as customer_totals;

select customer_id, sum(amount) as total_amount_spent from payment
group by customer_id
having total_amount_spent > (select avg(total_spent) as avg_customer_spending
							from (
								select sum(amount) as total_spent 
								from payment
								group by customer_id)
								as customer_totals);
