
INSERT INTO artists (artist_name, country)
VALUES
('Miras Zhugunusov', 'Kazakhstan'),
('Raim', 'Kazakhstan'),
('Artur', 'Kazakhstan'),
('Kalifarniya', 'Kazakhstan'),
('Irina Kairatovna', 'Kazakhstan'),
('Jah Khalib', 'Kazakhstan'),
('Miyagi', 'Russia'),
('HammAli & Navai', 'Russia'),
('Dose', 'Kazakhstan'),
('Darkhan Juzz', 'Kazakhstan'),
('Ayau', 'Kazakhstan'),
('Alem', 'Kazakhstan'),
('A.Z.', 'Kazakhstan'),
('ZaQ', 'Kazakhstan'),
('Bala', 'Kazakhstan'),
('Olivia Rodrigo', 'USA'),
('Sabrina Carpenter', 'USA'),
('Selena Gomez', 'USA'),
('Katy Perry', 'USA'),
('Miley Cyrus', 'USA'),
('SZA', 'USA'),
('Doja Cat', 'USA'),
('Post Malone', 'USA'),
('Travis Scott', 'USA'),
('Kendrick Lamar', 'USA'),
('Kanye West', 'USA'),
('Imagine Dragons', 'USA'),
('Maroon 5', 'USA'),
('Linkin Park', 'USA'),
('Michael Jackson', 'USA'),
('Whitney Houston', 'USA'),
('Frank Ocean', 'USA'),
('Charlie Puth', 'USA'),
('Halsey', 'USA'),
('Khalid', 'USA'),
('Sam Smith', 'UK'),
('One Direction', 'UK'),
('Arctic Monkeys', 'UK'),
('Queen', 'UK'),
('The Beatles', 'UK'),
('Elton John', 'UK'),
('Zayn', 'UK'),
('Lewis Capaldi', 'UK'),
('Ellie Goulding', 'UK'),
('Jessie J', 'UK'),
('EXO', 'South Korea'),
('TWICE', 'South Korea'),
('ITZY', 'South Korea'),
('aespa', 'South Korea'),
('IVE', 'South Korea'),
('LE SSERAFIM', 'South Korea'),
('Jungkook', 'South Korea'),
('IU', 'South Korea'),
('BIGBANG', 'South Korea'),
('SEVENTEEN', 'South Korea'),
('Mabel Matiz', 'Turkey'),
('Murat Boz', 'Turkey'),
('Hadise', 'Turkey'),
('Edis', 'Turkey'),
('Simge', 'Turkey'),
('Shakira', 'Colombia'),
('Bad Bunny', 'Puerto Rico'),
('Maluma', 'Colombia'),
('Enrique Iglesias', 'Spain'),
('Rosalia', 'Spain'),
('Celine Dion', 'Canada'),
('Avicii', 'Sweden'),
('ABBA', 'Sweden'),
('Sia', 'Australia'),
('Alan Walker', 'Norway')
ON CONFLICT DO NOTHING;

SELECT COUNT(*) FROM artists;

INSERT INTO genres (genre_name)
VALUES
('Latin'),
('Reggae'),
('Metal'),
('Folk'),
('Soul')
ON CONFLICT DO NOTHING;

SELECT 'artists' AS table_name, COUNT(*) AS total
FROM artists
UNION ALL
SELECT 'genres', COUNT(*)
FROM genres;



INSERT INTO tracks
(title, artist_id, genre_id, duration_seconds)
SELECT
    s.title,
    a.artist_id,
    g.genre_id,
    180 + FLOOR(RANDOM() * 120)::INT
