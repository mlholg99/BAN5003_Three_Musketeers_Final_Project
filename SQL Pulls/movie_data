-- general movie data

SELECT
    movieId,
    title,
    budget,
    revenue,
    revenue - budget as profit,
    -- creating binary target based off of target and revenue
    CASE
        WHEN revenue - budget >=2 * budget then 1
        ELSE 0
    END AS high_profit,
    -- predictors for regression
    runtime,
    primary_genre,
    release_date,
    -- seasons by date (months)
    CASE
        WHEN extract(month from try_cast(release_date as date)) in (12, 1, 2) then 'Winter'
        WHEN extract(month from try_cast(release_date as date)) in (3, 4, 5) then 'Spring'
        WHEN extract(month from try_cast(release_date as date)) in (6, 7, 8) then 'Summer'
        WHEN extract(month from try_cast(release_date as date)) in (9, 10, 11) then 'Fall'
        ELSE null
    END AS release_season,
    original_language,
    popularity
FROM movies
-- result in usable values for analysis
WHERE status = 'Released'
    AND try_cast(budget as double) > 0
    AND try_cast(revenue as double) > 0
    AND try_cast(runtime as double) > 0
    AND try_cast(release_date as date) is not null
    AND primary_genre is not null
    AND original_language is not null
    AND popularity is not null; 