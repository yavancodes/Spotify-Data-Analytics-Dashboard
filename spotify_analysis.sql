-- Spotify Top 50 Worldwide - Simple MySQL Analysis

CREATE DATABASE IF NOT EXISTS spotify_project;
USE spotify_project;

-- Column names and order match spotify-top-50-world-cleaned.csv
CREATE TABLE IF NOT EXISTS spotify_top_50 (
    date DATE,
    position INT,
    song VARCHAR(255),
    artist VARCHAR(500),
    popularity INT,
    duration_ms INT,
    album_type VARCHAR(50),
    total_tracks INT,
    release_date DATE,
    is_explicit VARCHAR(10),
    album_cover_url TEXT,
    duration_minutes DECIMAL(8,2),
    release_year INT,
    chart_year INT,
    chart_month VARCHAR(7),
    is_explicit_label VARCHAR(20)
);

-- Import spotify-top-50-world-cleaned.csv using MySQL Workbench:
-- Right-click spotify_top_50 > Table Data Import Wizard.
-- If the wizard asks, map columns by matching column names.

-- 1. Total chart entries
SELECT COUNT(*) AS total_chart_entries
FROM spotify_top_50;

-- 2. Unique songs
SELECT COUNT(DISTINCT song) AS unique_songs
FROM spotify_top_50;

-- 3. Unique artist strings
SELECT COUNT(DISTINCT artist) AS unique_artist_strings
FROM spotify_top_50;

-- 4. Average popularity
SELECT ROUND(AVG(popularity), 2) AS average_popularity
FROM spotify_top_50;

-- 5. Top 10 artists by chart entries
SELECT artist, COUNT(*) AS chart_entries
FROM spotify_top_50
GROUP BY artist
ORDER BY chart_entries DESC
LIMIT 10;

-- 6. Top 10 songs by chart entries
SELECT song, artist, COUNT(*) AS chart_entries
FROM spotify_top_50
GROUP BY song, artist
ORDER BY chart_entries DESC
LIMIT 10;

-- 7. Explicit and non-explicit entries
SELECT is_explicit_label, COUNT(*) AS chart_entries
FROM spotify_top_50
GROUP BY is_explicit_label;

-- 8. Average popularity by album type
SELECT album_type, ROUND(AVG(popularity), 2) AS average_popularity
FROM spotify_top_50
GROUP BY album_type
ORDER BY average_popularity DESC;

-- 9. Monthly chart entries
SELECT chart_month, COUNT(*) AS chart_entries
FROM spotify_top_50
GROUP BY chart_month
ORDER BY chart_month;

-- 10. Best chart position for each song
SELECT song, artist, MIN(position) AS best_position
FROM spotify_top_50
GROUP BY song, artist
ORDER BY best_position ASC
LIMIT 10;

-- 11. Average song duration in minutes
SELECT ROUND(AVG(duration_minutes), 2) AS average_duration_minutes
FROM spotify_top_50;

-- 12. Songs with popularity 90 or above
SELECT song, artist, popularity
FROM spotify_top_50
WHERE popularity >= 90
ORDER BY popularity DESC;
