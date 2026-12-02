SELECT current_database();

-- SoundPulse: Music Streaming Analytics

-- 1. Subscription Plans
CREATE TABLE subscription_plans (
    plan_id SERIAL PRIMARY KEY,
    plan_name VARCHAR(50) NOT NULL UNIQUE,
    monthly_price NUMERIC(10,2) NOT NULL
        CHECK (monthly_price >= 0)
);

-- 2. Users
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    age INT NOT NULL CHECK (age BETWEEN 13 AND 100),
    country VARCHAR(100) NOT NULL,
    plan_id INT NOT NULL,
    registration_date DATE DEFAULT CURRENT_DATE,
    FOREIGN KEY (plan_id)
        REFERENCES subscription_plans(plan_id)
);

-- 3. Artists
CREATE TABLE artists (
    artist_id SERIAL PRIMARY KEY,
    artist_name VARCHAR(150) NOT NULL,
    country VARCHAR(100),
    debut_year INT CHECK (debut_year >= 1900)
);

-- 4. Genres
CREATE TABLE genres (
    genre_id SERIAL PRIMARY KEY,
    genre_name VARCHAR(100) NOT NULL UNIQUE
);

-- 5. Tracks
CREATE TABLE tracks (
    track_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    artist_id INT NOT NULL,
    genre_id INT NOT NULL,
    duration_seconds INT NOT NULL
        CHECK (duration_seconds > 0),
    release_date DATE,
    FOREIGN KEY (artist_id)
        REFERENCES artists(artist_id),
    FOREIGN KEY (genre_id)
        REFERENCES genres(genre_id)
);

-- 6. Playlists
CREATE TABLE playlists (
    playlist_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    playlist_name VARCHAR(150) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
);

-- 7. Playlist Tracks
CREATE TABLE playlist_tracks (
    playlist_id INT NOT NULL,
    track_id INT NOT NULL,
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (playlist_id, track_id),
    FOREIGN KEY (playlist_id)
        REFERENCES playlists(playlist_id)
        ON DELETE CASCADE,
    FOREIGN KEY (track_id)
        REFERENCES tracks(track_id)
        ON DELETE CASCADE
);

-- 8. Listening History
CREATE TABLE listening_history (
    listen_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    track_id INT NOT NULL,
    listened_at TIMESTAMP NOT NULL,
    seconds_played INT NOT NULL
        CHECK (seconds_played >= 0),
    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE,
    FOREIGN KEY (track_id)
        REFERENCES tracks(track_id)
);


CREATE INDEX idx_users_plan
ON users(plan_id);

CREATE INDEX idx_tracks_artist
ON tracks(artist_id);

CREATE INDEX idx_tracks_genre
ON tracks(genre_id);

CREATE INDEX idx_playlists_user
ON playlists(user_id);

CREATE INDEX idx_playlist_tracks_track
ON playlist_tracks(track_id);

CREATE INDEX idx_listening_user
ON listening_history(user_id);

CREATE INDEX idx_listening_track
ON listening_history(track_id);

CREATE INDEX idx_listening_date
ON listening_history(listened_at);

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
AND table_type = 'BASE TABLE';


