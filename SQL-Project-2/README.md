# SQL Project 2: Library Database

This project contains a simple MySQL database for managing books, users, and
book issue and return records.

## SQL Files

- `schema.sql` - Creates the `LibraryDB` database and tables.
- `sample_data.sql` - Adds sample books and users.
- `issue_return.sql` - Returns a book and shows issued or available books.

## Tables

### Books

Stores book details and the number of available copies.

- `book_id` - Primary key
- `book_name` - Name of the book
- `author` - Author name
- `available` - Number of available copies

### Users

Stores library users.

- `user_id` - Primary key
- `user_name` - User name
- `email` - Unique email address

### Transactions

Stores book issue and return details.

- `transaction_id` - Primary key
- `book_id` - References `Books.book_id`
- `user_id` - References `Users.user_id`
- `issue_date` - Date when the book was issued
- `return_date` - Date when the book was returned; `NULL` while it is issued

## How to Run

1. Install MySQL and open MySQL Workbench or the MySQL command-line client.
2. Run `schema.sql` to create the database and tables.
3. Run `sample_data.sql` to add sample records.
4. Add an issue transaction before running `issue_return.sql`:

```sql
INSERT INTO Transactions
(transaction_id, book_id, user_id, issue_date, return_date)
VALUES
(1, 1, 101, CURDATE(), NULL);
```

5. Run `issue_return.sql`.

To run the files from the MySQL command line:

```sql
SOURCE N:/Project-Assingment/SQL-Project-2/schema.sql;
SOURCE N:/Project-Assingment/SQL-Project-2/sample_data.sql;
SOURCE N:/Project-Assingment/SQL-Project-2/issue_return.sql;
```
