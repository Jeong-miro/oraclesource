-- scott 데이터베이스에 접속

-- select : read

-- EMP 테이블의 모든 내용 보기
SELECT * FROM EMP e ;

-- 조회할때 특정 행(가로 단위 (selection)

-- 조회할때 특정 열(세로 단위 (projection)

SELECT e.EMPNO ,e.ENAME ,e.MGR 
FROM emp e;


SELECT DISTINCT deptno FROM EMP e;

-- job 중복 데이터 제거

--SELECT DISTINCT e.JOB ,e.ENAME FROM  EMP e ;
SELECT DISTINCT e.JOB FROM  EMP e ;

-- as 별칭
-- as는 생략이 가능. e.EMPNO AS 사원번호 == e.EMPNO 사원번호
-- 띄어쓰기 시에는 따옴표로 묶어서 표현
-- select 할 때 연산 가능 | 예) SELECT e.SAL*12 FROM EMP e; 
SELECT e.EMPNO "사원 번호" ,e.SAL*12 AS 연봉 FROM EMP e ;

-- 정렬 : order by
-- 오름차순(default) : asc / 내림차순 : desc

SELECT e.EMPNO,e.ENAME 
FROM EMP e 
ORDER BY e.EMPNO desc;

-- e.EMPNO,e.ENAME,e.sal / sal 내림차순
SELECT e.EMPNO,e.ENAME,e.SAL 
FROM EMP e 
ORDER BY e.SAL DESC; 

-- e.EMPNO,e.ENAME,e.sal / deptno 오름차순, sal 내림차순
SELECT e.EMPNO,e.ENAME,e.SAL 
FROM EMP e 
ORDER BY e.DEPTNO ASC, e.SAL DESC; 

-- emp 테이블의 별칭 deptno 내림, ename 오름
-- empno(EMPLOYEE_NO), ename(EMPLOYEE_NAME), mgr(MANAGER)
-- sal(SALARY), comm(COMMISSION), DEPTNO(DEPARTMENT_NO)

SELECT EMPNO EMPLOYEE_NO,ENAME EMPLOYEE_NAME,MGR MANAGER,
SAL SALARY, COMM COMMISSION ,DEPTNO DEPARTMENT_NO
FROM emp e
ORDER BY e.DEPTNO  DESC , e.ENAME ASC;

-- 조건
-- 부서번호가 30번인 직우너 조회
-- = : 같다 
SELECT * FROM emp e
WHERE e.DEPTNO = 30;

-- empno가 7782 인 직원 조회

SELECT * FROM emp e
WHERE e.EMPNO = 7782;

-- 부서번호가 30번이고, 사원직책이 salesman 직원 조회
-- 문자열은 '' 만
SELECT * FROM emp e
WHERE e.DEPTNO = 30 AND e.JOB = 'SALESMAN' ;

-- 사원번호가 7499이고, 부서번호가 30인 사원 조회
SELECT * FROM EMP e 
WHERE e.EMPNO = 7499 AND e.DEPTNO = 30;

-- 부서 번호가 300이거나 사원직책이 CLERK 사원 조회
SELECT * FROM EMP e 
WHERE e.DEPTNO = 30 OR e.JOB = 'CLERK'


-- sal(월급) 일때
-- 연봉이 36000 인 사원의 전체 정보 조회
SELECT * FROM emp e WHERE e.sal * 12 = 36000;
-- 월급여가 3000 초과인 사원의 전체 정보 조회
SELECT * FROM EMP e WHERE e.sal > 3000;
-- 월 급여가 2500 이상이고 사원직책이 ANALYST 인 사원 정보조회
SELECT * FROM EMP e WHERE e.sal >= 2500 AND e.JOB = 'ANALYST';
-- 사원직책이 MANAGER, SALESMAN, CLERK 인 사원정보 조회
SELECT * FROM EMP e WHERE e.JOB = 'MANAGER' OR e.JOB ='SALESMAN' OR e.JOB ='CLERK';
-- ename 의 시작이 f 이후의 문자로 시작하는 사워정보 조회
SELECT * FROM EMP e WHERE e.ename >= 'F';
-- = 같다 != 같지 않다
SELECT * FROM emp e WHERE e.sal !=3000;
SELECT * FROM emp e WHERE e.sal <>3000;
SELECT * FROM emp e WHERE e.sal ^=3000;

-- IN
SELECT
*
FROM 
EMP e 
WHERE
e.JOB IN('MANAGER','SALESMAN','CLERK');
-- NOT IN
SELECT
*
FROM 
EMP e 
WHERE
e.JOB NOT IN('MANAGER','SALESMAN','CLERK');

-- 부서번호가 10번 이거나 20번인 사원 조회
SELECT * FROM EMP e WHERE e.DEPTNO IN(10,20);
