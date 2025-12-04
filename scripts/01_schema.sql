-- 01_schema.sql
-- Simple Library Database Schema

DROP TABLE IF EXISTS borrow_log;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS authors;
DROP TABLE IF EXISTS members;

CREATE TABLE authors (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(100)
);

CREATE TABLE books (
    id SERIAL PRIMARY KEY,
    author_id INT NOT NULL REFERENCES authors(id) ON DELETE CASCADE,
    title VARCHAR(200) NOT NULL,
    genre VARCHAR(50),
    published_year INT,
    available BOOLEAN DEFAULT TRUE
);

CREATE TABLE members (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE,
    joined_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE borrow_log (
    id SERIAL PRIMARY KEY,
    book_id INT REFERENCES books(id),
    member_id INT REFERENCES members(id),
    borrowed_at TIMESTAMP DEFAULT NOW(),
    returned_at TIMESTAMP
);

CREATE INDEX idx_books_author ON books(author_id);
CREATE INDEX idx_borrow_book ON borrow_log(book_id);
