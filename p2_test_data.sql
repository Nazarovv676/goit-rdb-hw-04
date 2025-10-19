USE `LibraryManagement`;

INSERT INTO
    authors (author_name)
VALUES ('George Orwell'),
    ('Ursula K. Le Guin');

INSERT INTO
    genres (genre_name)
VALUES ('Dystopia'),
    ('Science Fiction');

INSERT INTO
    books (
        title,
        publication_year,
        author_id,
        genre_id
    )
VALUES (
        'Nineteen Eighty-Four',
        1949,
        1,
        1
    ),
    (
        'The Dispossessed',
        1974,
        2,
        2
    );

INSERT INTO
    users (username, email)
VALUES (
        'ivan_reader',
        'ivan@example.com'
    ),
    (
        'liza_reader',
        'liza@example.com'
    );

INSERT INTO
    borrowed_books (
        book_id,
        user_id,
        borrow_date,
        return_date
    )
VALUES (
        1,
        1,
        '2025-10-10',
        '2025-10-17'
    ),
    (2, 2, '2025-10-12', NULL);