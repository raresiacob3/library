-- 03_queries_basic.sql

SELECT b.id, b.title, a.name AS author
FROM books b
JOIN authors a ON b.author_id = a.id;

SELECT m.full_name, b.title, l.borrowed_at
FROM borrow_log l
JOIN books b ON l.book_id = b.id
JOIN members m ON l.member_id = m.id;

SELECT a.name, COUNT(b.id) AS books_written
FROM authors a
LEFT JOIN books b ON a.id = b.author_id
GROUP BY a.name;
