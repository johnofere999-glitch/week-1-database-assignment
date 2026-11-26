-- ============================================================================
-- Week 1 MySQL Assignment: Library Management System (library_db)
-- Author: Student Submission
-- Description: Creates a relational database for managing library members,
--              books, and book loans, populates sample records, and runs
--              verification queries.
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1. DATABASE CREATION & SELECTION
-- ----------------------------------------------------------------------------
-- Create the database with a meaningful name representing a Library System
CREATE DATABASE IF NOT EXISTS library_db;

-- Switch to the newly created database so all subsequent commands run inside it
USE library_db;


-- ----------------------------------------------------------------------------
-- 2. TABLE CREATION
-- ----------------------------------------------------------------------------
-- Create the 'members' table to store registered library patrons
CREATE TABLE IF NOT EXISTS members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,         -- Unique ID for each member
    full_name VARCHAR(100) NOT NULL,                  -- Member's full name (required)
    email VARCHAR(120) NOT NULL UNIQUE,               -- Unique email address for contact
    phone VARCHAR(25),                                -- Optional contact phone number
    joined_date DATE NOT NULL DEFAULT (CURRENT_DATE)  -- Date the member joined
);

-- Create the 'books' table to store the library's book catalog and inventory
CREATE TABLE IF NOT EXISTS books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,           -- Unique ID for each book
    title VARCHAR(180) NOT NULL,                      -- Title of the book (required)
    author VARCHAR(120) NOT NULL,                     -- Author of the book (required)
    isbn VARCHAR(20) UNIQUE,                          -- Unique International Standard Book Number
    published_year YEAR,                              -- Year the book was published
    copies_available INT NOT NULL DEFAULT 1           -- Current number of copies in stock
        CHECK (copies_available >= 0)                 -- Prevent negative inventory counts
);

-- Create the 'loans' table to track which member borrowed which book and when
CREATE TABLE IF NOT EXISTS loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,           -- Unique ID for each loan transaction
    member_id INT NOT NULL,                           -- References the borrowing member
    book_id INT NOT NULL,                             -- References the borrowed book
    loan_date DATE NOT NULL DEFAULT (CURRENT_DATE),   -- Date the book was borrowed
    due_date DATE NOT NULL,                           -- Date the book is due to be returned
    returned_date DATE NULL,                          -- Actual return date (NULL if still out)

    -- Link member_id to the members table; delete loans if member is removed
    CONSTRAINT fk_loans_member
        FOREIGN KEY (member_id) REFERENCES members(member_id)
        ON DELETE CASCADE,

    -- Link book_id to the books table; prevent deleting a book with loan history
    CONSTRAINT fk_loans_book
        FOREIGN KEY (book_id) REFERENCES books(book_id)
        ON DELETE RESTRICT
);


-- ----------------------------------------------------------------------------
-- 3. INSERT SAMPLE DATA
-- ----------------------------------------------------------------------------
-- Add three sample library members
INSERT INTO members (full_name, email, phone, joined_date) VALUES
    ('Amina Hassan', 'amina.hassan@example.com', '+254712000111', '2026-10-01'),
    ('David Ochieng', 'david.ochieng@example.com', '+254723000222', '2026-10-12'),
    ('Grace Wanjiku', 'grace.wanjiku@example.com', '+254734000333', '2026-11-02');

-- Add three sample books to the catalog
INSERT INTO books (title, author, isbn, published_year, copies_available) VALUES
    ('Clean Code', 'Robert C. Martin', '9780132350884', 2008, 3),
    ('Database Systems', 'Carlos Coronel', '9781337627900', 2018, 2),
    ('Introduction to Algorithms', 'Thomas H. Cormen', '9780262046305', 2022, 4);

-- Record three sample book loans (one returned, two currently active)
INSERT INTO loans (member_id, book_id, loan_date, due_date, returned_date) VALUES
    (1, 1, '2026-11-05', '2026-11-19', '2026-11-16'),
    (2, 2, '2026-11-10', '2026-11-24', NULL),
    (3, 3, '2026-11-15', '2026-11-29', NULL);


-- ----------------------------------------------------------------------------
-- 4. UPDATE & VERIFICATION QUERIES
-- ----------------------------------------------------------------------------
-- Decrease available copies for 'Database Systems' (book_id = 2) after lending
UPDATE books
SET copies_available = copies_available - 1
WHERE book_id = 2 AND copies_available > 0;

-- Verify that all tables were created and populated properly
SHOW TABLES;

-- Join members, books, and loans to display a readable loan summary report
SELECT
    l.loan_id,
    m.full_name AS borrower,
    b.title AS book_title,
    l.loan_date,
    l.due_date,
    COALESCE(CAST(l.returned_date AS CHAR), 'Not Returned') AS return_status
FROM loans l
JOIN members m ON l.member_id = m.member_id
JOIN books b ON l.book_id = b.book_id
ORDER BY l.loan_id;
