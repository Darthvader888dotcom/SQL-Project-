-- CIS Department Management System
-- Relational database schema and sample data
-- Note: Student and staff records below are fictional placeholder data created for coursework purposes.

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

-- --------------------------------------------------------

--
-- Table structure for table `Academic_Role`
--

CREATE TABLE `Academic_Role` (
  `EmployeeID` int NOT NULL,
  `Position` varchar(50) NOT NULL,
  `Department` varchar(100) NOT NULL,
  `Specialization` varchar(255) DEFAULT NULL,
  `Publications` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Academic_Role`
--

INSERT INTO `Academic_Role` (`EmployeeID`, `Position`, `Department`, `Specialization`, `Publications`) VALUES
(1, 'Professor', 'CIS', 'Artificial Intelligence, Machine Learning', 'Deep Learning Techniques and AI in Healthcare'),
(2, 'Associate Professor', 'CIS', 'Big Data Analytics, Statistical Modeling', 'Big Data Strategies and multiple journal papers on predictive modeling'),
(3, 'Lecturer', 'CIS', 'Cloud Computing, DevOps', 'Published research on scalable microservices architecture in IEEE journals'),
(4, 'Senior Lecturer', 'CIS', 'Ethical Hacking', 'Cybersecurity Principles and security conference speaker'),
(5, 'Research Field', 'CIS', 'Distributed Information System', 'research on Ontology based recommendation system');

-- --------------------------------------------------------

--
-- Table structure for table `Admin_Role`
--

CREATE TABLE `Admin_Role` (
  `EmployeeID` int NOT NULL,
  `AdminRole` varchar(100) NOT NULL,
  `Division` varchar(100) NOT NULL,
  `Responsibilities` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Admin_Role`
--

INSERT INTO `Admin_Role` (`EmployeeID`, `AdminRole`, `Division`, `Responsibilities`) VALUES
(1, 'Head of Department', 'Computer Science', 'MACHINE LEARNING, AND ARTIFICAL INTELLIGENCE.'),
(2, 'Course Coordinator', 'Data Science', 'Manages course schedules, and ensures course content aligns with academic standards.'),
(3, 'Exam Coordinator', 'Masters', 'Handles exam scheduling, invigilation, grading policies, and result processing.'),
(4, 'Research Director', 'AI Research Division', 'Supervises research projects, allocates funding, and coordinates research teams.'),
(5, 'Student Affairs Manager', 'Administration', 'Manages student grievances, academic records, and university policies related to students.');

-- --------------------------------------------------------

--
-- Table structure for table `Cis_Course`
--

CREATE TABLE `Cis_Course` (
  `CourseID` int NOT NULL,
  `CourseName` varchar(255) NOT NULL,
  `CourseType` varchar(20) NOT NULL,
  `ProjectModuleID` int DEFAULT NULL
) ;

--
-- Dumping data for table `Cis_Course`
--

INSERT INTO `Cis_Course` (`CourseID`, `CourseName`, `CourseType`, `ProjectModuleID`) VALUES
(1, 'Fundamental of Computer Science', 'Undergraduate', NULL),
(2, 'Data Science ', 'PostGraduate', 17),
(3, 'Advance Computer Science', 'PostGraduate', 17),
(4, 'Advance Computer Science with Artificial Intelligence', 'Postgraduate', 17),
(5, 'Advance Computer Science with Software Engineering', 'Postgraduate', 17);

-- --------------------------------------------------------

--
-- Table structure for table `Cis_Employee`
--

CREATE TABLE `Cis_Employee` (
  `EmployeeID` int NOT NULL,
  `EmployeeName` varchar(255) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `Contact_Number` varchar(20) NOT NULL,
  `OfficeID` int NOT NULL,
  `EmpCode` varchar(20) NOT NULL
) ;

--
-- Dumping data for table `Cis_Employee`
--

INSERT INTO `Cis_Employee` (`EmployeeID`, `EmployeeName`, `Email`, `Contact_Number`, `OfficeID`, `EmpCode`) VALUES
(1, 'John ', 'john@uni.ac.uk', '+44 7700 900001', 1, 'CIS-1001'),
(2, 'MC Cane', 'mc.cane@uni.ac.uk', '+44 7700 900002', 1, 'CIS-1002'),
(3, 'SAin Warn', 'sain.warn@uni.ac.uk', '+44 7700 900003', 3, 'CIS-1003'),
(4, 'JSmit', 'jSmit@uni.ac.uk', '+44 7700 900004', 4, 'CIS-1004'),
(5, 'BoB', 'bob@uni.ac.uk', '+44 7700 900005', 5, 'CIS-1005');

-- --------------------------------------------------------

--
-- Table structure for table `cis_office`
--

CREATE TABLE `cis_office` (
  `OfficeID` int NOT NULL,
  `BuildingName` varchar(250) NOT NULL,
  `RoomNumber` varchar(10) NOT NULL,
  `FloorNumber` int NOT NULL,
  `OfficePhoneNumber` varchar(20) NOT NULL,
  `OfficeType` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `cis_office`
--

INSERT INTO `cis_office` (`OfficeID`, `BuildingName`, `RoomNumber`, `FloorNumber`, `OfficePhoneNumber`, `OfficeType`) VALUES
(1, 'Cis', 'CS1201', 12, '+44-1054123241', 'Staff'),
(2, 'Cis', 'CS1203', 12, '+44-1054123243', 'Staff'),
(3, 'Cis', 'CS1204', 12, '+44-1054123244', 'Staff'),
(4, 'Cis', 'CS1205', 12, '+44-1054123245', 'Staff'),
(5, 'Cis', 'CS1208', 12, '+44-1054123248', 'Staff');

-- --------------------------------------------------------

--
-- Table structure for table `Course_Module`
--

CREATE TABLE `Course_Module` (
  `CourseID` int NOT NULL,
  `ModuleID` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Course_Module`
--

INSERT INTO `Course_Module` (`CourseID`, `ModuleID`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(1, 5),
(2, 6),
(1, 3),
(1, 7),
(3, 6),
(3, 7),
(3, 8),
(3, 9),
(3, 17),
(4, 17),
(4, 8),
(4, 7),
(4, 6),
(5, 17),
(5, 6),
(5, 9),
(5, 8),
(5, 7);

-- --------------------------------------------------------

--
-- Table structure for table `Exam_Record`
--

CREATE TABLE `Exam_Record` (
  `StudentID` int NOT NULL,
  `ModuleCode` varchar(20) NOT NULL,
  `Semester` varchar(20) NOT NULL,
  `Year` int NOT NULL,
  `Mark` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Exam_Record`
--

INSERT INTO `Exam_Record` (`StudentID`, `ModuleCode`, `Semester`, `Year`, `Mark`) VALUES
(1, 'CS101', 'Fall', 2024, 65),
(1, 'CS102', 'Fall', 2024, 88),
(1, 'CS104', 'Spring', 2024, 39),
(1, 'CS201', 'Fall', 2024, 62),
(1, 'CS202', 'Spring', 2024, 80),
(2, 'CS701', 'Spring', 2024, 80),
(3, 'CS312', 'Spring', 2025, 55),
(3, 'CS701', 'Fall', 2023, 70),
(3, 'CS702', 'Spring', 2024, 85),
(3, 'CS703', 'Fall', 2024, 68),
(3, 'CS704', 'Spring', 2025, 90),
(4, 'CS312', 'Spring', 2025, 60),
(4, 'CS701', 'Spring', 2024, 92),
(4, 'CS702', 'Fall', 2024, 88),
(4, 'CS703', 'Spring', 2025, 75),
(5, 'CS312', 'Fall', 2024, 45),
(5, 'CS701', 'Fall', 2023, 78),
(5, 'CS702', 'Spring', 2024, 80),
(5, 'CS703', 'Fall', 2024, 60),
(5, 'CS704', 'Fall', 2024, 52);

-- --------------------------------------------------------

--
-- Table structure for table `Module`
--

CREATE TABLE `Module` (
  `ModuleID` int NOT NULL,
  `ModuleCode` varchar(20) NOT NULL,
  `ModuleName` varchar(255) NOT NULL,
  `Credit` int NOT NULL,
  `EmployeeID` int NOT NULL,
  `ModuleType` varchar(20) NOT NULL,
  `PassMark` int NOT NULL
) ;

--
-- Dumping data for table `Module`
--

INSERT INTO `Module` (`ModuleID`, `ModuleCode`, `ModuleName`, `Credit`, `EmployeeID`, `ModuleType`, `PassMark`) VALUES
(1, 'CS101', 'Introduction to Programming', 20, 1, 'Compulsory', 40),
(2, 'CS102', 'Data Structures', 20, 2, 'Compulsory', 40),
(3, 'CS201', 'Statistics for Data Science', 20, 5, 'Compulsory', 40),
(4, 'CS202', 'Python for Data Science', 20, 2, 'Compulsory', 40),
(5, 'CS104', 'Operating Systems', 10, 4, 'Elective', 40),
(6, 'CS701', 'Advanced Data Mining', 20, 2, 'Compulsory', 50),
(7, 'CS702', 'Data Analytics with PowerBI', 10, 5, 'Compulsory', 50),
(8, 'CS703', 'Natural Language Processing', 20, 4, 'Compulsory', 50),
(9, 'CS704', 'Cybersecurity and Cryptography', 10, 3, 'Compulsory', 50),
(17, 'CS312', 'Project', 60, 5, 'Compulsory', 50);

-- --------------------------------------------------------

--
-- Table structure for table `Project_Module`
--

CREATE TABLE `Project_Module` (
  `ModuleID` int NOT NULL,
  `EmployeeID` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Project_Module`
--

INSERT INTO `Project_Module` (`ModuleID`, `EmployeeID`) VALUES
(17, 5);

-- --------------------------------------------------------

--
-- Table structure for table `Student`
--

CREATE TABLE `Student` (
  `StudentID` int NOT NULL,
  `StudentName` varchar(255) NOT NULL,
  `RegistrationNumber` varchar(20) NOT NULL,
  `Department` varchar(100) NOT NULL,
  `EmployeeID` int NOT NULL,
  `Email` varchar(255) NOT NULL,
  `StudentType` varchar(20) NOT NULL,
  `StudentContactNumber` varchar(20) DEFAULT NULL
) ;

--
-- Dumping data for table `Student`
--

INSERT INTO `Student` (`StudentID`, `StudentName`, `RegistrationNumber`, `Department`, `EmployeeID`, `Email`, `StudentType`, `StudentContactNumber`) VALUES
(1, 'David White', 'UG20221001', 'CIS', 1, 'david.white@uni.ac.uk', 'Undergraduate', '+44 7700 123456'),
(2, 'Frank Black', 'UG20231003', 'CIS', 3, 'frank.black@uni.ac.uk', 'Undergraduate', '+44 7700 345678'),
(3, 'Sophia Brown', 'PG20251002', 'CIS', 1, 'sophia.brown@uni.ac.uk', 'Postgraduate', '+44 7700 678901'),
(4, 'Grace Blue', 'PG20241004', 'CIS', 4, 'grace.blue@uni.ac.uk', 'Postgraduate', '+44 7700 456789'),
(5, 'Olivia Adams', 'PG20241006', 'CIS', 3, 'olivia.adams@uni.ac.uk', 'Postgraduate', '+44 7700 890123');

-- --------------------------------------------------------

--
-- Table structure for table `Student_Course_Registration`
--

CREATE TABLE `Student_Course_Registration` (
  `StudentID` int NOT NULL,
  `CourseID` int NOT NULL,
  `Semester` varchar(20) NOT NULL,
  `Year` int NOT NULL,
  `Intake` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Student_Course_Registration`
--

INSERT INTO `Student_Course_Registration` (`StudentID`, `CourseID`, `Semester`, `Year`, `Intake`) VALUES
(1, 1, 'Fall', 2023, 'September'),
(2, 1, 'Spring', 2024, 'September'),
(5, 2, 'Fall', 2023, 'September'),
(4, 3, 'Fall', 2023, 'September'),
(3, 5, 'Spring', 2024, 'January');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Academic_Role`
--
ALTER TABLE `Academic_Role`
  ADD KEY `EmployeeID` (`EmployeeID`);

--
-- Indexes for table `Admin_Role`
--
ALTER TABLE `Admin_Role`
  ADD PRIMARY KEY (`EmployeeID`);

--
-- Indexes for table `Cis_Course`
--
ALTER TABLE `Cis_Course`
  ADD PRIMARY KEY (`CourseID`),
  ADD KEY `Course_ProjectModule` (`ProjectModuleID`);

--
-- Indexes for table `Cis_Employee`
--
ALTER TABLE `Cis_Employee`
  ADD PRIMARY KEY (`EmployeeID`),
  ADD UNIQUE KEY `EmpCode` (`EmpCode`),
  ADD KEY `OfficeID` (`OfficeID`);

--
-- Indexes for table `cis_office`
--
ALTER TABLE `cis_office`
  ADD PRIMARY KEY (`OfficeID`);

--
-- Indexes for table `Course_Module`
--
ALTER TABLE `Course_Module`
  ADD KEY `CourseID` (`CourseID`),
  ADD KEY `ModuleID` (`ModuleID`);

--
-- Indexes for table `Exam_Record`
--
ALTER TABLE `Exam_Record`
  ADD PRIMARY KEY (`StudentID`,`ModuleCode`,`Semester`,`Year`),
  ADD UNIQUE KEY `StudentID` (`StudentID`,`ModuleCode`,`Year`),
  ADD KEY `ModuleCode` (`ModuleCode`);

--
-- Indexes for table `Module`
--
ALTER TABLE `Module`
  ADD PRIMARY KEY (`ModuleID`),
  ADD UNIQUE KEY `ModuleCode` (`ModuleCode`),
  ADD UNIQUE KEY `ModuleName` (`ModuleName`),
  ADD KEY `EmployeeID` (`EmployeeID`);

--
-- Indexes for table `Project_Module`
--
ALTER TABLE `Project_Module`
  ADD PRIMARY KEY (`ModuleID`),
  ADD UNIQUE KEY `EmployeeID` (`EmployeeID`);

--
-- Indexes for table `Student`
--
ALTER TABLE `Student`
  ADD PRIMARY KEY (`StudentID`),
  ADD UNIQUE KEY `RegistrationNumber` (`RegistrationNumber`),
  ADD KEY `EmployeeID` (`EmployeeID`);

--
-- Indexes for table `Student_Course_Registration`
--
ALTER TABLE `Student_Course_Registration`
  ADD PRIMARY KEY (`StudentID`,`CourseID`,`Semester`,`Year`,`Intake`),
  ADD KEY `CourseID` (`CourseID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `Cis_Course`
--
ALTER TABLE `Cis_Course`
  MODIFY `CourseID` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `Cis_Employee`
--
ALTER TABLE `Cis_Employee`
  MODIFY `EmployeeID` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cis_office`
--
ALTER TABLE `cis_office`
  MODIFY `OfficeID` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `Module`
--
ALTER TABLE `Module`
  MODIFY `ModuleID` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `Student`
--
ALTER TABLE `Student`
  MODIFY `StudentID` int NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `Academic_Role`
--
ALTER TABLE `Academic_Role`
  ADD CONSTRAINT `academic_role` FOREIGN KEY (`EmployeeID`) REFERENCES `Cis_Employee` (`EmployeeID`);

--
-- Constraints for table `Admin_Role`
--
ALTER TABLE `Admin_Role`
  ADD CONSTRAINT `admin_role` FOREIGN KEY (`EmployeeID`) REFERENCES `Cis_Employee` (`EmployeeID`);

--
-- Constraints for table `Cis_Course`
--
ALTER TABLE `Cis_Course`
  ADD CONSTRAINT `Course_ProjectModule` FOREIGN KEY (`ProjectModuleID`) REFERENCES `Project_Module` (`ModuleID`);

--
-- Constraints for table `Cis_Employee`
--
ALTER TABLE `Cis_Employee`
  ADD CONSTRAINT `cis_employee` FOREIGN KEY (`OfficeID`) REFERENCES `cis_office` (`OfficeID`);

--
-- Constraints for table `Course_Module`
--
ALTER TABLE `Course_Module`
  ADD CONSTRAINT `Course_Module_ibfk_1` FOREIGN KEY (`CourseID`) REFERENCES `Cis_Course` (`CourseID`),
  ADD CONSTRAINT `Course_Module_ibfk_2` FOREIGN KEY (`ModuleID`) REFERENCES `Module` (`ModuleID`);

--
-- Constraints for table `Exam_Record`
--
ALTER TABLE `Exam_Record`
  ADD CONSTRAINT `exam_rec` FOREIGN KEY (`StudentID`) REFERENCES `Student` (`StudentID`),
  ADD CONSTRAINT `exam_record` FOREIGN KEY (`ModuleCode`) REFERENCES `Module` (`ModuleCode`);

--
-- Constraints for table `Module`
--
ALTER TABLE `Module`
  ADD CONSTRAINT `module` FOREIGN KEY (`EmployeeID`) REFERENCES `Cis_Employee` (`EmployeeID`);

--
-- Constraints for table `Project_Module`
--
ALTER TABLE `Project_Module`
  ADD CONSTRAINT `project_module` FOREIGN KEY (`EmployeeID`) REFERENCES `Cis_Employee` (`EmployeeID`),
  ADD CONSTRAINT `ProjectModule_Module` FOREIGN KEY (`ModuleID`) REFERENCES `Module` (`ModuleID`);

--
-- Constraints for table `Student`
--
ALTER TABLE `Student`
  ADD CONSTRAINT `student` FOREIGN KEY (`EmployeeID`) REFERENCES `Cis_Employee` (`EmployeeID`);

--
-- Constraints for table `Student_Course_Registration`
--
ALTER TABLE `Student_Course_Registration`
  ADD CONSTRAINT `studentcoursereg` FOREIGN KEY (`CourseID`) REFERENCES `Cis_Course` (`CourseID`),
  ADD CONSTRAINT `studentcourseregi` FOREIGN KEY (`StudentID`) REFERENCES `Student` (`StudentID`);
COMMIT;
