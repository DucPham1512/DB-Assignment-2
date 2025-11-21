USE lsw;

-- ------------------------------
-- USER
-- ------------------------------
INSERT INTO user (Fname, Mname, Lname, Mail, Password, Bdate)
VALUES
('Alice', 'M', 'Johnson', 'alice@mail.com', 'pass123', '1999-04-10'),
('Brian', NULL, 'Smith', 'brian@mail.com', 'pass123', '2000-07-21'),
('Charlie', 'T', 'Brown', 'charlie@mail.com', 'pass123', '1998-12-02'),
('Diana', NULL, 'Lopez', 'diana@mail.com', 'pass123', '1997-11-11'),
('Evan', 'J', 'Adams', 'evan@mail.com', 'pass123', '1995-03-05'),

-- 20 entries thêm vào:
('Frank', NULL, 'Miller', 'frank@mail.com', 'pass123', '1999-06-14'),
('Grace', 'L', 'Harris', 'grace@mail.com', 'pass123', '1998-01-22'),
('Henry', 'A', 'Wilson', 'henry@mail.com', 'pass123', '2001-10-08'),
('Isabella', NULL, 'Moore', 'isabella@mail.com', 'pass123', '1996-09-17'),
('Jack', 'K', 'Taylor', 'jack@mail.com', 'pass123', '1997-12-19'),
('Karen', 'S', 'Anderson', 'karen@mail.com', 'pass123', '1995-03-27'),
('Leo', NULL, 'Thomas', 'leo@mail.com', 'pass123', '2000-02-14'),
('Mia', 'R', 'Jackson', 'mia@mail.com', 'pass123', '1999-01-30'),
('Nathan', 'D', 'White', 'nathan@mail.com', 'pass123', '1998-05-07'),
('Olivia', NULL, 'Martin', 'olivia@mail.com', 'pass123', '1997-07-25'),
('Peter', 'Q', 'Garcia', 'peter@mail.com', 'pass123', '1996-11-02'),
('Quinn', NULL, 'Martinez', 'quinn@mail.com', 'pass123', '2001-04-04'),
('Ryan', 'C', 'Robinson', 'ryan@mail.com', 'pass123', '1995-06-18'),
('Sophia', 'E', 'Clark', 'sophia@mail.com', 'pass123', '1999-09-09'),
('Thomas', NULL, 'Rodriguez', 'thomas@mail.com', 'pass123', '1998-03-16'),
('Uma', 'V', 'Lewis', 'uma@mail.com', 'pass123', '1997-08-23'),
('Victor', 'B', 'Lee', 'victor@mail.com', 'pass123', '1996-12-28'),
('Wendy', NULL, 'Walker', 'wendy@mail.com', 'pass123', '1999-10-12'),
('Xavier', 'N', 'Hall', 'xavier@mail.com', 'pass123', '1998-02-26'),
('Yara', 'F', 'Allen', 'yara@mail.com', 'pass123', '2000-05-15'),
('Zane', NULL, 'Young', 'zane@mail.com', 'pass123', '1997-01-09');

-- ------------------------------
-- SCHOOL ADMIN (users 1 & 2)
-- ------------------------------
INSERT INTO school_admin (User_id)
VALUES 
(1),
(2);

-- ------------------------------
-- TEACHER (users 3–7)
-- ------------------------------
INSERT INTO teacher (User_id, Start_date, Salary, Qualification)
VALUES
(3, '2020-05-12', 60000, 'PhD Computer Science'),
(4, '2021-01-10', 55000, 'MSc Computer Engineering'),
(5, '2022-09-01', 52000, 'MSc Computer Science'),
(6, '2019-03-15', 58000, 'MSc Mechanical Engineering'),
(7, '2018-11-20', 61000, 'PhD Chemical Engineering');

