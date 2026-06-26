CREATE TABLE students(
student_id int primary key auto_increment,
student_name varchar(50),
student_gender enum('M','F'),
student_contact varchar(50),
student_email varchar(50)
);

create table subjects(
subject_id int Primary key auto_increment,
subject_name varchar(50)
);
create table Marks(
mark_id int primary key auto_increment,
student_id int,
subject_id int,
Marks int,
foreign key(subject_id)references subjects(subject_id),
foreign key(student_id)references students(student_id)
);
drop table Marks;
select * From Marks;
select * From students;
DELIMITER $$
create procedure add_student(
student_name varchar(50),
student_gender enum("M","F"),
student_contact varchar(50),
student_email varchar(50)
)
begin
   insert into students(student_name,student_gender,student_contact,student_email)
   value(student_name,student_gender,student_contact,student_email);
end $$
DELIMITER ;
SELECT * FROM subjects;
select * From students;
call add_student("Harsh","M",+653205423,"HS@gmail.com");
insert into subjects(subject_name)
values(".NET DEVELOPMENT");
insert into Marks(student_id,subject_id,marks)
value(3,1,92),(3,2,75),(3,3,76);
select * From marks;
insert into Marks(student_id,subject_id,marks)
value(4,1,75),(4,2,77),(4,3,62);