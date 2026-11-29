

SELECT
    COUNT(*) as total_movies,
    SUM(high_profit) as high_profit_movies,
    COUNT(*) - SUM(high_profit) as other_movies
FROM (
    SELECT
        CASE
            WHEN revenue - budget >= 2 * budget then 1
            ELSE 0
        END as high_profit
    FROM movies
    WHERE status = 'Released'
     AND try_cast(budget as double) > 0
    AND try_cast(revenue as double) > 0
    AND try_cast(runtime as double) > 0
    AND try_cast(release_date as date) is not null
    AND primary_genre is not null
    AND original_language is not null
    AND popularity is not null 
);
