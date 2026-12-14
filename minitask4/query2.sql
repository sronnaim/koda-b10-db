-- movies - directors - genres join, limit 50
SELECT m.title, m.release_date, g.name AS genre, concat_ws(
        ' ', d.first_name, d.last_name
    ) as director
FROM
    movies m
    JOIN genres g ON m.genre_id = g.id
    JOIN directors d ON m.director_id = d.id
ORDER BY g.name
LIMIT 50;

-- actors - movies - roles join
SELECT concat_ws(
        ' ', a.first_name, a.last_name
    ) AS actor, m.title, ma.role
FROM
    actors a
    JOIN movies_actors ma ON a.id = ma.actor_id
    JOIN movies m ON ma.movie_id = m.id
ORDER BY a.first_name;