create database edupro;
use edupro;

create table teachers (
    id int auto_increment primary key,
    full_name varchar(100) not null,
    salary decimal(10,2) check (salary >= 0)
);

create table courses (
    id int auto_increment primary key,
    course_name varchar(100) not null,
    teacher_id int,
    credits int check (credits > 0),
    tuition_fee decimal(10,2) check (tuition_fee >= 0),
    foreign key (teacher_id) references teachers(id)
);

create table students (
    id int auto_increment primary key,
    full_name varchar(100) not null,
    date_of_birth date,
    gender tinyint check (gender in (0,1))
);

create table enrollments (
    id int auto_increment primary key,
    student_id int,
    course_id int,
    date date,
    score decimal(4,2),
    foreign key (student_id) references students(id),
    foreign key (course_id) references courses(id)
);

insert into teachers (full_name, salary)
values
('Nguyen Van A', 1000),
('Tran Thi B', 1200),
('Le Van C', 1500);

insert into courses (course_name, teacher_id, credits, tuition_fee)
values
('IT Python', 1, 3, 500),
('IT SQL', 1, 3, 600),
('Marketing Basics', 2, 2, 400),
('Design UI/UX', 2, 2, 450),
('Business Analysis', 3, 3, 700),
('Soft Skills', null, 2, 300);

insert into students (full_name, date_of_birth, gender)
values
('Student 1', '2000-01-01', 1),
('Student 2', '2000-02-02', 0),
('Student 3', '2000-03-03', 1),
('Student 4', '2000-04-04', 0),
('Student 5', '2000-05-05', 1),
('Student 6', '2000-06-06', 0),
('Student 7', '2000-07-07', 1),
('Student 8', '2000-08-08', 0),
('Student 9', '2000-09-09', 1),
('Student 10', '2000-10-10', 0);

insert into enrollments (student_id, course_id, date, score)
values
(1,1,'2025-01-01',8),
(2,1,'2025-01-02',7),
(3,2,'2025-01-03',9),
(4,2,'2025-01-04',6),
(5,3,'2025-01-05',8.5),
(6,3,'2025-01-06',7.5),
(7,4,'2025-01-07',9),
(8,4,'2025-01-08', null),
(9,5,'2025-01-09', null),
(10,5,'2025-01-10',8),
(1,2,'2025-01-11',7),
(2,3,'2025-01-12',6),
(3,4,'2025-01-13',8),
(4,5,'2025-01-14',7),
(5,1,'2025-01-15',9);

update teachers
set salary = salary * 1.1
where id in (
    select distinct teacher_id
    from courses
    where course_name like '%it%'
);