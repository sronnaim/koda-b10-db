-- genre-director group
SELECT
    concat_ws(
        ' ',
        d.first_name,
        d.last_name
    ) AS director,
    count(DISTINCT g.id) as total_genres_directed
FROM
    directors d
    JOIN movies m ON m.director_id = d.id
    JOIN genres g ON m.genre_id = g.id
GROUP BY
    d.first_name,
    d.last_name
ORDER BY d.first_name;

-- actors role > 5
SELECT concat_ws(
        ' ', a.first_name, a.last_name
    ) AS actor, count(ma.role) as "total_roles_played"
FROM actors a
    JOIN movies_actors ma ON ma.actor_id = a.id
GROUP BY
    a.first_name,
    a.last_name
HAVING
    count(ma.role) > 5
ORDER BY a.first_name;

-- most productive director
SELECT concat_ws(
        ' ', d.first_name, d.last_name
    ) AS director, count(m.id) as "total_movies_directed"
FROM directors d
    JOIN movies m ON m.director_id = d.id
GROUP BY
    d.first_name,
    d.last_name
ORDER BY total_movies_directed DESC
LIMIT 1;

-- most productive year
SELECT extract(
        year
        FROM m.release_date
    ) AS year, count(m.id) AS "total_titles_produced"
FROM movies m
GROUP BY
    extract(
        year
        FROM m.release_date
    )
ORDER BY total_titles_produced DESC
LIMIT 1;

-- record of movie: [actors]
SELECT m.title, string_agg (
        concat_ws(
            ' ', a.first_name, a.last_name
        ), ','
    ) AS "actors"
FROM
    movies m
    JOIN movies_actors ma ON ma.movie_id = m.id
    JOIN actors a ON a.id = ma.actor_id
GROUP BY
    m.id;