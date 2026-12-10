-- 1. Create a database named UNIVERSITY and switch to it
DROP DATABASE IF EXISTS UNIVERSITY;
CREATE DATABASE UNIVERSITY;
USE UNIVERSITY;

-- 2. Create the STUDENT table
CREATE TABLE STUDENT (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(100) NOT NULL,
    Date_of_Birth DATE,
    Gender VARCHAR(10),
    Email VARCHAR(100) UNIQUE,
    City VARCHAR(50)
);

-- 3. Create the COURSE table
CREATE TABLE COURSE (
    Course_ID VARCHAR(10) PRIMARY KEY,
    Course_Name VARCHAR(100) UNIQUE,
    Credits INT
);

-- 4. Create the ENROLLMENT table with composite PK and FKs
CREATE TABLE ENROLLMENT (
    Student_ID INT,
    Course_ID VARCHAR(10),
    PRIMARY KEY (Student_ID, Course_ID),
    FOREIGN KEY (Student_ID) REFERENCES STUDENT(Student_ID),
    FOREIGN KEY (Course_ID) REFERENCES COURSE(Course_ID)
);

-- 5. Insert at least eight student records into STUDENT
INSERT INTO STUDENT (Student_ID, Student_Name, Date_of_Birth, Gender, Email, City) VALUES
(101, 'Aarav Menon', '2005-03-14', 'Male', 'aarav.menon@gmail.com', 'Kochi'),
(102, 'Diya Nair', '2004-11-22', 'Female', 'diya.nair@gmail.com', 'Thiruvananthapuram'),
(103, 'Rohan Varma', '2005-07-09', 'Male', 'rohan.varma@gmail.com', 'Kochi'),
(104, 'Meera Krishnan', '2005-01-30', 'Female', 'meera.k@gmail.com', 'Kozhikode'),
(105, 'Siddharth Pillai', '2004-09-18', 'Male', 'siddharth.p@gmail.com', 'Thrissur'),
(106, 'Ananya Das', '2005-05-04', 'Female', 'ananya.das@gmail.com', 'Kochi'),
(107, 'Karthik Raj', '2004-12-11', 'Male', 'karthik.raj@gmail.com', 'Kottayam'),
(108, 'Neha George', '2005-08-25', 'Female', 'neha.george@gmail.com', 'Ernakulam');

-- 6. Insert at least five course records into COURSE
INSERT INTO COURSE (Course_ID, Course_Name, Credits) VALUES
('CS201', 'Database Management Systems', 4),
('CS202', 'Data Structures and Algorithms', 4),
('CS203', 'Operating Systems', 3),
('CS204', 'Artificial Intelligence', 4),
('CS205', 'Computer Networks', 3);

-- 7. Insert suitable enrollment records
INSERT INTO ENROLLMENT (Student_ID, Course_ID) VALUES
(101, 'CS201'),
(101, 'CS202'),
(102, 'CS201'),
(103, 'CS204'),
(104, 'CS203'),
(105, 'CS202'),
(106, 'CS201'),
(106, 'CS204'),
(107, 'CS205'),
(108, 'CS203');

-- 8. Display the names and email addresses of all students
SELECT Student_Name, Email 
FROM STUDENT;

-- 9. Display students who belong to the city 'Kochi'
SELECT * 
FROM STUDENT 
WHERE City = 'Kochi';

-- 10. Display all courses having 4 credits or more
SELECT * 
FROM COURSE 
WHERE Credits >= 4;

-- 11. Display student records in alphabetical order of Student_Name
SELECT * 
FROM STUDENT 
ORDER BY Student_Name ASC;
