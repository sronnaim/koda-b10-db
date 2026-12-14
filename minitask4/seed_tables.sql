-- Seed data for movies / actors / directors / genres / movies_actors
-- Run AFTER your CREATE TABLE and ALTER TABLE statements.
-- Adjust the counts in generate_series(...) to get more or less data.

-- Uncomment to wipe existing data and reset ids first:
-- TRUNCATE movies_actors, movies, actors, directors, genres RESTART IDENTITY CASCADE;

ROLLBACK;

BEGIN;

-- ---------------------------------------------------------------
-- Genres (fixed list)
-- ---------------------------------------------------------------
INSERT INTO
    genres (name)
VALUES ('Action'),
    ('Adventure'),
    ('Animation'),
    ('Comedy'),
    ('Crime'),
    ('Documentary'),
    ('Drama'),
    ('Fantasy'),
    ('Horror'),
    ('Romance'),
    ('Sci-Fi'),
    ('Thriller');

-- ---------------------------------------------------------------
-- Directors (200)
-- ---------------------------------------------------------------
WITH n AS (
  SELECT
    ARRAY['James','Maria','Chen','Aiko','Rahul','Sofia','Omar','Elena','Budi','Siti',
          'Liam','Noah','Olivia','Emma','Hiroshi','Yuki','Pierre','Camille','Lars','Ingrid',
          'Carlos','Lucia','Ahmad','Fatima','Dmitri','Anya','Kwame','Amara','Ravi','Priya',
          'Thomas','Hannah','Min-jun','Seo-yeon','Andre','Zoe','Mateo','Isabella','Arjun','Nadia'] AS f,
    ARRAY['Smith','Garcia','Wang','Tanaka','Patel','Rossi','Hassan','Ivanova','Santoso','Wijaya',
          'Johnson','Brown','Kim','Park','Dubois','Martin','Nielsen','Larsen','Fernandez','Silva',
          'Khan','Ali','Petrov','Novak','Mensah','Okafor','Sharma','Gupta','Muller','Schmidt',
          'Nguyen','Tran','Lopez','Costa','Kurniawan','Pratama','Lee','Chang','Walker','Hughes'] AS l
)
INSERT INTO directors (first_name, last_name)
SELECT f[1 + floor(random() * cardinality(f))::int],
       l[1 + floor(random() * cardinality(l))::int]
FROM n, generate_series(1, 200);

-- ---------------------------------------------------------------
-- Actors (1000)
-- ---------------------------------------------------------------
WITH n AS (
  SELECT
    ARRAY['Alex','Sam','Jordan','Taylor','Morgan','Riley','Jamie','Casey','Dewi','Agus',
          'Nina','Leo','Mia','Ethan','Ava','Lucas','Chloe','Daniel','Grace','Henry',
          'Sakura','Kenji','Mei','Wei','Anika','Vikram','Layla','Tariq','Greta','Viktor',
          'Rosa','Diego','Amelia','Oscar','Freya','Jack','Nora','Felix','Tara','Ben'] AS f,
    ARRAY['Anderson','Baker','Carter','Davis','Evans','Foster','Green','Harris','Irwin','Jones',
          'Klein','Lewis','Miller','Nelson','Owens','Price','Quinn','Reed','Stone','Turner',
          'Usman','Vega','Wright','Xu','Young','Zhang','Hartono','Saputra','Lim','Tan',
          'Moreau','Bianchi','Kowalski','Andersson','Haddad','Mwangi','Ito','Sato','Rao','Das'] AS l
)
INSERT INTO actors (first_name, last_name)
SELECT f[1 + floor(random() * cardinality(f))::int],
       l[1 + floor(random() * cardinality(l))::int]
FROM n, generate_series(1, 1000);

-- ---------------------------------------------------------------
-- Movies (3000)
-- ---------------------------------------------------------------
WITH w AS (
  SELECT
    ARRAY['Last','Silent','Broken','Hidden','Crimson','Golden','Midnight','Eternal','Lost','Wild',
          'Dark','Final','Secret','Burning','Frozen','Distant','Forgotten','Electric','Savage','Gentle'] AS adj,
    ARRAY['Horizon','Kingdom','Garden','Empire','Shadow','River','Promise','Journey','Storm','Echo',
          'Dream','Witness','Harvest','Signal','Frontier','Letter','City','Island','Legacy','Machine'] AS noun,
    ARRAY['The','The','The','A','Return of the','Rise of the','Beyond the','Tales of the','Edge of the','Song of the'] AS pre
)
INSERT INTO movies (title, release_date, rating, director_id, genre_id)
SELECT
  pre[1 + floor(random() * cardinality(pre))::int] || ' ' ||
  adj[1 + floor(random() * cardinality(adj))::int] || ' ' ||
  noun[1 + floor(random() * cardinality(noun))::int],
  date_trunc('day', timestamp '1970-01-01'
                    + random() * (timestamp '2025-12-31' - timestamp '1970-01-01')),
  round((3 + random() * 6.5)::numeric, 1)::real,
  (SELECT id FROM directors WHERE g.i IS NOT NULL ORDER BY random() LIMIT 1),
  (SELECT id FROM genres    WHERE g.i IS NOT NULL ORDER BY random() LIMIT 1)
FROM w, generate_series(1, 3000) AS g(i);

-- ---------------------------------------------------------------
-- Movies <-> Actors (3 to 8 distinct actors per movie)
-- ---------------------------------------------------------------
INSERT INTO movies_actors (movie_id, actor_id, role)
SELECT m.id,
       a.id,
       (ARRAY['Lead','Supporting','Villain','Sidekick','Cameo','Narrator','Detective','Mentor'])
         [1 + floor(random() * 8)::int]
FROM movies m
CROSS JOIN LATERAL (
  SELECT id
  FROM actors
  WHERE m.id IS NOT NULL
  ORDER BY random()
  LIMIT 3 + (m.id % 6)
) a;

COMMIT;

ANALYZE;

-- ---------------------------------------------------------------
-- Sanity check
-- ---------------------------------------------------------------
SELECT 'genres' AS tbl, count(*)
FROM genres
UNION ALL
SELECT 'directors', count(*)
FROM directors
UNION ALL
SELECT 'actors', count(*)
FROM actors
UNION ALL
SELECT 'movies', count(*)
FROM movies
UNION ALL
SELECT 'movies_actors', count(*)
FROM movies_actors;