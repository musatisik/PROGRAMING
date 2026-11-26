# Create CLIENTS table
CREATE TABLE IF NOT EXISTS CLIENTS (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    firstname VARCHAR(40) NOT NULL,
    lastname VARCHAR(60) NOT NULL,
    birthdate DATE NOT NULL,
    street VARCHAR(40) NOT NULL,
    housenum VARCHAR(10),
    postal VARCHAR(5),
    city VARCHAR(40) NOT NULL,
    username VARCHAR(20) NOT NULL,
    passwd VARCHAR(128) NOT NULL,
    email VARCHAR(255),
    phone VARCHAR(20)
);

# Create CERTIFICATES table
CREATE TABLE IF NOT EXISTS CERTIFICATES (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    clients_id INT UNSIGNED NOT NULL,
    certifkey VARCHAR(16) NOT NULL UNIQUE,
    CONSTRAINT fk_client
        FOREIGN KEY (clients_id) 
        REFERENCES CLIENTS(id)
        ON DELETE CASCADE
);

# Fill with dummy data
INSERT INTO CLIENTS (firstname, lastname, birthdate, street, housenum, postal, city, username, passwd, email, phone)
VALUES 
('Jan', 'Novák', '1985-05-12', 'Hlavní', '123/4', '11000', 'Praha', 'jnovak', 'hash_pwd_1', 'jan.novak@example.cz', '+420123456789'),
('Marie', 'Svobodová', '1992-11-23', 'Nádražní', '56', '60200', 'Brno', 'msvoboda', 'hash_pwd_2', 'marie.s@seznam.cz', '+420987654321');

INSERT INTO CERTIFICATES (clients_id, certifkey)
VALUES 
(1, 'A1B2-C3D4-E5F6'),
(1, 'G7H8-I9J0-K1L2'),
(2, 'M3N4-O5P6-Q7R8');