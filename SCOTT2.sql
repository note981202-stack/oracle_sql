select name
       , jumin
       ,decode(substr(jumin, 7, 1), 1, 'man', 
                                    2, 'woman') as "gender"
from student;

select name
        , tel
        ,case substr(tel, 1, instr(tel, ')') -1) when '055' then '경남'
                                                 when '02' then '서울'
                                                 when '031' then '경기'
                                                 when '051' then '부산'
                                                 when '052' then '울산'
                                                 else 'etc' end as "LOC"
from student
where deptno1 = 101;


select name, jumin, birthday
       ,substr(jumin, 3, 2) "month"
       ,case when substr(jumin, 3, 2) between '01' and '03' then '1/4'
             when substr(jumin, 3, 2) between '04' and '07' then '2/4'
             when substr(jumin, 3, 2) between '07' and '09' then '3/4'
             when substr(jumin, 3, 2) between '10' and '12' then '4/4'
       end as "Quater"
from student;
--p.123 case문 퀴즈
select empno, ename, sal
        ,case when sal between '1' and '1000' then 'LEVEL 1'
              when sal between '1001' and '2000' then 'LEVEL 2'
              when sal between '2001' and '3000' then 'LEVEL 3'
              when sal between '3001' and '4000' then 'LEVEL 4'
              when sal between '4001' and '5000' then 'LEVEL 5'
              end as "LEVEL"
from emp;

select *
from t_reg
where regexp_like(text, '[^a-z]');

select count(*), count(comm)
from emp;

select * from emp;

select count(*)
        ,sum(sal)
        ,avg(sal) as "평균"
        ,sum(sal) / count(*) as "평균"
        ,min(sal) as "최소"
        ,max(sal)as "최고"
        ,stddev(sal) "표준편차"
        ,variance(sal) "분산"
from emp
where job = 'SALESMAN';

select min(ename), job, count(job), sum(sal)
from emp
group by job, deptno
order by 2, 1;

--집계 함수
--부서별, 직무별 평균급여, 인원
--부서별 평균급여, 인원
--전체 평균급여, 인원
select deptno, job, avg(sal) as avg_sal, count(*) as total_member
from emp
group by deptno, job
union all
select deptno, null, round(avg(sal),1), count(*)
from emp
group by deptno
union all
select null, null, round(avg(sal),1), count(*)
from emp
order by 1, 2;

select deptno, job, round(avg(sal), 1) as "평균급여", count(*) as "dlsdnjs"
from emp
group by cube(deptno, job)
order by 1, 2;

--professor --> deptno, position, pay
select deptno, position, sum(pay), count(*)
from professor2
group by rollup(deptno, position)
order by 1,2;

create table professor2
as select deptno, position, pay
from professor;
--새로운 테이블 만들기
select *
from professor2;
-- 추가
insert into professor2 values(101, 'instructor', 100);
insert into professor2 values(101, 'a full professor', 100);
insert into professor2 values(101, 'assistant professor', 100);

select grade || '학년', count(*)
from student
group by grade
union all
select deptno1 || '학과', count(*)
from student
group by deptno1;

select grade, deptno1, count(*)
from student
group by grouping sets(grade, deptno1);

--사원정보
--사원번호 이름 입사일자 급여 부서정보 부서장 직무 최저급여 최고급여
--> 부서정보 테이블, 직무정보 테이블을 따로 만듦(=테이블 정규화)


select s.studno 학번
      ,s.name 학생명 
      ,s.grade 학년
      ,d. dname 학과명
      ,s.profno 담당교수명
from student s
join department d 
on s.deptno1 = d.deptno
join professor p 
on s.profno = p.profno
where s.name = 'james Seo';
select *from professor;
select *from department;

--시험성적이 90 이상인 사람의 학번, 이름, 학년, 점수
select s.studno "학번"
        ,s.name "이름"
        ,s.grade"학년"
        ,c.total"점수"
from student s
join score c on s.studno = c.studno
where c.total >= 90;
--4학년 중 90점 이상이면 A, 80이상 B, 70이상 C, 60점이상이면 D, 그외 F 
--학번, 이름, 점수, 학점 출력.

select s.studno, name
    ,score.total
    ,case when total between '60' and '69' then 'D'
          when total between '70' and '79' then 'C'
          when total between '80' and '89' then 'B'
          when total between '90' and '100' then 'A'
          else 'F' end as "학점"
          
from student s
join score on s.studno = score.studno;


select s.*, h.grade
from score s
join hakjum h 
on s.total 
between h.min_point and h.max_point;

--deptno1 = 101 학생들의 학점
--학생번호, 이름, 전공부서명, 점수, 학점 출력.
select *
--from student; --depatment --score --hakjum
from hakjum;

select s.*, h.grade
from student s
join department d
on s.deptno1 = d.deptno
join score c
on s.studno = c.studno
join hakjum h
on c.total 
between h.min_point and h.max_point
where s.deptno1 = 101;
-----------------------------------------------1117
select *
from tab;

