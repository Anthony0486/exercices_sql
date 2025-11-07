CREATE DATABASE IF NOT EXISTS quizzapp CHARSET=utf8mb4;
USE quizzapp;

-- CREATION DES TABLES :

CREATE TABLE IF NOT EXISTS quizz(
id_quizz INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
title_quizz VARCHAR(255) NOT NULL,
description_quizz TEXT NOT NULL,
img_quizz VARCHAR(255) NOT NULL
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS answer(
id_answer INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
text_answer VARCHAR(100) NOT NULL,
valid_answer BOOLEAN DEFAULT "0",
answer_point INT NOT NULL,
id_question INT 
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS question(
id_question INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
title_question VARCHAR(100) NOT NULL,
title_description VARCHAR(100) NOT NULL,
question_img VARCHAR(255) NOT NULL,
multiple INT 
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS users(
id_users INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
firstname VARCHAR(50) NOT NULL,
lastname VARCHAR(50) NOT NULL,
email VARCHAR(50) NOT NULL UNIQUE,
`password` VARCHAR(100) NOT NULL,
roles VARCHAR(255) NOT NULL,
avatar VARCHAR(255)
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS played(
id_played INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
successfull BOOLEAN DEFAULT "0",
create_at DATETIME NOT NULL,
id_users INT,
id_quizz INT,
id_question INT
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS categorie(
id_categorie INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
title_categorie VARCHAR(50)
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS quizz_categorie(
id_categorie INT,
id_quizz INT,
PRIMARY KEY (id_categorie, id_quizz)
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS quizz_question(
id_question INT,
id_quizz INT,
PRIMARY KEY (id_question, id_quizz)
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS played_answer(
id_answer INT,
id_played INT,
PRIMARY KEY (id_answer, id_played)
)ENGINE=InnoDB;

-- CONTRAINTES :

ALTER TABLE answer
ADD CONSTRAINT fk_to_answer_question
FOREIGN KEY(id_question)
REFERENCES question(id_question)
ON DELETE CASCADE; 

ALTER TABLE played
ADD CONSTRAINT fk_to_attached_users
FOREIGN KEY(id_users)
REFERENCES users(id_users)
ON DELETE CASCADE; 

ALTER TABLE played
ADD CONSTRAINT fk_to_played_question
FOREIGN KEY(id_question)
REFERENCES question(id_question)
ON DELETE CASCADE; 

ALTER TABLE played
ADD CONSTRAINT fk_to_assigned_quizz
FOREIGN KEY(id_quizz)
REFERENCES quizz(id_quizz); 

ALTER TABLE quizz_categorie
ADD CONSTRAINT fk_to_qualify_categorie
FOREIGN KEY(id_categorie)
REFERENCES categorie(id_categorie); 

ALTER TABLE quizz_categorie
ADD CONSTRAINT fk_to_qualify_quiz
FOREIGN KEY(id_quizz)
REFERENCES quizz(id_quizz); 

ALTER TABLE played_answer
ADD CONSTRAINT fk_to_answer_answer
FOREIGN KEY(id_answer)
REFERENCES answer(id_answer); 

ALTER TABLE quizz_question
ADD CONSTRAINT fk_to_contain_quiz
FOREIGN KEY(id_quizz)
REFERENCES played(id_quizz); 

ALTER TABLE quizz_question
ADD CONSTRAINT fk_to_contain_question
FOREIGN KEY(id_question)
REFERENCES question(id_question); 

