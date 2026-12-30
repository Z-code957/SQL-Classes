CREATE TABLE IF NOT EXISTS book (
    book_id INT PRIMARY KEY,
    title TEXT NOT NULL,
    genre TEXT NOT NULL,
    rating REAL NOT NULL,
    pages INT NOT NULL,
    pub_year INT NOT NULL
);

INSERT INTO book (book_id, title, genre, rating, pages, pub_year) VALUES
(1, 'Dragon Quest', 'Fantasy', 9.2, 312, 2021),
(2, 'Code Wizards', 'Science Fiction', 8.5, 280, 2020),
(3, 'Ocean Deep', 'Adventure', 7.8, 195, 2022),
(4, 'Star Rangers', 'Science Fiction', 9.5, 340, 2019),
(5, 'Forest Secrets', 'Fantasy', 8.1, 228, 2023),
(6, 'Robot City', 'Science Fiction', 7.2, 260, 2021),
(7, 'Time Jumpers', 'Adventure', 8.9, 175, 2022),
(8, 'Magic Academy', 'Fantasy', 9.0, 398, 2020);

SELECT * FROM book;

SELECT title, rating FROM book ORDER BY rating ASC;
SELECT title, rating FROM book ORDER BY rating DESC;
SELECT title, genre, rating FROM book ORDER BY genre ASC, rating DESC;

SELECT title, rating FROM book ORDER BY rating DESC LIMIT 3;
SELECT title, rating FROM book ORDER BY rating ASC LIMIT 5;

SELECT genre, COUNT(*) AS book_count FROM book GROUP BY genre;
SELECT genre, SUM(pages) AS total_pages, AVG(rating) AS average_rating FROM book GROUP BY genre;

SELECT genre, COUNT(*) AS book_count FROM book GROUP BY genre HAVING COUNT(*) > 2;
SELECT genre, AVG(rating) AS average_rating FROM book GROUP BY genre HAVING AVG(rating) >= 8.5;
