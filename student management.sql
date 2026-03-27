-- 1. Create Database
CREATE DATABASE StudentDB;
USE StudentDB;

-- 2. Create Table
CREATE TABLE Students (
    StudentID INT PRIMARY KEY IDENTITY(1,1),
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Age INT,
    Gender VARCHAR(10),
    Course VARCHAR(100),
    AdmissionDate DATE
);

-- 3. INSERT (Create)
INSERT INTO Students (FirstName, LastName, Age, Gender, Course, AdmissionDate)
VALUES 
('Rahul', 'Sharma', 20, 'Male', 'Computer Science', '2023-07-01'),
('Priya', 'Mehta', 21, 'Female', 'Information Technology', '2023-08-15'),
('Arjun', 'Reddy', 22, 'Male', 'Electronics', '2023-09-10');

-- 4. SELECT (Read)
-- Fetch all students
SELECT * FROM Students;

-- Fetch specific student by ID
SELECT * FROM Students WHERE StudentID = 1;

-- 5. UPDATE
-- Update course for a student
UPDATE Students
SET Course = 'Data Science'
WHERE StudentID = 2;

-- 6. DELETE
-- Delete a student record
DELETE FROM Students
WHERE StudentID = 3;

-- 7. EXTRA: Some useful queries
-- Count total students
SELECT COUNT(*) AS TotalStudents FROM Students;

-- Get students by course
SELECT * FROM Students WHERE Course = 'Computer Science';

-- Order students by AdmissionDate
SELECT * FROM Students ORDER BY AdmissionDate DESC;
