-- SESSION 11 

SELECT name, location, rating
FROM Restaurants
WHERE rating > (
    SELECT AVG(rating)
    FROM Restaurants
    WHERE city = 'Mumbai' -- Replace with your specific city or remove filter for global average
);   


SELECT 
    u.username,
    (SELECT COUNT(*) 
     FROM Orders o 
     WHERE o.user_id = u.id) AS total_orders
FROM Users u;   


SELECT title, release_year
FROM Movies
WHERE id IN (
    SELECT movie_id
    FROM Reviews
    WHERE rating = 5
);   

SELECT seller_name
FROM Sellers s
WHERE NOT EXISTS (
    SELECT c.id
    FROM Categories c
    WHERE NOT EXISTS (
        SELECT p.id
        FROM Products p
        JOIN Orders o ON p.id = o.product_id
        WHERE p.seller_id = s.id
        AND p.category_id = c.id
    )
);
