-- movies, release_date > 2000
SELECT *
FROM movies
WHERE
    extract(
        YEAR
        FROM release_date
    ) > 2000
ORDER BY release_date ASC;
-- actors, first_name ends with 's'
SELECT *
FROM actors
WHERE
    lower(first_name) LIKE '%s'
ORDER BY first_name ASC;
-- movies, rating 5-7, year 2004-2006
SELECT *
FROM movies
WHERE (rating BETWEEN 5 AND 7)
    AND (
        extract(
            YEAR
            FROM release_date
        ) BETWEEN 2004 AND 2006
    );
-- movies, rating = 6
SELECT * FROM movies Where rating = 6;