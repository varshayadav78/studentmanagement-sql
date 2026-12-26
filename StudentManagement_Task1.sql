-- Maincrafts Technologies - SQL Data Analysis Internship - Task 1
-- Student Management Database
-- Run this script in MySQL Command Line Client or MySQL Workbench.

CREATE DATABASE IF NOT EXISTS StudentManagement;
USE StudentManagement;

-- Recreate the table so this script can be run again without duplicate records.
DROP TABLE IF EXISTS Students;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(50),
    Gender CHAR(1),
    Age INT,
    Grade VARCHAR(2),
    MathScore INT,
    ScienceScore INT,
    EnglishScore INT
);

-- Insert 10 sample student records.
INSERT INTO Students
(Name, Gender, Age, Grade, MathScore, ScienceScore, EnglishScore)
VALUES
('Ravi', 'M', 20, 'A', 90, 85, 88),
('Priya', 'F', 19, 'B', 75, 80, 78),
('Sneha', 'F', 20, 'A', 95, 92, 96),
('Arjun', 'M', 21, 'B', 78, 75, 80),
('Kavya', 'F', 19, 'A', 88, 90, 85),
('Rahul', 'M', 20, 'C', 60, 65, 62),
('Anjali', 'F', 21, 'B', 80, 82, 79),
('Kiran', 'M', 19, 'C', 55, 60, 58),
('Divya', 'F', 20, 'A', 92, 95, 90),
('Vijay', 'M', 21, 'B', 82, 78, 85);

-- 1. Show all student details.
SELECT * FROM Students;

-- 2. Average score in each subject.
SELECT
    AVG(MathScore) AS AverageMath,
    AVG(ScienceScore) AS AverageScience,
    AVG(EnglishScore) AS AverageEnglish
FROM Students;

-- 3. Top performer (highest total score).
SELECT
    Name,
    (MathScore + ScienceScore + EnglishScore) AS TotalScore
FROM Students
ORDER BY TotalScore DESC
LIMIT 1;

-- 4. Count students per grade.
SELECT Grade, COUNT(*) AS TotalStudents
FROM Students
GROUP BY Grade;

-- 5. Average overall score by gender.
SELECT
    Gender,
    AVG((MathScore + ScienceScore + EnglishScore) / 3.0) AS AverageOverallScore
FROM Students
GROUP BY Gender;

-- 6. Students with Math score greater than 80.
SELECT * FROM Students
WHERE MathScore > 80;

-- 7. Update a student's grade.
UPDATE Students
SET Grade = 'A'
WHERE Name = 'Rahul';

-- Verify the updated grade.
SELECT StudentID, Name, Grade
FROM Students
WHERE Name = 'Rahul';
