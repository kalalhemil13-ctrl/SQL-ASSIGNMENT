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
