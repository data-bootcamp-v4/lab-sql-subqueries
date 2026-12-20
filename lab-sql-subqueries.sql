# 1 
use sakila; 
select * from inventory; 
select * from film; 

select title, film_id from film 
where title like "%Hunchback Impossible%" ; 

select 
count(i.inventory_id) as TotalInv, 
f.title as Title 
from film as f
join inventory as i on i.film_id = f.film_id
where f.title = "Hunchback Impossible"  
group by f.title; 

#2
select * from film ; 
select avg(length) from film; 

select title, length from film 
where length > (select avg(length) from film); 

#3
select * from actor; # actor id, first name, last name 
select * from film ; # film id, name 
select * from film_actor;  # actor id, film id 

# alone trip id from film id
select title, film_id from film 
where title = 'Alone Trip' ; 
# from the film id we can get actor from film actor
select film_id from film_actor; 
# actor name from actor 

select 
f.title as FilmTitle,
concat(a.first_name,' ', a.last_name) as ActorName
from film as f  
join film_actor as fa on fa.film_id = f.film_id
join actor as a on a.actor_id = fa.actor_id
 where title = 'Alone Trip'; 
 
 #4
 select * from film_category; # film id, category id 
 select * from category; # category id, name(genre) 
 select * from film ; #filmid 
 #
 select name from category 
 where name = 'family'; 

 select 
 f.title as Title, 
 c.name as Genre 
 from film as f 
 join film_category as fc on fc.film_id = f.film_id
 join category as c on c.category_id = fc.category_id
 where c.name = 'Family' ; 
 
 #5 
 select * from customer ; #address id , last name, first name, email 
 select * from address; # adress id city id, district 
 select * from city; #city id, country id 
 select * from country ; # country id 
 
 #finding Canada in country
 select country from country
 where country = 'Canada'; 
 
 # city 
 select city_id from city 
 where country_id = ( select country_id from country
                     where country = 'Canada');
                     
# address 
select address_id from address 
where city_id in (select city_id from city 
		          where country_id = ( select country_id from country
                                        where country = 'Canada'));
                                        
# customer details
select * from customer; 
select 
concat(first_name, ' ' ,last_name) as Name,
email as EMAIL 
from customer 
where address_id in (select address_id 
					 from address 
                     where city_id in (select city_id 
									   from city 
		                                where country_id = ( select country_id 
                                                             from country
                                                             where country = 'Canada'))) ;

#6
select * from actor; # actor id, last name, first name 
select * from film_actor; #actor id, film id 

#finding out the most popluar actor 
select 
count(actor_id) as Appearances,
 film_id  
from film_actor
group by actor_id, film_id 
order by count(actor_id) desc ; 