-- ------------------------------
-- STUDENT (users 8–25)
-- ------------------------------
INSERT INTO student (User_id, Major, Year)
VALUES
(8,  'Computer Engineering',   2),
(9,  'Computer Science',       3),
(10, 'Mechanical Engineering', 1),
(11, 'Computer Science',       2),
(12, 'Chemical Engineering',   3),
(13, 'Computer Engineering',   4),
(14, 'Mechanical Engineering', 2),
(15, 'Computer Science',       1),
(16, 'Chemical Engineering',   3),
(17, 'Computer Engineering',   4),
(18, 'Computer Science',       2),
(19, 'Mechanical Engineering', 3),
(20, 'Chemical Engineering',   1),
(21, 'Computer Engineering',   2),
(22, 'Computer Science',       3),
(23, 'Mechanical Engineering', 4),
(24, 'Chemical Engineering',   2),
(25, 'Computer Science',       1);

-- ------------------------------
-- PHONE NUMBER
-- ------------------------------
INSERT INTO phone_number (User_id, Phone)
VALUES
(1, '555-1001'),
(2, '555-2001'),
(3, '555-3001'),
(4, '555-4001'),
(5, '555-5001'),
(6, '555-6001'),
(7, '555-7001'),
(8, '555-8001'),
(9, '555-9001'),
(10, '555-10001'),

(11, '555-11001'),
(12, '555-12001'),
(13, '555-13001'),
(14, '555-14001'),
(15, '555-15001'),
(16, '555-16001'),
(17, '555-17001'),
(18, '555-18001'),
(19, '555-19001'),
(20, '555-20001'),

(21, '555-21001'),
(22, '555-22001'),
(23, '555-23001'),
(24, '555-24001'),
(25, '555-25001');

-- ------------------------------
-- COURSE (admin 1)
-- ------------------------------
INSERT INTO course (Course_name, Credit, Description, Created_by)
VALUES
-- CS
('Data Structures', 3, 'Fundamental data organization and algorithms', 1),
('Computer Networks', 3, 'Introduction to network architecture and protocols', 2),

-- CE
('Digital Logic Design', 3, 'Logic gates, combinational and sequential circuits', 2),
('Microprocessor and Embedded Systems', 4, 'Microcontroller architectures and embedded programming', 1),

-- ME
('Engineering Mechanics (Statics)', 3, 'Force systems, equilibrium, structures', 1),
('Thermodynamics', 3, 'Energy, heat, thermodynamic processes', 1),

-- ChE
('Organic Chemistry', 3, 'Structure, reactions, and mechanisms of organic compounds', 2),
('Chemical Process Principles', 4, 'Material and energy balances in chemical processes', 2);


-- ------------------------------
-- ROOM
-- ------------------------------
INSERT INTO room (Room_id, Capacity)
VALUES
(101, 40),
(102, 35),
(201, 50),
(202, 30),
(301, 50);


-- ------------------------------
-- CLASS (uses teachers 2 & 3, courses 1–8)
-- ------------------------------
INSERT INTO class (Course_id, Class_no, Start_time, End_time, Day_of_week, Lecturer, Room_no)
VALUES
    -- Data Structures (Course_id = 1)
    (1, 1, '09:00', '10:30', 'Monday',    3, 101),
    (1, 2, '13:00', '14:30', 'Wednesday', 3, 102),

    -- Computer Networks (Course_id = 2)
    (2, 1, '10:00', '11:30', 'Tuesday',   4, 201),

    -- Digital Logic Design (Course_id = 3)
    (3, 1, '15:00', '16:30', 'Thursday',  4, 202),

    -- Microprocessor and Embedded Systems (Course_id = 4)
    (4, 1, '08:00', '09:30', 'Friday',    4, 301),   -- offline
    (4, 2, '19:00', '20:30', 'Wednesday', 5, NULL),  -- online

    -- Engineering Mechanics (Statics) (Course_id = 5)
    (5, 1, '09:00', '10:30', 'Tuesday',   6, 201),

    -- Thermodynamics (Course_id = 6)
    (6, 1, '14:00', '15:30', 'Thursday',  6, NULL),  -- online

    -- Organic Chemistry (Course_id = 7)
    (7, 1, '08:00', '09:30', 'Wednesday', 7, 301),

    -- Chemical Process Principles (Course_id = 8)
    (8, 1, '19:00', '20:30', 'Monday',    7, NULL);  -- online

