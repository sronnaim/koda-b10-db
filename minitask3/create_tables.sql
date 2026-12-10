CREATE TABLE authors (
    id uuid PRIMARY KEY DEFAULT uuidv4 (),
    name varchar(200)
);

CREATE TABLE categories (
    id serial PRIMARY KEY,
    label varchar(50) NOT NULL UNIQUE
);

CREATE TABLE bookshelves (
    id uuid PRIMARY KEY DEFAULT uuidv4 (),
    label char(11) UNIQUE
);

CREATE TABLE librarians (
    id serial PRIMARY KEY,
    name varchar(200)
);

CREATE TABLE members (
    id uuid PRIMARY KEY DEFAULT uuidv4 (),
    name varchar(200)
);

CREATE TABLE books (
    id uuid PRIMARY KEY DEFAULT uuidv4 (),
    title varchar(255) NOT NULL,
    publish_date date NOT NULL,
    author_id uuid REFERENCES authors (id) NOT NULL,
    shelf_id uuid REFERENCES bookshelves (id) NOT NULL
);

CREATE TABLE categorizations (
    book_id uuid REFERENCES books (id),
    category_id serial REFERENCES categories (id),
    PRIMARY KEY (book_id, category_id)
);

CREATE TABLE checkouts (
    book_id uuid REFERENCES books (id),
    member_id uuid REFERENCES members (id),
    librarian_id serial REFERENCES librarians (id),
    created_at timestamp DEFAULT now(),
    return_date date NOT NULL,
    PRIMARY KEY (
        book_id,
        member_id,
        librarian_id,
        created_at
    )
);