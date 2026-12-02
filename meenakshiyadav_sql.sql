use sakila;
#customers who rented a flim 
select c.first_name, c.last_name, r.rental_date
from customer c
inner join rental r on c.customer_id=r.customer_id;
#customers from alberta or texas
select c.first_name, c.last_name, a.address
from customer c
join address a on c.address_id=a.address_id
where a.district in('Alberta','Texas');
#All films with category names,sorted by category 
select f.title, c.name AS category_name
from film f
left join film_category fc on f.film_id = fc.film_id
left join category c on fc.category_id = c.category_id
order by c.name;
# Number of rentals per store 
select s.store_id, count(r.rental_id) as total_rentals
from rental r
Join inventory i on r.inventory_id=i.inventory_id
join store s on i.store_id=s.store_id
group by s.store_id;
#categories with more than 50 films
select c.name as category_name, count(fc.film_id)as film_count
from category c
join film_category fc on c.category_id=fc.category_id
group by c.category_id, c.name
having count(fc.film_id)>50;
# films rented by 'Mary Smith'
Select Distinct f.title
from film f
join inventory i on f.film_id=i.film_id
join rental r on i.inventory_id=r.inventory_id
where r.customer_id=(
select customer_id
from customer
where first_name='MARY' and last_name='SMITH'
);
# Total rental income per film
select f.film_id,f.title,sum(p.amount) as total_income
from film f
join inventory i on f.film_id=i.film_id
join rental r on i.inventory_id=r.inventory_id
join payment  p on r.rental_id=p.rental_id
group by f.film_id,f.title
order by total_income desc;
#Number of films per actor
select a.actor_id,a.first_name,a.last_name,count(fa.film_id) as total_films
from actor a
left join film_actor fa on a.actor_id=fa.actor_id
group by a.actor_id,a.first_name,a.last_name;
#case statement on rental
select rental_id,rental_date,customer_id,
     case
      when customer_id>300 then 'new customer'
      else 'regualr customer'
      end as customer_type
      from rental;
      #films starting with 'A'
      select distinct f.title,f.release_year
      from film f
      join inventory i on f.film_id=i.film_id
      where f.title like 'A%';
      # create and select the new datavase
      create database college_db;
      use college_db;
      #create a table with 2 columns
      create table student ( 
      student_ID int primary key,
      marks int
      );
# insert two records
insert into student (student_ID,Marks) values (101,85);
insert into student(student_ID,marks) values(102,92);
select * from students;
# rename the marks column to score
Alter table student rename column marks to score ;
#delete the table
drop table student;
#delete the database
drop database college_db
      



