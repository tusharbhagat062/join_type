
CREATE Table library (
    id INT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    published_year INT,
    genre VARCHAR(50)
);
select * from library

insert into library (id, title, author, published_year, genre) values
(1, 'To Kill a Mockingbird', 'Harper Lee', 1960, 'Fiction'),
(2, '1984', 'George Orwell', 1949, 'Dystopian'),
(3, 'The Great Gatsby', 'F. Scott Fitzgerald', 1925, 'Classic'),
(4, 'The Catcher in the Rye', 'J.D. Salinger', 1951, 'Fiction'),
(5, 'Moby', 'Herman Melville', 1851, 'Adventure'),
(6, 'Pride and Prejudice', 'Jane Austen', 1813, 'Romance'),
(7, 'War and Peace', 'Leo Tolstoy', 1869, 'Historical'),
(8, 'The Hobbit', 'J.R.R. Tolkien', 1937, 'Fantasy'),
(9, 'Ulysses', 'James Joyce', 1922, 'Modernist'),
(10, 'The Odyssey', 'Homer', -800, 'Epic');

create table book_loans (
    loan_id INT PRIMARY KEY,
    book_id INT,
    borrower_name VARCHAR(100) NOT NULL,
    loan_date DATE NOT NULL,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES library(id)
);

select * from book_loans

INSERT into book_loans (loan_id, book_id, borrower_name, loan_date, return_date) values
(1, 1, 'Alice Johnson', '2023-01-15', '2023-02-15'),
(2, 2, 'Bob Smith', '2023-01-20', NULL),
(3, 3, 'Charlie Brown', '2023-02-01', '2023-02-20'),
(4, 4, 'Diana Prince', '2023-02-10', NULL),
(5, 5, 'Ethan Hunt', '2023-03-05', NULL),
(6, 1, 'Fiona Glenanne', '2023-03-10', NULL),
(7, 6, 'George Costanza', '2023-03-15', NULL),
(8, 7, 'Hannah Baker', '2023-03-20', NULL),
(9, 8, 'Ian Malcolm', '2023-03-25', NULL),
(10, 9, 'Jack Sparrow', '2023-04-01', NULL);

select * from library as l
inner join book_loans as b
on l.id = b.book_id

select * from library as l
left join book_loans as b
on l.id = b.book_id

select * from library as l
right join book_loans as b
on l.id = b.book_id

select * from library as l
Full join book_loans as b
on l.id = b.book_id