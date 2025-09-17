create database chatbot_student;
use student_management;
CREATE TABLE Department (
    department_id INT PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL
);
CREATE TABLE Student (
    register_number VARCHAR(20) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    dob DATE,
    department_id INT,
    enrollment_year INT,
    FOREIGN KEY (department_id) REFERENCES Department(department_id)
);
CREATE TABLE StudentLogin (
    register_number VARCHAR(20) PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    FOREIGN KEY (register_number) REFERENCES Student(register_number)
);
CREATE TABLE Subject (
    subject_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department_id INT,
    semester INT,
    faculty_id INT,
    FOREIGN KEY (department_id) REFERENCES Department(department_id),
    FOREIGN KEY (faculty_id) REFERENCES Faculty(faculty_id)
);
CREATE TABLE Faculties (
    faculty_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    department_id INT,
    designation VARCHAR(50),
    FOREIGN KEY (department_id) REFERENCES Department(department_id)
);
CREATE TABLE FacultiesLogin (
    faculty_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    FOREIGN KEY (faculty_id) REFERENCES Faculty(faculty_id)
);

CREATE TABLE Admins (
    admin_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15)
);
CREATE TABLE AdminsLogin (
    admin_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    FOREIGN KEY (admin_id) REFERENCES Admin(admin_id)
);
CREATE TABLE Fees_student (
    fee_id INT PRIMARY KEY,
    register_number VARCHAR(20),
    amount DECIMAL(10,2),
    due_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (register_number) REFERENCES Student(register_number)
);
CREATE TABLE PaymentMethod (
    payment_id INT PRIMARY KEY,
    register_number VARCHAR(20),
    method VARCHAR(50), -- e.g., UPI, Credit Card, Net Banking
    transaction_date DATE,
    amount_paid DECIMAL(10,2),
    FOREIGN KEY (register_number) REFERENCES Student(register_number)
);


CREATE TABLE Scholarship (
    scholarship_id INT PRIMARY KEY,
    register_number VARCHAR(20),
    name VARCHAR(100),
    amount DECIMAL(10,2),
    awarded_date DATE,
    FOREIGN KEY (register_number) REFERENCES Student(register_number)
);
CREATE TABLE SemesterResult (
    result_id INT PRIMARY KEY,
    register_number VARCHAR(20),
    semester INT,
    arrears_count INT,
    cleared_papers INT,
    cgpa DECIMAL(4,2),
    gpa DECIMAL(4,2),
    FOREIGN KEY (register_number) REFERENCES Student(register_number)
);

CREATE TABLE Attendances (
    attendance_id INT PRIMARY KEY,
    register_number VARCHAR(20),
    subject_id INT,
    class_date DATE,
    status VARCHAR(10), -- Present / Absent
    FOREIGN KEY (register_number) REFERENCES Student(register_number),
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);
ALTER TABLE department
ADD COLUMN department_name VARCHAR(255);
INSERT INTO department (department_id, name)
VALUES (1, 'Artificial Intelligence and Data Science');
INSERT INTO Student 
(register_number, name, email, phone, dob, department_id, enrollment_year) 
VALUES 
('810723243079', 'preethi.k', 'preethi.k@care.ac.in', '9042839336', '2005-07-13', 1, 2023);
INSERT INTO Student (register_number, name, email, phone, dob, department_id, enrollment_year) 
VALUES ('810723243071', 'nitheyashri.d', 'nitheyashri.d@care.ac.in', '6374867542', '2006-01-25', 1, 2023);

INSERT INTO Student (register_number, name, email, phone, dob, department_id, enrollment_year) 
VALUES ('810723243100', 'senthilvelan.p', 'senthilvelan.p@care.ac.in', '9080141237', '2006-03-22', 1, 2023);

INSERT INTO Student (register_number, name, email, phone, dob, department_id, enrollment_year) 

INSERT INTO StudentLogin (register_number, username, password_hash) 
VALUES ('810723243079', 'preethi.k', 'hashed_password_1');

INSERT INTO StudentLogin (register_number, username, password_hash) 
VALUES ('810723243071', 'nitheyashri.d', 'hashed_password_2');

INSERT INTO StudentLogin (register_number, username, password_hash) 
VALUES ('810723243100', 'senthilvelan.p', 'hashed_password_3');

