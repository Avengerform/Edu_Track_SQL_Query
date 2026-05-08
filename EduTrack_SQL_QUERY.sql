CREATE DATABASE EduTrack
USE EduTrack

--CREATING TABLE AND INSERTING VALUES
--STUDENT
CREATE TABLE Students (
    StudentId INT PRIMARY KEY,
     Name VARCHAR(100) NOT NULL,
     Age INT,
     Department VARCHAR(50),
     AdmissionYear INT
);
--Courses
CREATE TABLE Courses (
	CourseId INT PRIMARY KEY,
	CourseName VARCHAR(100) NOT NULL,
	FacultyId INT,
	Credits INT
);

--Faculty
CREATE TABLE Faculty (
    FacultyId INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Department VARCHAR(50),
    ExperienceYears INT
);

--Grades
CREATE TABLE Grades (
    GradeId INT PRIMARY KEY,
    StudentId INT,
    CourseId INT,
    Semester VARCHAR(20),
    Marks INT,
    FOREIGN KEY (StudentId) REFERENCES Students(StudentId),
    FOREIGN KEY (CourseId) REFERENCES Courses(CourseId)
);

--Attendance
CREATE TABLE Attendance (
    AttendanceId INT PRIMARY KEY,
    StudentId INT,
    CourseId INT,
    Date DATE,
    Status VARCHAR(10), -- Present/Absent
    FOREIGN KEY (StudentId) REFERENCES Students(StudentId),
    FOREIGN KEY (CourseId) REFERENCES Courses(CourseId)
);

--INSERTIONS
INSERT INTO Students (StudentId, Name, Age, Department, AdmissionYear) VALUES
(201, 'Ananya', 20, 'ECE', 2022),
(202, 'Rahul', 21, 'CSE', 2021),
(203, 'Meera', 19, 'IT', 2023),
(204, 'Karan', 22, 'Mechanical', 2020),
(205, 'Sneha', 20, 'CSE', 2022);

INSERT INTO Courses (CourseId, CourseName, FacultyId, Credits) VALUES
(301, 'Database Systems', 401, 4),
(302, 'Machine Learning', 402, 3),
(303, 'Operating Systems', 403, 4),
(304, 'Data Structures', 401, 3),
(305, 'Computer Networks', 404, 3);

INSERT INTO Faculty (FacultyId, Name, Department, ExperienceYears) VALUES
(401, 'Dr. Sharma', 'CSE', 12),
(402, 'Prof. Iyer', 'AI', 8),
(403, 'Dr. Reddy', 'IT', 10),
(404, 'Prof. Gupta', 'ECE', 6);


INSERT INTO Grades (GradeId, StudentId, CourseId, Semester, Marks) VALUES
(501, 201, 301, 'Sem1', 85),
(502, 202, 302, 'Sem2', 78),
(503, 203, 303, 'Sem1', 92),
(504, 204, 304, 'Sem3', 65),
(505, 205, 305, 'Sem2', 88),
(506, 201, 302, 'Sem2', 90),
(507, 202, 301, 'Sem1', 70),
(508, 203, 304, 'Sem3', 80);

INSERT INTO Attendance (AttendanceId, StudentId, CourseId, Date, Status) VALUES
(601, 201, 301, '2024-07-01', 'Present'),
(602, 201, 301, '2024-07-02', 'Absent'),
(603, 202, 302, '2024-07-01', 'Present'),
(604, 202, 302, '2024-07-02', 'Present'),
(605, 203, 303, '2024-07-01', 'Present'),
(606, 204, 304, '2024-07-01', 'Absent'),
(607, 205, 305, '2024-07-01', 'Present'),
(608, 205, 305, '2024-07-02', 'Present');

/*  Analyse
•	Top performers → students with highest average marks.
•	At risk students → low marks + low attendance.
•	Faculty effectiveness → average student performance per faculty.
•	Course difficulty → courses with lowest average marks.
•	Attendance trends → which courses/departments have poor attendance.
•	Department comparison → which department has the best overall performance.
•	Year on year trend → performance by admission year.
*/

SELECT * FROM Students
SELECT * FROM Attendance
SELECT * FROM Courses
SELECT * FROM Faculty
SELECT * FROM Grades

--1. Top performers → students with highest average marks.

SELECT TOP 5 
	s.Name,AVG(g.Marks) as Highest_AvgMarks
FROM Students s
JOIN Grades g ON s.StudentId=g.StudentId
GROUP BY s.Name
ORDER BY Highest_AvgMarks DESC;

--Sneha has the highest AvgMarks 88

--2. At risk students → low marks + low attendance.

SELECT s.Name, 
       SUM(g.Marks) AS Total_Marks,
       CAST(ROUND(
         (SUM(CASE WHEN a.Status='Present' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)), 2
       ) AS DECIMAL(5,2))AS Attendance_Percentage
FROM Students s
JOIN Attendance a ON s.StudentId = a.StudentId
JOIN Grades g ON s.StudentId = g.StudentId
GROUP BY s.Name
ORDER BY Total_Marks ASC;

-- Karan has lowest marks and no attendance at all he is at high risk

--3.Faculty effectiveness → average student performance per faculty.
SELECT s.Name AS Student_Name,f.Name AS Faculty_Name ,c.CourseName,AVG(g.Marks) AS Avg_Performance  
FROM Students s
JOIN Attendance a ON s.StudentId=a.StudentId
JOIN Courses c ON a.CourseId=c.CourseId
JOIN Faculty f ON c.FacultyId=f.FacultyId
JOIN Grades g ON s.StudentId=g.StudentId
GROUP BY s.Name,f.Name,c.CourseName

--4. Course difficulty → courses with lowest average marks.
SELECT c.CourseName,AVG(g.Marks) as Avg_Marks
FROM Courses c
JOIN Grades g ON c.CourseId=g.CourseId
GROUP BY c.CourseName
ORDER BY Avg_Marks;

--5. Attendance trends → which courses/departments have poor attendance.
SELECT c.CourseName,f.Department,SUM(CASE WHEN a.Status ='Present' THEN 1 ELSE 0 END) AS Attendance_per_Course
FROM Attendance a
JOIN Courses c ON a.CourseId=c.CourseId
JOIN Faculty f ON c.FacultyId=f.FacultyId
GROUP BY c.CourseName,f.Department
ORDER BY Attendance_per_Course;

--6. Department comparison → which department has the best overall performance.

SELECT s.Department,SUM(g.Marks) as Overall_Score
FROM Students s
JOIN Grades g ON s.StudentId=g.StudentId
GROUP BY s.Department

--7. Year on year trend → performance by admission year.

SELECT s.AdmissionYear,SUM(g.Marks) AS Overall_Performance
FROM Students s
JOIN Grades g ON s.StudentId=g.StudentId
GROUP BY s.AdmissionYear


SELECT * FROM Students
SELECT * FROM Attendance
SELECT * FROM Courses
SELECT * FROM Faculty
SELECT * FROM Grades



