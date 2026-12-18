-- Create Books Table
CREATE TABLE books (
  book_id INT PRIMARY KEY,
  title VARCHAR(100),
  author VARCHAR(100),
  available VARCHAR(10)
);

-- Create Members Table
CREATE TABLE members (
  member_id INT PRIMARY KEY,
  name VARCHAR(100),
  course VARCHAR(50)
);

-- Insert Sample Books
INSERT INTO books VALUES (1, 'Python Basics', 'A. Sharma', 'Yes');
INSERT INTO books VALUES (2, 'DBMS Concepts', 'R. Verma', 'No');
INSERT INTO books VALUES (3, 'HTML Guide', 'P. Singh', 'Yes');

-- Insert Sample Members
INSERT INTO members VALUES (101, 'Nikita Gehlot', 'B.Sc IT');
INSERT INTO members VALUES (102, 'Rahul Patil', 'B.Sc IT');

-- Find Available Books
SELECT title, author FROM books WHERE available = 'Yes';

-- Find Who Took Which Book
SELECT members.name, books.title FROM members, books WHERE books.available = 'No';

-- Count Total Books
SELECT COUNT(*) AS Total_Books FROM books;