FROM (VALUES
    ('Olivia Rodrigo', 'Pop', ARRAY[
        'Drivers License', 'Good 4 U', 'Deja Vu',
        'Vampire', 'Traitor', 'Brutal']),
    ('Sabrina Carpenter', 'Pop', ARRAY[
        'Espresso', 'Please Please Please', 'Taste',
        'Feather', 'Nonsense', 'Because I Liked a Boy']),
    ('Selena Gomez', 'Pop', ARRAY[
        'Come & Get It', 'Hands to Myself', 'Wolves',
        'Lose You to Love Me', 'Rare', 'Single Soon']),
    ('Katy Perry', 'Pop', ARRAY[
        'Roar', 'Firework', 'Dark Horse',
        'Teenage Dream', 'California Gurls', 'Hot N Cold']),
    ('Miley Cyrus', 'Pop', ARRAY[
        'Flowers', 'Wrecking Ball', 'Midnight Sky',
        'The Climb', 'Party in the USA', 'Malibu']),
    ('SZA', 'R&B', ARRAY[
        'Kill Bill', 'Snooze', 'Good Days',
        'Nobody Gets Me', 'Broken Clocks', 'Saturn']),
    ('Doja Cat', 'Hip-Hop', ARRAY[
        'Say So', 'Woman', 'Paint the Town Red',
        'Agora Hills', 'Need to Know', 'Streets']),
    ('Post Malone', 'Hip-Hop', ARRAY[
        'Circles', 'Rockstar', 'Congratulations',
        'Better Now', 'White Iverson', 'Wow.']),
    ('Travis Scott', 'Hip-Hop', ARRAY[
        'Sicko Mode', 'Goosebumps', 'Highest in the Room',
        'Butterfly Effect', 'Antidote', 'Fe!n']),
    ('Kendrick Lamar', 'Hip-Hop', ARRAY[
        'Humble', 'DNA.', 'Alright',
        'Not Like Us', 'Swimming Pools', 'Money Trees'])
) AS v(artist, genre, songs)
CROSS JOIN LATERAL UNNEST(v.songs) AS s(title)
JOIN artists a ON a.artist_name = v.artist
JOIN genres g ON g.genre_name = v.genre
WHERE NOT EXISTS (
    SELECT 1
    FROM tracks t
    WHERE t.artist_id = a.artist_id
    AND t.title = s.title
)
ON CONFLICT DO NOTHING;


INSERT INTO tracks
(title, artist_id, genre_id, duration_seconds)
SELECT
    s.title,
    a.artist_id,
    g.genre_id,
    180 + FLOOR(RANDOM() * 120)::INT
FROM (VALUES
    ('Kanye West', 'Hip-Hop', ARRAY[
        'Stronger', 'Heartless', 'Gold Digger',
        'Flashing Lights', 'Power', 'Runaway']),
    ('Imagine Dragons', 'Rock', ARRAY[
        'Believer', 'Thunder', 'Demons',
        'Radioactive', 'Enemy', 'Natural']),
    ('Maroon 5', 'Pop', ARRAY[
        'Sugar', 'Memories', 'Animals',
        'Payphone', 'Maps', 'She Will Be Loved']),
    ('Linkin Park', 'Rock', ARRAY[
        'Numb', 'In the End', 'Faint',
        'Crawling', 'What I''ve Done', 'Breaking the Habit']),
    ('Michael Jackson', 'Pop', ARRAY[
        'Billie Jean', 'Beat It', 'Thriller',
        'Smooth Criminal', 'Bad', 'Black or White']),
    ('Whitney Houston', 'Soul', ARRAY[
        'I Will Always Love You', 'I Have Nothing',
        'Greatest Love of All', 'Run to You',
        'Saving All My Love for You', 'How Will I Know']),
    ('Frank Ocean', 'R&B', ARRAY[
        'Thinkin Bout You', 'Pink + White',
        'Nights', 'Ivy', 'Lost', 'Chanel']),
    ('Charlie Puth', 'Pop', ARRAY[
        'Attention', 'We Don''t Talk Anymore',
        'How Long', 'One Call Away',
        'Light Switch', 'Cheating on You']),
    ('Halsey', 'Pop', ARRAY[
        'Without Me', 'Bad at Love', 'Colors',
        'Graveyard', 'You Should Be Sad', 'Gasoline']),
    ('Khalid', 'R&B', ARRAY[
        'Location', 'Young Dumb & Broke',
        'Talk', 'Better', 'Saturday Nights', 'Saved'])
) AS v(artist, genre, songs)
CROSS JOIN LATERAL UNNEST(v.songs) AS s(title)
JOIN artists a ON a.artist_name = v.artist
JOIN genres g ON g.genre_name = v.genre
WHERE NOT EXISTS (
    SELECT 1
    FROM tracks t
    WHERE t.artist_id = a.artist_id
    AND t.title = s.title
)
ON CONFLICT DO NOTHING;



