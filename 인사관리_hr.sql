 -- Structured Query Language.
 
select *
from tab;

select *
from boards;

--사원정보(employees 테이블)
select employee_id
    , first_name
    , last_name -- 컬럼.
    , salary
    , email
    , hire_date
from employees;  -- 테이블.

select * 
from employees;

--1. 입사일자
--2. salary 가 10000이 이상인데 2000년대 이후인 사원.
--3. 이름(first)이 5글자인 사원
--4. 급여(saraly, salary+보너스 commission_pct)의 10000 이상인 사원.


select * from employees
where hire_date >= '00/01/01';

select * from employees
where salary > 10000 and hire_date >= '00/01/01';

select * from employees
where first_name like '_____';

select * from employees
where salary >=10000 or salary+commission_pct >= 10000;

select initcap (lower (first_name)) as "소문자", upper(last_name) as "대문자"
from employees;

select length('홍길동') as lnth, lengthb('홍길동') as lnthd
from dual;

select * -- employee_id, concat(concat(first_name, '.'), last_name) as "name"
from employees
where substr (first_name,1,2) = 'El';

select first_name, instr(upper(first_name), 'S')
from employees;

select first_name
      ,ltrim(first_name, 'E') as "ltrim"
      ,replace(rpad(first_name, 10, '*'), '*', '-') as "Lpad"
from employees;
--------------------------------------------------------------------------
select job_id, sum(salary), count(job_id)
from employees
group by job_id
order by 2;

select to_char(hire_date, 'yyyy') as "years"
        ,count(*) as "인원"
from employees
where hire_date >= to_date('2000/01/01', 'yyyy/mm/dd') --조건대상 테이블
group by to_char(hire_date, 'yyyy')
having COUNT(*) > 1
order by 2 desc;

select *
from employees;

--년도, 부서, 입사인원 파악.
select to_char(hire_date, 'yyyy') as "year"
        , department_id as "부서"
        ,count(*) as "인원"
from employees
group by to_char(hire_date, 'yyyy'), department_id;

select *
from departments;

select *
from locations;

select *
from employees;

select *
from jobs;

select *
from employees e
join jobs j
on e.job_id = j.job_id
join departments d
on e.department_id = d.department_id
where e.first_name = 'Alexander';

select e.*
from employees e
    ,jobs j
    ,departments d
where e.job_id = j.job_id
and e.department_id = d.department_id
and e.first_name = 'Alexander';

------------------------------------------------------1117
select e.employee_id "사원Id"
      ,e.first_name || '-' || e.last_name "사원이름"
      ,ee.employee_id "manager_id"
      ,ee.first_name || '-' || e.last_name "manager이름"
from employees e
left outer join employees ee on e.manager_id = ee.employee_id
order by 1;
--p.254 문제 1번 - 학생과 학과 테이블을 사용하여 1전공 학과번호, 학과 이름을 출력
-------------------------------------------------------1118

commit;

select /*+ INDEX(e EMP_EMP_ID_PK) */*
from employees e;


select * from employees order by email;



insert into employees  -- 데이터를 더 빨리 받아내기 위해 인덱스를 사용함
select /*+ INDEX(e EMP_EMP_ID_PK) */employees_seq.nextval, first_name, last_name, 'email' || employees_seq.currval, phone_number, hire_date, job_id, salary, commission_pct, manager_id, department_id
from employees e;


insert into employees
select employees_seq.nextval, first_name, last_name, 'email' || employees_seq.currval, phone_number, hire_date, job_id, salary, commission_pct, manager_id, department_id
from employees;



select employees_seq.currval from dual;

select *
from hr.employees;

select * 
from proff;

-----------------------------------------------
--1
select employee_id, last_name, salary, department_id
from employees
where salary > 7000 and last_name like 'H__%' ;
-------------------------------------------
--2
select employee_id, last_name, job_id, salary, department_id
from employees
where department_id between 50 and 60 and salary > 5000;
--------------------------------------------
--3
select last_name, salary
from employees;

select last_name
     , salary
     , case
        when salary <= 5000 then round(salary*1.2)
        when salary <= 10000 then round(salary*1.15)
        when salary <= 15000 then round(salary*1.1)
     end as "인상된 급여"
from employees;

-------------------------------------------
--4
select *
from departments; 

select *
from locations;

select d.department_id, d.department_name, l.city
from departments d join locations l
on d.location_id = l.location_id;
-------------------------------------------
--5
select *
from employees;

select employee_id , last_name , job_id
     ,(select job_id
        from employees e
        where e.job_id = 'IT_')
from employees e;
--where department_id = (select department_id from departments where department_name = 'IT');

select *
from departments;


------------------------------------------
--6
select *
from employees
where hire_date < '14/01/01';
-----------------------------------------
--7
select *
from employees;

select LAST_NAME, JOB_ID, salary, COMMISSION_PCT
from employees
where commission_pct > '0.01'
order by commission_pct desc;
-----------------------------------------
--8
create table prof (
 profno number(4),
 name varchar2(15)not null,
 id   VARCHAR2(15)not null,
 hiredate date,
 pay  number(4)
 );
-----------------------------------------
--9
select *
from prof;

insert into prof(PROFNO, NAME, ID, HIREDATE, PAY)
values(1001, 'Mark', 'm1001', '07/03/01', 800);

insert into prof(PROFNO, NAME, ID, HIREDATE, PAY)
values(1003, 'Adam', 'm1003', '11/03/02', '');

commit;

update prof
set    pay = '1200'
where profno in 1001;

delete from prof
where profno = '1003';
-------------------------------------------------
--10
select *
from prof;

update prof (
profno CONSTRAINT prof_pk primary key);

alter table prof
add constraint emp_pk primary key (profno);

alter table prof
add GENDER char(3);

alter table prof
modify name varchar2(20);