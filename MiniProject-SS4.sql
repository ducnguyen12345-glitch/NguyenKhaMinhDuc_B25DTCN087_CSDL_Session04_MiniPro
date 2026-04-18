create database online_learning;
use online_learning;

create table Student(
	studentId char(5) primary key,
    fullName varchar(100) not null,
    dateOfBirth date,
    email varchar(100) not null unique
);

create table Instructor(
	instructorId char(5) primary key,
    fullName varchar(100) not null,
    email varchar(100) not null unique
);

create table Course(
	courseId char(5) primary key,
    courseName varchar(150) not null,
    description varchar(255),
    totalSessions int check(totalSessions > 0),
    instructorId char(5),
    foreign key (instructorId) references Instructor(instructorId)
);

create table Enrollment(
	enrollmentId int primary key auto_increment,
    studentId char(5) not null,
    courseId char(5) not null,
    enrollDate date default (current_date()),
    unique(studentId, courseId),
    foreign key (studentId) references Student(studentId),
    foreign key (courseId) references Course(courseId)
);

create table Result(
	resultId int primary key auto_increment,
    studentId char(5),
    courseId char(5),
    midScore decimal(4,2) check(midScore between 0 and 10),
    finalScore decimal(4,2) check(finalScore between 0 and 10),
    unique(studentId, courseId),
    foreign key (studentId) references Student(studentId),
    foreign key (courseId) references Course(courseId)
);

insert into Student values
('S01', N'Nguyễn Văn A', '2003-01-01', 'a@gmail.com'),
('S02', N'Trần Thị B', '2003-02-02', 'b@gmail.com'),
('S03', N'Lê Văn C', '2003-03-03', 'c@gmail.com'),
('S04', N'Phạm Thị D', '2003-04-04', 'd@gmail.com'),
('S05', N'Hoàng Văn E', '2003-05-05', 'e@gmail.com');

insert into Instructor values
('T01', N'Nguyễn Văn Thầy 1', 't1@gmail.com'),
('T02', N'Trần Thầy 2', 't2@gmail.com'),
('T03', N'Lê Thầy 3', 't3@gmail.com'),
('T04', N'Phạm Thầy 4', 't4@gmail.com'),
('T05', N'Hoàng Thầy 5', 't5@gmail.com');

insert into Course values
('C01', 'SQL cơ bản', 'Học SQL', 20, 'T01'),
('C02', 'Java cơ bản', 'Học Java', 25, 'T02'),
('C03', 'Python', 'Học Python', 30, 'T03'),
('C04', 'Web', 'HTML CSS', 15, 'T04'),
('C05', 'AI cơ bản', 'Intro AI', 10, 'T05');

insert into Enrollment(studentId, courseId) values
('S01','C01'),
('S01','C02'),
('S02','C01'),
('S03','C03'),
('S04','C04');

insert into Result(studentId, courseId, midScore, finalScore) values
('S01','C01', 7.5, 8.0),
('S01','C02', 6.0, 7.0),
('S02','C01', 8.0, 9.0),
('S03','C03', 5.5, 6.5),
('S04','C04', 9.0, 9.5);

update Student
set email = 'newemail@gmail.com'
where studentId = 'S01';

update Course
set description = 'Học SQL nâng cao'
where courseId = 'C01';

update Result
set finalScore = 9.5
where studentId = 'S01' and courseId = 'C01';

--
delete from Enrollment
where studentId = 'S04' and courseId = 'C04';

delete from Result
where studentId = 'S04' and courseId = 'C04';

--
select * from Student;

select * from Instructor;

select * from Course;

select * from Enrollment;

select * from Result;