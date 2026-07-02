-- Sample queries against the CIS Department Management System schema

-- 1. List all students
SELECT 
    StudentID, 
    StudentName
FROM Student;

-- 2. List all courses
SELECT 
    CourseName, 
    CourseType
FROM Cis_Course;

-- 3. Students and the courses they are registered for
SELECT 
    s.StudentID, 
    s.StudentName, 
    c.CourseName, 
    c.CourseType
FROM Student s
JOIN Student_Course_Registration scr ON s.StudentID = scr.StudentID
JOIN Cis_Course c ON scr.CourseID = c.CourseID;

-- 4. Modules and the staff member teaching each one
SELECT 
    m.ModuleID, 
    m.ModuleName, 
    e.EmployeeID, 
    e.EmployeeName
FROM Module m
JOIN Cis_Employee e ON m.EmployeeID = e.EmployeeID;

-- 5. Students and their assigned academic/admin supervisor
SELECT 
    s.StudentID,
    s.StudentName,
    e.EmployeeID AS SupervisorID,
    e.EmployeeName AS SupervisorName
FROM Student s
JOIN Cis_Employee e ON s.EmployeeID = e.EmployeeID
JOIN Admin_Role ar ON e.EmployeeID = ar.EmployeeID
JOIN Academic_Role acr ON e.EmployeeID = acr.EmployeeID;
