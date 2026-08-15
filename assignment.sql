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

-- SESSION 4 


create table MusicPlaylist(
id int ,
song_name varchar(100),
artist varchar(100),
genre varchar(100),
duration time 

);


INSERT INTO MusicPlaylist (id, song_name, artist, genre, duration)
VALUES
(1, 'Blinding Lights', 'The Weeknd', 'Pop', '00:03:20'),
(2, 'Believer', 'Imagine Dragons', 'Rock', '00:03:24'),
(3, 'Perfect', 'Ed Sheeran', 'Pop', '00:04:23'),
(4, 'Heat Waves', 'Glass Animals', 'Indie', '00:03:58'),
(5, 'Levitating', 'Dua Lipa', 'Pop', '00:03:23');


select song_name ,artist 
from MusicPlaylist 
limit 3 ; 

select distinct restaurant from FoodOrders ; 


select fooditem as 'dish',
	   order_date as 'date_ordered'
from FoodOrders ; 

/*
correct limit 


select distinct 
food_item , restaurant
from FoodOrders 
limit 2 ; 


*/

-- SESSION 5 

CREATE TABLE Restaurants (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    cuisine VARCHAR(50),
    rating DECIMAL(2,1),
    city VARCHAR(50)
);

INSERT INTO Restaurants (id, name, cuisine, rating, city)
VALUES
(1, 'Spice Garden', 'North Indian', 4.5, 'Ahmedabad'),
(2, 'Pizza Palace', 'Italian', 4.3, 'Mumbai'),
(3, 'Dragon Wok', 'Chinese', 4.2, 'Delhi'),
(4, 'Burger Hub', 'Fast Food', 4.0, 'Pune'),
(5, 'Saffron Bites', 'South Indian', 4.6, 'Bengaluru');

insert into restaurants (id,name,cuisine,rating,city) values
(6,'pizza hut' , 'Italian',4.9 ,'Surat'); 

select * from restaurants ; 


select * from restaurants where 
rating > 4.0 and city in ('Ahmedabad','Surat') ; 


select name from restaurants 
where name
like  'S%' ; 

INSERT INTO Restaurants (id, name, cuisine, rating, city) VALUES
(7, 'Gujarati Thali House', 'Gujarati', 3.5, 'Ahmedabad'),
(8, 'Surat Spice Hub', 'South Indian', 4.3, 'Surat');   


select * from restaurants
where rating
between 3.5 and 4.5 ; 


select * from restaurants 
where cuisine in ('Chinese','Italian','South Indian') ; 


-- SESSION 6 

CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    price DECIMAL(10, 2),
    category VARCHAR(50)
);

INSERT INTO products (id, name, price, category) VALUES
(1, 'Wireless Mouse', 25.50, 'Electronics'),
(2, 'USB-C Cable', 12.99, 'Electronics'),
(3, 'Gaming Keyboard', 89.99, 'Electronics'),
(4, 'Office Chair', 150.00, 'Furniture'),
(5, 'Desk Lamp', 35.75, 'Furniture'),
(6, 'Notebook Set', 8.50, 'Stationery'),
(7, 'Bluetooth Headphones', 120.00, 'Electronics'),
(8, 'Monitor Stand', 45.00, 'Furniture');   


select * from products 
order by price asc ; 


select * from products 
order by price desc 
limit 5 ; 


CREATE TABLE movies (
    id INT PRIMARY KEY,
    title VARCHAR(150),
    release_year INT,
    rating DECIMAL(3, 2)
);

INSERT INTO movies (id, title, release_year, rating) VALUES
(1, 'Inception', 2010, 8.8),
(2, 'The Dark Knight', 2008, 9.0),
(3, 'Interstellar', 2014, 8.6),
(4, 'Dunkirk', 2017, 7.8),
(5, 'Tenet', 2020, 7.3),
(6, 'The Matrix', 1999, 8.7),
(7, 'Avatar', 2009, 7.9),
(8, 'Oppenheimer', 2023, 8.9);   


select * from movies 
order by release_year desc , rating desc ; 

