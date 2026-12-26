
-- =========================================
-- SMART LIBRARY MANAGEMENT SYSTEM
-- =========================================

CREATE DATABASE IF NOT EXISTS smart_library_management_system;

USE smart_library_management_system;


-- =========================================
-- 1. AUTHORS TABLE
-- =========================================

CREATE TABLE Authors (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE
);


-- =========================================
-- 2. BOOKS TABLE
-- =========================================

CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    author_id INT,
    category VARCHAR(50),
    isbn VARCHAR(20),
    published_date DATE,
    price DECIMAL(10,2),
    available_copies INT,
    availability VARCHAR(20) DEFAULT 'Available',

    FOREIGN KEY (author_id)
    REFERENCES Authors(author_id)
);


-- =========================================
-- 3. MEMBERS TABLE
-- =========================================

CREATE TABLE Members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone_number VARCHAR(15),
    membership_date DATE
);


-- =========================================
-- 4. TRANSACTIONS TABLE
-- =========================================

CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT,
    book_id INT,
    borrow_date DATE,
    return_date DATE,
    fine_amount DECIMAL(10,2) DEFAULT 0,

    FOREIGN KEY (member_id)
    REFERENCES Members(member_id),

    FOREIGN KEY (book_id)
    REFERENCES Books(book_id)
);


-- =========================================
-- 5. INSERT AUTHORS
-- =========================================

INSERT INTO Authors (name, email)
VALUES
('Chetan Bhagat', 'chetan@gmail.com'),
('R.K. Narayan', 'rknarayan@gmail.com'),
('A.P.J. Abdul Kalam', 'apj@gmail.com'),
('George Orwell', 'george@gmail.com'),
('J.K. Rowling', 'jkrowling@gmail.com'),
('Ruskin Bond', 'ruskin@gmail.com'),
('Stephen Hawking', 'stephen@gmail.com'),
('William Shakespeare', 'william@gmail.com'),
('Rabindranath Tagore', 'tagore@gmail.com'),
('Paulo Coelho', 'paulo@gmail.com');


-- =========================================
-- 6. INSERT BOOKS
-- =========================================

INSERT INTO Books
(title, author_id, category, isbn, published_date, price, available_copies)
VALUES
('Five Point Someone', 1, 'Fiction', '9781111111111', '2004-05-01', 350, 5),
('The Guide', 2, 'Fiction', '9781111111112', '1958-01-01', 450, 3),
('Wings of Fire', 3, 'Biography', '9781111111113', '1999-01-01', 300, 8),
('1984', 4, 'Science Fiction', '9781111111114', '1949-06-08', 250, 4),
('Harry Potter', 5, 'Fantasy', '9781111111115', '1997-06-26', 600, 6),
('The Blue Umbrella', 6, 'Fiction', '9781111111116', '1980-01-01', 200, 7),
('A Brief History of Time', 7, 'Science', '9781111111117', '1988-04-01', 480, 2),
('Hamlet', 8, 'Drama', '9781111111118', '1603-01-01', 400, 5),
('Gitanjali', 9, 'Poetry', '9781111111119', '1910-01-01', 550, 3),
('The Alchemist', 10, 'Fiction', '9781111111120', '1988-01-01', 450, 4);


-- =========================================
-- 7. INSERT MEMBERS
-- =========================================

INSERT INTO Members
(name, email, phone_number, membership_date)
VALUES
('Rahul Sharma', 'rahul@gmail.com', '9876543210', '2021-05-10'),
('Priya Patel', 'priya@gmail.com', '9876543211', '2022-08-15'),
('Amit Verma', 'amit@gmail.com', '9876543212', '2023-02-20'),
('Sneha Shah', 'sneha@gmail.com', '9876543213', '2024-01-10'),
('Karan Mehta', 'karan@gmail.com', '9876543214', '2025-03-15'),
('Riya Desai', 'riya@gmail.com', '9876543215', '2026-07-01'),
('Arjun Joshi', 'arjun@gmail.com', '9876543216', '2020-11-25'),
('Neha Kapoor', 'neha@gmail.com', '9876543217', '2026-10-05'),
('Rohan Gupta', 'rohan@gmail.com', '9876543218', '2022-04-12'),
('Ananya Singh', 'ananya@gmail.com', '9876543219', '2023-09-18');


-- =========================================
-- 8. INSERT TRANSACTIONS
-- =========================================

