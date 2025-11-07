CREATE DATABASE IF NOT EXISTS appbook CHARSET utf8mb4;
USE appbook; 

CREATE TABLE author (
    id_author INT PRIMARY KEY,
    firstname VARCHAR(50),
    lastname VARCHAR(50),
    pseudo VARCHAR(50)
)ENGINE=InnoDB;

CREATE TABLE book_account (
    id_book INT,
    id_account INT,
    PRIMARY KEY (id_book, id_account)
)ENGINE=InnoDB;
CREATE TABLE book (
    id_book INT PRIMARY KEY,
    title VARCHAR(50),
    description VARCHAR(255),
    publication_date DATE,
    cover VARCHAR(255),
    id_author INT
)ENGINE=InnoDB;

CREATE TABLE category (
    id_category INT PRIMARY KEY,
    category_name VARCHAR(50)
)ENGINE=InnoDB;

CREATE TABLE commentary (
    id_commentary INT PRIMARY KEY,
    content VARCHAR(255),
    created_at DATETIME,
    enabled BOOLEAN,
    id_account INT,
    id_book INT
)ENGINE=InnoDB;

CREATE TABLE book_category (
    id_book INT,
    id_category INT,
    PRIMARY KEY (id_book, id_category)
)ENGINE=InnoDB;

CREATE TABLE account (
    id_account INT PRIMARY KEY,
    firstname VARCHAR(50),
    lastname VARCHAR(50),
    email VARCHAR(50) UNIQUE,
    `password` VARCHAR(100),
    created_at DATETIME,
    `status` BOOLEAN
    )ENGINE=InnoDB;
    
    
ALTER TABLE book
ADD COLUMN back_cover VARCHAR(255) NULL;

ALTER TABLE book
ADD CONSTRAINT fk_book_author
FOREIGN KEY (id_author) 
REFERENCES author(id_author)
ON DELETE CASCADE;

ALTER TABLE book
MODIFY COLUMN publication_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE commentary
ADD CONSTRAINT fk_commentary_account
FOREIGN KEY (id_account) 
REFERENCES  `account`(id_account)
ON DELETE CASCADE;

ALTER TABLE commentary
ADD COLUMN note INT NOT NULL DEFAULT 0;

ALTER TABLE commentary
ADD CONSTRAINT fk_commentary_book
FOREIGN KEY (id_book) 
REFERENCES book(id_book)
ON DELETE CASCADE;

ALTER TABLE book_category
ADD CONSTRAINT fk_book_category_book
FOREIGN KEY (id_book) 
REFERENCES book(id_book);

ALTER TABLE book_category
ADD CONSTRAINT fk_book_category_category
FOREIGN KEY (id_category) 
REFERENCES category(id_category);

ALTER TABLE book_account
ADD CONSTRAINT fk_book_account_book
FOREIGN KEY (id_book) 
REFERENCES book(id_book);

ALTER TABLE book_account
ADD CONSTRAINT fk_book_account_account
FOREIGN KEY (id_account) 
REFERENCES `account`(id_account);

ALTER TABLE account
ADD COLUMN account_img VARCHAR(255) NOT NULL DEFAULT 'default.png';



