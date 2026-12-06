\set ON_ERROR_STOP on

BEGIN;

CREATE SCHEMA IF NOT EXISTS amazonbooks_bronze;

DROP TABLE IF EXISTS amazonbooks_bronze.ratings;
DROP TABLE IF EXISTS amazonbooks_bronze.books;
DROP TABLE IF EXISTS amazonbooks_bronze.users;
DROP TABLE IF EXISTS amazonbooks_bronze.occupations;
DROP TABLE IF EXISTS amazonbooks_bronze.education_levels;

CREATE TABLE amazonbooks_bronze.users (
    user_id TEXT,
    first_name TEXT,
    last_name TEXT,
    age TEXT,
    gender TEXT,
    occupation_id TEXT,
    education_id TEXT
);

CREATE TABLE amazonbooks_bronze.books (
    isbn TEXT,
    title TEXT,
    author TEXT,
    release_year TEXT,
    publisher TEXT
);

CREATE TABLE amazonbooks_bronze.ratings (
    isbn TEXT,
    user_id TEXT,
    rating TEXT,
    rated_at TEXT
);

CREATE TABLE amazonbooks_bronze.occupations (
    occupation_id TEXT,
    name TEXT
);

CREATE TABLE amazonbooks_bronze.education_levels (
    education_id TEXT,
    name TEXT
);

\copy amazonbooks_bronze.users (user_id, first_name, last_name, age, gender, occupation_id, education_id) FROM 'data/users.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy amazonbooks_bronze.books (isbn, title, author, release_year, publisher) FROM 'data/books.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy amazonbooks_bronze.ratings (isbn, user_id, rating, rated_at) FROM 'data/ratings.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy amazonbooks_bronze.occupations (occupation_id, name) FROM 'data/occupations.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy amazonbooks_bronze.education_levels (education_id, name) FROM 'data/education_levels.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

COMMIT;
