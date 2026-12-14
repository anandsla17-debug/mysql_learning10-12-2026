-- dcl(data control language)
use mysqllearning10;

grant select,insert,update on studentfeedback to "mysqlclient";

grant delete on studentfeedback to "mysqlclient";

revoke delete,select on studentfeedback from "mysqlclient";
grant select on studentfeedback to "anand";
grant create on mysqllearning10 to "anand";

revoke select on studentfeedback from "anand";