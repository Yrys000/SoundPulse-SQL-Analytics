
-- SOUNDPULSE: SQL VIEWS
-- File: 05_views.sql

-- Представление 01: Сведения о подписке пользователя
CREATE OR REPLACE VIEW user_subscription_details AS
SELECT
    u.user_id,
    u.username,
    u.age,
    u.country,
    sp.plan_name,
    sp.monthly_price
FROM users u
JOIN subscription_plans sp ON u.plan_id = sp.plan_id;

SELECT * FROM user_subscription_details
LIMIT 10;



-- View 02: Музыкальный каталог
CREATE OR REPLACE VIEW music_catalog AS
SELECT
    t.track_id,
    t.title,
    a.artist_name,
    g.genre_name,
    t.duration_seconds
FROM tracks t
JOIN artists a ON t.artist_id = a.artist_id
JOIN genres g ON t.genre_id = g.genre_id;

SELECT * FROM music_catalog
LIMIT 10;




-- View 03: Статистика прослушиваний пользователя
CREATE OR REPLACE VIEW user_listening_stats AS
SELECT
    u.user_id,
    u.username,
    u.country,
    COUNT(lh.track_id) AS total_listens,
    ROUND(SUM(lh.seconds_played) / 3600.0, 2) AS listening_hours
FROM users u
LEFT JOIN listening_history lh ON u.user_id = lh.user_id
GROUP BY u.user_id, u.username, u.country;

SELECT * FROM user_listening_stats
ORDER BY total_listens DESC
LIMIT 10;




-- View 04: Отслеживание эффективности
CREATE OR REPLACE VIEW track_performance AS
SELECT
    t.track_id,
    t.title,
    a.artist_name,
    COUNT(lh.track_id) AS total_listens,
    ROUND(SUM(lh.seconds_played) / 3600.0, 2) AS listening_hours
FROM tracks t
JOIN artists a ON t.artist_id = a.artist_id
LEFT JOIN listening_history lh ON t.track_id = lh.track_id
GROUP BY t.track_id, t.title, a.artist_name;

SELECT * FROM track_performance
ORDER BY total_listens DESC
LIMIT 10;




-- View 05: Сводка по выручке
CREATE OR REPLACE VIEW revenue_summary AS
SELECT
    sp.plan_name,
    sp.monthly_price,
    COUNT(u.user_id) AS total_users,
    COUNT(u.user_id) * sp.monthly_price AS monthly_revenue
FROM subscription_plans sp
LEFT JOIN users u ON sp.plan_id = u.plan_id
GROUP BY sp.plan_name, sp.monthly_price;

SELECT * FROM revenue_summary
ORDER BY monthly_revenue DESC;