USE booktrack;
-- Inventory snapshot based on current open loans.
CREATE OR REPLACE VIEW book_availability AS
SELECT b.book_id,b.title,b.total_copies,COUNT(l.loan_id) AS borrowed_copies,
 b.total_copies-COUNT(l.loan_id) AS available_copies
FROM books b LEFT JOIN loans l ON b.book_id=l.book_id AND l.return_date IS NULL
GROUP BY b.book_id,b.title,b.total_copies;
SELECT * FROM book_availability;
-- Aggregate reservations separately to avoid multiplying rows.
-- Simple purchasing rule: no available copies and at least two waiting readers.
SELECT a.title,a.available_copies,COUNT(r.reservation_id) AS waiting_readers,
 CASE WHEN a.available_copies=0 AND COUNT(r.reservation_id)>=2
 THEN 'Consider buying more copies' ELSE 'Monitor demand' END AS recommendation
FROM book_availability a LEFT JOIN reservations r ON a.book_id=r.book_id AND r.status='Waiting'
GROUP BY a.book_id,a.title,a.available_copies ORDER BY waiting_readers DESC;
-- Example index for date-range queries (run once).
CREATE INDEX idx_loans_issue_date ON loans(issue_date);
EXPLAIN SELECT * FROM loans WHERE issue_date >= '2026-06-01' AND issue_date < '2026-07-01';