INSERT INTO StudentLogin (register_number, username, password_hash) 
VALUES ('810723243067', 'musthaq ahamed.s', 'hashed_password_4');

INSERT INTO StudentLogin (register_number, username, password_hash) 
VALUES ('810723243079', 'preethi.k', 'hashed_password_1');

INSERT INTO Faculties (faculty_id, name, email, phone, department_id, designation) VALUES
(101, 'Dr. Ramesh Kumar', 'ramesh.kumar@care.ac.in', '9876543210', 1, 'Professor');

INSERT INTO Faculties (faculty_id, name, email, phone, department_id, designation) VALUES
(102, 'Ms. Priya Sharma', 'priya.sharma@care.ac.in', '8765432109', 1, 'Assistant Professor');

DESCRIBE faculty;
INSERT INTO Faculties(faculty_id, name, email, phone, department_id, designation) VALUES
(101, 'Dr. Ramesh Kumar', 'ramesh.kumar@care.ac.in', '9876543210', 1, 'Professor');

INSERT INTO FacultiesLogin (faculty_id, username, password_hash)
VALUES (101, 'ramesh.kumar', 'hashed_faculty_password_1');
SELECT * FROM faculty WHERE faculty_id = 101;
INSERT INTO faculties(faculty_id, faculty_name, email, phone, department_id, designation)
VALUES (101, 'Dr. Ramesh Kumar', 'ramesh.kumar@care.ac.in', '9876543210', 1, 'Professor');
INSERT INTO faculties (faculty_id, name, email, phone, department_id, designation)
VALUES (101, 'Dr. Ramesh Kumar', 'ramesh.kumar@care.ac.in', '9876543210', 1, 'Professor');

UPDATE faculties
SET name = 'Dr. Ramesh Kumar',
    email = 'ramesh.kumar@care.ac.in',
    phone = '9876543210',
    department_id = 1,
    designation = 'Professor'
WHERE faculty_id = 101;

INSERT INTO FacultiesLogin (faculty_id, username, password_hash)
VALUES (101, 'ramesh.kumar', 'hashed_faculty_password_1');
SELECT CONSTRAINT_NAME 
FROM information_schema.KEY_COLUMN_USAGE 
WHERE TABLE_NAME = 'FacultiesLogin' AND COLUMN_NAME = 'faculty_id';
ALTER TABLE FacultiesLogin
DROP FOREIGN KEY facultieslogin_ibfk_1;
ALTER TABLE FacultiesLogin
ADD CONSTRAINT fk_faculty_login
FOREIGN KEY (faculty_id) REFERENCES faculties(faculty_id);
INSERT INTO FacultiesLogin (faculty_id, username, password_hash)
VALUES (101, 'ramesh.kumar', 'hashed_faculty_password_1');
UPDATE faculties
SET name = 'Dr. Deepa Sundar',
    email = 'deepa.sundar@care.ac.in',
    phone = '9876501234',
    department_id = 1,
    designation = 'Associate Professor'
WHERE faculty_id = 102;
INSERT INTO FacultiesLogin (faculty_id, username, password_hash)
VALUES (103, 'deepa.sundar', 'hashed_faculty_password_2');

UPDATE faculties
SET name = 'Ms. Priya Sharma',
    email = 'priya.sharma@care.ac.in',
    phone = '8765432109',
    department_id = 1,
    designation = 'Assistant Professor'
WHERE faculty_id = 102;
INSERT INTO FacultiesLogin (faculty_id, username, password_hash)
VALUES (102, 'priya.sharma', 'hashed_faculty_password_3');

INSERT INTO Admins (admin_id, name, email, phone) VALUES
(1, 'Mr. Suresh Babu', 'suresh.babu@care.ac.in', '9123456780');
INSERT INTO Admins (admin_id, name, email, phone) VALUES
(2, 'Ms. Kavitha R.', 'kavitha.r@care.ac.in', '9876543211');
INSERT INTO AdminsLogin (admin_id, username, password_hash) VALUES
(1, 'suresh.babu', 'hashed_admin_password_1');
INSERT INTO AdminsLogin (admin_id, username, password_hash)
VALUES (2, 'kavitha.r', 'hashed_admin_password_2');
INSERT INTO admin (admin_id, name, email, phone)
VALUES (2, 'Ms. Kavitha R', 'kavitha.r@care.ac.in', '9876543211');
UPDATE admins
SET name = 'Ms. Kavitha R',
    email = 'kavitha.r@care.ac.in',
    phone = '9876543211'
