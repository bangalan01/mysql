create database studentmangament;
use studentmangament;

create table department(
dept_id int auto_increment primary key,
dept_name varchar (50) unique not null,
hod_name varchar(100)
);

insert into department (dept_name,hod_name)
values('Information Technology','susi');

select * from department;

insert into department (dept_name,hod_name)
values('Administration','Rahul'),('Finance','Kiran');

create table students(
student_id int primary key auto_increment,
first_name varchar(100),
last_name varchar(100),
email varchar(150) unique,
phone varchar(15),
dept_id int,
admission_date date,
foreign key(dept_id) references department(dept_id));

insert into students(first_name, last_name, email,phone, dept_id, admission_date)
values ('suman','jaydav','jaydav@gamil.com','9040670805',1,'2025-01-31');

insert into students(first_name, last_name,email,phone, dept_id, admission_date )
values('Puja','Swain','puja@gmail.com','6353259310',1,'2025-01-29'),
('Rita','Dash','Dash@gmail.com','9937862065',1,'2025-01-31'),
('Sunita','Mahanti','sunita@gmail.com','4242356271',1,'2025-02-05'),
('Ajay','Panighrahi','Ajay@gmail.com','8897567420',2,'2025-02-18'),
('Bijay','Singh','singh@gmail.com','7798465303',2,'2025-02-21'),
('Rajesh','prett','prett@gmail.com','9898764570',2,'2025-02-25'),
('Pinky','Rana','rana@gmail.com','7273741007',3,'2025-02-28'),
('Archana','Sahoo','sahoo@gmail.com','8898567420',3,'2025-03-01'),
('Sneha','Shau','sneha@gmail.com','6371098634',3,'2025-03-10'),
('Punam','Parida','punam@gmail.com','6789012461',3,'2025-03-18');

select * from students;

create table results(
result_id int primary key auto_increment,
student_id int,
subject varchar(100),
marks int,
grade char(2),
foreign key (student_id) references students(student_id)
);

select * from department;

insert into department (dept_name, hod_name)
values ('computer science','Dr Nayak'),
('Mechanical engineering','Dr.patil'),
('Electorics','Mr.harpreet');

insert into results (student_id, subject, marks,grade)
values (1,'DBMS',85,'A'),
(1,'OS',74,'B'),
(2,'THERMODYNAMICS',68,'C'),
(3,'DS',96,'A++'),
(3, 'C++',91,'A');

select * from students where student_id =1;

update students set phone = '9523467320'
where student_id =1;

delete from students where student_id =5;

-- inner join --

select s.student_id, s.first_name, d.dept_name
from students s
inner join department d
on s.dept_id = d.dept_id;

select s.first_name, d.dept_name
from students s 
left join department d 
on s.dept_id = d.dept_id;

select s.first_name, r.subject, r.marks, r.grade
from students s
join results r
on s.student_id = r.student_id;

create view student_report as
select s.first_name, d.dept_name, r.subject, r.marks
from students s
join department d on s.dept_id = d.dept_id
join results r on s.student_id = r.student_id;

-- index --
create index idx_email on students(email);

-- trigger --
create trigger before_marks_insert
before insert on results
for each row 
set new.grade =
case
 when new.marks >=90 then 'A+'
when new.marks >=75 then 'A'
when new.marks >= 60 then 'B'
else 'c'
end ;

-- SQL Query questions --
-- beginner Level --

-- 1. display all students --
select * from students;

-- 2. show only student name and emails. --
select first_name, email from students;

-- 3.find students from computer science department --
select * from students where dept_id =(select dept_id from department where dept_name ='computer science');

-- 4.list students admitted after 2025-01-31 --
select * from students where admission_date > '2025-01-31';

-- 5. display all results of student with id =1 --
 SELECT * FROM results where student_id = 1;
 
-- 6. show all subjects where marks > 80 --
select * from results where marks > 80;

-- 7. count total number of students --
select count(*) from students;

-- 8. find distinct subjects from results table --
select distinct subject from results;

-- 9. display students ordered by first_name --
select * from students order by first_name;

-- 10. show top 3 students by marks --
select * from results order by marks DESC limit 3;

-- INTERMEDIATE Level (real-time-logic) --

-- 11. display student name with department name--
select s.first_name, d.dept_name
from students s
join department d on s.dept_id = d.dept_id;

-- 12.show students and their total marks--
select s.first_name, sum(r.marks) as total_marks
from students s 
join results r on s.student_id =r.student_id 
group by s.student_id;

