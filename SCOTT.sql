select *
from tab;

select *
from board;

select DISTINCT job || ',' || deptno as "job and dept"
from emp  -- 중복된 값을 제거하고 보여줌
order by 1 desc;

select * from student;
select name || ' ''s ID:' || ID 
|| ' , weight is ' || weight 
|| 'kg' "ID and weight"
from student;

select * from emp;

select ename||'('||job||'), '
||ename||''''||job||''''
"as name AND job "
from emp;

select ename|| '''s sal is $'|| sal as "name and sal"
from emp;

select * from emp
where hiredate > '81/02/20';

select ename, sal "현재급여", sal + 500 "인상된 급여"
from emp
where sal < 3000;

select job, ename, sal "현재급여", sal + 500 "인상된급여"
from emp
where job in ('ANALYST', 'SALESMAN');

select *
from professor
where not(pay >= 400 and bonus < 100)
order by name;

select *
from emp
where sal + nvl(comm, 0) >= 1500 --&sal;
order by comm; 

--집합연산자(union)
select studno, name, deptno1, 1 ad gubun
from student;

select studno, name, deptno1
from student s
union all
select profno, name, deptno, 2
from professor;

select *
from professor;

select studno, name
from student
where deptno1 = 101
minus
select studno, name
from student
where deptno2 = 201
order by 1;

--단일행 함수
select substr(ename,1,2) as "Name"
from emp;

select count(*)
from emp;

select *
from student;

select name
        ,tel
        ,substr(tel, 1, instr(tel, ')')-1) as "AREA CODE"
from student
where deptno1 = 201;

select lpad(ename, 9, '123456789')
        ,rpad(ename, 9, substr('123456789', length(ename)+1)) as "RPAD"
        ,length(ename)+1 as "LENGTH"
from emp
where deptno = 10;

select replace(ename, substr(ename, 1, 2), '**') as "REPLACE"
 from emp
where deptno = 10;
--1번문제
select replace(ename, substr(ename, 2, 3), '--') as "REPLACE"
from emp
where deptno = 20;

--2번문제
select name, replace(jumin, substr(jumin, 7, 7), '-/-/-/-/-') as "jumin"
from student
where deptno1 = 101;

--3번문제
select name, replace(tel, substr(tel, 5, 3), '***') as "tel"
from student
where deptno1 = 102;


--4번문제
select *
from student;
select name, replace(tel, substr(tel, 9, 4), '****') as "tel"
from student
where deptno1 = 101;


select round(12.12345, 2)
      ,trunc(12.12345, 1)
      ,mod(12, 10)
      ,ceil(12.12345)
      ,floor(12.12345)
from dual;
-- char (5) '  abc'
-- varchar2(5) 'abc'
-- number(5, 3) 12345, 12.345
-- date 2025-11-13
-- cdata, bdata, bfile => 파일저장

select sysdate, months_between('2025/01/11', '2025/01/11') bet
              , add_months(sysdate, 1) add_month
              , sysdate + 30 add_month2
              , next_day(sysdate,'화') nextday
              , last_day(add_months(sysdate,1)) last_day
              ,to_char(round(sysdate), 'yyyy/mm/dd hh24:mi:ss') round
              ,to_char(trunc(sysdate), 'yyyy/mm/dd hh24:mi:ss') trunc
              ,trunc(sysdate) trunc
from dual;

select to_char(1234, '09999') to_char
      ,to_char(1234.23, '9999.99')num
      --,to_chat(123456789, '999,999,999') format
from dual;

--커미션 계산. empno ename hiredate sal+comm 

select empno
      ,ename
      ,to_char(hiredate, 'yyyy-dd-mm') hiredate
      ,to_char((sal*12)+comm, '$99,999') sal
      ,to_char(((sal*12)+comm)*1.15, '$99,999') "15% UP"

from emp
where comm is not null;

select * from emp;
where hiredate > '81/02/20';