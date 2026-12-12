-- tcl (transaction control language)  rollback savepoint commit  
use mysqllearning10;
desc studentfeedback;
start transaction; -- tcl
insert into studentfeedback(student_id,age) value(1,23);
savepoint insert1;
insert into studentfeedback(student_id,clg) value(22,"56");
savepoint insert2;
update studentfeedback set age=25 where student_id=22;
savepoint update1;

rollback to insert1;

commit;