-- 1.1) Створити схему і перейти в неї
CREATE SCHEMA IF NOT EXISTS `LibraryManagement` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;

USE `LibraryManagement`;

-- 1.2) Таблиця authors
CREATE TABLE IF NOT EXISTS authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    author_name VARCHAR(255) NOT NULL
) ENGINE = InnoDB;

-- 1.3) Таблиця genres
CREATE TABLE IF NOT EXISTS genres (
    genre_id INT AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(100) NOT NULL,
    UNIQUE KEY uq_genre_name (genre_name)
) ENGINE = InnoDB;

-- 1.4) Таблиця books
CREATE TABLE IF NOT EXISTS books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    publication_year YEAR,
    author_id INT NOT NULL,
    genre_id INT NOT NULL,
    CONSTRAINT fk_books_author FOREIGN KEY (author_id) REFERENCES authors (author_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_books_genre FOREIGN KEY (genre_id) REFERENCES genres (genre_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    KEY ix_books_author (author_id),
    KEY ix_books_genre (genre_id)
) ENGINE = InnoDB;

-- 1.5) Таблиця users
CREATE TABLE IF NOT EXISTS users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    UNIQUE KEY uq_users_email (email)
) ENGINE = InnoDB;

-- 1.6) Таблиця borrowed_books
CREATE TABLE IF NOT EXISTS borrowed_books (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    user_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    return_date DATE NULL,
    CONSTRAINT fk_borrow_book FOREIGN KEY (book_id) REFERENCES books (book_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_borrow_user FOREIGN KEY (user_id) REFERENCES users (user_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    KEY ix_borrow_book (book_id),
    KEY ix_borrow_user (user_id),
    KEY ix_borrow_dates (borrow_date, return_date)
) ENGINE = InnoDB;