select s.studno "학번"
      ,s.name "학생이름"
      ,p.profno"교수번호"
      ,p.name"교수명"
from student s
    ,professor p
where s.profno = p.profno(+)
union
select p.profno"교수번호"
      ,p.name "교수이름"
      ,s.studno"학생번호"
      ,s.name"학생이름"
from professor p
full outer join student s on p.profno = s.profno;

-- self 조인.
select *
from department;
-----p.254 1번문제
select s.name"stu_name" 
      ,s.deptno1
      ,d.dname"dept_name"
from student s 
join department d
on s.deptno1 = d.deptno;

----p.2번문제
select *
from emp2; --name, pay, position, 
      
select *
from p_grade; -- position
      
select e.name"name"
     , p.position
     ,to_char(e.pay, '99,999,999')"PAY"
     ,to_char(p.s_pay, '99,999,999')"LOW pay"
     ,to_char(p.e_pay, '99,999,999')"High pay"

from emp2 e join p_grade p
on e.position = p.position;

----p.★ 3번 문제
select *
from emp2;
      
select *
from p_grade; 

select e.name"name"
     , trunc(months_between(add_months(sysdate, -144), birthday) / 12) "age"
     , e.position"CURR_position"
     , e.position"BE_position"
     
from emp2 e 
join p_grade p 
on trunc(months_between(add_months(sysdate, -144), birthday) / 12) between p.s_age and p.e_age;

--- 4번문제
select *
from customer; --gname, point, 

select *
from gift; --gname

select c.gname"CUST_NAME"
      ,c.point"POINT"
      ,g.gname"GIFT_NAME"
from customer c 
join gift g
on c.point >= g.g_start and g.gname = 'Notebook';

---5번 문제
select p.profno, p.name, p.hiredate, count(pp.hiredate)
from professor p
left outer join professor pp on p.hiredate > pp.hiredate
group by p.profno, p.name, p.hiredate
order by 4;

---6번 문제
select e.empno
      ,e.ename
      ,e.hiredate
      ,count(ee.hiredate)
from emp e
left outer join emp ee on e.hiredate > ee.hiredate
group by e.empno
      ,e.ename
      ,e.hiredate
order by e.hiredate;

--상품(상품명, 상품코드 ,금액, 날짜,,,,)
--product / product_name(100), product_code(5), price(10), product_date datetype
drop table product2;
create table product2 ( 
product_name varchar2(100),   --100개까지 수용가능
product_code char(5), 
price        number(10),
product_date date
);

select *
from tab;

--게시판 테이블 생성. (board)
--글번호(board_id), 제목(title), 내용(content), 작성자(author), 작성일시(created_at), 좋아요(like_it)
drop table board purge;      --테이블 완전 삭제
create table board (
board_id number primary key,
title varchar2(100) not null, --데이터 만들려면 값이 꼭 들어와야 함
content varchar2(1000)not null,
author  varchar2(20)not null,
created_at date default sysdate
);

alter table board
add like_it number default 1;   --새로운 항목 추가 , 이름을 stars로 변경
alter table board
rename column like_it to stars;
alter table board          --칼럼 삭제
drop column stars;

select *
from board;

--입력
insert into board(board_id, title, content, author, created_at)
values           (1, '제목2입니다', '내용1입니다', 'user01');

insert into board
values (2, '제목2입니다', '2번 내용', 'user01',sysdate);

insert into board(board_id, title, content, author)
values ((select max(board_id) + 1 from board), '제목2입니다', '내용1입니다', 'user01');

select max(board_id) + 1
from board;

insert into board(board_id, title, content, author, created_at)
values(2, '제목2입니다', '내용1입니다', 'user01', sysdate -1);

--저장
commit;

--삭제
delete from board
where board_id = 1;

update board
set    title = '제목 3입니다',
       content = '내용 3입니다'
where board_id = 1;

update board
set    title = '제목'||board_id||'입니다',
       content = '내용'||board_id||'입니다'
where  board_id>=1;

select *
from board;

truncate table board;  --  테이블이 가지던 영역을 다 날림

--복구
rollback;
-----------------------------------------------------1118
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

select *
from professor3;

select *
from professor4;

select *
from professor5;


truncate table professor3;
truncate table professor4;

insert all
    into professor3 values(profno, name, pay)
    into professor4 values(profno, name, pay)
    into professor5 values(profno, name, pay)
select profno, name, pay
from professor;

select *
from professor
where position = 'instructor';

update professor
set    pay = pay * 1.15
where position = (select position
                  from professor
                  where name = 'Sharon Stone')
and pay < 250;

create table charge_01 (
 u_date VARCHAR2(6),
 cust_no number,
 u_time number,
 charge number
);

create table charge_02 (
 u_date VARCHAR2(6),
 cust_no number,
 u_time number,
 charge number
);

create table ch_total (
 u_date VARCHAR2(6),
 cust_no number,
 u_time number,
 charge number
);