INSERT INTO tracks
(title, artist_id, genre_id, duration_seconds)
SELECT
    s.title,
    a.artist_id,
    g.genre_id,
    180 + FLOOR(RANDOM() * 120)::INT
FROM (VALUES
    ('Sam Smith', 'Pop', ARRAY[
        'Stay With Me', 'Too Good at Goodbyes',
        'Unholy', 'Writing''s on the Wall',
        'I''m Not the Only One', 'Dancing with a Stranger']),
    ('One Direction', 'Pop', ARRAY[
        'What Makes You Beautiful', 'Story of My Life',
        'Night Changes', 'Drag Me Down',
        'Perfect', 'Little Things']),
    ('Arctic Monkeys', 'Indie', ARRAY[
        'Do I Wanna Know?', '505',
        'I Wanna Be Yours', 'R U Mine?',
        'Why''d You Only Call Me When You''re High?',
        'Arabella']),
    ('Queen', 'Rock', ARRAY[
        'Bohemian Rhapsody', 'We Will Rock You',
        'We Are the Champions', 'Don''t Stop Me Now',
        'Another One Bites the Dust', 'Radio Ga Ga']),
    ('The Beatles', 'Rock', ARRAY[
        'Hey Jude', 'Let It Be', 'Yesterday',
        'Come Together', 'Help!', 'Here Comes the Sun']),
    ('Elton John', 'Pop', ARRAY[
        'Rocket Man', 'Your Song', 'Tiny Dancer',
        'Sacrifice', 'I''m Still Standing', 'Daniel']),
    ('Zayn', 'R&B', ARRAY[
        'Pillowtalk', 'Dusk Till Dawn', 'Let Me',
        'Like I Would', 'Alienated', 'Better']),
    ('Lewis Capaldi', 'Pop', ARRAY[
        'Someone You Loved', 'Before You Go',
        'Forget Me', 'Bruises',
        'Wish You the Best', 'Hold Me While You Wait']),
    ('Ellie Goulding', 'Pop', ARRAY[
        'Love Me Like You Do', 'Burn', 'Lights',
        'On My Mind', 'Still Falling for You', 'Anything Could Happen']),
    ('Jessie J', 'Pop', ARRAY[
        'Price Tag', 'Domino', 'Bang Bang',
        'Flashlight', 'Who You Are', 'Nobody''s Perfect'])
) AS v(artist, genre, songs)
CROSS JOIN LATERAL UNNEST(v.songs) AS s(title)
JOIN artists a ON a.artist_name = v.artist
JOIN genres g ON g.genre_name = v.genre
WHERE NOT EXISTS (
    SELECT 1
    FROM tracks t
    WHERE t.artist_id = a.artist_id
    AND t.title = s.title
)
ON CONFLICT DO NOTHING;



-- Add 60 K-Pop tracks
INSERT INTO tracks
(title, artist_id, genre_id, duration_seconds)
SELECT
    s.title,
    a.artist_id,
    g.genre_id,
    180 + FLOOR(RANDOM() * 120)::INT
FROM (VALUES
    ('EXO', ARRAY[
        'Love Shot', 'Monster', 'Growl',
        'Call Me Baby', 'Ko Ko Bop', 'Tempo']),
    ('TWICE', ARRAY[
        'Fancy', 'Feel Special', 'What Is Love?',
        'The Feels', 'TT', 'Cheer Up']),
    ('ITZY', ARRAY[
        'Wannabe', 'Dalla Dalla', 'Not Shy',
        'Loco', 'Sneakers', 'Cake']),
    ('aespa', ARRAY[
        'Black Mamba', 'Next Level', 'Savage',
        'Drama', 'Supernova', 'Armageddon']),
    ('IVE', ARRAY[
        'Eleven', 'Love Dive', 'After Like',
        'I Am', 'Baddie', 'Kitsch']),
    ('LE SSERAFIM', ARRAY[
        'Fearless', 'Antifragile', 'Unforgiven',
        'Perfect Night', 'Easy', 'Smart']),
    ('Jungkook', ARRAY[
        'Seven', '3D', 'Standing Next to You',
        'Still With You', 'Yes or No', 'Hate You']),
    ('IU', ARRAY[
        'Celebrity', 'Lilac', 'Blueming',
        'Palette', 'Love Wins All', 'Eight']),
    ('BIGBANG', ARRAY[
        'Fantastic Baby', 'Bang Bang Bang',
        'Loser', 'Blue', 'Haru Haru', 'Still Life']),
    ('SEVENTEEN', ARRAY[
        'Super', 'Hot', 'Very Nice',
        'Don''t Wanna Cry', 'Left & Right', 'Rock with You'])
) AS v(artist, songs)
CROSS JOIN LATERAL UNNEST(v.songs) AS s(title)
JOIN artists a ON a.artist_name = v.artist
JOIN genres g ON g.genre_name = 'K-Pop'
WHERE NOT EXISTS (
    SELECT 1
    FROM tracks t
    WHERE t.artist_id = a.artist_id
    AND t.title = s.title
)
ON CONFLICT DO NOTHING;



