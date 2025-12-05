ALTER SESSION SET "_ORACLE_SCRIPT"=true;

CREATE USER scott
IDENTIFIED BY tiger
DEFAULT TABLESPACE users
TEMPORARY TABLESPACE temp;

GRANT CONNECT, RESOURCE, UNLIMITED TABLESPACE TO scott;
grant create view to scott;
grant create SYNONYM to scott;
grant create PUBLIC SYNONYM to scott;

ALTER SESSION SET "_ORACLE_SCRIPT"=TRUE;

CREATE USER hr
IDENTIFIED BY hr
DEFAULT TABLESPACE users
TEMPORARY TABLESPACE temp;

GRANT CONNECT, RESOURCE, UNLIMITED TABLESPACE
TO   hr;

create user khw
IDENTIFIED BY khw
DEFAULT TABLESPACE users
TEMPORARY TABLESPACE temp;

DROP USER hr CASCADE;

-- DBMS ver.: Oracle21c XE
-- Mysql, MariaDB, SQL Server, Postgresql, DB2,....
-- 데이터베이스명: xe
-- scott, hr 사용자.  vs. sys 관리계정.
-- 테이블 (hr, dept, product......)

