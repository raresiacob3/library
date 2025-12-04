-- 02_data.sql

INSERT INTO authors (name, country) VALUES
('Stephen King', 'USA'),
('J.K. Rowling', 'UK'),
('Haruki Murakami', 'Japan');

INSERT INTO books (author_id, title, genre, published_year) VALUES
(1, 'The Shining', 'Horror', 1977),
(1, 'IT', 'Horror', 1986),
(2, 'Harry Potter and the Philosopher''s Stone', 'Fantasy', 1997),
(3, 'Norwegian Wood', 'Drama', 1987);

INSERT INTO members (full_name, email) VALUES
('Rares Pop', 'rares@example.com'),
('Andrei Ionescu', 'andrei@example.com');

INSERT INTO borrow_log (book_id, member_id) VALUES
(1, 1),
(3, 2),
(4, 1);
