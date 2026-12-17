
INSERT INTO members (first_name, last_name, email, telephone, date_of_registration, status_, test)
VALUES
    ('Youssef', 'El Amrani', 'youssef.elamrani@example.com', '+212600112233', '2026-01-15', 'active', 10),
    ('Salma', 'Bennani', 'salma.bennani@example.com', '+212600445566', '2026-02-20', 'enabled', NULL);

INSERT INTO books (title, author, isbn, realase_date, copies_number)
VALUES
    ('Clean Code', 'Robert C. Martin', '978-0132350884', '2008-08-01', 5),
    ('Database Internals', 'Alex Petrov', '978-1492040347', '2019-10-15', 3);

INSERT INTO categories (label, description)
VALUES
    ('Programming', 'Software engineering, architecture, and clean code'),
    ('Databases', 'Storage engines, relational design, and distributed data');

INSERT INTO ready (member_id, book_id, realase_date, return_date)
VALUES
    (1, 1, '2026-12-01', '2026-12-15'),
    (2, 2, '2026-12-10', NULL);

INSERT INTO catgbook (categorie_id, book_id)
VALUES
    (1, 1),
    (2, 2),
    (1, 2);


SELECT *
FROM members;

SELECT id, first_name, last_name, email, status_
FROM members
WHERE id = 1;

SELECT
    books.id,
    books.title,
    books.author,
    books.copies_number,
    categories.label AS category
FROM books
LEFT JOIN catgbook
    ON books.id = catgbook.book_id
LEFT JOIN categories
    ON catgbook.categorie_id = categories.id;

SELECT
    ready.id AS loan_id,
    members.first_name,
    members.last_name,
    books.title,
    ready.realase_date,
    ready.return_date
FROM ready
JOIN members
    ON ready.member_id = members.id
JOIN books
    ON ready.book_id = books.id
WHERE ready.return_date IS NULL;


UPDATE members
SET status_ = 'enabled',
    telephone = '+212600998877'
WHERE id = 1;

UPDATE books
SET copies_number = copies_number - 1
WHERE id = 1
AND copies_number > 0;

UPDATE ready
SET return_date = '2026-12-17'
WHERE id = 1;

UPDATE categories
SET description = 'Clean architecture, refactoring, and software craftsmanship'
WHERE id = 1;


DELETE FROM catgbook
WHERE categorie_id = 1
AND book_id = 2;

DELETE FROM ready
WHERE id = 2;

DELETE FROM books
WHERE id = 2;

DELETE FROM members
WHERE id = 2;
