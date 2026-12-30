-- Sample books and library users
USE Library;

INSERT INTO Books (book_id, book_name, author, available) VALUES
(1, 'Java', 'James Gosling', 5),
(2, 'Python', 'John Smith', 3),
(3, 'SQL', 'Thomas Connolly', 4);

INSERT INTO Users (user_id, user_name, email) VALUES
(101, 'Arun', 'arun@example.com'),
(102, 'Kumar', 'kumar@example.com');