INSERT INTO Transactions
(member_id, book_id, borrow_date, return_date, fine_amount)
VALUES
(1, 1, '2026-01-05', '2026-01-15', 0),
(2, 2, '2026-02-10', '2026-02-25', 20),
(3, 3, '2026-03-05', '2026-03-18', 10),
(4, 4, '2026-04-12', '2026-04-25', 0),
(5, 5, '2026-05-10', '2026-05-20', 0),
(6, 6, '2026-06-15', '2026-06-30', 30),
(7, 7, '2026-07-01', '2026-07-12', 0),
(8, 8, '2026-08-15', '2026-08-30', 15),
(9, 9, '2026-09-01', '2026-09-14', 0),
(10, 10, '2026-10-10', '2026-10-25', 25);


-- =========================================
-- 9. DISPLAY ALL TABLES
-- =========================================

SELECT * FROM Authors;
SELECT * FROM Books;
SELECT * FROM Members;
SELECT * FROM Transactions;


-- =========================================
-- 10. INNER JOIN BOOKS AND TRANSACTIONS
-- =========================================

SELECT
    T.transaction_id,
    T.book_id,
    T.borrow_date,
    T.return_date,
    B.available_copies,
    B.availability
FROM Transactions AS T
INNER JOIN Books AS B
ON T.book_id = B.book_id;


-- =========================================
-- 11. UPDATE BOOK AVAILABILITY
-- =========================================

UPDATE Books
SET availability =
    CASE
        WHEN available_copies <= 0 THEN 'NOT AVAILABLE'
        ELSE 'AVAILABLE'
    END;


-- =========================================
-- 12. DISPLAY AVAILABLE BOOKS
-- =========================================

SELECT title, availability
FROM Books
WHERE availability = 'AVAILABLE';


-- =========================================
-- 13. BOOKS PUBLISHED AFTER 2015
-- =========================================

SELECT *
FROM Books
WHERE YEAR(published_date) > 2015;


-- =========================================
-- 14. TOP 5 MOST EXPENSIVE BOOKS
-- =========================================

SELECT *
FROM Books
ORDER BY price DESC
LIMIT 5;


-- =========================================
-- 15. MEMBERS WHO JOINED BEFORE 2022
-- =========================================

SELECT *
FROM Members
WHERE YEAR(membership_date) < 2022;


-- =========================================
-- 16. SCIENCE BOOKS WITH PRICE BELOW 500
-- =========================================

SELECT *
FROM Books
WHERE category = 'Science'
AND price < 500;


-- =========================================
-- 17. BOOKS NOT AVAILABLE
-- =========================================

SELECT *
FROM Books
WHERE availability <> 'Available';


-- =========================================
-- 18. MEMBERS JOINED AFTER 2020
-- OR BORROWED MORE THAN 3 BOOKS
-- =========================================

SELECT
    M.member_id,
    M.name,
    M.membership_date,
    COUNT(T.transaction_id) AS total_borrowed
FROM Members M
LEFT JOIN Transactions T
ON M.member_id = T.member_id
GROUP BY M.member_id, M.name, M.membership_date
HAVING YEAR(M.membership_date) > 2020
OR COUNT(T.transaction_id) > 3;


-- =========================================
-- 19. DISPLAY BOOKS IN ASCENDING ORDER
-- =========================================

SELECT *
FROM Books
ORDER BY title ASC;


-- =========================================
-- 20. COUNT TRANSACTIONS FOR EACH MEMBER
-- =========================================

SELECT
    M.member_id,
    M.name,
    COUNT(T.transaction_id) AS total_borrowed
FROM Members M
INNER JOIN Transactions T
ON M.member_id = T.member_id
GROUP BY M.member_id, M.name;


-- =========================================
-- 21. COUNT BOOKS IN EACH CATEGORY
-- =========================================

SELECT
    category,
    COUNT(*) AS total_books
FROM Books
GROUP BY category;


-- =========================================
-- 22. TOTAL AVAILABLE COPIES BY CATEGORY
-- =========================================

SELECT
    category,
    SUM(available_copies) AS total_copies
FROM Books
GROUP BY category;

SELECT SUM(available_copies) AS grand_total_copies
FROM Books;


SELECT AVG(PRICE) FROM BOOKS;
SELECT SUM(fine_amount) FROM transactions;
SELECT * from transactions;


SELECT B.book_id, B.title, COUNT(T.transaction_id) AS total_borrowed
FROM Books B
INNER JOIN Transactions T
ON B.book_id = T.book_id
GROUP BY B.book_id, B.title
ORDER BY total_borrowed DESC
LIMIT 1;


ALTER TABLE Books
ADD CONSTRAINT fk_books_authors
FOREIGN KEY (author_id)
REFERENCES Authors(author_id);

ALTER TABLE Transactions
ADD CONSTRAINT fk_transactions_members
FOREIGN KEY (member_id)
REFERENCES Members(member_id);


SELECT B.title, A.name AS author_name
FROM Books B
INNER JOIN Authors A
ON B.author_id = A.author_id;