-- Add 30 Turkish tracks

INSERT INTO tracks
(title, artist_id, genre_id, duration_seconds)
SELECT
    s.title,
    a.artist_id,
    g.genre_id,
    180 + FLOOR(RANDOM() * 120)::INT
FROM (VALUES
    ('Mabel Matiz', ARRAY[
        'Antidepresan', 'Firtinadayim', 'A Canim',
        'Sarmaşık', 'Öyle Kolaysa', 'Karakol']),
    ('Murat Boz', ARRAY[
        'Janti', 'Özledim', 'Aşkı Bulamam Ben',
        'Geri Dönüş Olsa', 'Vazgeçmem', 'Maximum']),
    ('Hadise', ARRAY[
        'Düm Tek Tek', 'Prenses', 'Aşk Kaç Beden Giyer',
        'Feryat', 'Hay Hay', 'Sıfır Tolerans']),
    ('Edis', ARRAY[
        'Martılar', 'Arıyorum', 'Benim Ol',
        'Dudak', 'Yalancı', 'Çok Çok']),
    ('Simge', ARRAY[
        'Aşkın Olayım', 'Miş Miş', 'Üzülmedin mi?',
        'Yankı', 'Öpücem', 'Ben Bazen'])
) AS v(artist, songs)
CROSS JOIN LATERAL UNNEST(v.songs) AS s(title)
JOIN artists a ON a.artist_name = v.artist
JOIN genres g ON g.genre_name = 'Pop'
WHERE NOT EXISTS (
    SELECT 1
    FROM tracks t
    WHERE t.artist_id = a.artist_id
    AND t.title = s.title
)
ON CONFLICT DO NOTHING;



-- Add 60 international tracks
INSERT INTO tracks
(title, artist_id, genre_id, duration_seconds)
SELECT
    s.title,
    a.artist_id,
    g.genre_id,
    180 + FLOOR(RANDOM() * 120)::INT
FROM (VALUES
    ('Shakira', 'Latin', ARRAY[
        'Hips Don''t Lie', 'Whenever Wherever',
        'Waka Waka', 'La Tortura',
        'She Wolf', 'Chantaje']),
    ('Bad Bunny', 'Latin', ARRAY[
        'Tití Me Preguntó', 'Dakiti',
        'Callaíta', 'Moscow Mule',
        'Yonaguni', 'Me Porto Bonito']),
    ('Maluma', 'Latin', ARRAY[
        'Felices los 4', 'Hawái',
        'Corazón', 'Borró Cassette',
        'El Perdedor', 'Sobrio']),
    ('Enrique Iglesias', 'Latin', ARRAY[
        'Bailando', 'Hero', 'Subeme la Radio',
        'Escape', 'Tonight', 'Duele el Corazón']),
    ('Rosalia', 'Latin', ARRAY[
        'Despechá', 'Malamente', 'Con Altura',
        'Saoko', 'Bizcochito', 'Pienso en tu Mirá']),
    ('Celine Dion', 'Pop', ARRAY[
        'My Heart Will Go On', 'Because You Loved Me',
        'The Power of Love', 'All by Myself',
        'I''m Alive', 'That''s the Way It Is']),
    ('Avicii', 'Electronic', ARRAY[
        'Wake Me Up', 'Levels', 'Hey Brother',
        'The Nights', 'Waiting for Love', 'Without You']),
    ('ABBA', 'Pop', ARRAY[
        'Dancing Queen', 'Mamma Mia',
        'Waterloo', 'Gimme! Gimme! Gimme!',
        'The Winner Takes It All', 'Super Trouper']),
    ('Sia', 'Pop', ARRAY[
        'Chandelier', 'Cheap Thrills',
        'Elastic Heart', 'Unstoppable',
        'Alive', 'Never Give Up']),
    ('Alan Walker', 'Electronic', ARRAY[
        'Faded', 'Alone', 'Sing Me to Sleep',
        'The Spectre', 'Darkside', 'On My Way'])
) AS v(artist, genre, songs)
CROSS JOIN LATERAL UNNEST(v.songs) AS s(title)
JOIN artists a ON a.artist_name = v.artist
JOIN genres g ON g.genre_name = v.genre
WHERE NOT EXISTS (
    SELECT 1
    FROM tracks t
    WHERE t.artist_id = a.artist_id
    AND t.title = s.title
)
ON CONFLICT DO NOTHING;



