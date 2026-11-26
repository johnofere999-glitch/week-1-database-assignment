Week 1 Database Assignment: Library Management System (library_db)

Overview

This repository contains my Week 1 MySQL assignment, demonstrating how to create, populate, update, and query a relational database using MySQL Workbench and the Terminal.

The project implements a Library Management System (library_db) that tracks registered library members, book inventory, and book borrowing/return records.

Repository Structure

week-1-database-assignment/
├── answer.sql
└── README.md


Database Schema

The library_db database consists of three related tables:

members — Stores library member details (member_id, full_name, email, phone, joined_date).

books — Stores book catalog and stock information (book_id, title, author, isbn, published_year, copies_available).

loans — Tracks borrowing activity using foreign keys referencing members and books (loan_id, member_id, book_id, loan_date, due_date, returned_date).

How to Run answer.sql

Option 1: Using the Terminal

Clone this repository:

git clone https://github.com/<your-username>/week-1-database-assignment.git
cd week-1-database-assignment


Execute the SQL script in MySQL:

mysql -u root -p < answer.sql


Option 2: Using MySQL Workbench

Open MySQL Workbench and connect to your local MySQL server.

Go to File > Open SQL Script... and select answer.sql.

Click the Execute (lightning bolt) icon to run the script.

SQL Operations Covered

Creating and selecting a database (CREATE DATABASE, USE)

Defining tables with primary keys, foreign keys, UNIQUE, NOT NULL, DEFAULT, and CHECK constraints (CREATE TABLE)

Inserting initial records (INSERT INTO)

Updating stock counts (UPDATE)

Querying relational data across tables (SELECT, JOIN, ORDER BY)
