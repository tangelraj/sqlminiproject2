-- Artists table
CREATE TABLE artists (
    artist_id INT PRIMARY KEY,
    name VARCHAR(100)
);

-- Songs table
CREATE TABLE songs (
    song_id INT PRIMARY KEY,
    title VARCHAR(100),
    artist_id INT,
    genre VARCHAR(50),
    FOREIGN KEY (artist_id) REFERENCES artists(artist_id)
);

-- Users table
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

-- Play History table
CREATE TABLE play_history (
    play_id INT PRIMARY KEY,
    user_id INT,
    song_id INT,
    play_time TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (song_id) REFERENCES songs(song_id)
);
SELECT u.name AS user_name, s.title AS song_title, a.name AS artist_name, ph.play_time
FROM play_history ph
JOIN users u ON ph.user_id = u.user_id
JOIN songs s ON ph.song_id = s.song_id
JOIN artists a ON s.artist_id = a.artist_id;
SELECT s.title AS song_title, COUNT(*) AS play_count
FROM play_history ph
JOIN songs s ON ph.song_id = s.song_id
GROUP BY s.title
ORDER BY play_count DESC
LIMIT 10;
SELECT a.name AS artist_name, COUNT(*) AS total_plays
FROM play_history ph
JOIN songs s ON ph.song_id = s.song_id
JOIN artists a ON s.artist_id = a.artist_id
GROUP BY a.name
ORDER BY total_plays DESC;
SELECT user_id
FROM (
    SELECT ph.user_id, s.artist_id, COUNT(*) AS play_count
    FROM play_history ph
    JOIN songs s ON ph.song_id = s.song_id
    GROUP BY ph.user_id, s.artist_id
) AS artist_plays
WHERE play_count > 10;
SELECT u.user_id, u.name,
       COUNT(ph.play_id) AS total_plays,
       CASE
           WHEN COUNT(ph.play_id) >= 100 THEN 'Heavy'
           WHEN COUNT(ph.play_id) BETWEEN 50 AND 99 THEN 'Moderate'
           ELSE 'Light'
       END AS listener_type
FROM users u
LEFT JOIN play_history ph ON u.user_id = ph.user_id
GROUP BY u.user_id, u.name;
SELECT * 
FROM songs
WHERE title LIKE '%Love%';