SELECT M.*, T.book_id, T.borrow_date, T.return_date
FROM Members M
LEFT JOIN Transactions T
ON M.member_id = T.member_id
WHERE T.transaction_id IS NOT NULL;


SELECT B.book_id, B.title
FROM Transactions T
RIGHT JOIN Books B
ON T.book_id = B.book_id
WHERE T.transaction_id IS NULL;


SELECT M.member_id, M.name, M.email
FROM Members M
LEFT JOIN Transactions T
ON M.member_id = T.member_id
WHERE T.transaction_id IS NULL;

SELECT DISTINCT B.book_id, B.title, M.name AS member_name
FROM Books B
INNER JOIN Transactions T
ON B.book_id = T.book_id
INNER JOIN Members M
ON T.member_id = M.member_id
WHERE M.membership_date > '2022-12-31';


SELECT title
FROM Books
WHERE book_id = (
    SELECT book_id
    FROM Transactions
    GROUP BY book_id
    ORDER BY COUNT(*) DESC
    LIMIT 1
);


SELECT *
FROM Members
WHERE member_id NOT IN (
    SELECT member_id
    FROM Transactions
);




USE smart_library_management_system;


-- =========================================
-- 9. DATE & TIME FUNCTIONS
-- =========================================

-- 27. Count books by publication year

SELECT
    YEAR(published_date) AS publication_year,
    COUNT(*) AS total_books
FROM Books
GROUP BY YEAR(published_date)
ORDER BY publication_year;


-- 28. Difference in days between borrow_date and return_date

SELECT
    transaction_id,
    borrow_date,
    return_date,
    DATEDIFF(return_date, borrow_date) AS days_borrowed
FROM Transactions;


-- 29. Format borrow_date as DD-MM-YYYY

SELECT
    transaction_id,
    DATE_FORMAT(borrow_date, '%d-%m-%Y') AS formatted_borrow_date
FROM Transactions;


-- =========================================
-- 10. STRING MANIPULATION FUNCTIONS
-- =========================================

-- 30. Convert book titles to uppercase

SELECT
    UPPER(title) AS uppercase_title
FROM Books;


-- 31. Trim whitespace from author names

SELECT
    TRIM(name) AS trimmed_author_name
FROM Authors;


-- 32. Replace missing email values with "Not Provided"

SELECT
    name,
    COALESCE(email, 'Not Provided') AS email
FROM Authors;


-- =========================================
-- 11. WINDOW FUNCTIONS
-- =========================================

-- 33. Rank books based on number of times borrowed

SELECT
    B.book_id,
    B.title,
    COUNT(T.transaction_id) AS total_borrowed,
    RANK() OVER (
        ORDER BY COUNT(T.transaction_id) DESC
    ) AS book_rank
FROM Books B
LEFT JOIN Transactions T
ON B.book_id = T.book_id
GROUP BY B.book_id, B.title;


-- 34. Cumulative number of books borrowed per member

SELECT
    M.member_id,
    M.name,
    T.transaction_id,
    T.borrow_date,
    COUNT(T.transaction_id) OVER (
        PARTITION BY M.member_id
        ORDER BY T.borrow_date, T.transaction_id
    ) AS cumulative_books_borrowed
FROM Members M
INNER JOIN Transactions T
ON M.member_id = T.member_id;


-- 35. Moving average of books borrowed in the last 3 months

WITH MonthlyBorrowing AS (
    SELECT
        DATE_FORMAT(borrow_date, '%Y-%m-01') AS borrow_month,
        COUNT(*) AS total_borrowed
    FROM Transactions
    WHERE borrow_date >= DATE_SUB(CURDATE(), INTERVAL 3 MONTH)
    GROUP BY DATE_FORMAT(borrow_date, '%Y-%m-01')
)
SELECT
    borrow_month,
    total_borrowed,
    AVG(total_borrowed) OVER (
        ORDER BY borrow_month
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS moving_average
FROM MonthlyBorrowing;


-- =========================================
-- 12. CASE EXPRESSIONS
-- =========================================

-- 36. Assign Membership_Status

SELECT
    M.member_id,
    M.name,
    CASE
        WHEN COUNT(T.transaction_id) > 0
        THEN 'Active'
        ELSE 'Inactive'
    END AS Membership_Status
FROM Members M
LEFT JOIN Transactions T
    ON M.member_id = T.member_id
    AND T.borrow_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
GROUP BY M.member_id, M.name;


-- 37. Categorize books based on publication year

SELECT
    book_id,
    title,
    published_date,
    CASE
        WHEN YEAR(published_date) > 2020
            THEN 'New Arrival'
        WHEN YEAR(published_date) < 2000
            THEN 'Classic'
        ELSE 'Regular'
    END AS book_category
FROM Books;





