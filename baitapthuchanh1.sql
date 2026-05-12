CREATE DATABASE baitapthuchanh1_db;

USE baitapthuchanh1_db;

CREATE TABLE Persons(
	personId INT NOT NULL PRIMARY KEY,
    lastName VARCHAR(255) NOT NULL,
    firstName VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE,
    address VARCHAR(255) NULL,
    city VARCHAR(255)
);

INSERT INTO Persons (personId, lastName, firstName, email, address, city)
VALUES
(1, 'Nguyen', 'An', 'an@gmail.com', '123 Le Loi', 'HCM'),
(2, 'Tran', 'Binh', 'binh@gmail.com', '45 Nguyen Trai', 'Hanoi'),
(3, 'Le', 'Chi', 'chi@gmail.com', NULL, 'Da Nang');

DELIMITER \\
CREATE PROCEDURE get_all_person()
BEGIN
		SELECT * FROM Persons;
END \\
DELIMITER ;

CALL get_all_person();

DELIMITER \\
CREATE PROCEDURE insert_person
(id_in INT, last_name_in VARCHAR(255), first_name_in VARCHAR(255), email_in VARCHAR(100))

BEGIN
	INSERT INTO Persons(personId,lastName,firstName,email)
    VALUES(id_in,last_name_in,first_name_in,email_in);
END \\
DELIMITER ;

CALL insert_person(10,'Lê','Hoàng', 'hoangle@gmail.com');