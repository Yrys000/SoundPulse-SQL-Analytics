# SoundPulse — Music Streaming Analytics

## Project Overview

SoundPulse is a PostgreSQL database project designed to analyze a music streaming platform, similar to Spotify.

The project focuses on user behavior, music popularity, listening activity, subscription plans, and revenue analytics.

## Technologies

- PostgreSQL
- SQL
- DBeaver
- GitHub

## Database Statistics

| Table | Records |
|---|---:|
| Users | 1,000 |
| Artists | 100 |
| Tracks | 600 |
| Genres | 15 |
| Subscription Plans | 4 |
| Playlists | 1,500 |
| Playlist Tracks | 15,000 |
| Listening History | 100,000 |
| **Total** | **118,219** |

## Database Architecture

The database consists of 8 interconnected main tables.

The database uses primary keys, foreign keys, constraints, and relationships to maintain data integrity.

## ER Diagram

![SoundPulse ER Diagram](SoundPulse_ER_Diagram.png)

## SQL Analytics

The project includes 25 analytical SQL queries covering:

- Platform performance indicators
- User activity and demographics
- Monthly listening trends
- Most popular tracks and artists
- Music genre popularity
- Playlist analytics
- Subscription revenue
- Listening completion and skip rates

## SQL Views

Five SQL views were created to simplify analytical queries and provide reusable reports.

## Database Optimization

Indexes were created to improve query performance.

EXPLAIN ANALYZE was used to examine query execution plans.

## SQL Skills Demonstrated

- CREATE TABLE
- INSERT INTO
- SELECT
- JOIN and LEFT JOIN
- GROUP BY and HAVING
- Aggregate Functions
- Subqueries
- CASE WHEN
- Window Functions
- Views
- Indexes
- EXPLAIN ANALYZE

## Data Limitations

This is an educational project using simulated data. Subscription revenue represents estimated potential revenue rather than actual payment transactions.

## Conclusion

SoundPulse demonstrates how relational databases and SQL can be used to transform music streaming data into meaningful business insights.

## Author

Zhassulan Yrysbolat

PostgreSQL Final Project — 2026
