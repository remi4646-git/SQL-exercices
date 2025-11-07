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



INSERT INTO category (id_category, category_name) VALUES
(1, 'Science-Fiction'),
(2, 'Romance'),
(3, 'Thriller'),
(4, 'Fantasy'),
(5, 'Histoire');


INSERT INTO account (id_account, firstname, lastname, email, `password`, created_at, `status`, account_img) VALUES
(1, 'Alice', 'Dupont', 'alice.dupont@email.com', 'pass123', NOW(), TRUE, 'alice.png'),
(2, 'Bob', 'Martin', 'bob.martin@email.com', 'pass456', NOW(), TRUE, 'bob.png'),
(3, 'Claire', 'Durand', 'claire.durand@email.com', 'pass789', NOW(), TRUE, 'claire.png');


INSERT INTO author (id_author, firstname, lastname, pseudo) VALUES
(1, 'Isaac', 'Asimov', 'asimov'),
(2, 'J.K.', 'Rowling', 'rowling'),
(3, 'Stephen', 'King', 'sking'),
(4, 'Victor', 'Hugo', 'vhugo'),
(5, 'George', 'Orwell', 'gorwell');

INSERT INTO book (id_book, id_author, title) VALUES
(1, 1, 'Fondation'),
(2, 1, 'Les Robots'),
(3, 2, 'Harry Potter à l\'école des sorciers'),
(4, 2, 'Harry Potter et la Chambre des secrets'),
(5, 2, 'Harry Potter et le Prisonnier d\'Azkaban'),
(6, 3, 'Ça'),
(7, 3, 'Shining'),
(8, 3, 'Misery'),
(9, 4, 'Les Misérables'),
(10, 4, 'Notre-Dame de Paris'),
(11, 5, '1984'),
(12, 5, 'La Ferme des animaux'),
(13, 4, 'L\'Homme qui rit'),
(14, 1, 'Les Cavernes d\'Acier'),
(15, 5, 'Animal Machine');


INSERT INTO commentary (id_commentary, content, id_account, id_book, note) VALUES
-- Alice
(1, 'Super livre !', 1, 1, 5),
(2, 'J\'ai bien aimé.', 1, 3, 4),

-- Bob
(3, 'Très intéressant.', 2, 2, 4),
(4, 'Un classique à lire.', 2, 4, 5),

-- Claire
(5, 'Histoire passionnante.', 3, 5, 5),
(6, 'Un peu long à mon goût.', 3, 7, 3);

UPDATE account
SET `status` = TRUE;

UPDATE account
SET `password` = MD5(`password`);

UPDATE author
SET lastname = UPPER(lastname);



DELETE FROM commentary
WHERE id_account BETWEEN 1 AND 2;


DELETE FROM category
WHERE UPPER(category_name) BETWEEN 'A' AND 'P';


DELETE FROM book
WHERE publication_date < '1900-01-01';


DELETE FROM `account`
WHERE id_account = 1;





