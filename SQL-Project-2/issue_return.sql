--Return a Book:

UPDATE Transactions
SET return_date = CURDATE()
WHERE transaction_id = 1;

UPDATE Books
SET available = available + 1
WHERE book_id = 1;

--View Issued Books:

SELECT
    Users.user_name,
    Books.book_name,
    Transactions.issue_date
FROM Transactions
JOIN Users ON Transactions.user_id = Users.user_id
JOIN Books ON Transactions.book_id = Books.book_id
WHERE Transactions.return_date IS NULL;

--View Available Books:

SELECT * FROM Books
WHERE available > 0;