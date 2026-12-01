CREATE TABLE Role(
Role_ID NUMBER(4) PRIMARY KEY,
Role_Name VARCHAR2(10) NOT NULL CHECK (Role_Name IN('beadle', 'co-beadle', 'faculty'))
);

CREATE TABLE Account(
Username VARCHAR2(40) PRIMARY KEY,
Password VARCHAR2(30) NOT NULL,
Role_ID NUMBER(4) NOT NULL,
FOREIGN KEY (Role_ID) REFERENCES Role(Role_ID)
);

CREATE TABLE Department(
Department_ID NUMBER(4) PRIMARY KEY,
Department_Name VARCHAR2(50) NOT NULL
);

CREATE TABLE Faculty(
Faculty_ID NUMBER(4) PRIMARY KEY,
FirstName VARCHAR2(25) NOT NULL,
MiddleName VARCHAR2(25),
LastName VARCHAR2(25) NOT NULL,
Department_ID NUMBER(4) NOT NULL,
CONSTRAINT FacultyName UNIQUE (FirstName, MiddleName, LastName),
FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID)
);

CREATE TABLE Course(
Course_ID NUMBER(4) PRIMARY KEY,
Course_Name VARCHAR2(25) NOT NULL,
Course_Major VARCHAR2(25),
Total_Units NUMBER (3) NOT NULL,
Department_ID NUMBER(4) NOT NULL,
FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID)
);

CREATE TABLE Student(
Student_ID NUMBER(10) PRIMARY KEY,
FirstName VARCHAR2(25) NOT NULL,
MiddleName VARCHAR2(25),
LastName VARCHAR2(25) NOT NULL,
Year NUMBER(1) NOT NULL,
Course_ID NUMBER(4) NOT NULL,
CONSTRAINT StudentName UNIQUE (FirstName, MiddleName, LastName),
FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID)
);

CREATE TABLE SUBJECT(
Subject_Code CHAR(7) PRIMARY KEY,
Subject_Title VARCHAR2(50) NOT NULL,
Units NUMBER(3,1) NOT NULL,
Prerequisite VARCHAR2(50)
);

CREATE TABLE Room(
Room_ID VARCHAR(25) PRIMARY KEY,
Room_Floor CHAR(1) NOT NULL,
Room_Building VARCHAR2(25) NOT NULL
);

CREATE TABLE Section(
Section_ID CHAR(7) NOT NULL,
Subject_Code CHAR(7) NOT NULL,
Room_ID VARCHAR2(25) NOT NULL,
FOREIGN KEY (Subject_Code) REFERENCES Subject(Subject_Code),
FOREIGN KEY (Room_ID) REFERENCES Room(Room_ID),
PRIMARY KEY (Section_ID, Subject_Code)
);

CREATE TABLE Enrolled_Subject(
Enrolled_Subject_ID NUMBER(4) PRIMARY KEY,
Semester VARCHAR2(15) NOT NULL,
Year VARCHAR2(10) NOT NULL,
Schedule_Day VARCHAR2(10) NOT NULL,
Schedule_StartTime VARCHAR2(5) NOT NULL,
Schedule_EndTime VARCHAR2(5) NOT NULL,
Total_Hours NUMBER(4) NOT NULL,
Faculty_ID NUMBER(4) NOT NULL,
Student_ID NUMBER(10) NOT NULL,
Subject_Code CHAR(7) NOT NULL,
Section_ID CHAR(7) NOT NULL,
FOREIGN KEY (Faculty_ID) REFERENCES Faculty(Faculty_ID),
FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID),
FOREIGN KEY (Subject_Code) REFERENCES Subject(Subject_Code),
FOREIGN KEY (Section_ID, Subject_Code) REFERENCES Section(Section_ID, Subject_Code)
);

CREATE TABLE Attendance(
Attendance_ID NUMBER(4) NOT NULL,
Learning_Modality VARCHAR2(20) NOT NULL CHECK (Learning_Modality IN ('onsite', 'online', 'asynchronous')),
Current_Date DATE NOT NULL,
Minutes_Late NUMBER(2),
Reason_for_Absence VARCHAR2(100),
Remark VARCHAR2(20) NOT NULL CHECK (Remark IN ('present', 'absent', 'late')),
Student_ID NUMBER(10) NOT NULL,
Enrolled_Subject_ID NUMBER(4) NOT NULL,
FOREIGN KEY (Enrolled_Subject_ID) REFERENCES Enrolled_Subject(Enrolled_Subject_ID),
FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID),
PRIMARY KEY (Attendance_ID, Enrolled_Subject_ID, Student_ID)
);