select * from restaurants 
order by name asc 
limit 10 ; 

CREATE TABLE songs (
    id INT PRIMARY KEY,
    title VARCHAR(100),
    artist VARCHAR(100),
    play_count INT,
    added_date DATE
);


INSERT INTO songs (id, title, artist, play_count, added_date) VALUES
(1, 'Blinding Lights', 'The Weeknd', 5000000, '2023-01-15'),
(2, 'Shape of You', 'Ed Sheeran', 4800000, '2023-02-20'),
(3, 'Levitating', 'Dua Lipa', 5000000, '2023-03-10'), -- Tie in play_count with #1, but newer
(4, 'Peaches', 'Justin Bieber', 3200000, '2023-01-05'),
(5, 'Stay', 'Kid Laroi & Bieber', 4800000, '2023-04-01'), -- Tie in play_count with #2, but newer
(6, 'Good 4 U', 'Olivia Rodrigo', 3900000, '2023-02-14'),
(7, 'Montero', 'Lil Nas X', 3500000, '2023-03-22');   

select title as trending_songs
from songs 
order by play_count desc , added_date desc
limit 3; 

show tables ; 

-- SESSION 7


-- Create the Orders table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    user_name VARCHAR(100),
    total_amount DECIMAL(10, 2),
    order_date DATE
);



-- Insert 5 sample records (one with NULL total_amount)
INSERT INTO Orders (order_id, user_name, total_amount, order_date) VALUES
(101, 'Alice Johnson', 150.75, '2026-07-01'),
(102, 'Bob Smith', 89.99, '2026-07-02'),
(103, 'Charlie Brown', NULL, '2026-07-03'), -- Pending payment
(104, 'Diana Prince', 210.50, '2026-07-04'),
(105, 'Ethan Hunt', 45.00, '2026-07-05');   


select user_name ,
 count(order_id) as order_count
 from Orders
group by user_name  ; 

select avg(total_amount) from Orders ;


select max(total_amount) as highest , 
min(total_amount) as lowest 
from Orders ; 


select sum(total_amount) as total_sales
from Orders 
where total_amount is not null ; 


-- SESSION 8

drop table orders ; 

-- Create the Orders table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    payment_method VARCHAR(20),
    amount DECIMAL(10, 2)
);


-- Insert 8 sample records
INSERT INTO Orders (order_id, user_id, payment_method, amount) VALUES
(1001, 101, 'UPI', 1250.50),
(1002, 102, 'Card', 3499.00),
(1003, 103, 'COD', 899.99),
(1004, 101, 'Wallet', 450.00),
(1005, 104, 'UPI', 2100.75),
(1006, 105, 'Card', 15999.00),
(1007, 102, 'COD', 350.00),
(1008, 106, 'Wallet', 720.25);   

select  payment_method, 
count(order_id) as method from orders 
group by payment_method ; 

select user_id , 
sum(amount) as total_spend
from orders 
group by user_id ; 


select  payment_method, 
avg(amount) as amount from orders 
group by payment_method 
having avg(amount) > 300 ; 


/*
Use WHERE to exclude specific records from the calculation entirely.

Scenario: Calculate the average order amount per payment method,
          but ignore any single order that is less than 100 
          (perhaps filtering out test transactions or cancellations).
          
          
          
Logic:	 The row with amount < 100 is removed before the average is calculated.


SELECT payment_method, AVG(amount) AS avg_amount
FROM Orders
WHERE amount >= 100  -- Filters individual rows first
GROUP BY payment_method;

Use HAVING to exclude entire categories based on their calculated statistics.

Scenario: Calculate the average order amount per payment method, 
		but only show methods where the final average is greater than 1000.
Logic: All rows are included in the calculation first; 
		then, entire payment methods (groups) with a low average are hidden.
        
        
        
SELECT payment_method, AVG(amount) AS avg_amount
FROM Orders
GROUP BY payment_method
HAVING AVG(amount) > 1000; -- Filters the resulting groups

*/


-- SESSION 9 

select * from restaurants ; 

