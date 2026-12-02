INSERT INTO subscription_plans
(plan_name, monthly_price)
VALUES
('Free', 0),
('Premium', 9.99),
('Student', 4.99),
('Family', 14.99);
SELECT * FROM subscription_plans;



-- 2. Generate 1000 users

INSERT INTO users
(username, age, country, plan_id, registration_date)
SELECT
    'user_' || i,
    16 + FLOOR(RANDOM() * 45)::INT,
    (ARRAY[
        'Kazakhstan',
        'USA',
        'UK',
        'Turkey',
        'Germany',
        'France',
        'Canada',
        'South Korea'
    ])[1 + FLOOR(RANDOM() * 8)::INT],
    1 + FLOOR(RANDOM() * 4)::INT,
    DATE '2024-01-01'
        + FLOOR(RANDOM() * 365)::INT
FROM generate_series(1, 1000) AS i;

SELECT COUNT(*) FROM users;

SELECT * FROM users
LIMIT 20;




INSERT INTO users
(username, age, country, plan_id, registration_date)
SELECT
    'user_' || i,
    16 + FLOOR(RANDOM() * 45)::INT,
    (ARRAY[
        'Kazakhstan', 'USA', 'UK',
        'Turkey', 'Germany', 'France',
        'Canada', 'South Korea'
    ])[1 + FLOOR(RANDOM() * 8)::INT],
    1 + FLOOR(RANDOM() * 4)::INT,
    DATE '2024-01-01'
        + FLOOR(RANDOM() * 365)::INT
FROM generate_series(1, 1000) AS i
ON CONFLICT (username) DO NOTHING;

SELECT COUNT(*) FROM users;


-- 3. Artists

INSERT INTO artists
(artist_name, country)
VALUES
('Ninety One', 'Kazakhstan'),
('Dimash Kudaibergen', 'Kazakhstan'),
('Moldanazar', 'Kazakhstan'),
('Sadraddin', 'Kazakhstan'),
('Dequine', 'Kazakhstan'),
('The Weeknd', 'Canada'),
('Justin Bieber', 'Canada'),
('Drake', 'Canada'),
('Billie Eilish', 'USA'),
('Taylor Swift', 'USA'),
('Ariana Grande', 'USA'),
('Bruno Mars', 'USA'),
('Lady Gaga', 'USA'),
('Eminem', 'USA'),
('Beyonce', 'USA'),
('Lana Del Rey', 'USA'),
('Rihanna', 'Barbados'),
('Adele', 'UK'),
('Ed Sheeran', 'UK'),
('Dua Lipa', 'UK'),
('Coldplay', 'UK'),
('Harry Styles', 'UK'),
('BTS', 'South Korea'),
('BLACKPINK', 'South Korea'),
('Stray Kids', 'South Korea'),
('NewJeans', 'South Korea'),
('Tarkan', 'Turkey'),
('Sezen Aksu', 'Turkey'),
('Stromae', 'Belgium'),
('David Guetta', 'France');



SELECT * FROM artists;



-- 4. Genres

INSERT INTO genres (genre_name)
VALUES
('Pop'),
('Rock'),
('Hip-Hop'),
('Jazz'),
('Classical'),
('Electronic'),
('R&B'),
('Q-Pop'),
('K-Pop'),
('Indie');

SELECT * FROM genres;




-- 5. Tracks

INSERT INTO tracks
(title, artist_id, genre_id, duration_seconds)
SELECT
    v.title,
    a.artist_id,
    g.genre_id,
    v.duration