INSERT INTO Role VALUES (0000, 'beadle');
INSERT INTO Role VALUES (0001, 'co-beadle');
INSERT INTO Role VALUES (0002, 'faculty');
INSERT INTO Role VALUES (0003, 'beadle');
INSERT INTO Role VALUES (0004, 'co-beadle');
INSERT INTO Role VALUES (0005, 'faculty');
INSERT INTO Role VALUES (0006, 'beadle');
INSERT INTO Role VALUES (0007, 'co-beadle');
INSERT INTO Role VALUES (0008, 'faculty');
INSERT INTO Role VALUES (0009, 'beadle');

INSERT INTO Account VALUES ('google@gmail.com', 'csdc104', 0000);
INSERT INTO Account VALUES ('instagram@gmail.com', 'csdc104', 0001);
INSERT INTO Account VALUES ('facebook@gmail.com', 'csdc104', 0002);
INSERT INTO Account VALUES ('twitter@gmail.com', 'csdc104', 0003);
INSERT INTO Account VALUES ('tumblr@gmail.com', 'csdc104', 0004);
INSERT INTO Account VALUES ('pinterest@gmail.com', 'csdc104', 0005);
INSERT INTO Account VALUES ('threads@gmail.com', 'csdc104', 0006);
INSERT INTO Account VALUES ('discord@gmail.com', 'csdc104', 0007);
INSERT INTO Account VALUES ('youtube.com', 'csdc104', 0008);
INSERT INTO Account VALUES ('spotify@gmail.com', 'csdc104', 0009);

INSERT INTO Department VALUES (0000, 'Computer Science');
INSERT INTO Department VALUES (0001, 'Digital Illustration and Animation');
INSERT INTO Department VALUES (0002, 'Philosophy');
INSERT INTO Department VALUES (0003, 'Education');
INSERT INTO Department VALUES (0004, 'Engineering');
INSERT INTO Department VALUES (0005, 'Literature and Language');
INSERT INTO Department VALUES (0006, 'Social Sciences');
INSERT INTO Department VALUES (0007, 'Accountancy');
INSERT INTO Department VALUES (0008, 'Nursing');
INSERT INTO Department VALUES (0009, 'Physical Education');

INSERT INTO Faculty VALUES (0000, 'Maria Leonora', NULL, 'Teresa', 0000);
INSERT INTO Faculty VALUES (0001, 'Maria', 'Roces', 'Mercedes', 0002);
INSERT INTO Faculty VALUES (0002, 'Antonio', 'Flores', 'Mendoza', 0004);
INSERT INTO Faculty VALUES (0003, 'Benjamin', NULL, 'Villanueva', 0009);
INSERT INTO Faculty VALUES (0004, 'Eunice', 'Bautista', 'Gonzales', 0003);
INSERT INTO Faculty VALUES (0005, 'Sofia', NULL, 'De Guzman', 0008);
INSERT INTO Faculty VALUES (0006, 'Gabriel', NULL, 'Ramos', 0005);
INSERT INTO Faculty VALUES (0007, 'Stella', 'Francisco', 'Lopez', 0000);
INSERT INTO Faculty VALUES (0008, 'Ella', NULL, 'Sanchez', 0006);
INSERT INTO Faculty VALUES (0009, 'Robert', 'Morales', 'Garcia', 0001);

INSERT INTO Course VALUES (0000, 'Information Technology', NULL, 190, 0000);
INSERT INTO Course VALUES (0001, 'Information Systems', NULL, 190, 0000);
INSERT INTO Course VALUES (0002, 'Computer Science', NULL, 190, 0000);
INSERT INTO Course VALUES (0003, 'Secondary Education', 'English', 190, 0003);
INSERT INTO Course VALUES (0004, 'Secondary Education', 'Science', 190, 0003);
INSERT INTO Course VALUES (0005, 'Secondary Education', 'Mathematics', 190, 0003);
INSERT INTO Course VALUES (0006, 'Civil Engineering', NULL, 190, 0004);
INSERT INTO Course VALUES (0007, 'Computer Engineering', NULL, 190, 0004);
INSERT INTO Course VALUES (0008, 'Political Science', NULL, 190, 0006);
INSERT INTO Course VALUES (0009, 'Nursing', NULL, 190, 0008);

