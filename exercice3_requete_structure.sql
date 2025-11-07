CREATE DATABASE IF NOT EXISTS quizz CHARSET utf8mb4;
USE quizz; 

CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    firstname VARCHAR(50) NOT NULL,
    lastname VARCHAR(50) NOT NULL,
    email VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    roles VARCHAR(255),
    avatar VARCHAR(255)
) ENGINE=InnoDB;


CREATE TABLE IF NOT EXISTS quizz (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    img VARCHAR(255)
) ENGINE=InnoDB;


CREATE TABLE IF NOT EXISTS category (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    title VARCHAR(50) NOT NULL
) ENGINE=InnoDB;


CREATE TABLE IF NOT EXISTS question (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    title VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    img VARCHAR(255),
    multiple INT
) ENGINE=InnoDB;


CREATE TABLE IF NOT EXISTS answer (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    `text` VARCHAR(100) NOT NULL,
    valid BOOLEAN NOT NULL,
    answer_point INT,
    question_id INT NOT NULL
) ENGINE=InnoDB;


CREATE TABLE IF NOT EXISTS played (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    sucessfull BOOLEAN,
    create_at DATETIME NOT NULL,
    user_id INT NOT NULL,
    quizz_id INT NOT NULL,
    question_id INT NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS quizz_category (
    quizz_id INT NOT NULL,
    category_id INT NOT NULL,
    PRIMARY KEY (quizz_id, category_id)
) ENGINE=InnoDB;


CREATE TABLE IF NOT EXISTS quizz_question (
    quizz_id INT NOT NULL,
    question_id INT NOT NULL,
    PRIMARY KEY (quizz_id, question_id)
) ENGINE=InnoDB;


CREATE TABLE IF NOT EXISTS played_answer (
    played_id INT NOT NULL,
    answer_id INT NOT NULL,
    PRIMARY KEY (played_id, answer_id)
) ENGINE=InnoDB;


ALTER TABLE answer
ADD CONSTRAINT fk_answer_question
FOREIGN KEY (question_id)
REFERENCES question(id)
ON DELETE CASCADE;


ALTER TABLE played
ADD CONSTRAINT fk_played_user
FOREIGN KEY (user_id)
REFERENCES users(id)
ON DELETE CASCADE;


ALTER TABLE played
ADD CONSTRAINT fk_played_quizz
FOREIGN KEY (quizz_id)
REFERENCES quizz(id)
ON DELETE CASCADE;


ALTER TABLE played
ADD CONSTRAINT fk_played_question
FOREIGN KEY (question_id)
REFERENCES question(id)
ON DELETE CASCADE;


ALTER TABLE quizz_category
ADD CONSTRAINT fk_quizzcat_quizz
FOREIGN KEY (quizz_id)
REFERENCES quizz(id)
ON DELETE CASCADE;

ALTER TABLE quizz_category
ADD CONSTRAINT fk_quizzcat_category
FOREIGN KEY (category_id)
REFERENCES category(id)
ON DELETE CASCADE;


ALTER TABLE quizz_question
ADD CONSTRAINT fk_quizzquest_quizz
FOREIGN KEY (quizz_id)
REFERENCES quizz(id)
ON DELETE CASCADE;

ALTER TABLE quizz_question
ADD CONSTRAINT fk_quizzquest_question
FOREIGN KEY (question_id)
REFERENCES question(id)
ON DELETE CASCADE;


ALTER TABLE played_answer
ADD CONSTRAINT fk_playedanswer_played
FOREIGN KEY (played_id)
REFERENCES played(id)
ON DELETE CASCADE;

ALTER TABLE played_answer
ADD CONSTRAINT fk_playedanswer_answer
FOREIGN KEY (answer_id)
REFERENCES answer(id)
ON DELETE CASCADE;
