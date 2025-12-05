SELECT * FROM tab;

SELECT d.dname, p.*
FROM professor p
JOIN DEPARTMENT d ON p.deptno = d.deptno ;

SELECT * FROM emp e
WHERE ename = 'FORD';

SELECT d.dname, a.sal amx_saraly
FROM (SELECT deptno, max(sal) sal
      FROM emp e
      GROUP by deptno) a
JOIN dept d ON a.deptno =d.deptno;


SELECT * FROM emp 
WHERE sal > (SELECT sal 
			 FROM emp e
			 WHERE e.ename = 'FORD');


SELECT EMPNO 
	  ,ename
	  ,SAL
	  ,DEPTNO 
	  ,(SELECT dname FROM dept WHERE deptno = e.deptno) dname
FROM emp e;

SELECT name, deptno1    --103
FROM student;

--------------p.429 상단 1번문제
SELECT s.name stud_name
   	  ,d.dname dept_name
from student s
JOIN department d ON s.deptno1 = d.deptno
WHERE s.deptno1 = (SELECT deptno1
 				   FROM student
 				   WHERE name = 'Anthony Hopkins');

SELECT *
FROM department;   --Software Engineering

---------------2번 문제
SELECT *
FROM professor;

SELECT *
FROM department;

SELECT p.name
	  ,p.hiredate
	  ,d.dname
FROM professor p
JOIN department d ON p.deptno = d.DEPTNO 
WHERE p.hiredate > (SELECT HIREDATE 
					FROM PROFESSOR
					WHERE name = 'Meg Ryan');

SELECT e.EMPNO
	  ,e.NAME 
	  ,e.DEPTNO 
FROM emp2 e
WHERE e.deptno in (SELECT dcode
				   FROM dept2
				   WHERE area = 'Pohang Main Office');

SELECT dcode
FROM dept2
WHERE area = 'Pohang Main Office';
---------


SELECT *
FROM dept d
WHERE EXISTS (SELECT * 
			  FROM dept d2
			  WHERE d2.deptno = 10); -- 이 서브쿼리를 실행해서 10의 값이 있으면 정보를 불러옴
			  
---- p.434 서브쿼리 1번 문제
SELECT *
FROM emp2
WHERE POSITION = 'Section head';
			  
SELECT e.NAME
	 , e.POSITION
	 , e.pay
FROM emp2 e
WHERE pay > any (SELECT pay         --select min(pay) 라고 써도됨
				FROM EMP2 
				WHERE POSITION = 'Section head');
--<  는 헤드섹션의 최고 값보다 낮은 값    > 는 최소값보다 큰 값

SELECT e.NAME
	 , e.POSITION
	 , e.pay
FROM emp2 e
WHERE pay < any (SELECT pay         
				FROM EMP2 
				WHERE POSITION = 'Section head');
------ 2번

SELECT weight
FROM student
WHERE grade = 2;

SELECT s.name, s.grade, s.weight
FROM student s
WHERE weight < All (SELECT WEIGHT       -- 2학년의 51보다 작은 값을 가져와
					FROM student
					WHERE grade = 2);

------3번

SELECT deptno, avg(pay) avg_sal
FROM emp2
GROUP BY deptno;

SELECT *
FROM dept2;

SELECT e.name, e.pay
FROM emp2 e
--JOIN dept2 d ON e.deptno = d.dcode
WHERE e.pay < ALL (SELECT avg(pay) avg_sal
				  FROM emp2
				  GROUP BY deptno);
------ p.436

SELECT grade, name, weight
FROM student s
WHERE (s.grade, s.weight) IN (SELECT grade, max(weight) max_WEIGHT 
						  	  FROM student
						  	  GROUP by grade);

SELECT grade, MAX(weight) max_weight ,  max(name)
FROM STUDENT
GROUP BY grade;

------ 아래 연습문제 1
SELECT * FROM professor;

SELECT * FROM department;


SELECT p.profno, p.name, p.hiredate, d.dname
FROM  professor p 
JOIN department d ON p.deptno = d.DEPTNO 
WHERE (p.deptno, p.hiredate) IN (SELECT deptno, min(HIREDATE)
										 FROM PROFESSOR
										 GROUP BY deptno);
ORDER BY 3;

------- 연습문제 2번
SELECT name, POSITION, pay
FROM emp2 e
WHERE (e.POSITION, e.pay) IN (SELECT POSITION, max(pay) max_sal
								 FROM emp2
								 group BY position );

SELECT *
from emp2;

-------p.438
SELECT name
	 , POSITION
	 , pay
	 , (SELECT trunc(avg(pay)) FROM emp2 WHERE  POSITION = e.position) avg_pay
FROM emp2 e
WHERE 1=1    --이거 무슨뜻임?
AND   e.pay >= (SELECT trunc(avg(pay))
	   			FROM emp2
	   			WHERE e.POSITION = POSITION);

SELECT name, POSITION, pay
FROM emp2;

--------p.446
WITH emp AS 
(SELECT ''||deptno deptno, max(pay) salary
FROM emp2
GROUP BY deptno)
SELECT d.dname, e.salary
FROM emp e
JOIN dept2 d ON e.deptno = d.dcode;

SELECT *
FROM department;
---------p.448

CREATE TABLE with_test1 (
 NO NUMBER,
 name varchar2(10),
 pay number(6))
 TABLESPACE users;

SELECT * FROM with_test1;

SELECT MAX(pay) - min (pay)  -- 0.4초
FROM with_test1;

CREATE INDEX idx_with_pay ON with_test1(pay);  -- 4.4초


WITH a as(
 SELECT /*+ index_desc(w idx_with_pay)*/ pay
 FROM with_test1 w
 WHERE pay > 0
 AND rownum = 1
), b AS (SELECT /*+ index_desc(w idx_with_pay)*/ pay
 FROM with_test1 w
 WHERE pay > 0
 AND rownum = 1)
SELECT a.pay - b.pay FROM a, b;


 SELECT /*+ index_desc(w idx_with_pay)*/ rownum, pay    --rownum = 값에 순서를 부여해줌
 FROM with_test1 w
 WHERE pay > 0
 AND rownum = 1;     --max값인 하나만 가져오겠다



/*
BEGIN
  FOR i IN 1 .. 5000000 LOOP
	  INSERT INTO with_test1 
	  VALUES (i, dbms_random.string('A', 5), dbms_random.value(6, 99999));
  END LOOP
  COMMIT;
END;
*/
 
 
 ---------- p. 478 계층형 쿼리
 SELECT *
 FROM emp;
 
 SELECT lpad(ename, LEVEL*4, '*')ename,
 		LEVEL
 FROM emp e
 CONNECT BY empno = PRIOR mgr
 START WITH empno = 7839;

 
 --------------p. 481 계층형 쿼리, start with
 
 SELECT *
 FROM emp;
 
 SELECT lpad(ename, LEVEL*6, '*')ename,
 		LEVEL,
 		empno,
 		mgr
 FROM emp e
 WHERE ename <> 'jones'
 CONNECT BY prior empno = mgr -- AND ename <>' 'JONES' 
 START WITH mgr IS NULL
 ORDER siblings BY empno;
 
 SELECT *
 FROM emp2;
 
 -------------------------
 SELECT '('||LEVEL||')'
 		||lpad(name || '-' || nvl(POSITION, 'Team-Worker'), LEVEL*17 '-') "Name And position"
 FROM emp2
 CONNECT BY PRIOR empno = pempno
 START WITH POSITION = 'Boss'
 ORDER siblings BY name;
 
 
 
 
 
 
 



