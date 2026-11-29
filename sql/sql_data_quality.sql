

SELECT
    COUNT(*) AS total_released_movies,
    SUM(CASE WHEN budget IS NULL OR budget <= 0
        THEN 1 ELSE 0 END) AS missing_budget,
    SUM(CASE WHEN revenue IS NULL OR revenue <= 0
        THEN 1 ELSE 0 END) AS missing_revenue,
    SUM(CASE WHEN runtime IS NULL OR runtime <= 0
        THEN 1 ELSE 0 END) AS invalid_runtime,
    SUM(CASE WHEN primary_genre IS NULL
        THEN 1 ELSE 0 END) AS missing_genre,
    SUM(CASE WHEN release_date IS NULL
        THEN 1 ELSE 0 END) AS missing_release_date,
    SUM(CASE WHEN original_language IS NULL
        THEN 1 ELSE 0 END) AS missing_language,
    SUM(CASE WHEN popularity IS NULL
        THEN 1 ELSE 0 END) AS missing_popularity
FROM movies
WHERE status = 'Released';