-- Add Kazakhstan and CIS tracks
INSERT INTO tracks
(title, artist_id, genre_id, duration_seconds)
SELECT
    s.title,
    a.artist_id,
    g.genre_id,
    180 + FLOOR(RANDOM() * 120)::INT
FROM (VALUES
    ('Ninety One', 'Q-Pop', ARRAY[
        'Su Asty', 'Mooz', 'Bayau',
        'Men Emes', 'Bari Biled', 'Why''m']),
    ('Jah Khalib', 'Hip-Hop', ARRAY[
        'Medina', 'Leila', 'MamaMia',
        'Созвездие ангела', 'Искал-Нашёл', 'Доча']),
    ('Miyagi', 'Hip-Hop', ARRAY[
        'Captain', 'Angel', 'Самурай',
        'Колибри', 'Малиновый рассвет', 'Fire Man']),
    ('HammAli & Navai', 'Pop', ARRAY[
        'Птичка', 'Пустите меня на танцпол',
        'Девочка-война', 'Прятки',
        'Ноты', 'Хочешь, я к тебе приеду']),
    ('Irina Kairatovna', 'Hip-Hop', ARRAY[
        '5000', 'Чина', 'Көк ту',
        'Айдахар', 'Arriva', 'Чё']),
    ('Moldanazar', 'Indie', ARRAY[
        'Өзің ғана', 'Сағым', 'Жаным сол',
        'Қош бол', 'Алыстама', 'Сенің ғана']),
    ('Dimash Kudaibergen', 'Pop', ARRAY[
        'Love Is Like a Dream', 'Adagio',
        'Sinful Passion', 'Across Endless Dimensions',
        'Screaming', 'Olimpico']),
    ('Sadraddin', 'Pop', ARRAY[
        'Ант', 'Сүйемін', 'Сені ойлап',
        'Жауап бер', 'Қалайсың', 'Достар']),
    ('Raim', 'Pop', ARRAY[
        'Двигаться', 'Симпа', 'Дискотека',
        'Лава', 'Сәукеле', 'Oh My Love']),
    ('Kalifarniya', 'Pop', ARRAY[
        'Puerto Rico', 'Роза', 'Аспан',
        'Аяулым', 'Алматы', 'Бақыт'])
) AS v(artist, genre, songs)
CROSS JOIN LATERAL UNNEST(v.songs) AS s(title)
JOIN artists a ON a.artist_name = v.artist
JOIN genres g ON g.genre_name = v.genre
WHERE NOT EXISTS (
    SELECT 1
    FROM tracks t
    WHERE t.artist_id = a.artist_id
    AND t.title = s.title
)
ON CONFLICT DO NOTHING;



-- Add 60 more tracks
INSERT INTO tracks
(title, artist_id, genre_id, duration_seconds)
SELECT
    s.title,
    a.artist_id,
    g.genre_id,
    180 + FLOOR(RANDOM() * 120)::INT