-- charge_01
insert into charge_01 values('141001', 1000, 2, 1000);
insert into charge_01 values('141001', 2000, 2, 1000);

insert into charge_02 values('141002', 3000, 2, 1000);
insert into charge_02 values('141002', 4000, 2, 1000);

merge into ch_total total
using charge_01 ch01    --사용할 테이블
on (total.u_date = ch01.u_date) -- 조건 //중복X (primary key)
when matched then 
update set total.cust_no = ch01.cust_no --업데이트 내용
when not matched then   
insert values(ch01.u_date, ch01.cust_no, ch01.u_time, ch01.charge);

select * from charge_01;
select * from charge_02;
select * from ch_total;

rollback;

-- update 조인.
select e.*
from emp e
join dept d on e.deptno = d.deptno
where d.loc != 'DALLAS';

update emp e
set    sal = sal * 1.1
where exists (select 1
              from dept d
              where e.deptno = d.deptno
              and d.loc != 'DALLAS');

select *
from dept;

select *
from dept;

desc dept2; --dept2에 대한 정보를 알아보는 법

--p. 321 1번
insert into dept2(dcode, dname, pdept, area)
values('9010', 'temp_10', '1006', 'temp area');

--2번
insert into dept2(dcode, dname, pdept)
values('9020', 'temp_20', '1006');
    
select *
from dept2;

--3번
create table professor6     --교수번호 3000번 이하인 사람들 가져와서 새로 만들기
as
select profno, name, pay
from professor
where profno < 3000;

select *
from professor6;

-- p.321 4번문제
select *
from professor
where name = 'Sharon Stone';

update professor
set    bonus = '100'
where name = 'Sharon Stone';
------------------ p.324
create table new_emp1 (
 no number(4) constraint emp1_no_pk primary key, -- 제약조건을 달았고 이름이emp1_no_pk 임
 name VARCHAR2(20) CONSTRAINT emp1_name_nn NOT NULL, --제약조건을 낫 널로 넣었음
 jumin varchar2(13) CONSTRAINT emp1_jumin_nn not null
                    CONSTRAINT emp1_jumin_uk unique,
 loc_code number(1) CONSTRAINT emp1_area_ck check(loc_code < 5 ),
 deptno varchar2(6) constraint emp1_deptno_fk references dept2(dcode)
);

alter table new_emp1
add constraint emp1_name_uk unique(name);

insert into new_emp1 (no, name, jumin, loc_code, deptno)
values(3000, 'null', '11113', 4, 1011);

update new_emp1
set name = 'nul13'
where no = 3000;

select * from new_emp1;
select * from dept2;

delete from dept2
where dcode = '1011';

--p.353 1번 제약조건 실습문제
create table tcons (
 no number(5) constraint tcons_no_pk primary key,
 name varchar2(20) constraint tcons_name_nn not null,
 jumin varchar2(13) constraint tcons_jumin_nn not null
                    constraint tcons_jumin_uk unique,
 loc_code number(1) constraint tcons_area_ck check(loc_code < 5 ),
 deptno varchar2(6) constraint tcons_deptno_fk REFERENCES dept2(dcode)
);

select *
from dept2;
------------------------------p.356 index
CREATE unique index idx_emp_name
on emp(ename);

select /*+ INDEX(e SYS_C008356) */ *    --인덱스를 먼저 스캔해서 정보를 찾아냄
from emp e
where e.empno > 1000;

-- 뷰 생성 권한.
create or replace view emp_dept_v as
select e.empno, e.ename, e.job, e.sal, d.dname, d.loc, e.mgr
from emp e
join dept d on e.deptno = d.deptno;

select *
from tab;

select v.*, e.ename "MANAGER"
from emp_dept_v v
join emp e on v.mgr = e.empno
where v.sal > 2000;

--인라인 뷰
select a.deptno, a.sal, d.dname
from (select deptno, max(sal) sal
      from emp
      group by deptno) a
join dept d on a.deptno = d.deptno;

select * from emp;     -- a    deptno, empno, ename, sal
select * from dept;    -- d    deptno, dname, loc



select *
from student;  --DEPTNO1 , DEPTNO2, name, height, weight

select *
from department; --deptno, dname

select d.dname
     ,height max_height
     ,name
     ,height
from (select name, height, deptno1 
      from student
      where (deptno1, height) in (select deptno1, max(height)
                                  from student
                                  group by deptno1)) a
join department d on a.DEPTNO1 = d.deptno;

select d.dname
     ,height max_height
     ,name
     ,height
from (select name, height, deptno1,
      RANK() over (partition by deptno1 order by height desc) as rnk
      from student) a
join department d on a.deptno1 = d.deptno
where a.rnk = 1;

---------p.464 시퀀스와 시노님
select *
from emp;

drop sequence emp_seq;

create sequence emp_seq
minvalue 1
maxvalue 10
cycle
cache 2;

select emp_seq.nextval from dual;

--begin
-- re_seq('emp_seq');
--end;


create public synonym proff for professor;

select *
from prof;

grant select on professor to hr;
