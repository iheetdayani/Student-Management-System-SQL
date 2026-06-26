create Database studentManagementDB;
use studentManagementDB;
CREATE TABLE students(
student_id int primary key auto_increment,
student_name varchar(50),
student_gender enum('M','F'),
student_contact varchar(50),
student_email varchar(50)
);
select * from students;


