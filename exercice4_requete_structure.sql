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


