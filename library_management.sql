-- Create Database
CREATE DATABASE LibraryManagement;
USE LibraryManagement;

-- Table: Books
CREATE TABLE Books (
    BookID INT PRIMARY KEY AUTO_INCREMENT,
    Title VARCHAR(100) NOT NULL,
    Author VARCHAR(100),
    Genre VARCHAR(50),
    PublishedYear INT,
    AvailableCopies INT DEFAULT 1
);

-- Table: Members
CREATE TABLE Members (
    MemberID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15),
    JoinDate DATE DEFAULT CURRENT_DATE
);

-- Table: BorrowedBooks
CREATE TABLE BorrowedBooks (
    BorrowID INT PRIMARY KEY AUTO_INCREMENT,
    MemberID INT,
    BookID INT,
    BorrowDate DATE DEFAULT CURRENT_DATE,
    ReturnDate DATE,
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

-- Insert sample books
INSERT INTO Books (Title, Author, Genre, PublishedYear, AvailableCopies) VALUES
('The Great Gatsby', 'F. Scott Fitzgerald', 'Fiction', 1925, 3),
('To Kill a Mockingbird', 'Harper Lee', 'Fiction', 1960, 2),
('1984', 'George Orwell', 'Dystopian', 1949, 5);

-- Insert sample members
INSERT INTO Members (Name, Email, Phone) VALUES
('John Doe', 'john@example.com', '9876543210'),
('Jane Smith', 'jane@example.com', '9123456780');

-- Borrow a book
INSERT INTO BorrowedBooks (MemberID, BookID, BorrowDate) VALUES
(1, 2, '2025-08-01'),
(2, 1, '2025-08-05');

-- Update available copies after borrowing
UPDATE Books SET AvailableCopies = AvailableCopies - 1 WHERE BookID = 2;
UPDATE Books SET AvailableCopies = AvailableCopies - 1 WHERE BookID = 1;

-- Query: List all books
SELECT * FROM Books;

-- Query: View all borrowed books with member names
SELECT b.BorrowID, m.Name AS MemberName, bk.Title AS BookTitle, b.BorrowDate, b.ReturnDate
FROM BorrowedBooks b
JOIN Members m ON b.MemberID = m.MemberID
JOIN Books bk ON b.BookID = bk.BookID;

-- Query: Books borrowed by 'John Doe'
SELECT bk.Title
FROM BorrowedBooks b
JOIN Members m ON b.MemberID = m.MemberID
JOIN Books bk ON b.BookID = bk.BookID
WHERE m.Name = 'John Doe';

-- Query: Return a book
UPDATE BorrowedBooks SET ReturnDate = '2025-08-10' WHERE BorrowID = 1;
UPDATE Books SET AvailableCopies = AvailableCopies + 1 WHERE BookID = 2;