WHERE admin_id = 2;
INSERT INTO AdminsLogin (admin_id, username, password_hash)
VALUES (2, 'kavitha.r', 'hashed_admin_password_2');
SELECT * FROM admin WHERE admin_id = 2;
UPDATE admins
SET name = 'Ms. Kavitha R',
    email = 'kavitha.r@care.ac.in',
    phone = '9876543211'
WHERE admin_id = 2;
INSERT INTO AdminsLogin (admin_id, username, password_hash)
VALUES (2, 'kavitha.r', 'hashed_admin_password_2');
DESCRIBE admin;
INSERT INTO admins (admin_id, name, email, phone)
VALUES (2, 'Ms. Kavitha R', 'kavitha.r@care.ac.in', '9876543211');
INSERT INTO Subject (subject_id, name, department_id, semester, faculty_id) VALUES
(201, 'Data Structures', 1, 3, 101),
(202, 'Thermodynamics', 1, 3, 102),
(203, 'Circuit Theory', 1, 2, 101),
(204, 'Engineering Mathematics', 1, 1, 102);
-- Drop the incorrect foreign key
ALTER TABLE Subject
DROP FOREIGN KEY subject_ibfk_2;

-- Add the correct foreign key referencing `faculties`
ALTER TABLE Subject
ADD CONSTRAINT fk_subject_faculty
FOREIGN KEY (faculty_id) REFERENCES faculties(faculty_id);
INSERT INTO Subject (subject_id, name, department_id, semester, faculty_id) VALUES
(201, 'Data Structures', 1, 3, 101),
(202, 'Thermodynamics', 1, 3, 102),
(203, 'Circuit Theory', 1, 2, 101),
(204, 'Engineering Mathematics', 1, 1, 102);

INSERT INTO Subject (subject_id, name, department_id, semester, faculty_id) VALUES
(201, 'Data Structures', 1, 3, 101);
-- Drop the incorrect foreign key
ALTER TABLE Subject
DROP FOREIGN KEY subject_ibfk_2;

-- Add the correct foreign key referencing `faculties`
ALTER TABLE Subject
ADD CONSTRAINT fk_subject_faculty
FOREIGN KEY (faculty_id) REFERENCES faculties(faculty_id);
INSERT INTO Subject (subject_id, name, department_id, semester, faculty_id) VALUES
(201, 'Data Structures', 1, 3, 101),
INSERT INTO Subject (subject_id, name, department_id, semester, faculty_id)
VALUES (201, 'Data Structures', 1, 3, 101);
SELECT * FROM faculties WHERE faculty_id IN (101, 102);
SELECT * FROM department WHERE department_id = 1;

INSERT INTO Subject (subject_id, name, department_id, semester, faculty_id) VALUES
(201, 'Data Structures', 1, 3, 101);
INSERT INTO Subject (subject_id, name, department_id, semester, faculty_id)
VALUES (201, 'Data Structures', 1, 3, 101);

INSERT INTO Subject (subject_id, name, department_id, semester, faculty_id)
VALUES (201, 'Data Structures', 1, 3, 101);

INSERT INTO Subject (subject_id, name, department_id, semester, faculty_id)
VALUES (202, 'Thermodynamics', 1, 3, 102);

INSERT INTO Subject (subject_id, name, department_id, semester, faculty_id)
VALUES (203, 'Circuit Theory', 1, 2, 101);

INSERT INTO Subject (subject_id, name, department_id, semester, faculty_id)
VALUES (204, 'Engineering Mathematics', 1, 1, 102);

INSERT INTO Subject (subject_id, name, department_id, semester, faculty_id)
VALUES (205, 'Operating Systems', 1, 4, 101);

INSERT INTO Subject (subject_id, name, department_id, semester, faculty_id)
VALUES (206, 'Fluid Mechanics', 1, 4, 102);

INSERT INTO Subject (subject_id, name, department_id, semester, faculty_id)
VALUES (207, 'Digital Electronics', 1, 5, 101);

