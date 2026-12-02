USE booktrack;
-- Fixed snapshot date makes results reproducible.
SET @as_of = '2026-06-30';
-- 1. Most borrowed books (including zero loans)
SELECT b.title, COUNT(l.loan_id) AS borrow_count
FROM books b LEFT JOIN loans l ON b.book_id = l.book_id
GROUP BY b.book_id, b.title ORDER BY borrow_count DESC, b.title;
-- 2. Genre popularity
SELECT b.genre, COUNT(l.loan_id) AS borrow_count
FROM books b JOIN loans l ON b.book_id = l.book_id
GROUP BY b.genre ORDER BY borrow_count DESC;
-- 3. Never borrowed books
SELECT b.title FROM books b LEFT JOIN loans l ON b.book_id = l.book_id
WHERE l.loan_id IS NULL;
-- 4. Active readers (at least five loans)
SELECT m.member_name, COUNT(l.loan_id) AS borrow_count
FROM members m JOIN loans l ON m.member_id = l.member_id
GROUP BY m.member_id, m.member_name HAVING COUNT(l.loan_id) >= 5
ORDER BY borrow_count DESC;
-- 5. Monthly borrowing
SELECT DATE_FORMAT(issue_date,'%Y-%m') AS borrow_month, COUNT(*) AS total_loans
FROM loans GROUP BY borrow_month ORDER BY borrow_month;
-- 6. Return behaviour: late percentage among returned loans only
SELECT COUNT(*) AS returned_loans,
 SUM(CASE WHEN return_date > due_date THEN 1 ELSE 0 END) AS late_returns,
 ROUND(100.0 * AVG(CASE WHEN return_date > due_date THEN 1 ELSE 0 END),2) AS late_percent
FROM loans WHERE return_date IS NOT NULL;
-- 7. Currently overdue loans
SELECT m.member_name,b.title,l.due_date,DATEDIFF(@as_of,l.due_date) AS days_overdue
FROM loans l JOIN members m ON l.member_id=m.member_id
JOIN books b ON l.book_id=b.book_id
WHERE l.return_date IS NULL AND l.due_date < @as_of;
-- 8. Books with waiting lists
SELECT b.title,COUNT(r.reservation_id) AS waiting_readers
FROM books b JOIN reservations r ON b.book_id=r.book_id
WHERE r.status='Waiting' GROUP BY b.book_id,b.title ORDER BY waiting_readers DESC;
-- 9. Readers with above-average loan counts (includes inactive members)
WITH reader_counts AS (
 SELECT m.member_id,m.member_name,COUNT(l.loan_id) AS total_loans
 FROM members m LEFT JOIN loans l ON m.member_id=l.member_id
 GROUP BY m.member_id,m.member_name
)
SELECT member_name,total_loans FROM reader_counts
WHERE total_loans > (SELECT AVG(total_loans) FROM reader_counts);
-- 10. Rank books within each genre
WITH book_counts AS (
 SELECT b.book_id,b.title,b.genre,COUNT(l.loan_id) AS total_loans
 FROM books b LEFT JOIN loans l ON b.book_id=l.book_id
 GROUP BY b.book_id,b.title,b.genre
)
SELECT title,genre,total_loans,
 DENSE_RANK() OVER(PARTITION BY genre ORDER BY total_loans DESC) AS genre_rank
FROM book_counts ORDER BY genre,genre_rank,title;