FROM (VALUES
    ('Taylor Swift', 'Pop', ARRAY[
        'Anti-Hero', 'Cardigan', 'Love Story',
        'Shake It Off', 'Style', 'Wildest Dreams']),
    ('The Weeknd', 'R&B', ARRAY[
        'Save Your Tears', 'After Hours', 'The Hills',
        'Call Out My Name', 'Die for You', 'In Your Eyes']),
    ('Billie Eilish', 'Pop', ARRAY[
        'Birds of a Feather', 'Ocean Eyes', 'Happier Than Ever',
        'Everything I Wanted', 'Chihiro', 'Lunch']),
    ('Ariana Grande', 'Pop', ARRAY[
        'Thank U Next', 'Into You', 'No Tears Left to Cry',
        'God Is a Woman', 'Dangerous Woman', 'One Last Time']),
    ('Rihanna', 'Pop', ARRAY[
        'Stay', 'We Found Love', 'Only Girl',
        'Love on the Brain', 'Disturbia', 'Work']),
    ('Adele', 'Soul', ARRAY[
        'Someone Like You', 'Rolling in the Deep',
        'Set Fire to the Rain', 'Skyfall',
        'When We Were Young', 'Turning Tables']),
    ('Ed Sheeran', 'Pop', ARRAY[
        'Photograph', 'Thinking Out Loud', 'Bad Habits',
        'Shivers', 'Castle on the Hill', 'Galway Girl']),
    ('Bruno Mars', 'Pop', ARRAY[
        'Just the Way You Are', 'Grenade',
        'When I Was Your Man', '24K Magic',
        'Treasure', 'That''s What I Like']),
    ('Coldplay', 'Rock', ARRAY[
        'Fix You', 'The Scientist', 'Paradise',
        'Clocks', 'Adventure of a Lifetime', 'Magic']),
    ('Lana Del Rey', 'Indie', ARRAY[
        'Video Games', 'Born to Die', 'West Coast',
        'Blue Jeans', 'Cinnamon Girl', 'Brooklyn Baby'])
) AS v(artist, genre, songs)
CROSS JOIN LATERAL UNNEST(v.songs) AS s(title)
JOIN artists a ON a.artist_name = v.artist
JOIN genres g ON g.genre_name = v.genre
WHERE NOT EXISTS (
    SELECT 1
    FROM tracks t
    WHERE t.artist_id = a.artist_id
    AND t.title = s.title
)
ON CONFLICT DO NOTHING;



-- Complete the music catalog
INSERT INTO tracks
(title, artist_id, genre_id, duration_seconds)
SELECT
    s.title,
    a.artist_id,
    g.genre_id,
    180 + FLOOR(RANDOM() * 120)::INT
