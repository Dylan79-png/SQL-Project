------ DEPARTMENTS TABLE-------
CREATE TABLE departments (d_id INT PRIMARY KEY, d_name VARCHAR(50));
INSERT INTO departments VALUES
(1, 'Mathematics'),
(2, 'Statistics'),
(3, 'Computer Science'),
(4, 'Economics');

------ STUDENTS TABLE---
CREATE TABLE students (s_id INT PRIMARY KEY, 
s_name VARCHAR(50), 
d_id INT REFERENCES departments(d_id), email VARCHAR(100));
INSERT INTO students VALUES
(101, 'Amina', 1, 'amina@gmail.com'),
(102,'Brian', 2,'brian@gmail.com'),
(103,'Carol', 3, NULL),
(104,'David', 1, 'david@gmail.com'),
(105,'Esther', 4, NULL),
(106,'Felix',2,'felix@gmail.com');

----COURSES TABLE--
CREATE TABLE courses(c_id INT PRIMARY KEY, 
c_name VARCHAR(100), lecturer VARCHAR(30) );
INSERT INTO courses VALUES
(201,'Calculus 2','Dr John'),
(202,'Probability 2','Dr Mary'),
(203,'Database Management','Dr Peter'),
(204,'Economics 1', 'Dr James');

----ENROLLMENTS TABLE---
CREATE TABLE enrollments (e_id INT PRIMARY KEY, s_id INT, c_id INT, 
marks INT CHECK (marks BETWEEN 0 AND 100));
INSERT INTO enrollments VALUES
(1,101,201,78),
(2,101,202,65),
(3,102,202,45),
(4,103,203,82),
(5,104,201,35),
(6,105,204,NULL),
(7,106,202,55);

---viewing the departments table---
SELECT * FROM departments;
