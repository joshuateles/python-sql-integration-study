CREATE DATABASE test_db;
USE test_db;

-- CREATE TABLES

CREATE TABLE students (
    studentID VARCHAR(10) PRIMARY KEY,
    firstName VARCHAR(50),
    lastName VARCHAR(50),
    phone VARCHAR(15),
    grade INT
);

CREATE TABLE registration (
    regID INT AUTO_INCREMENT PRIMARY KEY,
    studentID VARCHAR(10),
    tuitionBal DECIMAL(10, 2),
    FOREIGN KEY (studentID) REFERENCES students(studentID)
);

-- INSERT DATA

INSERT INTO students (studentID, firstName, lastName, phone, grade)
VALUES ('S101', 'Gabriella', 'Albescu', '(928) 523-6754', 12),
        ('S102', 'Andrei', 'Balan', '(928) 121-4311', 12),
        ('S103', 'Bogdan', 'Baciu', '(928) 090-2408', 12),
        ('S202', 'Elisa', 'Jones', '(928) 464-4124', 11),
        ('S208', 'James', 'Keller', '(928) 948-0550', 11);


INSERT INTO registration (regID, studentID, tuitionBal)
VALUES (1, 'S101', 5042.13),
        (2, 'S102', 500.00),
        (3, 'S103', 5213.47),
        (4, 'S202', 4303.91),
        (5, 'S208', 143.56);


