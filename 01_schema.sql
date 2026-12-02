CREATE DATABASE IF NOT EXISTS booktrack;
USE booktrack;
-- Run once on a fresh database.
CREATE TABLE books (
 book_id INT PRIMARY KEY AUTO_INCREMENT,
 title VARCHAR(150) NOT NULL,
 author VARCHAR(100) NOT NULL,
 genre VARCHAR(50) NOT NULL,
 total_copies INT NOT NULL CHECK (total_copies > 0)
);
CREATE TABLE members (
 member_id INT PRIMARY KEY AUTO_INCREMENT,
 member_name VARCHAR(100) NOT NULL,
 join_date DATE NOT NULL
);
CREATE TABLE loans (
 loan_id INT PRIMARY KEY AUTO_INCREMENT,
 book_id INT NOT NULL,
 member_id INT NOT NULL,
 issue_date DATE NOT NULL,
 due_date DATE NOT NULL,
 return_date DATE,
 FOREIGN KEY (book_id) REFERENCES books(book_id),
 FOREIGN KEY (member_id) REFERENCES members(member_id),
 CHECK (due_date >= issue_date),
 CHECK (return_date IS NULL OR return_date >= issue_date)
);
CREATE TABLE reservations (
 reservation_id INT PRIMARY KEY AUTO_INCREMENT,
 book_id INT NOT NULL,
 member_id INT NOT NULL,
 request_date DATE NOT NULL,
 status ENUM('Waiting','Fulfilled','Cancelled') NOT NULL,
 FOREIGN KEY (book_id) REFERENCES books(book_id),
 FOREIGN KEY (member_id) REFERENCES members(member_id)
);
