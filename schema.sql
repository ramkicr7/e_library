CREATE DATABASE IF NOT EXISTS e_library;
USE e_library;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(100) UNIQUE NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE books (
  id INT AUTO_INCREMENT PRIMARY KEY,
  isbn VARCHAR(32) UNIQUE,
  title VARCHAR(500),
  authors TEXT,
  genre VARCHAR(200),
  description TEXT,
  publisher VARCHAR(255),
  published_date DATE,
  cover_url VARCHAR(1024),
  total_copies INT DEFAULT 1,
  available_copies INT DEFAULT 1,
  added_by INT,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE borrow_records (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  book_id INT NOT NULL,
  date_borrowed DATETIME DEFAULT CURRENT_TIMESTAMP,
  due_date DATETIME,
  date_returned DATETIME NULL,
  status ENUM('borrowed','returned','overdue') DEFAULT 'borrowed'
);

CREATE TABLE views (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NULL,
  book_id INT NOT NULL,
  timestamp DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE downloads (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NULL,
  book_id INT NOT NULL,
  timestamp DATETIME DEFAULT CURRENT_TIMESTAMP
);
