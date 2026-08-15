-- SESSION 13 

CREATE TABLE Playlists (
    id INT PRIMARY KEY,
    user_id INT,
    playlist_name VARCHAR(100),
    total_likes INT
);

INSERT INTO Playlists (id, user_id, playlist_name, total_likes) VALUES
(1, 1, 'Gym Motivation', 1500),
(2, 1, 'Chill Vibes', 800),
(3, 1, 'Road Trip 2024', 1200),
(4, 2, 'Coding Focus', 2000),
(5, 2, 'Sleep Sounds', 500),
(6, 3, 'Party Hits', 3000),
(7, 4, 'Jazz Classics', 900),
(8, 4, 'Morning Coffee', 900);   

SELECT 
    id,
    playlist_name,
    total_likes,
    ROW_NUMBER() OVER (ORDER BY total_likes DESC) AS row_num
FROM Playlists;   

SELECT 
    playlist_name,
    user_id,
    total_likes,
    RANK() OVER (ORDER BY total_likes DESC) AS playlist_rank
FROM Playlists;   


SELECT 
    playlist_name,
    user_id,
    total_likes,
    DENSE_RANK() OVER (PARTITION BY user_id ORDER BY total_likes DESC) AS user_dense_rank
FROM Playlists;   


SELECT playlist_name, user_id, total_likes
FROM (
    SELECT 
        playlist_name,
        user_id,
        total_likes,
        ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY total_likes DESC) AS rn
    FROM Playlists
) AS ranked_playlists
WHERE rn <= 2;
