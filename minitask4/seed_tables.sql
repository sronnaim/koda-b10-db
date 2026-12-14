INSERT INTO
    directors (id, first_name, last_name)
VALUES (1, 'Christopher', 'Nolan'),
    (2, 'Denis', 'Villeneuve'),
    (3, 'Quentin', 'Tarantino'),
    (4, 'Martin', 'Scorsese'),
    (5, 'Steven', 'Spielberg'),
    (6, 'David', 'Fincher'),
    (7, 'Greta', 'Gerwig'),
    (8, 'Bong', 'Joon-ho'),
    (9, 'Peter', 'Jackson'),
    (10, 'Ridley', 'Scott'),
    (11, 'Hayao', 'Miyazaki'),
    (12, 'Wes', 'Anderson');

INSERT INTO
    genres (id, name)
VALUES (1, 'Action'),
    (2, 'Adventure'),
    (3, 'Science Fiction'),
    (4, 'Drama'),
    (5, 'Thriller'),
    (6, 'Crime'),
    (7, 'Comedy'),
    (8, 'Fantasy'),
    (9, 'Horror'),
    (10, 'Animation'),
    (11, 'Mystery'),
    (12, 'Romance');

INSERT INTO
    actors (id, first_name, last_name)
VALUES (1, 'Leonardo', 'DiCaprio'),
    (2, 'Joseph', 'Gordon-Levitt'),
    (3, 'Cillian', 'Murphy'),
    (4, 'Timothee', 'Chalamet'),
    (5, 'Rebecca', 'Ferguson'),
    (6, 'Matthew', 'McConaughey'),
    (7, 'Anne', 'Hathaway'),
    (8, 'Christian', 'Bale'),
    (9, 'Heath', 'Ledger'),
    (10, 'Brad', 'Pitt'),
    (11, 'Edward', 'Norton'),
    (12, 'Margot', 'Robbie'),
    (13, 'Samuel', 'Jackson'),
    (14, 'Uma', 'Thurman'),
    (15, 'John', 'Travolta'),
    (16, 'Robert', 'De Niro'),
    (17, 'Al', 'Pacino'),
    (18, 'Tom', 'Hanks'),
    (19, 'Matt', 'Damon'),
    (20, 'Scarlett', 'Johansson'),
    (21, 'Florence', 'Pugh'),
    (22, 'Song', 'Kang-ho'),
    (23, 'Choi', 'Woo-shik'),
    (24, 'Elijah', 'Wood'),
    (25, 'Ian', 'McKellen'),
    (26, 'Viggo', 'Mortensen'),
    (27, 'Russell', 'Crowe'),
    (28, 'Joaquin', 'Phoenix'),
    (29, 'Tom', 'Hardy'),
    (30, 'Rumi', 'Hiiragi'),
    (31, 'Miyu', 'Irino'),
    (32, 'Bill', 'Murray'),
    (33, 'Owen', 'Wilson'),
    (34, 'Jason', 'Schwartzman'),
    (35, 'Emma', 'Stone');

INSERT INTO
    actors (id, first_name, last_name)
VALUES (36, 'Chris', 'Pratt'),
    (37, 'Idris', 'Elba');

INSERT INTO
    movies (
        id,
        title,
        release_date,
        rating,
        director_id,
        genre_id
    )
VALUES (
        1,
        'Inception',
        '2010-07-16',
        8.8,
        1,
        3
    ),
    (
        2,
        'Interstellar',
        '2014-11-07',
        8.7,
        1,
        3
    ),
    (
        3,
        'The Dark Knight',
        '2008-07-18',
        9.0,
        1,
        1
    ),
    (
        4,
        'Dune',
        '2021-10-22',
        8.0,
        2,
        3
    ),
    (
        5,
        'Dune: Part Two',
        '2024-03-01',
        8.5,
        2,
        3
    ),
    (
        6,
        'Pulp Fiction',
        '1994-10-14',
        8.9,
        3,
        6
    ),
    (
        7,
        'Once Upon a Time in Hollywood',
        '2019-07-26',
        7.6,
        3,
        4
    ),
    (
        8,
        'The Departed',
        '2006-10-06',
        8.5,
        4,
        6
    ),
    (
        9,
        'Catch Me If You Can',
        '2002-12-25',
        8.1,
        5,
        4
    ),
    (
        10,
        'Fight Club',
        '1999-10-15',
        8.8,
        6,
        4
    ),
    (
        11,
        'Barbie',
        '2023-07-21',
        6.8,
        7,
        7
    ),
    (
        12,
        'Parasite',
        '2019-05-30',
        8.5,
        8,
        5
    ),
    (
        13,
        'The Lord of the Rings: The Fellowship of the Ring',
        '2001-12-19',
        8.9,
        9,
        8
    ),
    (
        14,
        'Gladiator',
        '2000-05-05',
        8.5,
        10,
        1
    ),
    (
        15,
        'Spirited Away',
        '2001-07-20',
        8.6,
        11,
        10
    );

INSERT INTO
    movies_actors (movie_id, actor_id, role)
VALUES
    -- Inception
    (1, 1, 'Dom Cobb'),
    (1, 2, 'Arthur'),
    (1, 35, 'Mal'),

-- Interstellar
(2, 6, 'Cooper'), (2, 7, 'Brand'), (2, 3, 'Murph'),

-- The Dark Knight
(3, 8, 'Bruce Wayne'), (3, 9, 'Joker'), (3, 3, 'Scarecrow'),

-- Dune
(4, 4, 'Paul Atreides'),
(4, 5, 'Lady Jessica'),
(4, 21, 'Princess Irulan'),

-- Dune: Part Two
(5, 4, 'Paul Atreides'),
(5, 5, 'Lady Jessica'),
(5, 21, 'Princess Irulan'),

-- Pulp Fiction
(6, 13, 'Jules Winnfield'),
(6, 14, 'Mia Wallace'),
(6, 15, 'Vincent Vega'),

-- Once Upon a Time in Hollywood
(7, 1, 'Rick Dalton'),
(7, 10, 'Cliff Booth'),
(7, 12, 'Sharon Tate'),

-- The Departed
(8, 16, 'Frank Costello'),
(8, 1, 'Billy Costigan'),
(8, 17, 'Queenan'),

-- Catch Me If You Can
(9, 18, 'Carl Hanratty'),
(9, 19, 'Frank Abagnale'),
(9, 20, 'Brenda Strong'),

-- Fight Club
(10, 10, 'Tyler Durden'),
(10, 11, 'Narrator'),
(10, 12, 'Marla Singer'),

-- Barbie
(11, 12, 'Barbie'), (11, 35, 'Ken'), (11, 32, 'Ruth Handler'),

-- Parasite
(12, 22, 'Kim Ki-taek'), (12, 23, 'Kim Ki-woo'), (12, 20, 'Jessica'),

-- The Lord of the Rings
(13, 24, 'Frodo Baggins'), (13, 25, 'Gandalf'), (13, 26, 'Aragorn'),

-- Gladiator
(14, 27, 'Maximus'), (14, 28, 'Commodus'), (14, 29, 'Juba'),

-- Spirited Away
(15, 30, 'Chihiro'), (15, 31, 'Haku'), (15, 32, 'Yubaba');