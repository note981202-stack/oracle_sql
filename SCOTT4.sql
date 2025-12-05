select *
from board;

select 'purge table '|| '"' || tname || '";'
from tab
where tname like 'BIN%';

purge table "BIN$BkSv7HZSR5CNT2VTtrVMcA==$0";
purge table "BIN$bzKa3FI4RLqJLcQm5VLjsw==$0";
purge table "BIN$sQZPGm1CQUCPTWCAvdjW+g==$0";
purge table "BIN$uwk+ryXNRROZhQ+F985KRw==$0";

select *
from tab;

create table professor4
as
select profno, name, pay
from professor
where 1 = 2;

insert into professor4
select *
from professor4;

select *
from professor5
order by profno;

rollback;

create table professor5
as
select * from professor4;

select * from professor;

-- 뷰 생성 권한.
create view emp_dept_v as
select e.empno, e.ename, e.sal, d.dname, d.loc
from emp e
join dept d on e.deptno = d.deptno;

select *
from dept;

select *
from emp_dept_v;

-----substr 문제
select name
       , tel
       , substr(tel, 1, instr(tel, ')')-1) as "area code"
from student
where deptno1 = 201;

-----replace 문제
select *
from student;

select name, tel, replace(tel, substr(tel, 9, 4), '****') as "tel"
from student
where deptno1 = 101;

---- nvl함수 문제 p.112
select name, pay, nvl(bonus,0), sum(pay*12 + nvl(bonus,0)) as "total"
from professor
where deptno = 201
group by name, pay, bonus;


select *
from professor
where deptno = 201;

select *
from with_test1;

select b.*
from (select rownum rn, a.*
      from (select *
            from board
            order by 1)a ) b
where b.rn > (:page - 1) * 3
and b.rn <= (:page *3);

