 -- joins  =>inner ,left,right,cross  =>multi table 
 -- full join=>mysql not supported
 -- self 
 
 --  foreign => other table primary or unique
 use mysqllearning10;
 create table student(
 student_id int ,
 student_subject varchar(50) ,
 student_mark tinyint
 );
 
 
 create table teacher(
 teacher_id int,
 teacher_subject varchar(50),
 teacher_ex tinyint,
 foreign key(teacher_subject) references student(student_subject)
 );
 alter table student  add constraint sub unique key(student_subject);
 alter table teacher add primary key(teacher_id);
 alter table student add primary key(student_id);
 alter table student modify student_id int auto_increment;
 alter table teacher modify  teacher_id int auto_increment;
 show create table teacher;
 show create  table student;
 
 -- insert 5
 insert into student(student_subject,student_mark) 
 values("maths",70),("tamil",80),("english",50),
 ("social",70),("science",60);
 
 insert into teacher(teacher_subject,teacher_ex) values("maths",10),
 ("social",3),("science",6),("tamil",2);
 
 
 -- inner join
 
 select l1.student_id,l1.student_subject,l1.student_mark,
 r1.teacher_id,r1.teacher_subject,r1.teacher_ex
 from student as l1
 inner join  teacher as r1 on
 l1.student_subject=r1.teacher_subject;
 
 
  select student_id,student_subject,student_mark,
 teacher_id,teacher_subject,teacher_ex
 from student 
 inner join  teacher  on
 student_subject=teacher_subject;
 
 
 select l1.student_id,l1.student_subject,l1.student_mark,
 r1.teacher_id,r1.teacher_subject,r1.teacher_ex
 from student as l1
 left join  teacher as r1 on
 l1.student_subject=r1.teacher_subject;
 
  select l1.student_id,l1.student_subject,l1.student_mark,
 r1.teacher_id,r1.teacher_subject,r1.teacher_ex
 from student as l1
 right join  teacher as r1 on
 l1.student_subject=r1.teacher_subject;
 
 
 
 
 select l1.student_id,l1.student_subject,l1.student_mark,
 r1.teacher_id,r1.teacher_subject,r1.teacher_ex
 from student as l1
 left join  teacher as r1 on
 l1.student_subject=r1.teacher_subject
 union  
  select l1.student_id,l1.student_subject,l1.student_mark,
 r1.teacher_id,r1.teacher_subject,r1.teacher_ex
 from student as l1
 right join  teacher as r1 on
 l1.student_subject=r1.teacher_subject;
 
 
 -- without foreign key
 alter table student rename column student_id to id;
 alter table teacher rename column teacher_id to id;
 select s1.id as student,t1.id as staff,t1.teacher_subject,
 t1.teacher_ex,s1.student_subject,s1.student_mark  from student as s1 
inner join teacher as t1 
 on s1.id=t1.id;
 
 
 -- self
 
 select  l1.staff_salary ,l1.staff_name from staff_table as l1 
 inner join
 staff_table as r1 on l1.staff_salary!=r1.staff_salary;
 
 
 