INSERT INTO Subject (subject_id, name, department_id, semester, faculty_id)
VALUES (208, 'Machine Design', 1, 5, 102);

SELECT TABLE_NAME, COLUMN_NAME, CONSTRAINT_NAME, REFERENCED_TABLE_NAME, REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_NAME = 'Subject' AND COLUMN_NAME = 'faculty_id';
-- Drop the incorrect foreign key
ALTER TABLE Subject
DROP FOREIGN KEY subject_ibfk_2;

-- Add the correct foreign key referencing `faculties`
ALTER TABLE Subject
ADD CONSTRAINT fk_subject_faculty_2
FOREIGN KEY (faculty_id) REFERENCES faculties(faculty_id);
INSERT INTO Subject (subject_id, name, department_id, semester, faculty_id)
VALUES (208, 'Machine Design', 1, 5, 102);
INSERT INTO Subject (subject_id, name, department_id, semester, faculty_id)
VALUES (207, 'Digital Electronics', 1, 5, 101);
INSERT INTO Subject (subject_id, name, department_id, semester, faculty_id)
VALUES (206, 'Fluid Mechanics', 1, 4, 102);
INSERT INTO Subject (subject_id, name, department_id, semester, faculty_id)
VALUES (204, 'Engineering Mathematics', 1, 1, 102);

INSERT INTO Fees (fee_id, register_number, amount, due_date, status)
VALUES (301, '810723243079', 50000.00, '2025-08-01', 'Paid');


INSERT INTO Fees (fee_id, register_number, amount, due_date, status)
VALUES (302, '810723243071', 50000.00, '2025-08-01', 'Unpaid');

INSERT INTO Fees (fee_id, register_number, amount, due_date, status)
VALUES (303, '810723243100', 50000.00, '2025-08-01', 'Paid');

INSERT INTO Fees (fee_id, register_number, amount, due_date, status)
VALUES (304, '810723243067', 50000.00, '2025-08-01', 'Paid');

ALTER TABLE Fees
ADD COLUMN register_number VARCHAR(20);
DESCRIBE Fees;
ALTER TABLE Fees
DROP FOREIGN KEY fk_fees_student;

ALTER TABLE Fees
DROP COLUMN student_id;

ALTER TABLE Fees
ADD COLUMN register_number VARCHAR(20),
ADD CONSTRAINT fk_fees_register
FOREIGN KEY (register_number) REFERENCES Student(register_number);
DESCRIBE Fees;
DESCRIBE Student;
INSERT INTO Fees (fee_id, register_number, amount, due_date, status)
VALUES (301, '810723243079', 50000.00, '2025-08-01', 'Paid');
ALTER TABLE Fees
DROP COLUMN student_id;
ALTER TABLE Fees
DROP FOREIGN KEY fees_ibfk_1;
SELECT CONSTRAINT_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_NAME = 'Fees' AND COLUMN_NAME = 'student_id';
ALTER TABLE Fees
DROP COLUMN student_id;
ALTER TABLE Fees
ADD CONSTRAINT fk_fees_register
FOREIGN KEY (register_number) REFERENCES Student(register_number);
INSERT INTO Fees (fee_id, register_number, amount, due_date, status)
VALUES (301, '810723243079', 50000.00, '2025-08-01', 'Paid');
-- Allow NULL values
ALTER TABLE Fees
MODIFY COLUMN semester INT NULL;

-- Or set a default value
ALTER TABLE Fees
MODIFY COLUMN semester INT DEFAULT 1;
INSERT INTO Fees (fee_id, register_number, amount, due_date, status)
VALUES (301, '810723243079', 50000.00, '2025-08-01', 'Paid');
INSERT INTO Fees (fee_id, register_number, amount, due_date, status, semester)
VALUES (302, '810723243071', 50000.00, '2025-08-01', 'paid', 3);

INSERT INTO Fees (fee_id, register_number, amount, due_date, status, semester)
VALUES (303, '810723243100', 50000.00, '2025-08-01', 'Paid', 3);

INSERT INTO Fees (fee_id, register_number, amount, due_date, status, semester)
VALUES (304, '810723243067', 50000.00, '2025-08-01', 'Paid', 3);

