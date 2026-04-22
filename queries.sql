-- Create table
CREATE TABLE Students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    marks INT
);

-- Insert data
INSERT INTO Students VALUES
(1, 'A', 'IT', 85),
(2, 'B', 'ECE', 90),
(3, 'C', 'CSE', 75),
(4, 'D', 'CSE', 88);

-- Find average marks per department
SELECT department, AVG(marks) AS avg_marks
FROM Students
GROUP BY department;

-- Find top scorer
SELECT name, marks
FROM Students
ORDER BY marks DESC
LIMIT 1;

-- Join Example
CREATE TABLE Departments (
    dept_name VARCHAR(50),
    hod VARCHAR(50)
);

INSERT INTO Departments VALUES
('IT', 'Dr.X'),
('ECE', 'Dr.Y'),
('CSE', 'Dr.Z');

SELECT s.name, s.department, d.hod
FROM Students s
JOIN Departments d
ON s.department = d.dept_name;
