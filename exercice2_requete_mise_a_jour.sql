CREATE DATABASE IF NOT EXISTS bookcollection CHARSET=utf8mb4;
USE bookcollection;

-- CREATION DES TABLES :

CREATE TABLE IF NOT EXISTS `account`(
id_account INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
firstname VARCHAR(50) NOT NULL,
lastname VARCHAR(50) NOT NULL,
email VARCHAR(50) NOT NULL UNIQUE,
`password` VARCHAR(100) NOT NULL,
created_at  DATETIME NOT NULL,
`status` BOOLEAN DEFAULT "0"
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS author(
id_author INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
firstname_author VARCHAR(50) NOT NULL,
lastname_author VARCHAR(50) NOT NULL,
pseudo VARCHAR(50) NOT NULL
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS book(
id_book INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
title_book VARCHAR(50) NOT NULL,
`description` VARCHAR(255) NOT NULL,
publication_date DATE NOT NULL,
cover VARCHAR(255) NOT NULL,
id_author INT
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS commentary(
id_commentary INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
content VARCHAR(255) NOT NULL,
created_at  DATETIME NOT NULL,
enabled BOOLEAN DEFAULT "0",
id_account INT,
id_book INT
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS category(
id_category INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
category_name VARCHAR(50) NOT NULL
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS book_category(
id_book INT,
id_category INT,
PRIMARY KEY (id_book, id_category)
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS book_account(
id_book INT,
id_account INT,
PRIMARY KEY (id_book, id_account)
)ENGINE=InnoDB;

-- CONTRAINTES :

ALTER TABLE book
ADD CONSTRAINT fk_writte_author
FOREIGN KEY(id_author)
REFERENCES author(id_author)
ON DELETE CASCADE; 

ALTER TABLE commentary
ADD CONSTRAINT fk_add_book
FOREIGN KEY(id_book)
REFERENCES book(id_book)
ON DELETE CASCADE; 

ALTER TABLE commentary
ADD CONSTRAINT fk_post_account
FOREIGN KEY(id_account)
REFERENCES `account`(id_account)
ON DELETE CASCADE; 

ALTER TABLE book_account
ADD CONSTRAINT fk_possess_account
FOREIGN KEY(id_account)
REFERENCES `account`(id_account);

ALTER TABLE book_account
ADD CONSTRAINT fk_possess_book
FOREIGN KEY(id_book)
REFERENCES book(id_book);
 
ALTER TABLE book_category
ADD CONSTRAINT fk_detailed_book
FOREIGN KEY(id_book)
REFERENCES book(id_book);
 
ALTER TABLE book_category
ADD CONSTRAINT fk_detailed_category
FOREIGN KEY(id_category)
REFERENCES category(id_category);

-- MODIFICATIONS DE TABLES :

ALTER TABLE `account`
ADD COLUMN account_img VARCHAR(255) DEFAULT "defaultpng" NOT NULL;
ALTER TABLE book
ADD COLUMN back_cover VARCHAR(255) NULL;
ALTER TABLE commentary
ADD COLUMN note INT DEFAULT "0" NOT NULL;
ALTER TABLE book
MODIFY COLUMN publication_date DATETIME DEFAULT (CURRENT_TIMESTAMP) NOT NULL;

-- MISE A JOUR DE TABLES :

INSERT INTO category(category_name) VALUES 
('Fantasy'),
('Horreur'),
('Policier'),
('Biographie'),
('Science-fiction');

INSERT INTO account(firstname, lastname, email, `password`, created_at) VALUES 
('Anthony','Pruniere','anthony.pruniere1@gmail.com','1234', NOW()),
('Robert','Redford','robert.redford@gmail.com','1234', NOW()),
('Alain','Deloin','alain.deloin@gmail.com','1234', NOW());

INSERT INTO author(firstname_author, lastname_author, pseudo) VALUES 
('Alain', 'Weber', 'Al'),
('Guillaume', 'Mussot', 'Guigui'),
('John', 'Tolkien', 'JRRT'),
('Maxime', 'Chattam', 'Max'),
('Jane', 'Rolling', 'JKR');

INSERT INTO book(title_book, `description`, cover) VALUES 
('Harry Potter 1', 'Roman fantastique sur la magie', './assets/img'),
('Harry Potter 2', 'Roman fantastique sur la magie', './assets/img'),
('Harry Potter 3', 'Roman fantastique sur la magie', './assets/img'),
('Harry Potter 4', 'Roman fantastique sur la magie', './assets/img'),
('Harry Potter 5', 'Roman fantastique sur la magie', './assets/img'),
('Harry Potter 6', 'Roman fantastique sur la magie', './assets/img'),
('Harry Potter 7', 'Roman fantastique sur la magie', './assets/img'),
('Harry Potter 8', 'Roman fantastique sur la magie', './assets/img'),
('Harry Potter 9', 'Roman fantastique sur la magie', './assets/img'),
('Harry Potter 10', 'Roman fantastique sur la magie', './assets/img'),
('Harry Potter 11', 'Roman fantastique sur la magie', './assets/img'),
('Harry Potter 12', 'Roman fantastique sur la magie', './assets/img'),
('Harry Potter 13', 'Roman fantastique sur la magie', './assets/img'),
('Harry Potter 14', 'Roman fantastique sur la magie', './assets/img'),
('Harry Potter 15', 'Roman fantastique sur la magie', './assets/img');

INSERT INTO book_category(id_book, id_category) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(14, 1),
(15, 1);

INSERT INTO book_account(id_book, id_account) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 2),
(7, 2),
(8, 2),
(9, 2),
(10, 2),
(11, 3),
(12, 3),
(13, 3),
(14, 3),
(15, 3);

INSERT INTO commentary(content, created_at, id_account, id_book) VALUES
('excellente aventure', NOW(), (1), (1)),
('histoire longue à demarrer', NOW(), (1), (2)),
('Fin innatendue', NOW(), (2), (3)),
('Scénario qui nous tiens en haleine', NOW(), (2), (4)),
('Vivement la suite', NOW(), (3), (14)),
('Dénouement décevent', NOW(), (3), (15));

-- UPDATE des tables :

UPDATE `account` SET `status`= "1";

UPDATE `account` SET `password` = md5("12345") WHERE email = 'anthony.pruniere1@gmail.com';
UPDATE `account` SET `password` = md5("12345") WHERE email = 'robert.redford@gmail.com';
UPDATE `account` SET `password` = md5("12345") WHERE email = 'alain.deloin@gmail.com';

UPDATE author SET pseudo = 'aweber' WHERE lastname_author = 'Weber';
UPDATE author SET pseudo = 'gmusso' WHERE lastname_author = 'Musso';
UPDATE author SET pseudo = 'jtolkien' WHERE lastname_author = 'Tolkien';
UPDATE author SET pseudo = 'mchattam' WHERE lastname_author = 'Chattam';
UPDATE author SET pseudo = 'jrolling' WHERE lastname_author = 'Rolling';

UPDATE `account` SET created_at = created_at + INTERVAL '1' YEAR;

UPDATE book SET cover = "update_cover" WHERE title_book BETWEEN "a" AND "m";

UPDATE author SET lastname_author = UPPER(lastname_author);