INSERT INTO resource (Title, Upload_date, Description, Upload_by)
VALUES
    -- Materials for Data Structures (Course 1)
    ('DS Lecture 1 Slides', NOW(), 'Introduction to Data Structures', 3),
    ('DS Lab Instructions', NOW(), 'Linked lists practice', 5),

    -- Materials for Computer Networks (Course 2)
    ('Networks Chapter 1 PDF', NOW(), 'OSI model overview', 4),
    ('Network Lab 1', NOW(), 'Wireshark introduction', 5),

    -- Materials for Digital Logic Design (Course 3)
    ('Logic Circuits Notes', NOW(), 'Combinational circuit basics', 7),
    ('Flip-Flops Explained', NOW(), 'Sequential circuits overview', 6),

    -- Materials for Microprocessor & Embedded Systems (Course 4)
    ('Embedded Lecture 1', NOW(), 'Introduction to microcontrollers', 6),
    ('ARM Programming Guide', NOW(), 'Basic ARM assembly instructions', 7),

    -- Data Structures (Course 1) – tests
    ('Data Structures Project', NOW(), 'Semester-long project on implementing data structures', 5),
    ('Data Structures Midterm Exam', NOW(), 'Midterm exam for data structures', 3),
    ('Data Structures Final Exam', NOW(), 'Comprehensive final exam for Data Structures', 3),

    -- Computer Networks (Course 2) – tests
    ('Computer Networks In-class Test', NOW(), 'Quick quiz on OSI model and basic protocols', 4),
    ('Computer Networks Midterm Exam', NOW(), 'Midterm exam on networking fundamentals', 4),
    ('Computer Networks Final Exam', NOW(), 'Comprehensive final exam for Computer Networks', 4),

    -- Digital Logic Design (Course 3) – tests
    ('Digital Logic In-class Exam', NOW(), 'In-class exam on combinational circuits', 5),
    ('Digital Logic Midterm Exam', NOW(), 'Midterm exam on combinational circuits', 5),
    ('Digital Logic Final Exam', NOW(), 'Final exam on sequential circuits and FSMs', 5),

    -- Microprocessor and Embedded Systems (Course 4) – tests
    ('Embedded Systems In-class Test', NOW(), 'Quiz on microcontroller basics', 3),
    ('Embedded Systems Midterm Test', NOW(), 'Midterm exam on microcontroller basics', 4),
    ('Embedded Systems Project', NOW(), 'Project on microcontroller basics', 3),
    ('Embedded Systems Final Exam', NOW(), 'Final exam on embedded systems concepts', 4),

    -- Engineering Mechanics (Statics) (Course 5) – tests
    ('Statics Midterm Exam', NOW(), 'Midterm exam on trusses and frames', 6),
    ('Statics Project', NOW(), 'Structural analysis mini-project', 6),
    ('Statics Final Exam', NOW(), 'Final exam for Engineering Mechanics (Statics)', 6),

    -- Thermodynamics (Course 6) – tests
    ('Thermodynamics In-class Test', NOW(), 'Short quiz on basic thermodynamic concepts', 6),
    ('Thermodynamics Project', NOW(), 'Thermodynamic cycle analysis project', 7),
    ('Thermodynamics Final Exam', NOW(), 'Final exam for Thermodynamics', 6),

    -- Organic Chemistry (Course 7) – tests
    ('Organic Chemistry In-class Test', NOW(), 'Quiz on functional groups and nomenclature', 7),
    ('Organic Chemistry Midterm Exam', NOW(), 'Midterm exam on reaction mechanisms', 7),
    ('Organic Chemistry Final Exam', NOW(), 'Final exam for Organic Chemistry', 7),

    -- Chemical Process Principles (Course 8) – tests
    ('Process Principles Midterm Exam', NOW(), 'Midterm on material and energy balances', 7),
    ('Process Principles Final Exam', NOW(), 'Final exam for Chemical Process Principles', 7);