INSERT INTO Student VALUES (202400001, 'Shannon Jennifer', 'Kyra', 'Marsh', 1, 0006);
INSERT INTO Student VALUES (202200001, 'Jayson', NULL, 'Baras', 3, 0009);
INSERT INTO Student VALUES (202400002, 'Erica', NULL, 'Fernandez', 1, 0001);
INSERT INTO Student VALUES (202400003, 'Ben', 'Casillas', 'Cortez', 1, 0005);
INSERT INTO Student VALUES (202100001, 'Sally ', NULL, 'Rooney', 4, 0008);
INSERT INTO Student VALUES (202400004, 'Tyler', 'Smith', 'Miller', 1, 0002);
INSERT INTO Student VALUES (202300001, 'May', 'Ocampo', 'Alcantara', 2, 0000);
INSERT INTO Student VALUES (202300002, 'Luisa', 'Valencia', 'Angeles', 2, 0007);
INSERT INTO Student VALUES (202400005, 'Jocelyn', NULL, 'Fuentes', 1, 0003);
INSERT INTO Student VALUES (202200002, 'Heather', 'Ortega', 'Serrano', 3, 0004);

INSERT INTO Subject VALUES ('CSDC104', 'Information Management', 3, 'Fundamentals of Programming');
INSERT INTO Subject VALUES ('PHIN102', 'Philosophical Anthropology', 3, 'Logical and Critical Thinking');
INSERT INTO Subject VALUES ('CRCP101', 'College SRA 1', 1.5, NULL);
INSERT INTO Subject VALUES ('SOCS101', 'Art Appreciation', 3, NULL);
INSERT INTO Subject VALUES ('ISMC111', 'Fundamentals of Information Systems', 3, NULL);
INSERT INTO Subject VALUES ('CSDC103', 'Algorithms and Data Structures', 3, 'Intermediate Programming');
INSERT INTO Subject VALUES ('NSCS101', 'Science, Technology and Society', 3, NULL);
INSERT INTO Subject VALUES ('CSDC101', 'Fundamentals of Programming', 3, NULL);
INSERT INTO Subject VALUES ('CSDC100', 'Introduction to Computing', 3, NULL);
INSERT INTO Subject VALUES ('MTHS101', 'Mathematics in the Modern World', 3, NULL);

INSERT INTO Room VALUES ('P112', 1, 'Phelan');
INSERT INTO Room VALUES ('AL212/CSLAB3', 2, 'Alingal');
INSERT INTO Room VALUES ('S216', 2, 'Santos');
INSERT INTO Room VALUES ('RB411', 4, 'Bonoan');
INSERT INTO Room VALUES ('AL414', 4, 'Alingal');
INSERT INTO Room VALUES ('P216/CSLAB1', 2, 'Phelan');
INSERT INTO Room VALUES ('B212', 2, 'Burns');
INSERT INTO Room VALUES ('AR311', 3, 'Arrupe');
INSERT INTO Room VALUES ('D413', 4, 'Dolan');
INSERT INTO Room VALUES ('S114', 1, 'Santos');

INSERT INTO Section VALUES ('N4Am', 'CSDC104', 'AL212/CSLAB3');
INSERT INTO Section VALUES ('N1Am', 'CSDC103', 'P216/CSLAB1');
INSERT INTO Section VALUES ('ZS11Am', 'ISMC111', 'P112');
INSERT INTO Section VALUES ('ZT12Am', 'NSCS101', 'AL414');
INSERT INTO Section VALUES ('ZC12Am', 'CSDC100', 'P216/CSLAB1');
INSERT INTO Section VALUES ('ZT11Am', 'MTHS101', 'B212');
INSERT INTO Section VALUES ('N9Am', 'PHIN102', 'RB411');
INSERT INTO Section VALUES ('N1Am', 'CSDC104', 'AL212/CSLAB3');
INSERT INTO Section VALUES ('N2Am', 'PHIN102', 'D413');
INSERT INTO Section VALUES ('ZS11Am', 'SOCS101', 'S216');