FROM (VALUES
    ('A.Z.', 'Hip-Hop', ARRAY[
        'Tu', 'ARIPTER', 'Suyeah berem',
        'O.You Dombra Vibes', 'Turu Tut Tu',
        'Keled Qaitad']),
    ('Alem', 'Pop', ARRAY[
        'Daiynbyz ba?', 'Kuiim', 'Elestet']),
    ('Artur', 'Pop', ARRAY[
        'Uade', 'Sagyndym', 'Latte',
        'Altyn Adam', 'Zaman-ai', 'Unsiz Sezim']),
    ('Ayau', 'R&B', ARRAY[
        'Sybyrlaiyn', 'Two Sides', 'Untitled',
        'Diamonds', 'Qudasha', 'A-Boo Tartady']),
    ('Bala', 'Q-Pop', ARRAY[
        'JJBSQ']),
    ('Darkhan Juzz', 'Indie', ARRAY[
        'Shyraq', 'Sheker', 'Shyrailym',
        'Shyndar', 'Qubylmaly', 'Qosh Bol Japyraq',
        'Osy Tobeden', 'Ol']),
    ('Dose', 'Hip-Hop', ARRAY[
        'Ты', 'Спасибо', 'Пташка',
        'Солнце Золотое', '10 Баллов',
        'Запомню', 'По волнам']),
    ('Miras Zhugunusov', 'Pop', ARRAY[
        'Саяхат', 'Zhanymda', 'Andetemin',
        'Onyn', 'Kes', 'Tastama',
        'Shyda', 'Elestetem']),
    ('ZaQ', 'Hip-Hop', ARRAY[
        'Nukteler']),
    ('Beyonce', 'R&B', ARRAY[
        'Halo', 'Love on Top', 'Formation',
        'Partition', 'Countdown', 'Run the World',
        'Daddy Lessons', 'Alien Superstar',
        'Cuff It', 'Texas Hold Em']),
    ('BLACKPINK', 'K-Pop', ARRAY[
        'Kill This Love', 'Pink Venom',
        'Shut Down', 'Lovesick Girls',
        'Playing with Fire', 'Stay',
        'Forever Young', 'As If It''s Your Last',
        'Pretty Savage', 'Love to Hate Me']),
    ('Michael Jackson', 'Pop', ARRAY[
        'Dirty Diana', 'Human Nature',
        'Remember the Time', 'Earth Song',
        'You Are Not Alone', 'Heal the World',
        'Give In to Me', 'Liberian Girl',
        'Stranger in Moscow', 'Will You Be There']),
    ('Queen', 'Rock', ARRAY[
        'Radio Ga Ga', 'Under Pressure',
        'A Kind of Magic', 'I Want It All',
        'Who Wants to Live Forever',
        'The Show Must Go On', 'Innuendo',
        'One Vision', 'Save Me', 'Spread Your Wings']),
    ('Ninety One', 'Q-Pop', ARRAY[
        'Suraqtar', 'Jurek', 'Taboo',
        'Abuse', 'Qaitadan', 'Aperem Ai',
        'Blue', 'Koilek', 'Zulym', 'Darn']),
    ('ABBA', 'Pop', ARRAY[
        'Fernando', 'Chiquitita', 'SOS',
        'Knowing Me Knowing You', 'Voulez-Vous',
        'Take a Chance on Me', 'Money Money Money',
        'I Have a Dream', 'Lay All Your Love on Me',
        'One of Us'])
) AS v(artist, genre, songs)
CROSS JOIN LATERAL UNNEST(v.songs) AS s(title)
JOIN artists a ON a.artist_name = v.artist
JOIN genres g ON g.genre_name = v.genre
WHERE NOT EXISTS (
    SELECT 1
    FROM tracks t
    WHERE t.artist_id = a.artist_id
    AND LOWER(t.title) = LOWER(s.title)
)
ORDER BY
    CASE WHEN a.artist_id IN
        (43, 42, 33, 41, 45, 40, 39, 31, 44)
        THEN 0 ELSE 1 END,
    a.artist_id,
    s.title
LIMIT (
    SELECT GREATEST(600 - COUNT(*), 0)
    FROM tracks
)
ON CONFLICT DO NOTHING;




SELECT COUNT(*) FROM tracks;



SELECT
    a.artist_id,
    a.artist_name,
    a.country,
    COUNT(t.track_id) AS total_tracks
FROM artists a
LEFT JOIN tracks t
    ON a.artist_id = t.artist_id
GROUP BY
    a.artist_id,
    a.artist_name,
    a.country
ORDER BY total_tracks ASC, a.artist_name;



-- Expand playlists to 1500 records
INSERT INTO playlists
(user_id, playlist_name, created_at)
SELECT
    (SELECT ARRAY_AGG(user_id) FROM users)
        [1 + FLOOR(RANDOM() * (SELECT COUNT(*) FROM users))::INT],
    (ARRAY[
        'Morning Vibes',
        'Chill Music',
        'Study Playlist',
        'Workout Mix',
        'Late Night',
        'Road Trip',
        'Summer Hits',
        'Kazakh Hits',
        'K-Pop Favorites',
        'Daily Mix',
        'Focus Mode',
        'Sad Songs',
        'Weekend Party',
        'Relax and Sleep',
        'My Favorites',
        'Coffee Time',
        'Running Mix',
        'Throwback Hits',
        'Feel Good Music',
        'Evening Vibes'
    ])[1 + FLOOR(RANDOM() * 20)::INT],
    DATE '2025-01-01' + FLOOR(RANDOM() * 365)::INT
FROM GENERATE_SERIES(
    1,
    GREATEST(1500 - (SELECT COUNT(*) FROM playlists), 0)
);


SELECT COUNT(*) FROM playlists;


-- Expand playlist_tracks to 15000 records
INSERT INTO playlist_tracks
(playlist_id, track_id, added_at)
SELECT
    p.playlist_id,
    t.track_id,
    p.created_at + FLOOR(RANDOM() * 90)::INT * INTERVAL '1 day'