-- ------------------------------
-- MATERIAL (resource extension)
-- ------------------------------
INSERT INTO material (Mat_id, Author, File_type)
VALUES
(1, 'Prof. Alice', 'PDF'),
(2, 'Prof. Brian', 'DOCX'),
(3, 'Dr. Brown', 'PDF'),
(4, 'Dr. Lopez', 'PPTX'),
(5, 'Prof. Carter', 'DOCX'),
(6, 'Dr. Wilson', 'PDF'),
(7, 'Prof. Miller', 'DOCX'),
(8, 'Dr. Taylor', 'PPTX');

-- ------------------------------
-- ASSIGNMENT (linked 1:1 to resource)
-- ------------------------------
INSERT INTO assignment (Assignment_id, Due_date, Percentile, Format)
VALUES
-- Course 1 --
(9, '2024-03-01', 40,  'Report and Demo'),
(10, '2024-03-05', 40, 'Written Exam'),
(11, '2024-03-10', 60, 'Multiple-choice Exam'),

-- Course 2 -- 
(12, '2024-03-01', 20, 'Written Exam'),
(13, '2024-03-05', 30, 'Multiple-choice Exam'),
(14, '2024-03-10', 50, 'Multiple-choice Exam'),

-- Course 3 --
(15, '2024-03-01', 20, 'Multiple-choice Exam'),
(16, '2024-03-05', 30, 'Multiple-choice Exam'),
(17, '2024-03-10', 50, 'Multiple-choice Exam'),

-- Course 4 --
(18, '2024-03-01', 20, 'Group Presentation'),
(19, '2024-03-05', 40, 'Multiple-choice Exam'),
(20, '2024-03-10', 20, 'Report and Demo'),
(21, '2024-03-10', 60, 'Multiple-choice Exam'),

-- Course 5 --
(22, '2024-03-05', 10, 'Multiple-choice Exam'),
(23, '2024-03-10', 40, 'Report and Demo'),
(24, '2024-03-10', 50, 'Written Exam'),

-- Course 6 --
(25, '2024-03-05', 10, 'Written Exam'),
(26, '2024-03-10', 30, 'Report and Demo'),
(27, '2024-03-10', 60, 'Written Exam'),

-- Course 7 --
(28, '2024-03-05', 20, 'Online Quizes'),
(29, '2024-03-10', 20, 'Multiple-choice Exam'),
(30, '2024-03-10', 60, 'Written Exam'),

-- Course 8 --
(31, '2024-03-10', 50, 'Multiple-choice Exam'),
(32, '2024-03-10', 50, 'Multiple-choice Exam');

-- ------------------------------
-- BELONG_TO (resource linked to course/class)
-- ------------------------------
INSERT INTO belong_to (Resource_id, Course_id, Class_no)
VALUES
-- Course 1 Material
(1, 1, 2),
(2, 1, 1),

-- Course 2 Material
(3, 2, 1),
(4, 2, 1),

-- Course 3 Material
(5, 3, 1),
(6, 3, 1),

-- Course 4 Material
(7, 4, 1),
(7, 4, 2),
(8, 4, 2), 

-- Course 1 Assignment
(9, 1, 1),
(10, 1, 2),
(11, 1, 1),
(11, 1, 2),

-- Course 2 Assignment
(12, 2, 1),
(13, 2, 1),
(14, 2, 1),

-- Course 3 Assignment
(15, 3, 1),
(16, 3, 1),
(17, 3, 1),

-- Course 4 Assignment
(18, 4, 1),

(19, 4, 2),

(20, 4, 1),
(21, 4, 1),

(21, 4, 2),

-- Course 5 Assignment
(22, 5, 1),
(23, 5, 1),
(24, 5, 1),

-- Course 6 Assignment
(25, 6, 1),
(26, 6, 1),
(27, 6, 1),

-- Course 7 Assignment
(28, 7, 1),
(29, 7, 1),
(30, 7, 1),

-- Course 8 Assignment
(31, 8, 1),
(32, 8, 1);