INSERT INTO PaymentMethod (payment_id, register_number, method, transaction_date, amount_paid)
VALUES (401, '810723243079', 'UPI', '2025-07-15', 50000.00);

INSERT INTO PaymentMethod (payment_id, register_number, method, transaction_date, amount_paid)
VALUES (402, '810723243100', 'Credit Card', '2025-07-20', 50000.00);

INSERT INTO PaymentMethod (payment_id, register_number, method, transaction_date, amount_paid)
VALUES (403, '810723243067', 'Net Banking', '2025-07-18', 50000.00);

INSERT INTO PaymentMethod (payment_id, register_number, method, transaction_date, amount_paid)
VALUES (404, '810723243071', 'UPI', '2025-07-22', 50000.00);

INSERT INTO Scholarship (scholarship_id, register_number, name, amount, awarded_date)
VALUES (501, '810723243079', 'Merit Scholarship', 10000.00, '2025-07-10');

INSERT INTO Scholarship (scholarship_id, register_number, name, amount, awarded_date)
VALUES (502, '810723243100', 'Sports Scholarship', 8000.00, '2025-07-12');


INSERT INTO Scholarship (scholarship_id, register_number, name, amount, awarded_date)
VALUES (503, '810723243067', 'Need-Based Scholarship', 9000.00, '2025-07-14');

INSERT INTO Scholarship (scholarship_id, register_number, name, amount, awarded_date)
VALUES (504, '810723243071', 'Women in Tech Scholarship', 12000.00, '2025-07-16');
INSERT INTO SemesterResult (result_id, register_number, semester, arrears_count, cleared_papers, cgpa, gpa)
VALUES (601, '810723243079', 3, 0, 6, 8.5, 8.7);

INSERT INTO SemesterResult (result_id, register_number, semester, arrears_count, cleared_papers, cgpa, gpa)
VALUES (602, '810723243071', 3, 2, 4, 6.2, 6.5);

INSERT INTO SemesterResult (result_id, register_number, semester, arrears_count, cleared_papers, cgpa, gpa)
VALUES (603, '810723243100', 3, 1, 5, 7.8, 8.0);

INSERT INTO SemesterResult (result_id, register_number, semester, arrears_count, cleared_papers, cgpa, gpa)
VALUES (604, '810723243067', 3, 0, 6, 9.0, 9.2);

INSERT INTO Attendance (attendance_id, register_number, subject_id, class_date, status)
VALUES (701, '810723243079', 201, '2025-09-01', 'Present');

INSERT INTO Attendance (attendance_id, register_number, subject_id, class_date, status)
VALUES (702, '810723243079', 202, '2025-09-01', 'Absent');

INSERT INTO Attendance (attendance_id, register_number, subject_id, class_date, status)
VALUES (703, '810723243071', 201, '2025-09-01', 'Present');

INSERT INTO Attendance (attendance_id, register_number, subject_id, class_date, status)
VALUES (704, '810723243100', 203, '2025-09-01', 'Present');

INSERT INTO Attendance (attendance_id, register_number, subject_id, class_date, status)
VALUES (705, '810723243067', 204, '2025-09-01', 'Present');

ALTER TABLE Attendance
ADD COLUMN register_number VARCHAR(20);

ALTER TABLE Attendance
ADD CONSTRAINT fk_attendance_register
FOREIGN KEY (register_number) REFERENCES Student(register_number);

DESCRIBE Attendance;
ALTER TABLE Attendance
ADD COLUMN subject_id INT;

ALTER TABLE Attendance
ADD CONSTRAINT fk_attendance_subject
FOREIGN KEY (subject_id) REFERENCES Subject(subject_id);

