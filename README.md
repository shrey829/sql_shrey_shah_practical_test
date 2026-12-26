import pypandoc

readme = r'''# Smart Library Management System

**Author:** Shrey Shah  
**Project Type:** Database Management System (DBMS)  
**Database:** MySQL  
**Project Status:** Academic SQL project

---

## 1. Project Overview

The **Smart Library Management System** is a relational database project designed to manage the basic operations of a library. It stores information about authors, books, library members, and book-borrowing transactions.

The project demonstrates how SQL can be used to create and manage a database, connect related tables, insert records, retrieve information, summarize data, and analyse library activity.

## 2. Objectives

- Store and manage author information.
- Maintain a catalogue of books and their details.
- Store library member information.
- Record book borrowing and return transactions.
- Connect related tables using primary keys and foreign keys.
- Retrieve information using filtering, sorting, grouping, and joins.
- Use aggregate, date/time, string, window, and `CASE` functions.
- Identify borrowing patterns and book availability.

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Relational database and SQL queries |
| SQL | Database creation, data manipulation, and analysis |
| MySQL Workbench or another MySQL client | Writing and executing SQL statements |

## 4. Database Setup

The database is named:

```sql
smart_library_management_system
```

Create and select it with:

```sql
CREATE DATABASE IF NOT EXISTS smart_library_management_system;
USE smart_library_management_system;
```

Run the project SQL script in order, starting with database and table creation, followed by data insertion and queries.

> **Important:** The supplied SQL script creates foreign keys inside the `CREATE TABLE` statements. It also contains later `ALTER TABLE ... ADD CONSTRAINT` statements that attempt to add some of those relationships again. If the foreign keys were created successfully at table creation, skip the repeated `ALTER TABLE` statements to avoid duplicate-constraint errors.

## 5. Database Structure

The project contains four main tables.

### 5.1 Authors

Stores author details.

| Column | Data type | Description |
|---|---|---|
| `author_id` | INT | Primary key; automatically generated |
| `name` | VARCHAR(50) | Author's name; required |
| `email` | VARCHAR(100) | Author's email; unique |

### 5.2 Books

Stores the library's book catalogue.

| Column | Data type | Description |
|---|---|---|
| `book_id` | INT | Primary key; automatically generated |
| `title` | VARCHAR(100) | Book title; required |
| `author_id` | INT | Foreign key referencing `Authors.author_id` |
| `category` | VARCHAR(50) | Book genre/category |
| `isbn` | VARCHAR(20) | Book ISBN |
| `published_date` | DATE | Publication date |
| `price` | DECIMAL(10,2) | Book price |
| `available_copies` | INT | Number of available copies |
| `availability` | VARCHAR(20) | Availability label; defaults to `Available` |

### 5.3 Members

Stores library member information.

| Column | Data type | Description |
|---|---|---|
| `member_id` | INT | Primary key; automatically generated |
| `name` | VARCHAR(50) | Member's name; required |
| `email` | VARCHAR(100) | Member's email; unique |
| `phone_number` | VARCHAR(15) | Contact number |
| `membership_date` | DATE | Date the member joined |

### 5.4 Transactions

Stores book borrowing and return records.

| Column | Data type | Description |
|---|---|---|
| `transaction_id` | INT | Primary key; automatically generated |
| `member_id` | INT | Foreign key referencing `Members.member_id` |
| `book_id` | INT | Foreign key referencing `Books.book_id` |
| `borrow_date` | DATE | Date the book was borrowed |
| `return_date` | DATE | Recorded return date |
| `fine_amount` | DECIMAL(10,2) | Fine amount; defaults to 0 |

## 6. Table Relationships

The database uses primary-key and foreign-key relationships.

- **Authors → Books:** One author can be associated with multiple books. `Books.author_id` references `Authors.author_id`.
- **Books → Transactions:** One book can appear in multiple transaction records. `Transactions.book_id` references `Books.book_id`.
- **Members → Transactions:** One member can have multiple transaction records. `Transactions.member_id` references `Members.member_id`.

A transaction connects a member to a book.

## 7. Sample Data Included

The supplied SQL script inserts:

| Table | Sample records |
|---|---:|
| Authors | 10 |
| Books | 10 |
| Members | 10 |
| Transactions | 10 |

The sample authors include Chetan Bhagat, R.K. Narayan, A.P.J. Abdul Kalam, George Orwell, J.K. Rowling, Ruskin Bond, Stephen Hawking, William Shakespeare, Rabindranath Tagore, and Paulo Coelho.

The sample book catalogue includes *Five Point Someone*, *The Guide*, *Wings of Fire*, *1984*, *Harry Potter*, *The Blue Umbrella*, *A Brief History of Time*, *Hamlet*, *Gitanjali*, and *The Alchemist*.

The supplied transaction records contain borrow dates, return dates, and fine amounts. They use example data for learning and demonstration.

## 8. SQL Concepts Demonstrated

The project script demonstrates the following SQL concepts:

### Database and table operations
- `CREATE DATABASE`
- `USE`
- `CREATE TABLE`
- Primary keys and foreign keys
- `AUTO_INCREMENT`
- `NOT NULL`, `UNIQUE`, and `DEFAULT`
- `ALTER TABLE`

### Data operations
- `INSERT INTO`
- `SELECT`
- `UPDATE`
- `DELETE` examples discussed during project practice

### Filtering and sorting
- `WHERE`
- `AND`, `OR`, `NOT`
- Comparison operators such as `<>`
- `ORDER BY`
- `LIMIT`

### Aggregate functions and grouping
- `COUNT()`
- `SUM()`
- `AVG()`
- `GROUP BY`
- `HAVING`

### Joins and subqueries
- `INNER JOIN`
- `LEFT JOIN`
- `RIGHT JOIN`
- Subqueries
- Finding members with no transaction records
- Finding books that have not been borrowed

### Date and time functions
- `YEAR()`
- `DATEDIFF()`
- `DATE_FORMAT()`
- `DATE_SUB()`
- `CURDATE()`

### String functions
- `UPPER()`
- `TRIM()`
- `COALESCE()`

### Window functions
- `RANK()`
- `COUNT() OVER()`
- `AVG() OVER()`
- `PARTITION BY`
- `ORDER BY` inside a window
- Window frame: `ROWS BETWEEN 2 PRECEDING AND CURRENT ROW`

### Conditional expressions
- `CASE`
- Membership activity classification
- Book publication-year classification

## 9. Main Query Features

The SQL script includes examples to:

1. Display all records from the four tables.
2. Join transactions with books to show borrowing and availability information.
3. Update availability labels based on the number of available copies.
4. Display books that are available.
5. Find books published after 2015.
6. Display the five most expensive books.
7. Find members who joined before 2022.
8. Find Science-category books priced below 500.
9. Find books whose availability is not marked as available.
10. Find members who joined after 2020 or borrowed more than three books.
11. Display books in ascending title order.
12. Count transactions for each member.
13. Count books in each category.
14. Calculate available copies by category and across the catalogue.
15. Calculate average book price and total fines.
16. Find the most borrowed book.
17. Display books with their author names.
18. Retrieve members with borrowing records and members without borrowing records.
19. Find books that have not been borrowed.
20. Find books borrowed by members who joined after 2022.
21. Use a subquery to identify the most borrowed book.
22. Extract publication years and calculate borrowing durations.
23. Format dates and manipulate text.
24. Rank books by borrowing frequency.
25. Calculate cumulative borrowing per member and a monthly moving average.
26. Classify members as active or inactive based on recent borrowing.
27. Categorize books as New Arrival, Classic, or Regular.

## 10. Important Query Logic

### Book availability

The project updates the `availability` label using the number of available copies:

```sql
UPDATE Books
SET availability =
    CASE
        WHEN available_copies <= 0 THEN 'NOT AVAILABLE'
        ELSE 'AVAILABLE'
    END;
```

This updates the label only. It does not itself subtract a copy when a book is borrowed or add a copy when a book is returned. Stock changes need to be handled separately by a carefully controlled borrowing/return process.

### Membership status

A member is labelled `Active` if at least one transaction has a `borrow_date` within the last six months. Otherwise, the member is labelled `Inactive`.

### Book category

The `CASE` expression classifies books as:
- `New Arrival`: published after 2020.
- `Classic`: published before 2000.
- `Regular`: published from 2000 through 2020.

### Borrowing duration

`DATEDIFF(return_date, borrow_date)` calculates the number of days between the two dates. This gives the borrowing duration; it does not determine whether a book is late unless a library return-period rule is also defined.

## 11. How to Run the Project

1. Install MySQL Server and open a MySQL client, such as MySQL Workbench.
2. Open the SQL project script.
3. Execute the database creation and table creation statements first.
4. Execute the `INSERT` statements to load the sample authors, books, members, and transactions.
5. Execute the `SELECT` queries section by section.
6. Review the result grids to understand the output of each query.
7. If running the script again, remember that the sample `INSERT` statements may create duplicate data or encounter unique-key errors. Use a clean project database or clear the existing sample records appropriately before reloading.

## 12. MySQL Version

The window-function queries and common table expression used in this project require **MySQL 8.0 or later**.

## 13. Notes and Limitations

- This is a learning/demo database with sample records, not a production-ready library application.
- The sample data is illustrative and should not be treated as real library records.
- The transaction sample has recorded return dates for all inserted transactions. Therefore, it does not demonstrate an outstanding loan with a `NULL` return date.
- The moving-average query only averages months represented in the filtered transaction data. If a month has no transactions, that month will not appear as a zero unless a calendar/month table is added.
- The moving-average query uses the last three months relative to the date on which it is executed.
- The fine values are sample values. A real fine calculation would need a defined due date, grace period, and fine rate.
- Availability labels can become inconsistent if `available_copies` is changed without refreshing the `availability` column.
- The script contains repeated foreign-key additions near the end. Do not execute those additions if the same foreign keys already exist.

## 14. Possible Future Improvements

- Add a separate due date for each borrowed book.
- Automate fine calculation using the due date and return date.
- Add triggers or application-level logic to update available copies exactly once per borrow or return.
- Add a book reservation system.
- Add staff/admin details and login management.
- Add reports for overdue books, popular categories, and member borrowing history.
- Add validation rules to prevent negative available-copy values.
- Add a calendar table so monthly reports include months with zero borrowing activity.

## 15. Author

**Shrey Shah**

This project was prepared as a practical demonstration of relational database design and SQL query operations using a Smart Library Management System.

---

## 16. License and Usage

This project is provided for educational and learning purposes. The sample records are illustrative. You may adapt the schema and queries for practice, coursework, or further development.
'''

output_path = "/mnt/data/README.md"
pypandoc.convert_text(readme, "md", format="md", outputfile=output_path, extra_args=["--standalone"])
print(f"Created: {output_path}")
