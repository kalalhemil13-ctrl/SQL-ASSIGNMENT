-- SESSION 12 

WITH TopRatedProducts AS (
    SELECT id, name, price, rating
    FROM Products
    WHERE rating > 4.5
)
SELECT * 
FROM TopRatedProducts;   

SELECT name, delivery_charge
FROM Restaurants
WHERE city = 'Ahmedabad' 
  AND delivery_charge < 50;   
  
WITH AffordableAhmedabad AS (
    SELECT name, delivery_charge
    FROM Restaurants
    WHERE city = 'Ahmedabad' 
      AND delivery_charge < 50
)
SELECT * 
FROM AffordableAhmedabad;   

WITH TopFollowedUsers AS (
    SELECT id, username, follower_count
    FROM Users
    ORDER BY follower_count DESC
    LIMIT 3
),
TopLikedPosts AS (
    SELECT id, content, like_count
    FROM Posts
    ORDER BY like_count DESC
    LIMIT 3
)
SELECT 'User' AS type, username AS name, follower_count AS metric FROM TopFollowedUsers
UNION ALL
SELECT 'Post' AS type, content AS name, like_count AS metric FROM TopLikedPosts;   

WITH RECURSIVE NextWeek AS (
    -- Base case: Today
    SELECT CURDATE() AS booking_date, 1 AS day_num
    UNION ALL
    -- Recursive step: Add 1 day
    SELECT DATE_ADD(booking_date, INTERVAL 1 DAY), day_num + 1
    FROM NextWeek
    WHERE day_num < 7
)
SELECT booking_date 
FROM NextWeek;   

SELECT username 
FROM Users 
WHERE id IN (
    SELECT user_id 
    FROM Followers 
    GROUP BY user_id 
    HAVING COUNT(*) > 1000
);   


WITH Influencers AS (
    SELECT user_id
    FROM Followers
    GROUP BY user_id
    HAVING COUNT(*) > 1000
)
SELECT u.username
FROM Users u
JOIN Influencers i ON u.id = i.user_id;
