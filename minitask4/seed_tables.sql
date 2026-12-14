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
    (29, 'Christian', 'Bale'),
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