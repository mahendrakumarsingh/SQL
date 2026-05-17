-- Student Management System
-- made by Mahendra Kumar Singh
-- date : 17/05/2026


-- first create the database
create database StudentManagementSystem;
use StudentManagementSystem;


-- departments table
create table Departments (
    dept_id int primary key auto_increment,
    dept_name varchar(100) not null,
    hod_name varchar(100)
);

-- students table
create table Students (
    student_id int primary key auto_increment,
    fname varchar(50) not null,
    lname varchar(50) not null,
    email varchar(100) unique not null,
    phone varchar(15),
    dob date,
    dept_id int,
    foreign key (dept_id) references Departments(dept_id)
);

-- courses
create table Courses (
    course_id int primary key auto_increment,
    course_name varchar(100),
    credits int,
    dept_id int,
    foreign key (dept_id) references Departments(dept_id)
);

-- enrollment table to store which student is in which course
create table Enrollments (
    enroll_id int primary key auto_increment,
    student_id int,
    course_id int,
    grade char(2),
    foreign key (student_id) references Students(student_id),
    foreign key (course_id) references Courses(course_id)
);


-- inserting data into departments
insert into Departments (dept_name, hod_name) values
('Computer Science', 'Dr. Rajesh Sharma'),
('Information Technology', 'Dr. Priya Mehta'),
('Electronics', 'Dr. Anil Verma');

-- inserting students
insert into Students (fname, lname, email, phone, dob, dept_id) values
('Mahendra', 'Kumar', 'mahendra@gmail.com', '9876543210', '2002-03-15', 1),
('Aisha', 'Khan', 'aisha@gmail.com', '9123456780', '2001-07-22', 2),
('Ravi', 'Sharma', 'ravi@gmail.com', '9988776655', '2003-01-10', 1),
('Sneha', 'Patel', 'sneha@gmail.com', '9871234560', '2002-11-05', 3),
('Arjun', 'Singh', 'arjun@gmail.com', '9765432100', '2001-09-30', 2);

-- courses data
insert into Courses (course_name, credits, dept_id) values
('Database Management Systems', 4, 1),
('Data Structures', 4, 1),
('Web Development', 3, 2),
('Computer Networks', 3, 2),
('Digital Electronics', 4, 3);

-- enrollments
insert into Enrollments (student_id, course_id, grade) values
(1, 1, 'A'),
(1, 2, 'B+'),
(2, 3, 'A+'),
(2, 4, 'B'),
(3, 1, 'A'),
(3, 2, 'A+'),
(4, 5, 'B+'),
(5, 3, 'A');


-- see all students
select * from Students;

-- see all departments
select * from Departments;

-- see all courses
select * from Courses;

-- joining students with their department name
select s.fname, s.lname, s.email, d.dept_name
from Students s
join Departments d on s.dept_id = d.dept_id;

-- which student is enrolled in which course
select s.fname, s.lname, c.course_name, e.grade
from Enrollments e
join Students s on e.student_id = s.student_id
join Courses c on e.course_id = c.course_id;

-- how many students are in each department
select d.dept_name, count(s.student_id) as total_students
from Departments d
left join Students s on d.dept_id = s.dept_id
group by d.dept_name;

-- students who got A grade
select s.fname, s.lname, c.course_name, e.grade
from Enrollments e
join Students s on e.student_id = s.student_id
join Courses c on e.course_id = c.course_id
where e.grade = 'A' or e.grade = 'A+';

-- update phone number
update Students
set phone = '9000000001'
where student_id = 1;

-- delete one enrollment record
delete from Enrollments
where student_id = 5 and course_id = 3;

-- total credits per student
select s.fname, s.lname, sum(c.credits) as total_credits
from Enrollments e
join Students s on e.student_id = s.student_id
join Courses c on e.course_id = c.course_id
group by s.student_id;