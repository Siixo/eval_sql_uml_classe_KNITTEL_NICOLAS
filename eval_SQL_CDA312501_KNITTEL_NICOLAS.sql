CREATE DATABASE IF NOT EXISTS books;
USE books;

CREATE TABLE IF NOT EXISTS users (
    id_users INT AUTO_INCREMENT PRIMARY KEY,
    firstname VARCHAR(50) NOT NULL,
    lastname VARCHAR(50) NOT NULL,
    email VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS category (
    id_category INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS book (
    id_book INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(50) NOT NULL,
    description TEXT NOT NULL,
    publication_date DATE,
    author VARCHAR(50),
    id_category INT,
    id_users INT,
    CONSTRAINT fk_book_category
        FOREIGN KEY (id_category)
        REFERENCES category(id_category)
        ON DELETE SET NULL,
    CONSTRAINT fk_book_users
        FOREIGN KEY (id_users)
        REFERENCES users(id_users)
        ON DELETE CASCADE
) ENGINE=InnoDB;

ALTER TABLE users
ADD CONSTRAINT check_firstname_length
CHECK (char_length(firstname) > 2);

ALTER TABLE users
ADD CONSTRAINT check_lastname_length
CHECK (char_length(lastname) > 2);

ALTER TABLE book
ADD CONSTRAINT check_title_length
CHECK (char_length(title) > 3);

ALTER TABLE book
ADD CONSTRAINT check_description_length
CHECK (CHAR_LENGTH(description) > 0 AND CHAR_LENGTH(description) < 500);

INSERT INTO category(name) VALUES
('Roman'),
('SF'),
('Fantastique'),
('Biopic'),
('Thriller');


--La liste des livres à été générée par IA 
INSERT INTO book (title, description, publication_date, author, id_category)
VALUES
('1984', 'Dystopian novel about surveillance and freedom.', '1949-06-08', 'George Orwell', 1),
('Dune', 'Epic science fiction saga.', '1965-08-01', 'Frank Herbert', 2),
('Harry Potter', 'A young wizard’s adventures.', '1997-06-26', 'J.K. Rowling', 3),
('Steve Jobs', 'Biography of Steve Jobs.', '2011-10-24', 'Walter Isaacson', 4),
('Gone Girl', 'Psychological thriller about a missing wife.', '2012-06-05', 'Gillian Flynn', 5),
('Le Petit Prince', 'Philosophical tale for children.', '1943-04-06', 'Antoine de Saint-Exupéry', 1),
('Foundation', 'Classic science fiction about a galactic empire.', '1951-01-01', 'Isaac Asimov', 2),
('Le Seigneur des Anneaux', 'Fantasy about the One Ring.', '1954-07-29', 'J.R.R. Tolkien', 3),
('Elon Musk', 'Biography of the entrepreneur.', '2015-05-19', 'Ashlee Vance', 4),
('Shutter Island', 'Thriller set on a mysterious island.', '2003-04-01', 'Dennis Lehane', 5),
('Madame Bovary', 'A woman’s tragic search for passion.', '1856-01-01', 'Gustave Flaubert', 1),
('Neuromancer', 'Cyberpunk science fiction.', '1984-07-01', 'William Gibson', 2),
('Eragon', 'Fantasy story about dragons.', '2003-08-26', 'Christopher Paolini', 3),
('The Imitation Game', 'Biography of Alan Turing.', '2014-09-01', 'Andrew Hodges', 4),
('The Girl with the Dragon Tattoo', 'Thriller involving a journalist and hacker.', '2005-08-01', 'Stieg Larsson', 5);

INSERT INTO users (firstname, lastname, email, password) VALUES
('Alice', 'Durand', 'alice.durand@mail.com', 'azerty123'),
('Bob', 'Martin', 'bob.martin@mail.com', 'azerty123'),
('Charlie', 'Dupont', 'charlie.dupont@mail.com', 'azerty123');

UPDATE book SET id_users = 1 WHERE id_book IN (1, 2, 3, 4, 5);
UPDATE book SET id_users = 2 WHERE id_book IN (6, 7, 8, 9, 10);
UPDATE book SET id_users = 3 WHERE id_book IN (11, 12, 13, 14, 15);

CREATE USER 'utilisateur'@'%' IDENTIFIED BY 'utilisateur';
CREATE USER 'admin'@'%' IDENTIFIED BY 'admin';

GRANT SELECT ON books.* TO 'utilisateur'@'%';
GRANT INSERT, UPDATE, DELETE ON books.book TO 'utilisateur'@'%';
GRANT INSERT, UPDATE, DELETE ON books.users TO 'utilisateur'@'%';

GRANT ALL PRIVILEGES
ON books.*
TO 'admin'@'%'
WITH GRANT OPTION;

FLUSH PRIVILEGES;

DELIMITER $$ 
CREATE PROCEDURE addUser(
	IN firstname_user VARCHAR(50),
    IN lastname_user VARCHAR(50),
    IN email_user VARCHAR(50),
    IN password_user VARCHAR(50)
)
BEGIN
IF( SELECT COUNT(*) FROM users WHERE email = email_user) = 0 THEN
	INSERT INTO users(firstname, lastname, email, password) VALUES
    (firstname_user, lastname_user, email_user, password_user);
    COMMIT;
else
	ROLLBACK;
    SIGNAL SQLSTATE '10000' SET MESSAGE_TEXT = "Utilisateur existe déjà";
END IF;
END
$$

SELECT id_users, firstname, lastname, email FROM users;

SELECT id_book, title, description, publication_date
FROM book
ORDER BY title ASC, publication_date ASC;


