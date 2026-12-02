
-- Query 01: Platform Key Performance Indicators
SELECT
    (SELECT COUNT(*) FROM users) AS total_users,
    (SELECT COUNT(*) FROM artists) AS total_artists,
    (SELECT COUNT(*) FROM tracks) AS total_tracks,
    (SELECT COUNT(*) FROM genres) AS total_genres,
    (SELECT COUNT(*) FROM playlists) AS total_playlists,
    (SELECT COUNT(*) FROM listening_history) AS total_listens,
    (SELECT ROUND(SUM(seconds_played) / 3600.0, 2)
     FROM listening_history) AS total_listening_hours,
    (SELECT COUNT(DISTINCT country)
     FROM users) AS total_countries;


-- Query 02: User Activity Rate
SELECT
    COUNT(DISTINCT u.user_id) AS total_users,
    COUNT(DISTINCT lh.user_id) AS active_users,
    COUNT(DISTINCT u.user_id) -
        COUNT(DISTINCT lh.user_id) AS inactive_users,
    ROUND(
        COUNT(DISTINCT lh.user_id) * 100.0 /
        NULLIF(COUNT(DISTINCT u.user_id), 0),
        2
    ) AS activity_rate_percent
FROM users u
LEFT JOIN listening_history lh
    ON u.user_id = lh.user_id
    AND lh.listened_at >= CURRENT_TIMESTAMP - INTERVAL '30 days'
    AND lh.listened_at <= CURRENT_TIMESTAMP;



-- Query 03: Monthly Listening Trends
SELECT
    DATE_TRUNC('month', listened_at)::DATE AS month,
    COUNT(*) AS total_listens,
    COUNT(DISTINCT user_id) AS active_users,
    ROUND(SUM(seconds_played) / 3600.0, 2)
        AS listening_hours,
    ROUND(AVG(seconds_played), 2)
        AS avg_listening_seconds
FROM listening_history
GROUP BY DATE_TRUNC('month', listened_at)
ORDER BY month;



-- Query 04: Top 10 Most Popular Tracks
SELECT
    t.title,
    COUNT(*) AS total_listens
FROM listening_history lh
JOIN tracks t ON lh.track_id = t.track_id
GROUP BY t.track_id, t.title
ORDER BY total_listens DESC
LIMIT 10;




-- Query 05: Top 10 Most Popular Artists
SELECT
    a.artist_name,
    COUNT(*) AS total_listens
FROM listening_history lh
JOIN tracks t ON lh.track_id = t.track_id
JOIN artists a ON t.artist_id = a.artist_id
GROUP BY a.artist_id, a.artist_name
ORDER BY total_listens DESC
LIMIT 10;




SELECT
    country,
    COUNT(*) AS total_users
FROM users
GROUP BY country
ORDER BY total_users DESC;


-- Query 07: Users by Age Group
SELECT
    CASE
        WHEN age < 18 THEN 'Under 18'
        WHEN age BETWEEN 18 AND 24 THEN '18-24'
        WHEN age BETWEEN 25 AND 34 THEN '25-34'
        WHEN age BETWEEN 35 AND 44 THEN '35-44'
        ELSE '45+'
    END AS age_group,
    COUNT(*) AS total_users
FROM users
GROUP BY age_group
ORDER BY total_users DESC;



-- Query 08: Users by Subscription Plan
SELECT
    sp.plan_name,
    COUNT(u.user_id) AS total_users
FROM subscription_plans sp
LEFT JOIN users u ON sp.plan_id = u.plan_id
GROUP BY sp.plan_name
ORDER BY total_users DESC;



-- Query 09: Top 10 Most Active Users
SELECT
    u.username,
    u.country,
    COUNT(*) AS total_listens
FROM users u
JOIN listening_history lh ON u.user_id = lh.user_id
GROUP BY u.user_id, u.username, u.country
ORDER BY total_listens DESC
LIMIT 10;



-- Query 10: Average Listening Time by Country
SELECT
    u.country,
    ROUND(AVG(lh.seconds_played), 2) AS avg_listening_seconds
FROM users u
JOIN listening_history lh ON u.user_id = lh.user_id
GROUP BY u.country
ORDER BY avg_listening_seconds DESC;



-- SECTION 3: MUSIC ANALYTICS

-- Query 11: Most Popular Music Genres
SELECT
    g.genre_name,
    COUNT(*) AS total_listens
FROM listening_history lh
JOIN tracks t ON lh.track_id = t.track_id
JOIN genres g ON t.genre_id = g.genre_id
GROUP BY g.genre_name
ORDER BY total_listens DESC;



-- Query 12: Most Skipped Tracks
SELECT
    t.title,
    COUNT(*) AS total_skips
FROM listening_history lh
JOIN tracks t ON lh.track_id = t.track_id
WHERE lh.seconds_played < 30
GROUP BY t.track_id, t.title
ORDER BY total_skips DESC
LIMIT 10;