INSERT INTO Attendance (attendance_id, register_number, subject_id, class_date, status)
VALUES (705, '810723243067', 204, '2025-09-01', 'Present');
ALTER TABLE Attendance
ADD COLUMN class_date DATE;
ALTER TABLE Attendance
ADD COLUMN status ENUM('Present', 'Absent');
INSERT INTO Attendance (attendance_id, register_number, subject_id, class_date, attendance_status)
VALUES (705, '810723243067', 204, '2025-09-01', 'Present');
ALTER TABLE Attendance
ADD COLUMN status VARCHAR(10);
SHOW COLUMNS FROM Attendance LIKE 'status';
DESCRIBE Attendance;
INSERT INTO Attendance (attendance_id, register_number, subject_id, class_date, status)
VALUES (705, '810723243067', 204, '2025-09-01', 'Present');
SHOW CREATE TABLE Attendance;
`some_column` INT GENERATED ALWAYS AS (some_expression)
ALTER TABLE Attendance
ADD COLUMN attendance_ratio INT GENERATED ALWAYS AS (attended_classes / total_classes);
ALTER TABLE Attendance
ADD COLUMN attendance_ratio DECIMAL(5,2)
GENERATED ALWAYS AS (
  CASE WHEN total_classes = 0 THEN 0 ELSE attended_classes / total_classes END
) STORED;
DESCRIBE Attendance;
SELECT * FROM Attendance
ORDER BY class_date, register_number;
SELECT register_number, COUNT(*) AS total_classes,
       SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) AS attended_classes