FROM playlists p
CROSS JOIN tracks t
WHERE NOT EXISTS (
    SELECT 1
    FROM playlist_tracks pt
    WHERE pt.playlist_id = p.playlist_id
    AND pt.track_id = t.track_id
)
ORDER BY RANDOM()
LIMIT (
    SELECT GREATEST(15000 - COUNT(*), 0)
    FROM playlist_tracks
)
ON CONFLICT DO NOTHING;

SELECT COUNT(*) FROM playlist_tracks;



-- Expand listening history to 100000 records
WITH source_data AS (
    SELECT
        ARRAY(SELECT user_id FROM users) AS user_ids,
        ARRAY(SELECT track_id FROM tracks) AS track_ids
),
random_listens AS MATERIALIZED (
    SELECT
        user_ids[
            1 + FLOOR(RANDOM() * CARDINALITY(user_ids))::INT
        ] AS user_id,
        track_ids[
            1 + FLOOR(RANDOM() * CARDINALITY(track_ids))::INT
        ] AS track_id,
        TIMESTAMP '2026-01-01' +
            RANDOM() * (CURRENT_TIMESTAMP - TIMESTAMP '2026-01-01')
            AS listened_at,
        RANDOM() AS listen_type,
        RANDOM() AS listen_fraction
    FROM source_data
    CROSS JOIN GENERATE_SERIES(
        1,
        GREATEST(
            100000 - (SELECT COUNT(*) FROM listening_history),
            0
        )
    )
)
INSERT INTO listening_history
(user_id, track_id, listened_at, seconds_played)
SELECT
    r.user_id,
    r.track_id,
    r.listened_at,
    CASE
        WHEN r.listen_type < 0.20
            THEN LEAST(t.duration_seconds, 5 + FLOOR(r.listen_fraction * 25)::INT)
        WHEN r.listen_type < 0.50
            THEN FLOOR(t.duration_seconds * (0.30 + r.listen_fraction * 0.60))::INT
        ELSE t.duration_seconds
    END
FROM random_listens r
JOIN tracks t ON t.track_id = r.track_id
ON CONFLICT DO NOTHING;

SELECT COUNT(*) FROM listening_history;


-- Final database validation
SELECT 'subscription_plans' AS table_name, COUNT(*) AS total_records FROM subscription_plans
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
SELECT 'listening_history', COUNT(*) FROM listening_history
ORDER BY total_records DESC;



-- Data quality validation
SELECT
    'Duplicate tracks' AS quality_check,
    COUNT(*) AS issues
FROM (
    SELECT artist_id, LOWER(TRIM(title))
    FROM tracks
    GROUP BY artist_id, LOWER(TRIM(title))
    HAVING COUNT(*) > 1
) d
UNION ALL
SELECT 'Invalid track duration', COUNT(*)
FROM tracks
WHERE duration_seconds <= 0
OR duration_seconds IS NULL
UNION ALL
SELECT 'Invalid listening duration', COUNT(*)
FROM listening_history lh
JOIN tracks t ON lh.track_id = t.track_id
WHERE lh.seconds_played > t.duration_seconds
OR lh.seconds_played < 0
OR lh.seconds_played IS NULL
UNION ALL
SELECT 'Listening before registration', COUNT(*)
FROM listening_history lh
JOIN users u ON lh.user_id = u.user_id
WHERE lh.listened_at < u.registration_date
UNION ALL
SELECT 'Playlist before registration', COUNT(*)
FROM playlists p
JOIN users u ON p.user_id = u.user_id
WHERE p.created_at < u.registration_date
UNION ALL
SELECT 'Track added before playlist creation', COUNT(*)
FROM playlist_tracks pt
JOIN playlists p ON pt.playlist_id = p.playlist_id
WHERE pt.added_at < p.created_at
UNION ALL
SELECT 'Artists without tracks', COUNT(*)
FROM artists a
WHERE NOT EXISTS (
    SELECT 1 FROM tracks t
    WHERE t.artist_id = a.artist_id
)
UNION ALL
SELECT 'Future listening dates', COUNT(*)
FROM listening_history
WHERE listened_at > CURRENT_TIMESTAMP;


