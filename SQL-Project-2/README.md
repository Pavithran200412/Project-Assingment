# Library Management System

A beginner-friendly MySQL project to manage library books, users, and book issue/return transactions.

## Files
- `schema.sql` — creates the database and three related tables.
- `sample_data.sql` — inserts example books and users.
- `issue_return.sql` — demonstrates issuing, returning, and tracking books.
- `.gitignore` — ignores local editor and database files.

## Database tables
- **Books** stores book details and the number of available copies.
- **Users** stores library member details.
- **Transactions** records which user borrowed which book, with issue and return dates.

The Transactions table uses foreign keys to connect each transaction to one book and one user.

## How to run
1. Open MySQL Workbench or a MySQL client.
2. Run `schema.sql`.
3. Run `sample_data.sql`.
4. Run the required sections in `issue_return.sql`.

## Notes
The issue and return examples use transaction blocks. For safe use, check the affected-row count after each stock or return update before running the next statement. Roll back if the issue update did not find an available copy. Change the example IDs before repeating an issue, since transaction IDs are primary keys.

## Concepts used
MySQL, relational database design, primary keys, foreign keys, INSERT, UPDATE, SELECT, and JOIN.
