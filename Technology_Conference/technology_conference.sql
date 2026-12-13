--Technology Confrence Database 

--Create Table--
CREATE TABLE sessions (
ID INTEGER PRIMARY KEY AUTOINCREMENT, 
title VARCHAR(100) NOT NULL, 
speaker VARCHAR(100) NOT NULL, 
session_date DATE 
);

--Add First Speaker--
INSERT INTO sessions (title, speaker, session_date)
VALUES ('Intro to Data Visualizatio','Maya Chen', '2026-05-01');

--Add 2 More Speakers--
INSERT INTO sessions (title, speaker, session_date)
VALUES 
    ('Building Reliable APIs', 'Jordan Patel', '2026-05-02'),
    ('Cybersecurity Basics For Teams', 'Elana Rivera', '2026-05-03');

--Update Title--
UPDATE sessions
SET title = 'Building Reliable REST APIs'
WHERE ID = '2';

--Adding A New Column--
ALTER TABLE sessions
ADD room VARCHAR(100);

--Assigning Rooms to Speaker-- 
UPDATE sessions
SET room = 'Room A'
WHERE speaker = 'Maya Chen';

UPDATE sessions 
SET room = 'Room B' 
WHERE speaker = 'Jordan Patel';

UPDATE sessions
SET room = 'Room C'
WHERE speaker = 'Elana Rivera';

--Delete Speaker--
DELETE FROM sessions
WHERE speaker = 'Elana Rivera';

--View Table--
SELECT * 
FROM sessions;

