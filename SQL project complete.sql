use project;
select * from books;
-- A query to find all books with a price_incl_tax greater than a certain value (e.g., $50).
select * from books where price_incl_tax > 50;
-- o	A query to list all books in a specific category, sorted by their price_excl_tax in descending order.
select * from  books where category='history' order by price_excl_tax desc;
-- o	A query to find books with 4 or more stars and an availability of 10 or less.
select * from books where stars >= 4 and availability <=10;
-- o	A query to find the total number of books and the average price for each category.
select count(title) as total_books, avg(price) as avgrage_price, category from books group by category;
-- o	A query to identify the top 5 most-reviewed books.
select title , num_reviews from  books order by num_reviews asc limit 5; 
-- o	A query to calculate the average stars rating for books in each category.
select avg(stars), category from books group by category;
-- o	A query to create a report showing book titles, price_incl_tax, and a calculated column named price_level
-- with values like 'Expensive' (if price > 40), 'Moderate' (if price between 20 and 40), and 'Affordable' (if price < 20).
SELECT title, price_incl_tax,
CASE
    WHEN price_incl_tax > 40 THEN 'Expensive'
    WHEN price_incl_tax >= 20 THEN 'Moderate'
    ELSE 'Affordable'
END AS price_level
FROM books;

-- o	A query to find the book with the highest price within each category.

-- select title ,max(price), category from books group by category;

SELECT title, category, price
FROM books
WHERE (category, price) IN (
    SELECT category, MAX(price)
    FROM books
    GROUP BY category
);


-- o	A query to calculate the percentage of books in each category out of the total number of books

SELECT 
    category,
    COUNT(*) AS total_books,
    (COUNT(*) * 100.0 / (SELECT COUNT(*) FROM books)) AS percentage_of_total
FROM books
GROUP BY category;

-- o	An UPDATE statement to change the tax and price_incl_tax for a specific book
UPDATE books
SET 
    tax = 5.00,
    price_incl_tax = 55.00
WHERE title = 'Python for Beginners';

-- o	A DELETE statement to remove a book that is no longer in stock (availability = 0).

DELETE FROM books
WHERE availability = 0;


-- A brief explanation of the proposed changes (e.g., adding a publisher table and a foreign key) and a CREATE TABLE statement for the new schema.

-- Categories Table
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

-- Publishers Table
CREATE TABLE publishers (
    publisher_id INT AUTO_INCREMENT PRIMARY KEY,
    publisher_name VARCHAR(150) NOT NULL,
    country VARCHAR(100)
);
create  TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    price_excl_tax DECIMAL(10,2),
    tax DECIMAL(10,2),
    price_incl_tax DECIMAL(10,2),
    stars INT,
    availability INT,
    number_of_reviews INT,
    category_id INT,
    publisher_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id),
    FOREIGN KEY (publisher_id) REFERENCES publishers(publisher_id)
);



