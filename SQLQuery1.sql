CREATE DATABASE StudentProject;

-- Create table
CREATE TABLE Students (
    StudentID INT,
    FullName VARCHAR(100),
    Gender VARCHAR(10),
    Age INT,
    Department VARCHAR(50),
    Course VARCHAR(100),
    YearLevel INT,
    Marks INT,
    AttendancePercentage DECIMAL(5,2)
);

-- Add students
INSERT INTO Students VALUES
(1, 'Thabo Mokoena', 'Male', 20, 'IT', 'Database Systems', 2, 18, 89.5),
(2, 'Sarah Daniels', 'Female', 21, 'Engineering', 'Mechanics', 3, 65, 75.0),
(3, 'John Smith', 'Male', 19, 'IT', 'Programming', 1, 82, 95.0),
(4, 'Amanda Jacobs', 'Female', 22, 'Business', 'Accounting', 3, 31, 80.5),
(5, 'Michael Brown', 'Male', 20, 'IT', 'Networking', 2, 55, 60.0),
(6, 'Lisa Williams', 'Female', 21, 'Engineering', 'Electrical Systems', 3, 50, 98.0),
(7, 'David Nkosi', 'Male', 23, 'Business', 'Marketing', 4, 68, 30.5),
(8, 'Emily Johnson', 'Female', 19, 'IT', 'Web Development', 1, 88, 91.0),
(9, 'Chris Lee', 'Male', 20, 'Engineering', 'Civil Engineering', 2, 74, 85.0),
(10, 'Anna Peterson', 'Female', 22, 'Business', 'Finance', 4, 92, 97.5);

--view all students 
select * from Students;

--find average mark per department
select 
     Department,
     avg(marks) as averageMarks
from students
group by Department;

--find students who failed 
select 
    FullName, Course, Marks
from Students
where Marks <50;

--find top performing students
select 
    FullName, Department, Marks
from Students
order by Marks desc;

--students with below 80% attendence
select 
    FullName, AttendancePercentage
from Students
where AttendancePercentage < 80;

--number of students per department 
select 
    Department,
    count(*) as numberOfStudents
from Students
group by Department;

