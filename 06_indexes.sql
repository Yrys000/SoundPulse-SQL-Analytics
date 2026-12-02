
-- SOUNDPULSE: QUERY OPTIMIZATION
-- File: 06_indexes.sql

-- Index 01: User Listening History
CREATE INDEX IF NOT EXISTS idx_listening_user
ON listening_history(user_id);


EXPLAIN ANALYZE
SELECT *
FROM listening_history
WHERE user_id = 100;



-- Index 02: Track Listening History
CREATE INDEX IF NOT EXISTS idx_listening_track
ON listening_history(track_id);

EXPLAIN ANALYZE
SELECT *
FROM listening_history
WHERE track_id = 50;



-- Index 03: Listening Date
CREATE INDEX IF NOT EXISTS idx_listening_date
ON listening_history(listened_at);

EXPLAIN ANALYZE
SELECT *
FROM listening_history
WHERE listened_at >= '2026-11-01'
AND listened_at < '2026-11-02';



-- Index 04: User Country
CREATE INDEX IF NOT EXISTS idx_users_country
ON users(country);

EXPLAIN ANALYZE
SELECT *
FROM users
WHERE country = 'Kazakhstan';



-- Index 05: Track Artist
CREATE INDEX IF NOT EXISTS idx_tracks_artist
ON tracks(artist_id);

EXPLAIN ANALYZE
SELECT *
FROM tracks
WHERE artist_id = 10;