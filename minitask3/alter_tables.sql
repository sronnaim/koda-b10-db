CREATE TABLE authors (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid (),
    name varchar(200) NOT NULL
);

ALTER TABLE authors
ALTER id
SET DEFAULT gen_random_uuid (),
ALTER name
SET
    NOT NULL;

CREATE TABLE categories (
    id serial PRIMARY KEY,
    label varchar(50) UNIQUE NOT NULL
);

CREATE TABLE bookshelves (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid (),
    label char(11) UNIQUE NOT NULL
);

CREATE TABLE librarians (
    id serial PRIMARY KEY,
    name varchar(200) NOT NULL
);

CREATE TABLE members (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid (),
    name varchar(200) NOT NULL
);

CREATE TABLE books (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid (),
    title varchar(255),
    publish_date date,
    author_id uuid NOT NULL REFERENCES authors (id),
    shelf_id uuid NOT NULL REFERENCES bookshelves (id)
);

CREATE TABLE categorizations (
    book_id uuid REFERENCES books (id),
    category_id serial REFERENCES categories (id),
    PRIMARY KEY (book_id, category_id)
);

CREATE TABLE checkouts (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid (),
    book_id uuid NOT NULL REFERENCES books (id),
    member_id uuid NOT NULL REFERENCES members (id),
    librarian_id serial NOT NULL REFERENCES librarians (id),
    until_date date NOT NULL,
    created_at timestamp DEFAULT now(),
    returned_at timestamp
);