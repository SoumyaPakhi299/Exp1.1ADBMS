-- Create Authors table
CREATE TABLE Authors (
    author_id INT PRIMARY KEY,
    name VARCHAR(50),
    country VARCHAR(50)
);

-- Create Books table
CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    author_id INT,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);

-- Insert data into Authors
INSERT INTO Authors (author_id, name, country) VALUES
(1, 'Chetan Bhagat', 'India'),
(2, 'J.K. Rowling', 'United Kingdom'),
(3, 'George R.R. Martin', 'United States');

-- Insert data into Books
INSERT INTO Books (book_id, title, author_id) VALUES
(101, 'Five Point Someone', 1),
(102, 'Harry Potter and the Philosopher''s Stone', 2),
(103, 'A Game of Thrones', 3);

-- Retrieve list of book titles with author name and country
SELECT 
    Books.title AS Book_Title,
    Authors.name AS Author_Name,
    Authors.country AS Country
FROM 
    Books
INNER JOIN 
    Authors
ON 
    Books.author_id = Authors.author_id;
