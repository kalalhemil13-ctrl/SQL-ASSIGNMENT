-- SESSION 1 

create database music_streaming_app ;
use music_streaming_app ; 

create table playlists (
playlist_id int primary key ,
name varchar(80),
created_by varchar(90)

);

INSERT INTO playlists (playlist_id, name, created_by)
VALUES
(1, 'Bollywood Hits', 'Amit'),
(2, 'Chill Vibes', 'Priya'),
(3, 'Workout Mix', 'Rahul');


select * from playlists
where created_by = 'Amit' ; 

/*
A table is a collection of related data stored in rows and columns.
 For example, in a Zomato database,
 there could be an orders table that stores information about customer orders.

Row:
A row represents one complete record in a table. 
For example, one row in the orders table might represent a single food order placed by a customer.

Example row:

order_id	customer_name	restaurant	total_amount
101	Rahul	Pizza Hut	550

This entire record is one row.

Column:
A column represents one specific type of information stored for every record in the table. 
In the orders table, order_id, customer_name, restaurant, and total_amount are all columns.

Example:

order_id	customer_name	restaurant	total_amount

Each vertical field is a column because it stores the same type of data for every order.
*/