FROM (VALUES
    ('Ah! Yah! Mah!', 'Ninety One', 'Q-Pop', 210),
    ('E.Yeah', 'Ninety One', 'Q-Pop', 215),
    ('SOS', 'Dimash Kudaibergen', 'Pop', 240),
    ('Stranger', 'Dimash Kudaibergen', 'Pop', 300),
    ('Akpen Birge', 'Moldanazar', 'Indie', 240),
    ('Mahabbatym', 'Moldanazar', 'Indie', 220),
    ('Aiga Qarap', 'Sadraddin', 'Pop', 190),
    ('Uige', 'Sadraddin', 'Pop', 200),
    ('Dos', 'Dequine', 'R&B', 190),
    ('Aua', 'Dequine', 'R&B', 210),
    ('Blinding Lights', 'The Weeknd', 'Pop', 200),
    ('Starboy', 'The Weeknd', 'R&B', 230),
    ('Sorry', 'Justin Bieber', 'Pop', 200),
    ('Peaches', 'Justin Bieber', 'R&B', 198),
    ('God''s Plan', 'Drake', 'Hip-Hop', 198),
    ('Hotline Bling', 'Drake', 'Hip-Hop', 267),
    ('Bad Guy', 'Billie Eilish', 'Pop', 194),
    ('Lovely', 'Billie Eilish', 'Pop', 200),
    ('Blank Space', 'Taylor Swift', 'Pop', 231),
    ('Cruel Summer', 'Taylor Swift', 'Pop', 178),
    ('7 Rings', 'Ariana Grande', 'Pop', 179),
    ('Positions', 'Ariana Grande', 'R&B', 172),
    ('Locked Out of Heaven', 'Bruno Mars', 'Pop', 233),
    ('Talking to the Moon', 'Bruno Mars', 'Pop', 217),
    ('Poker Face', 'Lady Gaga', 'Pop', 237),
    ('Bad Romance', 'Lady Gaga', 'Pop', 294),
    ('Lose Yourself', 'Eminem', 'Hip-Hop', 326),
    ('Without Me', 'Eminem', 'Hip-Hop', 290),
    ('Halo', 'Beyonce', 'Pop', 261),
    ('Crazy in Love', 'Beyonce', 'R&B', 236),
    ('Summertime Sadness', 'Lana Del Rey', 'Indie', 265),
    ('Young and Beautiful', 'Lana Del Rey', 'Indie', 236),
    ('Diamonds', 'Rihanna', 'Pop', 225),
    ('Umbrella', 'Rihanna', 'R&B', 275),
    ('Hello', 'Adele', 'Pop', 295),
    ('Easy on Me', 'Adele', 'Pop', 224),
    ('Shape of You', 'Ed Sheeran', 'Pop', 233),
    ('Perfect', 'Ed Sheeran', 'Pop', 263),
    ('Levitating', 'Dua Lipa', 'Pop', 203),
    ('New Rules', 'Dua Lipa', 'Pop', 209),
    ('Yellow', 'Coldplay', 'Rock', 269),
    ('Viva La Vida', 'Coldplay', 'Rock', 242),
    ('As It Was', 'Harry Styles', 'Pop', 167),
    ('Watermelon Sugar', 'Harry Styles', 'Pop', 174),
    ('Dynamite', 'BTS', 'K-Pop', 199),
    ('Butter', 'BTS', 'K-Pop', 164),
    ('Pink Venom', 'BLACKPINK', 'K-Pop', 186),
    ('How You Like That', 'BLACKPINK', 'K-Pop', 181),
    ('God''s Menu', 'Stray Kids', 'K-Pop', 168),
    ('Maniac', 'Stray Kids', 'K-Pop', 182),
    ('Ditto', 'NewJeans', 'K-Pop', 185),
    ('Super Shy', 'NewJeans', 'K-Pop', 154),
    ('Simarik', 'Tarkan', 'Pop', 190),
    ('Dudu', 'Tarkan', 'Pop', 235),
    ('Gulumse', 'Sezen Aksu', 'Pop', 260),
    ('Tukenecegiz', 'Sezen Aksu', 'Pop', 280),
    ('Alors on danse', 'Stromae', 'Electronic', 206),
    ('Papaoutai', 'Stromae', 'Electronic', 232),
    ('Titanium', 'David Guetta', 'Electronic', 245),
    ('Memories', 'David Guetta', 'Electronic', 210)
) AS v(title, artist, genre, duration)
JOIN artists a
    ON a.artist_name = v.artist
JOIN genres g
    ON g.genre_name = v.genre;


SELECT COUNT(*) FROM tracks;

SELECT
    t.title,
    a.artist_name,
    g.genre_name,
    t.duration_seconds
FROM tracks t
JOIN artists a
    ON t.artist_id = a.artist_id
JOIN genres g
    ON t.genre_id = g.genre_id;



-- 6. Generate 500 playlists

INSERT INTO playlists
(user_id, playlist_name, created_at)
SELECT
    u.user_id,
    (ARRAY[
        'My Favorites',
        'Chill Vibes',
        'Workout Music',
        'Study Playlist',
        'Road Trip',
        'Late Night',
        'Morning Energy',
        'Sad Songs',
        'Party Mix',
        'Daily Mix'
    ])[1 + FLOOR(RANDOM() * 10)::INT],
    TIMESTAMP '2025-01-01'
        + RANDOM() * INTERVAL '365 days'
FROM users u
ORDER BY RANDOM()
LIMIT 500;

SELECT COUNT(*) FROM playlists;


-- 7. Add tracks to playlists

INSERT INTO playlist_tracks
(playlist_id, track_id, added_at)
SELECT
    p.playlist_id,
    t.track_id,
    p.created_at + INTERVAL '1 day'
FROM playlists p
CROSS JOIN LATERAL (
    SELECT track_id
    FROM tracks
    ORDER BY RANDOM(), p.playlist_id
    LIMIT 10
) t
ON CONFLICT (playlist_id, track_id)
DO NOTHING;

SELECT COUNT(*) FROM playlist_tracks;



-- 8. Generate 30000 listening records

INSERT INTO listening_history
(user_id, track_id, listened_at, seconds_played)
SELECT
    u.user_id,
    t.track_id,
    TIMESTAMP '2026-01-01'
        + RANDOM() * INTERVAL '300 days',
    FLOOR(RANDOM() * (t.duration_seconds + 1))::INT
FROM generate_series(1, 30000) AS s(n)
CROSS JOIN LATERAL (
    SELECT user_id
    FROM users
    ORDER BY RANDOM(), s.n
    LIMIT 1
) u
CROSS JOIN LATERAL (
    SELECT track_id, duration_seconds
    FROM tracks
    ORDER BY RANDOM(), s.n
    LIMIT 1
) t;

SELECT COUNT(*) FROM listening_history;



SELECT 'subscription_plans' AS table_name,
       COUNT(*) AS total FROM subscription_plans
UNION ALL
SELECT 'users', COUNT(*) FROM users
UNION ALL
SELECT 'artists', COUNT(*) FROM artists
UNION ALL
SELECT 'genres', COUNT(*) FROM genres
UNION ALL
SELECT 'tracks', COUNT(*) FROM tracks
UNION ALL
SELECT 'playlists', COUNT(*) FROM playlists
UNION ALL
SELECT 'playlist_tracks', COUNT(*) FROM playlist_tracks
UNION ALL
SELECT 'listening_history', COUNT(*) FROM listening_history;