-- 13.find average marks of each student--
select student_id, avg(marks) as avg_marks
from results
group by student_id;

-- 14.display students who scored more than 90 in any subject --
select distinct s.*
from students s
join results r on s.student_id = r.student_id
where r.marks > 90;

-- 15.count students in each department --
select d.dept_name, count(s.student_id)
from department d
left join students s on d.dept_id = s.dept_id
group by d.dept_id;

-- 16.list student who have no results --
select * 
from students s
left join results r on s.student_id = r.student_id
where r.student_id is null;

-- 17.display students-wise average marks --
select s.first_name, avg(r.marks)
from students s
join results r on s.student_id = r.student_id
group by s.student_id;

-- 18. show department with highest number of students--
select dept_id, count(*) as total
from students
group by dept_id
order by total DESC
limit 1;

-- 19.find secound highest marks --
select max(marks)
from results
where marks < (select max(marks)from results);

-- 20.show students whose name starts with 'A'--
select *
from students
where first_name like 'A%';

-- Advanced Level --

-- 21.show students with their highest marks--
SELECT student_id, MAX(marks) AS highest_marks
FROM results
GROUP BY student_id;

-- 22.list top scorer in each department --
SELECT s.*, r.marks
FROM students s
JOIN results r ON s.dept_id = r.student_id
WHERE (s.dept_id, r.marks) IN (
    SELECT s.dept_id, MAX(r.marks)
    FROM students s
    JOIN results r ON s.dept_id = r.student_id
    GROUP BY s.dept_id
);

-- 23.display students who scored above department avarage --
SELECT s.*
FROM students s
JOIN results r ON s.student_id = r.student_id
WHERE r.marks > (
    SELECT AVG(r2.marks)
    FROM students s2
    JOIN results r2 ON s2.dept_id = r2.student_id
    WHERE s2.dept_id = s.dept_id
);

-- 24. find students who failed(marks<40) --
SELECT * 
FROM results 
WHERE marks < 40;

-- 25.show students who scored in all subjects --
SELECT student_id
FROM results
GROUP BY student_id
HAVING COUNT(DISTINCT subject) = (
    SELECT COUNT(DISTINCT subject) FROM results
);

-- 26. create ranking of students based on total marks--
SELECT s.first_name, SUM(r.marks) AS total_marks
FROM students s
JOIN results r ON s.student_id = r.student_id
GROUP BY s.first_name;

-- 27.find duplicate emails in student table --
SELECT email, COUNT(*)
FROM students
GROUP BY email
HAVING COUNT(*) > 1;

-- 28. display students who never scored below 70--
SELECT student_id
FROM results
GROUP BY student_id
HAVING MIN(marks) >= 70;

