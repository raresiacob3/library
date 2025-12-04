-- 04_queries_advanced.sql

SELECT 
    a.name,
    COUNT(b.id) AS book_count,
    RANK() OVER (ORDER BY COUNT(b.id) DESC) AS rank
FROM authors a
LEFT JOIN books b ON a.id = b.author_id
GROUP BY a.name;

SELECT
    m.full_name,
    COUNT(l.id) AS borrow_count,
    DENSE_RANK() OVER (ORDER BY COUNT(l.id) DESC) AS popularity_rank
FROM members m
LEFT JOIN borrow_log l ON m.id = l.member_id
GROUP BY m.full_name;
