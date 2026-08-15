-- SESSION 10 


-- Create Influencers table
CREATE TABLE Influencers (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

-- Create Collaborations table
CREATE TABLE Collaborations (
    id INT PRIMARY KEY,
    influencer1_id INT,
    influencer2_id INT,
    collab_date DATE,
    FOREIGN KEY (influencer1_id) REFERENCES Influencers(id),
    FOREIGN KEY (influencer2_id) REFERENCES Influencers(id)
);

-- Insert Data
INSERT INTO Influencers (id, name) VALUES 
(1, 'Alice'), 
(2, 'Bob'), 
(3, 'Charlie'), 
(4, 'Diana'); -- Diana has no collaborations

INSERT INTO Collaborations (id, influencer1_id, influencer2_id, collab_date) VALUES 
(101, 1, 2, '2026-01-15'), -- Alice & Bob
(102, 1, 3, '2026-02-20'); -- Alice & Charlie   

select * from influencers ; 
select * from collaborations ; 

select i.name as influencer ,
c.collab_date from 
influencers i 
left join collaborations c
on i.id = c.influencer1_id or 
i.id = c.influencer2_id ; 



show databases ; 
use music_streaming_app ; 
show tables ;
