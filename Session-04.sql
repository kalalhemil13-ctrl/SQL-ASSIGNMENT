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