FROM Attendance
GROUP BY register_number;
CREATE TABLE AttendanceSummary (
  register_number VARCHAR(20),
  total_classes INT,
  attended_classes INT,
  attendance_percentage DECIMAL(5,2)
);
INSERT INTO AttendanceSummary (register_number, total_classes, attended_classes, attendance_percentage)
SELECT register_number,
       COUNT(*) AS total_classes,
       SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) AS attended_classes,
       ROUND(SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attendance_percentage
FROM Attendance
GROUP BY register_number;
INSERT INTO Attendance (attendance_id, register_number, subject_id, class_date, status)
VALUES (702, '810723243079', 202, '2025-09-01', 'Absent');

INSERT INTO Attendance (attendance_id, register_number, subject_id, class_date, status)
VALUES (703, '810723243071', 201, '2025-09-01', 'Present');

INSERT INTO Attendance (attendance_id, register_number, subject_id, class_date, status)
VALUES (704, '810723243100', 203, '2025-09-01', 'Present');
SHOW CREATE TABLE Attendance;
attendance_ratio DECIMAL(5,2) GENERATED ALWAYS AS (attended_classes / total_classes)
ALTER TABLE Attendance
ADD COLUMN attendance_ratio DECIMAL(5,2)
GENERATED ALWAYS AS (
  CASE 
    WHEN total_classes = 0 THEN 0 
    ELSE attended_classes / total_classes 
  END
) STORED;
ALTER TABLE Attendance
ADD COLUMN attendance_ratio DECIMAL(5,2)
GENERATED ALWAYS AS (
  CASE 
    WHEN total_classes = 0 THEN 0 
    ELSE attended_classes / total_classes 
  END
) STORED;
DESCRIBE Attendance;
ALTER TABLE Attendance
MODIFY COLUMN attendance_ratio DECIMAL(5,2)
GENERATED ALWAYS AS (
  CASE 
    WHEN total_classes = 0 THEN 0 
    ELSE attended_classes / total_classes 
  END
) STORED;
ALTER TABLE Attendance DROP COLUMN attendance_ratio;

ALTER TABLE Attendance
ADD COLUMN attendance_ratio DECIMAL(5,2)
GENERATED ALWAYS AS (
  CASE 
    WHEN total_classes = 0 THEN 0 
    ELSE attended_classes / total_classes 
  END
) STORED;
ALTER TABLE Attendance DROP COLUMN attendance_ratio;

ALTER TABLE Attendance
ADD COLUMN attendance_ratio DECIMAL(5,2)
GENERATED ALWAYS AS (
  CASE 
    WHEN total_classes = 0 THEN 0 
    ELSE attended_classes / total_classes 
  END
) STORED;

ALTER TABLE Attendance
MODIFY COLUMN attendance_ratio DECIMAL(5,2)
GENERATED ALWAYS AS (
  CASE 
    WHEN total_classes IS NULL OR total_classes = 0 THEN 0 
    ELSE attended_classes / total_classes 
  END
) STORED;
INSERT INTO Attendance (attendance_id, register_number, subject_id, class_date, status, attended_classes, total_classes)
VALUES (705, '810723243067', 204, '2025-09-01', 'Present', 1, 1);


SHOW CREATE TABLE Attendance;
ALTER TABLE Attendance DROP COLUMN status; -- if VARCHAR
ALTER TABLE Attendance
ADD COLUMN attended_classes INT,
ADD COLUMN total_classes INT;
ALTER TABLE Attendance
MODIFY COLUMN attendance_ratio DECIMAL(5,2)
GENERATED ALWAYS AS (
  CASE 
    WHEN total_classes IS NULL OR total_classes = 0 THEN 0 
    ELSE attended_classes / total_classes 
  END
) STORED;
ALTER TABLE Attendance
ADD COLUMN attendance_ratio DECIMAL(5,2)
GENERATED ALWAYS AS (
  CASE 
    WHEN total_classes IS NULL OR total_classes = 0 THEN 0 
    ELSE attended_classes / total_classes 
  END
) STORED;

INSERT INTO Attendance (
  attendance_id, register_number, subject_id, class_date, status, attended_classes, total_classes
)
VALUES (701, '810723243055', 201, '2025-09-01', 'Present', 1, 1);

INSERT INTO Attendance (
  attendance_id, register_number, subject_id, class_date, status, attended_classes, total_classes
)
VALUES (702, '810723243079', 202, '2025-09-01', 'Absent', 0, 1);

INSERT INTO Attendance (
  attendance_id, register_number, subject_id, class_date, status, attended_classes, total_classes
)
VALUES (703, '810723243071', 203, '2025-09-01', 'Present', 1, 1);

INSERT INTO Attendance (
  attendance_id, register_number, subject_id, class_date, status, attended_classes, total_classes
)
VALUES (704, '810723243100', 204, '2025-09-01', 'Present', 1, 1);

ALTER TABLE Attendance
ADD COLUMN status ENUM('Present', 'Absent');
ALTER TABLE Attendance
ADD COLUMN status VARCHAR(10);
INSERT INTO Attendance (
  attendance_id, register_number, subject_id, class_date, status, attended_classes, total_classes
)
VALUES (704, '810723243100', 204, '2025-09-01', 'Present', 1, 1);

CREATE TABLE Attendance (
  attendance_id INT PRIMARY KEY,
  register_number VARCHAR(20),
  subject_id INT,
  class_date DATE,
  status ENUM('Present', 'Absent'),
  attended_classes INT,
  total_classes INT,
  attendance_ratio DECIMAL(5,2)
    GENERATED ALWAYS AS (
      CASE 
        WHEN total_classes IS NULL OR total_classes = 0 THEN 0 
        ELSE attended_classes / total_classes 
      END
    ) STORED
);
INSERT INTO Attendance (
  attendance_id, register_number, subject_id, class_date, status, attended_classes, total_classes
)
VALUES (101, '810723243055', 301, '2025-09-01', 'Present', 1, 1);
ALTER TABLE Attendance DROP COLUMN student_id;
ALTER TABLE Attendance MODIFY COLUMN student_id INT DEFAULT NULL;
ALTER TABLE Attendance MODIFY COLUMN student_id INT DEFAULT 0;

INSERT INTO Attendance (
  attendance_id, register_number, subject_id, subject, class_date, status, attended_classes, total_classes
)
VALUES (101, '810723243055', 301, 'Mathematics', '2025-09-01', 'Present', 1, 1);

ALTER TABLE Attendance DROP COLUMN subject;
ALTER TABLE Attendance MODIFY COLUMN subject VARCHAR(100) DEFAULT NULL;
ALTER TABLE Attendance ADD COLUMN subject VARCHAR(100) DEFAULT NULL;
INSERT INTO Attendance (
  attendance_id, register_number, subject_id, subject, class_date, status, attended_classes, total_classes
)
VALUES (105, '810723243055', 301, 'Mathematics', '2025-09-01', 'Present', 1, 1);
SHOW CREATE TABLE Attendance;
FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCAD

CREATE TABLE Attendance_stu (
  attendance_id INT PRIMARY KEY,
  register_number VARCHAR(20),
  subject_id INT,
  class_date DATE,
  status ENUM('Present', 'Absent'),
  attended_classes INT,
  total_classes INT,
  attendance_ratio DECIMAL(5,2)
    GENERATED ALWAYS AS (
      CASE 
        WHEN total_classes IS NULL OR total_classes = 0 THEN 0 
        ELSE attended_classes / total_classes 
      END
    ) STORED
);
DROP TABLE Attendance;
DROP TABLE Attendance_student;