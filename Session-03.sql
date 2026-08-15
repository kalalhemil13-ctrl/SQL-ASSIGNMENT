-- SESSION 3 

CREATE TABLE Playlist (
    id INT AUTO_INCREMENT PRIMARY KEY,
    song_name VARCHAR(100),
    artist VARCHAR(100),
    duration INT
);

INSERT INTO Playlist (song_name, artist, duration) 
VALUES ('Kesariya', 'Arijit Singh', 268);   

INSERT INTO Playlist (song_name, artist, duration) VALUES 
('Brown Munde', 'AP Dhillon', 195),
('Chaleya', 'Arjit Singh', 234),
('Excuses', 'AP Dhillon', 175);   

UPDATE Playlist 
SET artist = 'Arijit Singh' 
WHERE artist = 'Arjit Singh';   

DELETE FROM Playlist 
WHERE duration < 120;   

UPDATE Playlist 
SET song_name = CONCAT(song_name, ' (Remix)') 
WHERE artist = 'AP Dhillon' AND duration > 180;
