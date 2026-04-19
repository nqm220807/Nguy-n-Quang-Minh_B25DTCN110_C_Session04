CREATE DATABASE OnlineLearning;
USE OnlineLearning;

CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Instructor (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100)
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    description TEXT,
    total_sessions INT CHECK (total_sessions > 0),
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Result (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    midterm_score DECIMAL(4,2) CHECK (midterm_score BETWEEN 0 AND 10),
    final_score DECIMAL(4,2) CHECK (final_score BETWEEN 0 AND 10),
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student (full_name, birth_date, email) VALUES
('Nguyen Van A', '2004-05-10', 'a@gmail.com'),
('Tran Thi B', '2003-08-15', 'b@gmail.com'),
('Le Van C', '2004-01-20', 'c@gmail.com'),
('Pham Thi D', '2003-12-01', 'd@gmail.com'),
('Hoang Van E', '2004-07-07', 'e@gmail.com');

INSERT INTO Instructor (full_name, email) VALUES
('Thay An', 'an@gmail.com'),
('Co Binh', 'binh@gmail.com'),
('Thay Cuong', 'cuong@gmail.com'),
('Co Dao', 'dao@gmail.com'),
('Thay Em', 'em@gmail.com');

INSERT INTO Course (course_name, description, total_sessions, instructor_id) VALUES
('SQL Co Ban', 'Hoc SQL tu dau', 20, 1),
('Java', 'Lap trinh Java', 25, 2),
('Python', 'Lap trinh Python', 30, 3),
('Web', 'HTML CSS JS', 15, 4),
('AI', 'Nhap mon AI', 40, 5);

INSERT INTO Enrollment (student_id, course_id, enroll_date) VALUES
(1,1,'2026-01-01'),
(1,2,'2026-01-02'),
(2,1,'2026-01-03'),
(3,3,'2026-01-04'),
(4,4,'2026-01-05'),
(5,5,'2026-01-06');

INSERT INTO Result (student_id, course_id, midterm_score, final_score) VALUES
(1,1,8.5,9.0),
(1,2,7.0,8.0),
(2,1,6.5,7.5),
(3,3,9.0,9.5),
(4,4,5.5,6.0),
(5,5,8.0,8.5);

UPDATE Student
SET email = 'newemail@gmail.com'
WHERE student_id = 1;

UPDATE Course
SET description = 'SQL tu co ban den nang cao'
WHERE course_id = 1;

UPDATE Result
SET final_score = 9.5
WHERE student_id = 1 AND course_id = 1;

DELETE FROM Enrollment
WHERE student_id = 5 AND course_id = 5;

DELETE FROM Result
WHERE student_id = 5 AND course_id = 5;

SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;

SELECT s.full_name, c.course_name, r.final_score
FROM Result r
JOIN Student s ON r.student_id = s.student_id
JOIN Course c ON r.course_id = c.course_id;