-- Query 13: Most Completed Tracks
SELECT
    t.title,
    COUNT(*) AS completed_listens
FROM listening_history lh
JOIN tracks t ON lh.track_id = t.track_id
WHERE lh.seconds_played = t.duration_seconds
GROUP BY t.track_id, t.title
ORDER BY completed_listens DESC
LIMIT 10;



-- Query 14: Most Added Tracks to Playlists
SELECT
    t.title,
    COUNT(*) AS total_additions
FROM playlist_tracks pt
JOIN tracks t ON pt.track_id = t.track_id
GROUP BY t.track_id, t.title
ORDER BY total_additions DESC
LIMIT 10;



-- Query 15: Average Track Duration by Genre
SELECT
    g.genre_name,
    ROUND(AVG(t.duration_seconds), 2) AS avg_duration
FROM tracks t
JOIN genres g ON t.genre_id = g.genre_id
GROUP BY g.genre_name
ORDER BY avg_duration DESC;



-- SECTION 4: REVENUE ANALYTICS

-- Query 16: Monthly Recurring Revenue
SELECT
    SUM(sp.monthly_price) AS monthly_revenue
FROM users u
JOIN subscription_plans sp ON u.plan_id = sp.plan_id;



-- Query 17: Revenue by Subscription Plan
SELECT
    sp.plan_name,
    COUNT(u.user_id) AS total_users,
    SUM(sp.monthly_price) AS monthly_revenue
FROM users u
JOIN subscription_plans sp ON u.plan_id = sp.plan_id
GROUP BY sp.plan_name
ORDER BY monthly_revenue DESC;



-- Query 18: Revenue by Country
SELECT
    u.country,
    COUNT(u.user_id) AS total_users,
    SUM(sp.monthly_price) AS monthly_revenue
FROM users u
JOIN subscription_plans sp ON u.plan_id = sp.plan_id
GROUP BY u.country
ORDER BY monthly_revenue DESC;



-- Query 19: Average Revenue per User
SELECT
    ROUND(AVG(sp.monthly_price), 2) AS arpu
FROM users u
JOIN subscription_plans sp ON u.plan_id = sp.plan_id;



-- Query 20: Free vs Paid Users
SELECT
    CASE
        WHEN sp.monthly_price = 0 THEN 'Free'
        ELSE 'Paid'
    END AS subscription_type,
    COUNT(*) AS total_users
FROM users u
JOIN subscription_plans sp ON u.plan_id = sp.plan_id
GROUP BY subscription_type;



-- SECTION 5: ADVANCED ANALYTICS

-- Query 21: Artist Ranking by Listening Hours
SELECT
    a.artist_name,
    ROUND(SUM(lh.seconds_played) / 3600.0, 2) AS listening_hours,
    RANK() OVER (
        ORDER BY SUM(lh.seconds_played) DESC
    ) AS artist_rank
FROM listening_history lh
JOIN tracks t ON lh.track_id = t.track_id
JOIN artists a ON t.artist_id = a.artist_id
GROUP BY a.artist_id, a.artist_name
ORDER BY artist_rank
LIMIT 10;



-- Query 22: Users with Above-Average Activity
SELECT
    u.username,
    COUNT(*) AS total_listens
FROM users u
JOIN listening_history lh ON u.user_id = lh.user_id
GROUP BY u.user_id, u.username
HAVING COUNT(*) > (
    SELECT COUNT(*) * 1.0 / (SELECT COUNT(*) FROM users)
    FROM listening_history
)
ORDER BY total_listens DESC;




-- Query 23: Listening Activity by Hour
SELECT
    EXTRACT(HOUR FROM listened_at) AS hour,
    COUNT(*) AS total_listens
FROM listening_history
GROUP BY hour
ORDER BY total_listens DESC;




-- Query 24: Monthly Listening Growth
SELECT
    DATE_TRUNC('month', listened_at)::DATE AS month,
    COUNT(*) AS total_listens,
    LAG(COUNT(*)) OVER (
        ORDER BY DATE_TRUNC('month', listened_at)
    ) AS previous_month,
    COUNT(*) - LAG(COUNT(*)) OVER (
        ORDER BY DATE_TRUNC('month', listened_at)
    ) AS monthly_growth
FROM listening_history
GROUP BY DATE_TRUNC('month', listened_at)
ORDER BY month;



-- Query 25: Listening Completion Rate
SELECT
    COUNT(*) AS total_listens,
    SUM(CASE
        WHEN lh.seconds_played = t.duration_seconds
        THEN 1 ELSE 0
    END) AS completed_listens,
    ROUND(AVG(CASE
        WHEN lh.seconds_played = t.duration_seconds
        THEN 100.0 ELSE 0.0
    END), 2) AS completion_rate
FROM listening_history lh
JOIN tracks t ON lh.track_id = t.track_id;


