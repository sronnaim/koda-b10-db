CREATE TABLE "movies" (
    "id" SERIAL PRIMARY KEY,
    "title" VARCHAR(200),
    "release_date" TIMESTAMP,
    "rating" REAL,
    "director_id" INTEGER,
    "genre_id" INTEGER
);

CREATE TABLE "actors" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(200),
    "last_name" VARCHAR(200)
);

CREATE TABLE "movies_actors" (
    "movie_id" INTEGER,
    "actor_id" INTEGER,
    "role" VARCHAR(200)
);

CREATE TABLE "directors" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(200),
    "last_name" VARCHAR(200)
);

CREATE TABLE "genres" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(50)
);

ALTER TABLE "movies_actors"
ADD FOREIGN KEY ("movie_id") REFERENCES "movies" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "movies_actors"
ADD FOREIGN KEY ("actor_id") REFERENCES "actors" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "movies"
ADD FOREIGN KEY ("director_id") REFERENCES "directors" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "movies"
ADD FOREIGN KEY ("genre_id") REFERENCES "genres" ("id") DEFERRABLE INITIALLY IMMEDIATE;