-- ------------------------------
-- ATTEND (attendance tracking)
-- ------------------------------
INSERT INTO attend (Stu_id, Course_id, Class_no, Present, Absent)
VALUES
    -- Data Structures (Course_id = 1)
    (9,  1, 1, 0, 0),
    (15, 1, 1, 0, 0),

    (18, 1, 2, 0, 0),
    (22, 1, 2, 0, 0),
    (25, 1, 2, 0, 0),

    -- Computer Networks (Course_id = 2)
    (9,  2, 1, 0, 0),
    (13, 2, 1, 0, 0),
    (21, 2, 1, 0, 0),

    -- Digital Logic Design (Course_id = 3)
    (8,  3, 1, 0, 0),
    (13, 3, 1, 0, 0),
    (17, 3, 1, 0, 0),

    -- Microprocessor and Embedded Systems (Course_id = 4)
    (8,  4, 1, 0, 0),
    (17, 4, 1, 0, 0),

    (13, 4, 2, 0, 0),
    (21, 4, 2, 0, 0),

    -- Engineering Mechanics (Statics) (Course_id = 5)
    (10, 5, 1, 0, 0),
    (14, 5, 1, 0, 0),

    -- Thermodynamics (Course_id = 6)
    (19, 6, 1, 0, 0),
    (23, 6, 1, 0, 0),
    (12, 6, 1, 0, 0),

    -- Organic Chemistry (Course_id = 7)
    (16, 7, 1, 0, 0),
    (20, 7, 1, 0, 0),

    -- Chemical Process Principles (Course_id = 8)
    (24, 8, 1, 0, 0),
    (12, 8, 1, 0, 0);

-- ------------------------------
-- ASSIGN_TO (student grades)
-- ------------------------------
INSERT INTO assign_to (Stu_id, Assignment_id, Grade)
VALUES

-- Course 1
    -- Class 1
(9,9,6.5),
(9,11,3.0),

(15,9,9.5),
(15,11,7.0),

    -- Class 2
(18,10,2.5),
(18,11,5.0),

(22,10,8.5),
(22,11,4.0),

(25,10,10.0),
(25,11,6.0),

-- Course 2
(9,12,7.5),
(9,13,1.0),
(9,14,4.5),

(13,12,8.0),
(13,13,2.0),
(13,14,6.5),

(21,12,3.5),
(21,13,9.0),
(21,14,5.5),

-- Course 3
(8,15,0.5),
(8,16,7.0),
(8,17,4.0),

(13,15,6.0),
(13,16,9.5),
(13,17,2.5),

(17,15,8.0),
(17,16,1.5),
(17,17,10.0),

-- Course 4
    -- Class 1
(8,18,5.5),
(8,20,3.5),
(8,21,7.5),

(17,18,9.0),
(17,20,4.5),
(17,21,0.0),

    -- Class 2
(13,19,6.5),
(13,21,1.5),

(21,19,8.5),
(21,21,3.0),

-- Course 5
(10,22,2.0),
(10,23,9.5),
(10,24,4.5),

(14,22,7.0),
(14,23,5.5),
(14,24,8.0),

-- Course 6
(12,25,3.5),
(12,26,6.0),
(12,27,9.0),

(19,25,1.5),
(19,26,8.0),
(19,27,4.5),

(23,25,10.0),
(23,26,0.5),
(23,27,7.5),

-- Course 7
(16,28,6.0),
(16,29,3.0),
(16,30,8.5),

(20,28,9.5),
(20,29,2.0),
(20,30,5.5),

-- Course 8
(12,31,4.0),
(12,32,7.5),

(24,31,0.5),
(24,32,9.0);


-- ------------------------------
-- PREREQUISITE
-- ------------------------------
INSERT INTO prerequisite (Prerequisite_id, Course_id)
VALUES
(1, 3),
(1, 2),
(2, 4),
(6,7),
(6,8);

-- ------------------------------
-- MODIFY (admin modifies courses)
-- ------------------------------
INSERT INTO modify (Course_id, Admin_id)
VALUES
(1, 1),
(4, 2),
(5, 1),
(7, 1),
(8,2);

-- ------------------------------
-- TUTOR (students tutor each other)
-- ------------------------------
INSERT INTO tutor (Stu_id, Tutor_id)
VALUES
(22, 16),
(13, 23),
(13, 9),
(12, 8),
(24, 19);