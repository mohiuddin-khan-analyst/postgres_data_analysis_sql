--1.	Who is the senior most employee based on job title? 
select * from employee;
select * from employee
order by levels desc
limit 1;

--2.	Which countries have the most Invoices? 
select * from invoice;
select billing_country,count(billing_country) as invoices
from invoice
group by billing_country
order by billing_country desc;

--3.	What are top 3 values of total invoice? 
select total from invoice
order by total desc
limit 3;

--4.	Which city has the best customers? We would like to throw a promotional Music Festival in the city we made the most money. Write a query that returns one city that has the highest sum of invoice totals. Return both the city name & sum of all invoice totals 
select billing_city,sum(total) as total_invoices
from invoice
group by billing_city
order by total_invoices desc
limit 1;

--5.	Who is the best customer? The customer who has spent the most money will be declared the best customer. Write a query that returns the person who has spent the most money 
select customer.customer_id,customer.first_name,customer.last_name,sum(invoice.total) as money
from customer
join invoice
on customer.customer_id=invoice.customer_id
group by customer.customer_id,customer.first_name,customer.last_name
order by money desc
limit 1;
--6.    Write query to return the email, first name, last name, & Genre of all Rock Music listeners. Return your list ordered alphabetically by email starting with A 
select distinct c.email,c.first_name,c.last_name
from customer as c

join invoice as i
on c.customer_id=i.customer_id

join invoice_line as il
on i.invoice_id=il.invoice_line_id

join track as t
on il.track_id=t.track_id

join genre as g
on t.genre_id=g.genre_id

where g.name like 'Rock'
group by c.email,c.first_name,c.last_name
order by c.email asc;
--7.	Let's invite the artists who have written the most rock music in our dataset. Write a query that returns the Artist name and total track count of the top 10 rock bands 
SELECT ar.artist_id,ar.name AS artist_name,COUNT(t.track_id) AS total_tracks
FROM artist as ar

JOIN album as al 
ON ar.artist_id = al.artist_id

JOIN track as t
ON al.album_id = t.album_id

JOIN genre as g
ON t.genre_id = g.genre_id

WHERE g.name ILIKE 'rock'
GROUP BY ar.artist_id, ar.name
ORDER BY total_tracks DESC, ar.name ASC
LIMIT 10;
--8.	Return all the track names that have a song length longer than the average song length. Return the Name and Milliseconds for each track. Order by the song length with the longest songs listed first 
SELECT name,milliseconds
FROM track
WHERE milliseconds > (SELECT AVG(milliseconds)FROM track)
ORDER BY milliseconds DESC, name ASC;