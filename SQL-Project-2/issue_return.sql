-- Issue a book (example: book 1 to user 101)
-- Run the UPDATE only when a copy is available.
USE Library;

START TRANSACTION;

UPDATE Books
SET available = available - 1
WHERE book_id = 1 AND available > 0;

-- Check that the UPDATE affected one row before running this INSERT.
-- If no row was updated, run ROLLBACK instead.
INSERT INTO Transactions (transaction_id, book_id, user_id, issue_date)
VALUES (1, 1, 101, CURDATE());

COMMIT;

-- Return a book (example: transaction 1)
START TRANSACTION;

UPDATE Transactions
SET return_date = CURDATE()
WHERE transaction_id = 1 AND return_date IS NULL;

-- Increase availability only if the transaction was newly returned.
-- Check that the UPDATE above affected one row before running this UPDATE.
UPDATE Books
SET available = available + 1
WHERE book_id = 1;

COMMIT;

-- View currently issued books
SELECT t.transaction_id, u.user_name, b.book_name, t.issue_date
FROM Transactions AS t
JOIN Users AS u ON t.user_id = u.user_id
JOIN Books AS b ON t.book_id = b.book_id
WHERE t.return_date IS NULL;

-- View available books
SELECT * FROM Books WHERE available > 0;

-- View transaction history
SELECT t.transaction_id, u.user_name, b.book_name,
       t.issue_date, t.return_date
FROM Transactions AS t
JOIN Users AS u ON t.user_id = u.user_id
JOIN Books AS b ON t.book_id = b.book_id
ORDER BY t.transaction_id;
