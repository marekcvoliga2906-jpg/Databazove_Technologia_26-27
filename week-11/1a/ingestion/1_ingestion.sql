\set ON_ERROR_STOP on

BEGIN;

CREATE SCHEMA IF NOT EXISTS bronze;

DROP TABLE IF EXISTS bronze.ratings;
DROP TABLE IF EXISTS bronze.users;
DROP TABLE IF EXISTS bronze.movies;
DROP TABLE IF EXISTS bronze.occupations;
DROP TABLE IF EXISTS bronze.age_group;
DROP TABLE IF EXISTS bronze.genres;
DROP TABLE IF EXISTS bronze.genres_movies;

CREATE TABLE bronze.ratings (
    id TEXT,
    user_id TEXT,
    movie_id TEXT,
    rating TEXT,
    rated_at TEXT
);

CREATE TABLE bronze.users (
    id TEXT,
    age TEXT,
    gender TEXT,
    occupation_id TEXT,
    zip_code TEXT
);

CREATE TABLE bronze.movies (
    id TEXT,
    title TEXT,
    release_year TEXT
);

CREATE TABLE bronze.occupations (
    id TEXT,
    name TEXT
);

CREATE TABLE bronze.age_group (
    id TEXT,
    name TEXT
);

CREATE TABLE bronze.genres (
    id TEXT,
    name TEXT
);

CREATE TABLE bronze.genres_movies (
    id TEXT,
    movie_id TEXT,
    genre_id TEXT
);

\copy bronze.ratings (id, user_id, movie_id, rating, rated_at) FROM 'data/ratings.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy bronze.users (id, age, gender, occupation_id, zip_code) FROM 'data/users.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy bronze.movies (id, title, release_year) FROM 'data/movies.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy bronze.occupations (id, name) FROM 'data/occupations.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy bronze.age_group (id, name) FROM 'data/age_group.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy bronze.genres (id, name) FROM 'data/genres.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy bronze.genres_movies (id, movie_id, genre_id) FROM 'data/genres_movies.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

COMMIT;