INSERT INTO Enrolled_Subject VALUES (0000, '1st Semester', '2024-2025', 'TTh', '10:30', '12:00', 150, 0001, 202300001, 'PHIN102', 'N9Am');
INSERT INTO Enrolled_Subject VALUES (0001, '1st Semester', '2024-2025', 'TTh', '10:30', '12:00', 150, 0001, 202300002, 'PHIN102', 'N9Am');
INSERT INTO Enrolled_Subject VALUES (0002, '1st Semester', '2024-2025', 'TTh', '10:30', '12:00', 150, 0001, 202200002, 'PHIN102', 'N9Am');
INSERT INTO Enrolled_Subject VALUES (0003, '1st Semester', '2024-2025', 'MW', '09:00', '10:30', 150, 0005, 202400001, 'SOCS101', 'ZS11Am');
INSERT INTO Enrolled_Subject VALUES (0004, '1st Semester', '2024-2025', 'MW', '09:00', '10:30', 150, 0005, 202400002, 'SOCS101', 'ZS11Am');
INSERT INTO Enrolled_Subject VALUES (0005, '1st Semester', '2024-2025', 'MW', '09:00', '10:30', 150, 0005, 202400003, 'SOCS101', 'ZS11Am');
INSERT INTO Enrolled_Subject VALUES (0006, '1st Semester', '2024-2025', 'MW', '09:00', '10:30', 150, 0005, 202400004, 'SOCS101', 'ZS11Am');
INSERT INTO Enrolled_Subject VALUES (0007, '1st Semester', '2024-2025', 'TTh', '01:30', '03:00', 150, 0000, 202300001, 'CSDC104', 'N4Am');
INSERT INTO Enrolled_Subject VALUES (0008, '1st Semester', '2024-2025', 'MW', '03:00', '04:30', 150, 0002, 202400001, 'MTHS101', 'ZT11Am');
INSERT INTO Enrolled_Subject VALUES (0009, '1st Semester', '2024-2025', 'MW', '03:00', '04:30', 150, 0002, 202400002, 'MTHS101', 'ZT11Am');

INSERT INTO Attendance VALUES (0000, 'onsite', TO_DATE('2024-12-18', 'yyyy-MM-dd'), NULL, NULL, 'present', 202300001, 0000);
INSERT INTO Attendance VALUES (0001, 'onsite', TO_DATE('2024-12-18', 'yyyy-MM-dd'), NULL, NULL, 'present', 202300002, 0001);
INSERT INTO Attendance VALUES (0002, 'onsite', TO_DATE('2024-12-18', 'yyyy-MM-dd'), 13, NULL, 'late', 202200002, 0002);
INSERT INTO Attendance VALUES (0003, 'onsite', TO_DATE('2024-12-18', 'yyyy-MM-dd'), 5, NULL, 'late', 202400001, 0000);
INSERT INTO Attendance VALUES (0004, 'onsite', TO_DATE('2024-12-18', 'yyyy-MM-dd'), NULL, NULL, 'present', 202400002, 0000);
INSERT INTO Attendance VALUES (0005, 'onsite', TO_DATE('2024-12-18', 'yyyy-MM-dd'), NULL, NULL, 'present', 202400003, 0000);
INSERT INTO Attendance VALUES (0006, 'onsite', TO_DATE('2024-12-18', 'yyyy-MM-dd'), NULL, 'cough and cold', 'absent', 202400004, 0000);
INSERT INTO Attendance VALUES (0007, 'onsite', TO_DATE('2024-12-18', 'yyyy-MM-dd'), 7, NULL, 'late', 202300001, 0000);
INSERT INTO Attendance VALUES (0008, 'onsite', TO_DATE('2024-12-18', 'yyyy-MM-dd'), NULL, NULL, 'present', 202400001, 0000);
INSERT INTO Attendance VALUES (0009, 'onsite', TO_DATE('2024-12-18', 'yyyy-MM-dd'), NULL, NULL, 'present', 202400002, 0000);

COMMIT;