-- 29.show department-wise pass percentage --
SELECT d.dept_name,
       SUM(CASE WHEN r.marks >= 40 THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS pass_percentage
FROM department d
JOIN students s ON d.dept_id = s.dept_id
JOIN results r ON s.student_id = r.student_id
GROUP BY d.dept_id;

-- 30. identify students with same last name--
SELECT last_name, COUNT(*)
FROM students
GROUP BY last_name
HAVING COUNT(*) > 1;

-- interview + real project --

-- 31.find students whose marks are greater than the average marks of their department --
SELECT s.*
FROM students s
JOIN results r ON s.student_id = r.student_id
GROUP BY s.student_id
HAVING AVG(r.marks) > (
    SELECT AVG(r2.marks)
    FROM students s2
    JOIN results r2 ON s2.student_id = r2.student_id
    WHERE s2.dept_id = s.dept_id
);

-- 32. display Nth highest marks (generalized query) --
SELECT DISTINCT marks
FROM results r1
WHERE 'N'= (
    SELECT COUNT(DISTINCT marks)
    FROM results r2
    WHERE r2.marks > r1.marks
) + 1;

-- 33.show students who improved marks over time --
-- no ans --

-- 34. fetch department-wise top 2 students --
SELECT *
FROM (
    SELECT s.*, SUM(r.marks) AS total_marks,
           ROW_NUMBER() OVER (PARTITION BY s.dept_id ORDER BY SUM(r.marks) DESC) rn
    FROM students s
    JOIN results r ON s.student_id = r.student_id
    GROUP BY s.student_id
) t
WHERE rn <= 2;

-- 35. display students with marks in more than 3 subjects --
select student_id
FROM results
GROUP BY student_id
HAVING COUNT(subject) > 3;

-- 36. show cumulative marks using window function --
-- no ans --
-- 37. use 	CASE to classify students into pass/fail --
SELECT student_id,
       CASE 
           WHEN marks >= 40 THEN 'Pass'
           ELSE 'Fail'
       END AS status
FROM results;
-- 38. write query to pivot subject rows into columns.--
-- no ans --
-- 39. transaction example: deduct marks and rollback if < 0--
START TRANSACTION;
UPDATE results SET marks = marks - 10 WHERE student_id = 1;
ROLLBACK;

-- 40. optimized query for large data set with indexing --
CREATE INDEX idx_student_id ON results(student_id);

-- JOINS questions --

-- 41.INNER join students + results --
SELECT *
FROM students s
INNER JOIN results r ON s.student_id = r.student_id;

-- 42. LEFT join students without results --
SELECT *
FROM students s
LEFT JOIN results r ON s.student_id = r.student_id;

-- 43. FULL join simulation using UNION --
SELECT * FROM students s
LEFT JOIN results r ON s.student_id = r.student_id
UNION
SELECT * FROM students s
RIGHT JOIN results r ON s.student_id = r.student_id;

-- 44. self join to find students in same department --
SELECT s1.first_name, s2.first_name
FROM students s1
JOIN students s2 
ON s1.dept_id = s2.dept_id
AND s1.student_id <> s2.student_id;

-- 45. multi-table join students + departments + results --
SELECT s.first_name, d.dept_name, r.marks
FROM students s
JOIN department d ON s.dept_id = d.dept_id
JOIN results r ON s.student_id = r.student_id;

-- CRUD + Logic questions --

-- 46.insert new student with validation --
INSERT INTO students(first_name, email, dept_id, admission_date)
SELECT 'ajay', 'ajay@email.com', 1, CURRENT_DATE
WHERE NOT EXISTS (
    SELECT 1 FROM students WHERE email = 'ajay@email.com'
);

-- 47. update marks only if student exists --
UPDATE results
SET marks = 90
WHERE student_id = 1
AND EXISTS (SELECT 1 FROM students WHERE student_id = 1);

-- 48.delete students who failed more than 2 subjects --
DELETE FROM students
WHERE student_id IN (
    SELECT student_id
    FROM results
    WHERE marks < 40
    GROUP BY student_id
    HAVING COUNT(*) > 2
);

-- 49. archive students passed before 2025 --
CREATE TABLE archive_students (
    id INT,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(100),
    dept_id INT,
    admission_date DATE
);
-- no ans --

-- 50. create trigger to auto-calculate grade --
CREATE TRIGGER grade_calc
BEFORE INSERT ON results
FOR EACH ROW
SET NEW.grade =
    CASE
        WHEN NEW.marks >= 90 THEN 'A'
        WHEN NEW.marks >= 75 THEN 'B'
        WHEN NEW.marks >= 50 THEN 'C'
        ELSE 'F'
    END;
    
-- DATA analysis style Q --

-- 51. which subject has highest avarage marks --
SELECT subject, AVG(marks) AS avg_marks
FROM results
GROUP BY subject
ORDER BY avg_marks DESC
LIMIT 1;

-- 52 .who is the most consistent student --
SELECT s.student_id, s.first_name, STDDEV(r.marks) AS consistency
FROM students s
JOIN results r ON s.student_id = r.student_id
GROUP BY s.student_id
ORDER BY consistency ASC
LIMIT 1;
-- 53.monthly admmission trend --
SELECT 
    DATE_FORMAT(admission_date, '%Y-%m') AS month,
    COUNT(*) AS total_admissions
FROM students
GROUP BY month
ORDER BY month;

-- 54.pass\fail ratio --
SELECT 
    SUM(CASE WHEN marks >= 40 THEN 1 ELSE 0 END) AS pass_count,
    SUM(CASE WHEN marks < 40 THEN 1 ELSE 0 END) AS fail_count,
    ROUND(
        SUM(CASE WHEN marks >= 40 THEN 1 ELSE 0 END) * 1.0 /
        COUNT(*), 2
    ) AS pass_ratio
FROM results;
-- 55.department performance ranking --
SELECT 
    d.dept_name,
    AVG(r.marks) AS avg_marks,
    RANK() OVER (ORDER BY AVG(r.marks) DESC) AS dept_rank
FROM department d
JOIN students s ON d.dept_id = s.dept_id
JOIN results r ON s.student_id = r.student_id
GROUP BY d.dept_id;
