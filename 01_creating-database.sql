CREATE DATABASE UniversityDB;
USE UniversityDB;
USE UniversityDB;
GO

-- department table

CREATE TABLE Department (
    department_id INT PRIMARY KEY IDENTITY(1,1),
    department_name VARCHAR(100) NOT NULL
);

--- Teacher
CREATE TABLE Teacher (
    teacher_id INT PRIMARY KEY IDENTITY(1,1),
    teacher_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Department(department_id)
);

-- Student
CREATE TABLE Student (
    student_id INT PRIMARY KEY IDENTITY(1,1),
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    date_of_birth DATE,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Department(department_id)
);


--Course
CREATE TABLE Course (
    course_id INT PRIMARY KEY IDENTITY(1,1),
    course_name VARCHAR(100) NOT NULL,
    credit_hours INT,
    department_id INT,
    teacher_id INT,
    FOREIGN KEY (department_id) REFERENCES Department(department_id),
    FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id)
);


-- Enrollment 
CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY IDENTITY(1,1),
    student_id INT,
    course_id INT,
    semester VARCHAR(20),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

-- Result
CREATE TABLE Result (
    result_id INT PRIMARY KEY IDENTITY(1,1),
    enrollment_id INT,
    marks INT,
    grade VARCHAR(2),
    FOREIGN KEY (enrollment_id) REFERENCES Enrollment(enrollment_id)
);


-- Fees
CREATE TABLE Fees (
    fee_id INT PRIMARY KEY IDENTITY(1,1),
    student_id INT,
    amount DECIMAL(10,2),
    payment_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (student_id) REFERENCES Student(student_id)
);

-- Insert Departments
INSERT INTO Department (department_name)
VALUES 
('Computer Science'),
('Business Administration'),
('Electrical Engineering');


-- Insert Teachers
INSERT INTO Teacher (teacher_name, email, department_id)
VALUES
('Ali Khan', 'ali@uni.edu', 1),
('Sara Ahmed', 'sara@uni.edu', 2),
('Usman Tariq', 'usman@uni.edu', 3);

-- Insert Students
INSERT INTO Student (student_name, email, date_of_birth, department_id)
VALUES
('Ahmed Raza', 'ahmed@uni.edu', '2002-05-10', 1),
('Fatima Noor', 'fatima@uni.edu', '2001-09-15', 2),
('Bilal Hussain', 'bilal@uni.edu', '2003-01-20', 1);

-- Insert Courses
INSERT INTO Course (course_name, credit_hours, department_id, teacher_id)
VALUES
('Database Systems', 3, 1, 1),
('Marketing Principles', 3, 2, 2),
('Circuit Analysis', 4, 3, 3);

-- Insert Enrollment
INSERT INTO Enrollment (student_id, course_id, semester)
VALUES
(1, 1, 'Fall 2025'),
(2, 2, 'Fall 2025'),
(3, 1, 'Fall 2025');

-- Insert Results
INSERT INTO Result (enrollment_id, marks, grade)
VALUES
(1, 85, 'A'),
(2, 78, 'B'),
(3, 90, 'A+');

-- Insert Fees
INSERT INTO Fees (student_id, amount, payment_date, status)
VALUES
(1, 50000, '2025-09-01', 'Paid'),
(2, 48000, '2025-09-02', 'Paid'),
(3, 50000, '2025-09-03', 'Pending');


-- inserting more data for quering 

INSERT INTO Teacher (teacher_name, email, department_id)
VALUES
('Dr. Ali Khan', 'ali@uni.edu', 1),
('Dr. Sara Ahmed', 'sara@uni.edu', 1),
('Dr. Usman Tariq', 'usman@uni.edu', 1);

INSERT INTO Course (course_name, credit_hours, department_id, teacher_id)
VALUES
('Database Systems', 3, 1, 1),
('Data Structures', 3, 1, 2),
('Operating Systems', 3, 1, 3),
('Computer Networks', 3, 1, 1),
('Software Engineering', 3, 1, 2),
('Artificial Intelligence', 3, 1, 3);

INSERT INTO Student (student_name, email, date_of_birth, department_id)
VALUES
('Ahmed Raza', 'ahmed@uni.edu', '2002-05-10', 1),
('Fatima Noor', 'fatima@uni.edu', '2001-09-15', 1),
('Bilal Hussain', 'bilal@uni.edu', '2003-01-20', 1);


INSERT INTO Enrollment (student_id, course_id, semester)
VALUES
-- Ahmed (student_id = 1)
(1,1,'Fall 2025'),
(1,2,'Fall 2025'),
(1,3,'Fall 2025'),
(1,4,'Fall 2025'),
(1,5,'Fall 2025'),
(1,6,'Fall 2025'),

-- Fatima (student_id = 2)
(2,1,'Fall 2025'),
(2,2,'Fall 2025'),
(2,3,'Fall 2025'),
(2,4,'Fall 2025'),
(2,5,'Fall 2025'),
(2,6,'Fall 2025'),

-- Bilal (student_id = 3)
(3,1,'Fall 2025'),
(3,2,'Fall 2025'),
(3,3,'Fall 2025'),
(3,4,'Fall 2025'),
(3,5,'Fall 2025'),
(3,6,'Fall 2025');


INSERT INTO Result (enrollment_id, marks, grade)
VALUES
-- Ahmed
(1,85,'A'),
(2,78,'B'),
(3,90,'A+'),
(4,88,'A'),
(5,76,'B'),
(6,92,'A+'),

-- Fatima
(7,70,'B'),
(8,82,'A'),
(9,75,'B'),
(10,80,'A'),
(11,68,'C'),
(12,85,'A'),

-- Bilal
(13,95,'A+'),
(14,89,'A'),
(15,91,'A+'),
(16,87,'A'),
(17,84,'A'),
(18,93,'A+');


INSERT INTO Fees (student_id, amount, payment_date, status)
VALUES
(1,50000,'2025-09-01','Paid'),
(1,50000,'2026-01-01','Pending'),

(2,50000,'2025-09-01','Paid'),
(2,50000,'2026-01-01','Paid'),

(3,50000,'2025-09-01','Pending'),
(3,50000,'2026-01-01','Pending');

