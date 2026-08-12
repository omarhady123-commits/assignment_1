--part 1
create database StudentManagementDB
--part 2
create table Students(
StudentId int Primary Key,
FirstName varchar(50) not null,
LastName varchar(50) not null,
Gender varchar(10),
BirthDate date,
Email varchar(100) UNIQUE
)



create table Departments(
DepartmentId int Primary Key,
DepartmentName varchar(100) not null
)


create table Courses(
CourseId int Primary Key,
CourseName varchar(100) not null,
Credits int,
DepartmentId int references Departments(DepartmentId)
)



create table Enrollments(
EnrollmentId int Primary Key,
StudentId int references Students(StudentId),
CourseId int references Courses(CourseId),
Grade decimal(5,2)
)

--part 3
insert into Departments (DepartmentId, DepartmentName)
values
(1, 'Computer Science'),
(2, 'Business'),
(3, 'Engineering'),
(4, 'Medicine'),
(5, 'Arts');




insert into Students
(StudentId, FirstName, LastName, Gender, BirthDate, Email)
values
(1, 'Omar', 'Hady', 'Male', '2004-03-15', 'omar.hady@gmail.com'),
(2, 'Ahmed', 'Hassan', 'Male', '2003-07-22', 'ahmed.hassan@gmail.com'),
(3, 'Mariam', 'Ali', 'Female', '2005-01-10', 'mariam.ali@gmail.com'),
(4, 'Sara', 'Mohamed', 'Female', '2004-11-05', 'sara.mohamed@gmail.com'),
(5, 'Youssef', 'Ibrahim', 'Male', '2002-09-18', 'youssef.ibrahim@gmail.com'),
(6, 'Nour', 'Khaled', 'Female', '2005-06-30', 'nour.khaled@gmail.com'),
(7, 'Mostafa', 'Adel', 'Male', '2003-12-12', 'mostafa.adel@gmail.com'),
(8, 'Hana', 'Mahmoud', 'Female', '2004-04-25', 'hana.mahmoud@gmail.com'),
(9, 'Karim', 'Samir', 'Male', '2002-08-08', 'karim.samir@gmail.com'),
(10, 'Salma', 'Tarek', 'Female', '2005-02-20', 'salma.tarek@gmail.com');



insert into Courses
(CourseId, CourseName, Credits, DepartmentId)
values
(1, 'Database Systems', 3, 1),
(2, 'Programming Fundamentals', 4, 1),
(3, 'Data Structures', 4, 1),
(4, 'Artificial Intelligence', 3, 1),
(5, 'Marketing Principles', 3, 2),
(6, 'Financial Accounting', 3, 2),
(7, 'Engineering Mathematics', 4, 3),
(8, 'Mechanics', 3, 3),
(9, 'Human Anatomy', 4, 4),
(10, 'Modern Art', 2, 5);




insert into Enrollments
(EnrollmentId, StudentId, CourseId, Grade)
values
(1, 1, 1, 95.00),
(2, 1, 2, 88.00),

(3, 2, 1, 82.00),
(4, 2, 3, 91.00),

(5, 3, 1, 97.00),
(6, 3, 4, 93.00),

(7, 4, 5, 89.00),
(8, 4, 6, 94.00),

(9, 5, 7, 78.00),
(10, 5, 8, 85.00),

(11, 6, 1, 92.00),
(12, 6, 3, 96.00),

(13, 7, 2, 75.00),
(14, 7, 7, 81.00),

(15, 8, 4, 90.00),
(16, 8, 9, 87.00),

(17, 9, 6, 72.00),
(18, 9, 8, 79.00),

(19, 10, 5, 98.00),
(20, 10, 10, 91.00);




--part 4
select *
from Students



select FirstName+' '+LastName as fullname
from Students



select *
from Students
order by LastName



select *
from Students
where Gender='Female'



select *
from Students
where BirthDate > '2003-12-31'



select *
from Courses
where Credits > 3




select *
from departments
order by DepartmentName



select count(*)
from Students



select avg(Grade)
from Enrollments




select  top(1)  Grade
from Enrollments
order by Grade desc



--part 5
select *
from Students
where FirstName like 'A%'




select *
from Courses
where Credits between 2 and 4





select *
from Students
where StudentId in(1,3,5)




select *
from Students
where StudentId not in(1,3,5)



--part 6
select count(StudentId)
from Students





select sum(Credits)
from Courses



select avg(Credits)
from Courses



select max(Grade)
from Enrollments




select min(Grade)
from Enrollments


--part 7
select Gender,count(*)
from Students
group by gender



select d.DepartmentName,count(*)
from Departments d inner join Courses c
on d.DepartmentId=c.DepartmentId
group by d.DepartmentName



select c.CourseName,avg(e.Grade)
from Courses c inner join Enrollments e
on c.CourseId=e.CourseId
group by c.CourseName



select c.CourseName,max(e.Grade)
from Courses c inner join Enrollments e
on c.CourseId=e.CourseId
group by c.CourseName




--part 8
select s.FirstName ,c.CourseName,e.Grade
from Students s inner join Enrollments e
on s.StudentId = e.StudentId
inner join Courses c
on c.CourseId = e.CourseId




select c.CourseName,d.DepartmentName
from Departments d inner join Courses c
on c.DepartmentId =d.DepartmentId




select c.CourseName, d.DepartmentName
from Departments d inner join Courses c
on d.DepartmentId = c.DepartmentId



select  *
from Students s inner join Enrollments e
on s.StudentId=e.StudentId
inner join Courses c
on c.CourseId = e.CourseId



--part 9
select s.FirstName,e.StudentId
from Students s left join Enrollments e
on s.StudentId=e.StudentId



select d.DepartmentName,c.CourseName
from Departments d left join Courses c
on d.DepartmentId=c.DepartmentId



select c.CourseName,e.EnrollmentId
from Courses c left join Enrollments e
on c.CourseId=e.CourseId



--part10
select e.CourseId
from Enrollments e right join Students s
on e.StudentId=s.StudentId



select d.DepartmentName
from Courses c right join Departments d
on d.DepartmentId = c.DepartmentId



--part 12
select s.FirstName
from Enrollments e inner join Courses c
on c.CourseId=e.CourseId and c.CourseId = 1
inner join Students s
on s.StudentId = e.StudentId



select distinct s.FirstName
from Students s inner join Enrollments e
on s.StudentId=e.StudentId and e.Grade > 90





select c.CourseName
from Courses c inner join Departments d
on d.DepartmentId=c.DepartmentId and d.DepartmentName='Computer Science'



select distinct s.FirstName
from Students s inner join Enrollments e
on s.StudentId=e.StudentId
inner join Courses c
on c.CourseId = e.CourseId 
inner join Departments d
on d.DepartmentId = c.DepartmentId and d.DepartmentName='Engineering'



--part 13
select Grade
from Enrollments
order by Grade desc



select FirstName
from Students
order by FirstName desc



select Credits
from Courses
order by Credits desc