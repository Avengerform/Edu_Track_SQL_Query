📘 EduTrack SQL Project

🔹 Introduction
EduTrack is a SQL-based educational data management system designed to track students, courses, faculty, grades, and attendance.
It provides insights into academic performance, faculty effectiveness, and institutional trends through structured queries.

🔹 Description
This repository contains:
```

Database schema for Students, Courses, Faculty, Grades, and Attendance.

Sample data insertions to simulate a real academic environment.

Analytical queries to extract meaningful insights such as:

Top performers based on average marks

At-risk students with low marks and poor attendance

Faculty effectiveness measured by student performance

Course difficulty analysis

Attendance trends across courses and departments

Department-wise performance comparison

Year-on-year performance trends
```
🔹 Usage
```
Run the provided SQL script in your preferred RDBMS (tested on SQL Server/MySQL).

Execute the queries to generate reports and insights.

Extend the schema or queries to fit your institution’s needs.
```
🔹 Example Queries
Top Performers
```
sql
SELECT TOP 5 
    s.Name, AVG(g.Marks) AS Highest_AvgMarks
FROM Students s
JOIN Grades g ON s.StudentId = g.StudentId
GROUP BY s.Name
ORDER BY Highest_AvgMarks DESC;
Department Comparison
```
Department wise compititon 
```
sql
SELECT s.Department, SUM(g.Marks) AS Overall_Score
FROM Students s
JOIN Grades g ON s.StudentId = g.StudentId
GROUP BY s.Department;
```
🔹 Future Enhancements
```
Add stored procedures for automated reporting.

Integrate with visualization tools (e.g., Power BI, Tableau).

Expand dataset with more realistic scenarios.
```
