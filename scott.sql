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


-- 특정 범위에 있는 값 추출할 때 사용 : BETWEEN A AND B
-- 급여가 2000 이상 3000 이하 인 사원정보 추출

SELECT *
FROM emp e
WHERE e.sal NOT BETWEEN 2000 AND 3000
ORDER BY e.SAL ;

-- like : 특정 문자 또는 특정 문자열을 포함하는 데이터를 조회
-- _ : 한개의 문자 데이터를 의미
-- % : 길이와 상관 없이 모든 문자 데이터를 의미

-- 사원 이름이 S로 시작하는 사원정보 조회
SELECT * FROM EMP e 
WHERE e.ENAME LIKE 'S%';

-- 사원 이름에 두번째 글자가 L 인 사원정보 조회
SELECT * FROM EMP e 
WHERE e.ENAME LIKE '_L%';

-- 사원 이름에 AM이 포함되어있는 사원 조회
SELECT * FROM EMP e 
WHERE e.ENAME LIKE '%AM%';

-- 사원 이름에 AM이 포함되어 있지 않는 사원 조회

SELECT * FROM EMP e 
WHERE e.ENAME NOT LIKE '%AM%';

-- IS NULL
--comm null 인 직원 조회
SELECT * FROM emp e
WHERE e.COMM IS NULL ;

--mgr null

SELECT * FROM emp e
WHERE e.MGR IS NULL ;

-- NULL 에 산술, 비교 연산시 결과값 모두 NULL 이다
SELECT E.SAL, E.COMM, E.SAL * E.COMM, E.SAL+E.COMM
FROM EMP E

-- 집합 연산자
-- UNION, UNION ALL(중복 결과도 출력), MINUS , INTERSECT 합 차 교

SELECT E.EMPNO, E.ENAME , E.SAL, E.DEPTNO
FROM EMP E
MINUS
SELECT E.EMPNO, E.ENAME , E.SAL, E.DEPTNO
FROM EMP E WHERE E.DEPTNO = 10;


SELECT E.EMPNO, E.ENAME , E.SAL, E.DEPTNO
FROM EMP E
INTERSECT
SELECT E.EMPNO, E.ENAME , E.SAL, E.DEPTNO
FROM EMP E WHERE E.DEPTNO = 10;

-- 연습문제
-- 1. 사원명이 s 로 끝나는 사원 데이터 조회
SELECT *
FROM  EMP E
WHERE E.ENAME LIKE '%S';
-- 2. 30번 부서에서 근무하고 있는 사원중에서 JOB 이 SALESMAN 인 사원의 사원번호,이름,직책,급여,부서번호 조회
SELECT E.EMPNO , E.ENAME , E.JOB  , E.SAL , E.DEPTNO 
FROM  EMP E
WHERE E.DEPTNO = 30 AND E.JOB = 'SALESMAN';
-- 3. 20,30번 부서에 근무하고 있는 사원 중 급여가 2000 초과인 사원을 다음 두가지 방식의 
-- SELECT 문을 사용하여 사원번호 , 이름, 직책, 급여, 부서번호를 출력
-- 집합 연산자를 사용하지 않는 방식
-- 집합 연산자를 사용하는 방식
SELECT E.EMPNO , E.ENAME , E.JOB , E.SAL , E.DEPTNO 
FROM  EMP E
WHERE E.DEPTNO IN(20,30) AND E.SAL > 2000 ;
-------------------------------------------------------
SELECT E.EMPNO , E.ENAME , E.JOB , E.SAL , E.DEPTNO 
FROM  EMP E
WHERE E.DEPTNO IN(20,30)
INTERSECT
SELECT E.EMPNO , E.ENAME , E.JOB , E.SAL , E.DEPTNO 
FROM  EMP E
WHERE E.SAL > 2000 ;

SELECT E.EMPNO , E.ENAME , E.JOB , E.SAL , E.DEPTNO 
FROM  EMP E
WHERE E.SAL > 2000
MINUS 
SELECT E.EMPNO , E.ENAME , E.JOB , E.SAL , E.DEPTNO 
FROM  EMP E
WHERE E.DEPTNO = 10;

-- 4. NOT BETWEEN A AND B 연산자를 사용하지 않고 급여 열이 2000 이상 3000이하 범위 이외의 값을
-- 가진 데이터만 출력
SELECT * FROM EMP E
WHERE E.SAL < 2000 OR E.SAL > 3000;

-- 5. 사원 이름에 E 가 포함된 30번 부서의 사원 중 급여가 1000~2000 사이가 아닌 사원이름,사원번호,
-- 급여, 부서번호를 출력
SELECT 
E.EMPNO ,
E.ENAME , 
E.SAL , 
E.DEPTNO 
FROM EMP E
WHERE E.ENAME LIKE '%E%' 
AND E.SAL NOT BETWEEN 1000 AND 2000
AND E.DEPTNO = 30;
-- 6. 추가수당이 존재하지 않고 상급자가 있으며, 직책이 MANAGER, CLERK 인 사원 중에 사원이름의
-- 두번째 글자가 L 이 아닌 사원의 정보 출력
SELECT *
FROM EMP E
WHERE E.ENAME NOT LIKE '_L%' 
AND E.JOB = 'MANAGER' OR E.JOB = 'CLERK' 
AND E.COMM IS NULL 
AND E.MGR IS NOT NULL;

-- 오라클함수
-- 1. 문자함수
-- upper(), lower(), initcap()

SELECT e.ENAME , upper(e.ENAME), lower(e.ENAME) , initcap(e.ENAME)
FROM emp e

-- job 이 salesman 인 직원 조회
SELECT *
FROM emp e
WHERE lower (e.job) = 'salesman';

-- length(), lengthb() : 바이트 수

SELECT e.ENAME ,length(e.ENAME ), lengthb(e.ENAME )
FROM emp e

-- dual : 더미 테이블, 함수 테스트 등에 사용
-- 한글 한자당 3byte
SELECT length('한글'), lengthb('한글')
FROM dual;

-- 직책 이름이 6자리 이상인 사원 조회

SELECT *
FROM emp e
WHERE length(e.JOB) > 6;

-- substr(문자열데이터,시작위치,추출길이) : 부분 문자열 추출

SELECT e.job, substr(e.job,1,2),substr(e.job,3,2),substr(e.job,5)
from emp e;


SELECT e.job,
substr(e.job,-LENGTH(e.job)),
substr(e.job,-LENGTH(e.job),2),
substr(e.job,-3)
from emp e;

-- instr(원본문자열,찾을문자,시작위치) : 문자열 데이터 안에서 특정 문자 위치 찾기
-- index : oracle 에선 1부터 시작
SELECT instr('HELLO ORACLE','L'),instr('HELLO ORACLE','L',5)
FROM dual;


SELECT instr('HELLO ORACLE','L') AS instr_1
,instr('HELLO ORACLE','L',5) AS instr_2
FROM dual;

-- instr() 이용해서 사원이름에 S 가 있는 사원 조회
SELECT *
FROM emp e
WHERE instr(e.ENAME,'S') > 0 ;

-- replace(원본,찾는문자,대체문자)
-- 010-1234-5678 에서 - 를 공백으로 변경
SELECT '010-1234-5678', replace('010-1234-5678','-',''),replace('010-1234-5678','-')
FROM dual;

-- concat(문자1,문자2) : 두 문자열 데이터 연결
-- 7369 : SMITH
SELECT e.empno, e.ename, concat(e.empno,e.ename),concat(e.empno,concat(':',e.ename))
FROM emp e;

-- ||
SELECT e.empno, e.ename, e.empno || e.ename, e.empno || ':' || e.ename
FROM emp e;

-- 데이터의 공간을 특정 문자로 채우는 LPAD, RPAD
SELECT 'Oracle', 
LPAD('Oracle',10,'#') , 
RPAD('Oracle',10,'#') ,
LPAD('Oracle',10) , 
RPAD('Oracle',10) 
FROM dual;

SELECT rpad('971225-',14,'*')
FROM dual

-- 특정 문자를 지우는 TRIM, LTRIM, RTRIM | * 미지정시 공백 제거
SELECT '[' || TRIM('  __Oracle__  ') || ']' AS trim,
'[' || LTRIM('  __Oracle__  ') || ']' AS ltrim,
'[' || RTRIM('  __Oracle__  ') || ']' AS rtrim
FROM DUAL;

SELECT '[' || TRIM('_' FROM '__Oracle__') || ']' AS trim,
'[' || LTRIM('<_Oracle_>', '_<') || ']' AS ltrim,
'[' || RTRIM('<_Oracle_>','>_') || ']' AS rtrim
FROM dual;


-- 2. 숫자 함수 
-- round(), trunc() , ceil(), floor(), mod()

SELECT 
round(1234.5678) AS round,
round(1234.5678,0) AS round0,
round(1234.5678,1) AS round1,
round(1234.5678,2) AS round2, -- 소숫점까지
round(1234.5678,-1) AS round_minus1, -- 뒤부터 숫자제거
round(1234.5678,-2) AS round_minus2
FROM dual;

-- trunc: 특정위치에서 버림
SELECT 
trunc(1234.5678) AS trunc,
trunc(1234.5678,0) AS trunc0,
trunc(1234.5678,1) AS trunc1,
trunc(1234.5678,2) AS trunc2,
trunc(1234.5678,-1) AS trunc_minus1,
trunc(1234.5678,-2) AS trunc_minus2
FROM dual;

-- ceil() : 지정한 숫자와 가까운 큰 정수
--floor() : 지정한 숫자와 가까운 작은 정수

SELECT ceil(3.14),floor(3.14),ceil(-3.14),floor(-3.14)
FROM dual;

--- mod() == % // 나머지
SELECT mod(15,6), mod(10,2), MOD(11,2)
FROM dual;

-- 3. 날짜함수
SELECT SYSDATE, sysdate - 1, sysdate + 1
FROM dual;

-- 현재 날짜 기준 3개우러 이후 날짜 조회 : add_months()

SELECT sysdate, ADD_MONTHS(SYSDATE ,3)
FROM dual;

-- 두 날짜간의 개월 수 차이 : months_between(시작,끝)

SELECT e.EMPNO , e.HIREDATE , SYSDATE ,MONTHS_BETWEEN(e.HIREDATE ,sysdate) AS month1,
MONTHS_BETWEEN(sysdate, e.HIREDATE ) AS month2,
trunc(MONTHS_BETWEEN(sysdate,e.HIREDATE)) AS month3
FROM EMP e ;

-- last_day(날짜) : 날짜가 속한달의 마지막 날짜
--next_day(날짜, 요일) : 특정 날짜 기준으로 돌아오는 요일의 날짜 출력
SELECT  SYSDATE, last_day(sysdate),next_day(sysdate,'금요일')
FROM dual;

--> 형변환 함수
-- 1) to_char() : 숫자,날짜 데이터 => 문자 데이터 변환
-- 2) to_number() : 문자 데이터 => 숫자 데이터 변환
-- 3) to_date() : 문자 데이터 => 날짜로 변환

SELECT to_char(sysdate,'YYYY/MM/DD') 
FROM dual;

SELECT 
TO_char(sysdate,'MM'),
TO_char(sysdate,'YYYY'),
TO_char(sysdate,'DD')
FROM dual;

SELECT sysdate,
to_char(sysdate,'HH24:MI:SS'),
to_char(sysdate,'HH24:MI:SS AM'),
to_char(sysdate,'HH24:MI: P.M.')
FROM dual;


-- 문자숫자 와 산술연산을 할 때 자동으로 숫자데이터로 형변환
SELECT 1300-'1500', '1300'+1500
FROM dual;

SELECT '1300'-'1500', '1300'+'1500'
FROM dual;

-- 오류
SELECT '1,300'-'1,500', '1,300'+'1,500'
FROM dual;


SELECT to_number('1,300','999,999') - TO_NUMBER('1,500','999,999')
FROM dual;

-- 널 처리함수
-- NVL(널값,널일때변경할값), NVL2(널값,널이 아닐때,널일때변경할값)
SELECT e.EMPNO , e.ENAME , e.SAL ,NVL(e.COMM, 0) ,e.SAL +NVL(e.COMM,0) 
FROM emp e;

SELECT e.EMPNO , e.ENAME , e.SAL ,NVL2(e.COMM,'O','X') ,NVL2(e.COMM,e.sal*12+e.comm,e.sal * 12) 
FROM emp e;

--SQL Error [1722] [42000]: ORA-01722: 수치가 부적합합니다
--SELECT nvl(e.comm, 'N/A')
--FROM emp e;
SELECT nvl(to_char(e.comm), 'N/A')
FROM emp e;
-- DECODE(검사대상이 될 열,
--		조건1, 조건1 만족하면 반환될 결과,
--		조건2, 조건2 만족하면 반환될 결과,
--		조건3, 조건3 만족하면 반환될 결과,
--      '위 조건과 일치하지 않는 경우'
--)

-- 직책이 MANAGER 인 사원은 SAL*10%,SALESMAN 5%, ANALYST 는 그대로, 나머지 3%
-- 사원번호, 이름, 직책, 급여

SELECT e.EMPNO ,e.ENAME , e.JOB , e.SAL,
DECODE(e.JOB,
	'MANAGER',E.SAL*1.1,
	'SALESMAN', E.SAL*1.05,
	'ANALYST', E.SAL,
	E.SAL*1.03
	) AS 급여
FROM emp e

-- CASE 검사대상이 될 열,
--		WHEN 조건1 THEN 조건1이 만족하면 반환할 결과
--		WHEN 조건2 THEN 조건2이 만족하면 반환할 결과
--		ELSE 위 조건과 일치하지 않는 경우

SELECT e.EMPNO ,e.ENAME , e.JOB , e.SAL,
CASE e.JOB
	WHEN 'MANAGER' THEN E.SAL*1.1
	WHEN'SALESMAN' THEN E.SAL*1.05
	WHEN 'ANALYST' THEN E.SAL
	ELSE E.SAL*1.03
	END AS 급여
FROM emp e;

-- COMM 널이면 '해당없음' / COMM = 0 '수당없음' / COMM > 0 '수당 : 800'
-- COMM_TEXT 컬럼명 사용
SELECT e.EMPNO ,e.ENAME , e.JOB , e.SAL,
CASE 
	WHEN E.COMM IS NULL THEN '해당없음'
	WHEN E.COMM = 0 THEN '수당없음'
	WHEN E.COMM > 0 THEN '수당 : ' || E.SAL 
	END AS COMM_TEXT
FROM EMP e;


-- 입사일 기준 3개월이 지난 후 첫 월요일에 정직원이 된다.
-- 사원이 정직원이 되는 날짜를 YYYY-MM-DD 형식으로 출력(R_JOB)
-- 단, 추가수당이 없는 사원의 추가수당은 'N/A'로 출력(COMM)
-- 사번, 이름, 고용일
SELECT E.EMPNO ,
e.ENAME ,
e.HIREDATE,
TO_CHAR(NEXT_DAY(ADD_MONTHS(E.HIREDATE,3),'월요일'),'YYYY-MM-DD') R_JOB,
NVL(TO_CHAR(E.COMM), 'N/A') COMM
FROM emp e;

-- MGR 을 기준으로 CHG_MGR 컬럼에 출력
-- 직속상관(MGR)번호가 없는경우 0000
-- 직속상관(MGR) 앞 번호 두자리가 75 5555
-- 직속상관(MGR) 앞 번호 두자리가 76 6666
-- 직속상관(MGR) 앞 번호 두자리가 77 7777
-- 직속상관(MGR) 앞 번호 두자리가 78 8888
-- 그 외 본래 직속상관의 사번 그대로 출력

SELECT E.MGR, 
CASE
	SUBSTR(TO_CHAR(NVL(E.MGR,0)),1,2)
	WHEN '0' THEN '0000'
	WHEN '75' THEN '5555'
	WHEN '76' THEN '6666'
	WHEN '77' THEN '7777'
	WHEN '78' THEN '8888'
END AS CHG_MGR
FROM emp e;

SELECT e.EMPNO ,e.ENAME , e.JOB , e.SAL, E.MGR, 
CASE 
	SUBSTR(TO_CHAR(NVL(E.MGR,0)),1,2)
	WHEN '0' THEN '0000'
	WHEN '75' THEN '5555'
	WHEN '76' THEN '6666'
	WHEN '77' THEN '7777'
	WHEN '78' THEN '8888'
	ELSE TO_CHAR(E.MGR)
END AS CHG_MGR
FROM EMP e;

-- 다중행 함수
-- sum(), avg(), count(), max(), min()

-- 추가 수당 총계
SELECT sum(e.COMM)
FROM EMP e ;

SELECT sum(e.sal) , sum(DISTINCT e.SAL),sum(ALL e.sal)
FROM EMP e ;

-- 개수
-- count(*) : 전체 행 개수
SELECT count(e.comm), count(*),count(e.sal), count(DISTINCT e.SAL),count(ALL e.sal)
FROM emp e;

SELECT e.comm FROM emp e;

-- 최대 최소 값
SELECT max(e.SAL ),min(e.SAL )
FROM emp e;

-- 10번 부서의 최고급여, 최저급여 조회

SELECT MAX(e.sal),min(e.sal)
FROM emp e
WHERE e.DEPTNO = 10;

-- 날짜도 가능 (큰건 가장 최근 날짜, 작은건 가장 오래된 날짜)
SELECT MAX(e.HIREDATE ),min(e.HIREDATE )
FROM emp e
WHERE e.DEPTNO = 10;

-- 평균

SELECT avg(e.sal), avg(DISTINCT e.SAL),avg(ALL e.sal)
FROM emp e;

-- SQL Error [937] [42000]: ORA-00937: 단일 그룹의 그룹 함수가 아닙니다
-- 해당 상황에서 empno는 행이12개, sum(e.comm)은 행이 1개 이므로 함께 뽑을 수 없다
SELECT e.empno, sum(e.comm)
FROM emp e;

-- 결과값을 원하는 열로 묶어 출력 : group by

-- 부서별 급여 평균 구하기

SELECT e.deptno,avg(e.sal)
FROM emp e
GROUP BY e.DEPTNO;

-- 부서별, 직책별 급여 평균 구하기

SELECT e.deptno,e.job,avg(e.sal)
FROM emp e
GROUP BY e.DEPTNO,e.JOB 
ORDER BY e.DEPTNO ,e.JOB 
;

-- group by ~~ having
-- where 절에 그룹함수 사용 불가
-- having : 만든 그룹을 조건별로 출력할 때 사용
-- where 절과 having 이 존재 시 where 가 먼저 실행 됨

-- SQL Error [934] [42000]: ORA-00934: 그룹 함수는 허가되지 않습니다

SELECT e.deptno,e.job,avg(e.sal)
FROM emp e
WHERE avg(e.SAL) > 200
GROUP BY e.DEPTNO,e.JOB 
ORDER BY e.DEPTNO ,e.JOB 
;

-- 부서별,직책별 급여 평균 구하기(단, 급여가 2000 이상인 평균그룹만 출력)

SELECT e.deptno,e.job,avg(e.sal)
FROM emp e
GROUP BY e.DEPTNO,e.JOB
HAVING avg(e.SAL) > 200
ORDER BY e.DEPTNO ,e.JOB 
;

-- 급여가 3000 이하인 직원들의 부서별,직책별 급여 평균 구하기
--(단, 급여가 2000 이상인 평균그룹만 출력)

SELECT e.deptno,e.job,avg(e.sal)
FROM emp e
WHERE e.sal <= 3000
GROUP BY e.DEPTNO,e.JOB
HAVING avg(e.SAL) > 200
ORDER BY e.DEPTNO ,e.JOB 
;

-- 같은 직책에 종사하는 사원이 3명 이상인 직책과 인원수 출력
-- 예시 MANAGER 3
SELECT e.JOB , count(*)
FROM emp e
GROUP BY e.job
HAVING count(e.job) >= 3 ;

-- 사원들의 입사연도(hire)를 기준으로 부서별로 몇명이 입사했는지 출력
-- 입사연도 to_char(YYYY)
-- 1981 10 1

SELECT to_char(e.HIREDATE ,'YYYY'),e.DEPTNO,count(*)
FROM emp e
GROUP BY to_char(e.HIREDATE ,'YYYY') , e.DEPTNO 

-- 실행순서
-- FROM => WHERE => GROUP BY => HAVING => SELECT => ORDER BY => 최종결과에서 N개 가져오기

-- 데이터베이스 설계
-- 데이터를 효율적으로 저장하고 관리하기 위해 테이블의 구조를 미리 정하는 것
-- JOIN

-- 조인 : 여러 테이블을 하나의 테이블처럼 사용
-- A 와 B 가 있다면
-- 1) 내부조인(INNER JOIN) A 와 B 의 교집합 내용
-- 2) 외부조인(OUTER JOIN)
--	 LEFT OUTER JOIN A 의 내용을 (교집합 부분은 포함/미포함 가능)
-- 	 RIGHT OUTER JOIN B 의 내용을
--	 FULL OUTER JOIN 전체 내용을 

-- 48 행 12 * 4 = 48 개
SELECT *
FROM EMP E, DEPT D
WHERE e.DEPTNO = d.DEPTNO 
ORDER BY E.EMPNO;

-- (inner) JOIN ~ ON : 내부조인
-- 두 개의 테이블에서 일치한 정보를 기준으로 특정 열 가져오기
SELECT e.EMPNO , e.ENAME , e.DEPTNO ,d.DNAME ,d.LOC 
FROM EMP E JOIN DEPT D
ON e.DEPTNO = d.DEPTNO 
ORDER BY E.EMPNO;

-- 비등가 조인
-- EMP + SALGRADE
-- SAL 800 => 700 ~ 1200 => GRADE 추출

SELECT *
FROM EMP E, SALGRADE s 
WHERE e.SAL BETWEEN S.LOSAL AND S.HISAL 
ORDER BY E.EMPNO;

SELECT e.EMPNO ,E.ENAME ,E.SAL , s.GRADE 
FROM EMP E INNER JOIN SALGRADE s 
ON e.SAL BETWEEN S.LOSAL AND S.HISAL 
ORDER BY s.GRADE ;

-- SELF JOIN
-- 자체 조인

SELECT e.EMPNO ,e.ENAME ,e.MGR ,e2.ENAME 
FROM EMP e , EMP e2 
WHERE e.mgr = e2.EMPNO   
ORDER BY E.EMPNO;
-- 중복된 열 이름을 (MGR) 입력 시
-- SQL Error [918] [42000]: ORA-00918: 열의 정의가 애매합니다
-- JOIN 시 나올 수 있는 오류, e.MGR 과 e2.MGR 구분 할 수 없음
SELECT e.EMPNO ,e.ENAME ,e.MGR ,e2.ENAME 
FROM EMP e JOIN EMP e2 
ON e.mgr = e2.EMPNO   
ORDER BY E.EMPNO;


-- 외부 조인 : 일치하지 않는 정보 가져오기(단, 왼쪽테이블 기준? 오른쪽테이블 기준)
-- LEFT OUTER JOIN(왼쪽 외부 조인)
SELECT e.EMPNO ,e.ENAME ,e.MGR ,e2.ENAME 
FROM EMP e , EMP e2 
WHERE e.mgr = e2.EMPNO(+)  
ORDER BY E.EMPNO;

-- RIGHT OUTER JOIN
SELECT e.EMPNO ,e.ENAME ,e.MGR ,e2.ENAME 
FROM EMP e , EMP e2 
WHERE e.mgr(+) = e2.EMPNO 
ORDER BY E.EMPNO;

-- LEFT (OUTER) JOIN / RIGHT (OUTER) JOIN

SELECT e.EMPNO ,e.ENAME ,e.MGR ,e2.ENAME 
FROM EMP e LEFT OUTER JOIN EMP e2 
ON e.mgr = e2.EMPNO
ORDER BY E.mgr, e.EMPNO ;

SELECT e.EMPNO ,e.ENAME ,e.MGR ,e2.ENAME 
FROM EMP e RIGHT OUTER JOIN EMP e2 
ON e.mgr = e2.EMPNO
ORDER BY E.MGR ;

SELECT e.EMPNO ,e.ENAME ,e.MGR ,e2.ENAME 
FROM EMP e FULL OUTER JOIN EMP e2 
ON e.mgr = e2.EMPNO
ORDER BY E.EMPNO;

-- 사원,부서 정보 출력(단, 급여 2000초과인 사원만)

SELECT e.EMPNO ,e.ENAME ,e.DEPTNO ,d.DNAME ,d.loc 
FROM EMP e JOIN dept d
ON e.DEPTNO  = d.DEPTNO
WHERE e.sal > 2000
ORDER BY E.EMPNO;


-- 서브쿼리
-- where 절에 사용하는 서브쿼리
-- from 절 : 인라인 뷰
-- select 절 : 스칼라 서브쿼리
--SELECT *
--FROM EMP e
--WHERE e.EMPNO = (SELECT e.EMPNO FROM emp e);

-- 왼쪽이 메인쿼리  오른쪽이 (서브쿼리)

-- 단일행 서브쿼리
-- =, >=, <=, <>, ^=, !=

-- jones 의 급여보다 높은 급여를 받는 사원 조회
SELECT * FROM emp e WHERE e.SAL > (SELECT e2.SAL FROM emp e2 WHERE e2.ENAME ='JONES' );

-- WARD 의 입사일보다 빨리 입사한 사원 조회

SELECT * FROM emp e WHERE e.HIREDATE  < (SELECT e2.HIREDATE  FROM emp e2 WHERE e2.ENAME ='WARD' );

-- 20번 부서에 속한 사원 중 전체 사원의 평균급여보다 높은 급여를 받는 사원 조회
-- 부서정보(부서명, 위치) 조회
SELECT e.EMPNO , e.ENAME , e.JOB , e.SAL, d.DNAME ,d.LOC 
FROM emp e JOIN DEPT d 
ON e.DEPTNO = d.DEPTNO  
WHERE e.DEPTNO = 20 AND e.SAL > (
SELECT AVG(e2.sal) 
FROM emp e2);

-- SQL Error [1427] [21000]: ORA-01427: 단일 행 하위 질의에 2개 이상의 행이 리턴되었습니다.
SELECT * FROM emp e WHERE e.SAL > (
SELECT e2.SAL FROM emp e2 WHERE e2.JOB  = 'MANAGER' );

-- 다중행 서브쿼리
-- in, any(some), all, exists

SELECT * FROM emp e WHERE e.SAL IN (
SELECT max(e2.SAL) FROM emp e2 GROUP BY e2.DEPTNO );

--any(some) : 메인쿼리의 조건식을 만족하는 서브쿼리의 결과가 하나 이상이면 true 반환
-- =any == in
SELECT * FROM emp e WHERE e.SAL = SOME (
SELECT max(e2.SAL) FROM emp e2 GROUP BY e2.DEPTNO );

SELECT * FROM emp e WHERE e.SAL < any (
SELECT e2.SAL FROM emp e2 WHERE e2.DEPTNO = 30)
ORDER BY e.sal, e.EMPNO ;
-- 위와 아래의 결과값이 같다 | < any == max() 와 같은 효과를 낸다
SELECT * FROM emp e WHERE e.SAL < (
SELECT max(e2.SAL) FROM emp e2 WHERE e2.DEPTNO = 30)
ORDER BY e.sal, e.EMPNO ;

-- all : 서브쿼리 모든 결과가 조건식에 맞아 떨어져야만 메인쿼리 조건식이 true 가 됨

SELECT * FROM emp e WHERE e.SAL < ALL (
SELECT e2.SAL FROM emp e2 WHERE e2.DEPTNO = 30)
ORDER BY e.sal, e.EMPNO ;

SELECT * FROM emp e WHERE e.SAL < (
SELECT min(e2.SAL) FROM emp e2 WHERE e2.DEPTNO = 30)
ORDER BY e.sal, e.EMPNO ;

-- exists : 서브쿼리에 결과값이 하나 이상 있으면 조건식이 모두 true 가 됨, 없으면 false

SELECT * FROM emp e WHERE EXISTS (
SELECT d.DNAME FROM DEPT d  WHERE d.DEPTNO =10) ;

-- 전체 사원 중 ALLEN 과 같은 직책인 사원들의 사원정보,부서정보 조회(사번,이름,직무,부서명 출력)
SELECT e.empno ,e.ENAME ,e.JOB ,d.DNAME 
FROM emp e JOIN DEPT d ON e.DEPTNO = d.DEPTNO  
WHERE e.JOB = (
SELECT e2.JOB FROM EMP e2 WHERE e2.ENAME = 'ALLEN');

-- 10번부서에 근무하는 사원 중 30번 부서에 없는 직책을 가진 사원의 사번,이름,직무,부서번호,부서명
-- 부서위치 조회

SELECT e.empno ,e.ENAME ,e.JOB ,d.DNAME 
FROM emp e JOIN DEPT d ON e.DEPTNO = d.DEPTNO  
WHERE e.DEPTNO = 10 AND e.JOB NOT IN (
SELECT e2.JOB FROM EMP e2 WHERE e2.DEPTNO = 30);

-- 비교할 열이 여러 개인 다중열 서브쿼리
SELECT *
FROM emp e
WHERE (e.DEPTNO,e.SAL ) 
IN (SELECT e2.deptno,max(e2.sal) FROM emp e2 GROUP BY e2.deptno);

-- FROM 절에 사용하는 서브쿼리(인라인 뷰)

SELECT e10.*,d.*
FROM (SELECT * FROM emp e WHERE e.DEPTNO = 10) e10,(SELECT * FROM dept d) D
WHERE e10.DEPTNO = d.DEPTNO 
;

-- select 절 서브쿼리(스칼라 서브쿼리)
SELECT e.EMPNO ,e.ENAME ,e.SAL ,
	(SELECT s.GRADE 
	FROM SALGRADE s 
	WHERE e.sal 
	BETWEEN s.LOSAL AND s.HISAL) AS SALGRADE,
	(SELECT d.dname FROM DEPT d  WHERE e.DEPTNO = d.DEPTNO ) AS DNAME
FROM emp e;

-- 데이터 조작어(DML) : 추가,수정,삭제
-- 1) 추가: INSERT
--INSERT INTO 테이블명(컬럼명,....)
--VALUES (값1,값2,.......)

-- 연습용 테이블 생성
-- DEPT 테이블 복제

CREATE TABLE DEPT_TMP AS SELECT * FROM DEPT;

-- EMP 테이블의 구조만 복제
CREATE TABLE EMP_TMP AS SELECT * FROM EMP WHERE 1<>1;

SELECT * FROM DEPT_TMP DT;
SELECT * FROM EMP_TMP et ;

-- DEPT_TMP 테이블에 50번 부서 추가
INSERT INTO DEPT_TMP(DEPTNO,DNAME,LOC)
VALUES (50,'DATABASE','SEOUL')
;

-- 컬럼명 생략하는 경우는 컬럼수에 맞춰서 들어온다면 가능
INSERT INTO DEPT_TMP
VALUES (60,'NETWORK','BUSAN');

-- NULL 삽입이 가능한 컬럼은 NULL 명시 해 삽입
INSERT INTO DEPT_TMP(DEPTNO ,DNAME ,LOC )
VALUES (70,'WEB',NULL);


-- NULL 암시적 처리
INSERT INTO DEPT_TMP(DEPTNO ,DNAME )
VALUES (80,'OS');

-- 날짜 데이터 삽입
-- -, / 가능
-- 2010-10-25 2010/10/25 

INSERT INTO EMP_TMP(EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,COMM,DEPTNO)
VALUES(1111,'성춘향','MANAGER',9999,'2010/10/25',4000,NULL,20);

INSERT INTO EMP_TMP(EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,COMM,DEPTNO)
VALUES(2222,'홍길동','MANAGER',9999,'2010-10-25',4000,NULL,20);

INSERT INTO EMP_TMP(EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,COMM,DEPTNO)
VALUES(3333,'김수호','MANAGER',1111,SYSDATE,4000,NULL,20);

SELECT * FROM DEPT_TMP DT;
SELECT * FROM EMP_TMP et ;

-- 서브쿼리를 이용한 삽입 : INSERT 
-- EMP 테이블 데이터 => EMP_TMP

INSERT
	INTO
	EMP_TMP(EMPNO, ENAME, JOB, MGR, HIREDATE, SAL, COMM, DEPTNO)
SELECT
	EMPNO,
	ENAME,
	JOB,
	MGR,
	HIREDATE,
	SAL,
	COMM,
	DEPTNO
FROM
	EMP E;

INSERT
	INTO
	EMP_TMP(EMPNO, ENAME, JOB, MGR, HIREDATE, SAL, COMM, DEPTNO)
SELECT
	EMPNO,
	ENAME,
	JOB,
	MGR,
	HIREDATE,
	SAL,
	COMM,
	DEPTNO
FROM
	EMP E
JOIN SALGRADE s ON
	E.SAL BETWEEN S.LOSAL AND S.HISAL
	AND S.GRADE = 1;

SELECT * FROM EMP_TMP;

-- 수정:UPDATE
--UPDATE 테이블명
--SET 컬럼명=값, 컬럼명=값
--WHERE 조건 (필수아님)

-- DEPT_TMP 10번 부서번호 의 장소 변경(TOKYO)
SELECT * FROM DEPT_TMP dt ;
UPDATE DEPT_TMP dt 
SET DT.LOC = 'TOKYO',(수정할내용) ,(수정할내용) , -- 조건마다 나열해 여러조건 사용 가능 
WHERE DT.DEPTNO = 10;

-- EMP_TMP 테이블 사원에서 SAL 이 2500 이하인 사원만 추가수당을 50으로 수정

UPDATE EMP_TMP et 
SET ET.COMM = 50
WHERE ET.SAL <= 2500;

-- DEPT 테이블의 40번 부서의 DNAME LOC 가져와서 DEPT_TEMP 50번 부서의 내용으로 변경

UPDATE
	DEPT_TMP dt
SET
	(DT.DNAME,
	DT.LOC) = (
	SELECT
		D.DNAME ,
		D.LOC
	FROM
		DEPT D
	WHERE
		D.DEPTNO = 40)
WHERE
	DT.DEPTNO = 50;

-- 삭제 : DELETE 
-- DELETE [FROM 테이블명](선택) WHERE 삭제할조건

SELECT * FROM EMP_TMP ET;

-- EMPNO = 1111 삭제

DELETE FROM EMP_TMP 
WHERE EMPNO = 1111;

-- 테이블 데이터 전체 삭제
DELETE FROM EMP_TMP;

-- EMP,DEPT,SALGRADE 테이블을 복사
-- 이름: EXAM_EMP , EXAM_DEPT , EXAM_SALGRADE
CREATE TABLE EXAM_EMP AS SELECT * FROM EMP E;
CREATE TABLE EXAM_DEPT AS SELECT * FROM DEPT D;
CREATE TABLE EXAM_SALGRADE AS SELECT * FROM SALGRADE; 
-- 새로 생성된 테이블에 데이터 삽입
-- EXAM_DEPT
-- 50, ORACLE, BUSAN
-- 60, SQL, ILSAN
-- 70, SELECT, INCHEON
-- 80, DML, BUNDANG
INSERT INTO EXAM_DEPT (DEPTNO ,DNAME ,LOC )
VALUES (80,'DML','BUNDANG');

SELECT * FROM EXAM_DEPT ed ;
SELECT * FROM EXAM_EMP ee ;
-- EXAM_EMP 테이블에 임의의 사원 정보 삽입
-- 5명 삽입(50부서,60번부서)
INSERT INTO EXAM_EMP(EMPNO, ENAME, JOB, MGR, HIREDATE, SAL, COMM, DEPTNO) 
--VALUES(5500,'홍길동','MANAGER',7777,SYSDATE,4000,NULL,50);
--VALUES(6500,'성춘향','MANAGER',7777,'1981-06-01',4000,NULL,60);
--VALUES(7500,'김수호','MANAGER',7777,SYSDATE,4000,NULL,70);
--VALUES(8500,'김길동','MANAGER',7777,SYSDATE,4000,NULL,80);
--VALUES(9500,'박길동','MANAGER',7777,SYSDATE,4000,NULL,90);

-- EXAM_EMP에 속한 사원중 50번 부서에서 근무하는 사원의 평균 급여보다 많이 받는 사원을
-- 70번 부서로 옮기는 SQL 구문 작성
UPDATE EXAM_EMP EE
SET EE.DEPTNO = 70
WHERE EE.SAL > (SELECT AVG(EE2.SAL) FROM EXAM_EMP ee2 WHERE DEPTNO=50 );
-- EXAM_EMP 에 속한 사원 중 입사일이 가장 빠른 60번 부서 사원보다 늦게 입사한 사원의 급여를
-- 10% 인상하고 80번 부서로 옮기는 SQL 구문 작성
UPDATE
	EXAM_EMP ee
SET
	EE2.SAL *= 1.1
	EE.DEPTNO = 80
WHERE
EE.HIREDATE < (
SELECT
		EE3.HIREDATE
FROM
		EXAM_EMP EE3
WHERE EE.DEPTNO = 60);

UPDATE EXAM_EMP EE
SET EE.DEPTNO = 80, EE.SAL=EE.SAL *1.1
WHERE EE.HIREDATE  > (SELECT MIN(EE.HIREDATE) FROM EXAM_EMP ee WHERE DEPTNO=60 );
-- EXAM_EMP 에 속한 사원 중 급여 등급이 5인 사원을 삭제하는 SQL 구문 작성
DELETE
FROM
	EXAM_EMP
WHERE
	EMPNO IN (
	SELECT
	EE.EMPNO
	FROM
		EXAM_EMP ee
	JOIN EXAM_SALGRADE es ON
		EE.SAL BETWEEN ES.LOSAL AND ES.HISAL AND ES.GRADE =5 );


-- 트랜잭션 : 더 이상 분할할 수 없는 최소 수행 단위
-- C,U,D : INSERT,UPDATE,DELETE

-- ROLLBACK : 트랜잭션 취소 
-- COMMIT : 트랜잭션 반영

CREATE TABLE DEPT_TCL AS SELECT *FROM DEPT;
SELECT * FROM DEPT_TCL;

-- 트랜잭션 시작
INSERT INTO DEPT_TCL VALUES(50,'DATABASE','SEOUL');
UPDATE DEPT_TCL dt SET LOC ='BUSAN' WHERE DT.DEPTNO = 40;
DELETE FROM DEPT_TCL WHERE DNAME = 'RESEARCH';
-- 트랜잭션 종료 
ROLLBACK ;
COMMIT  ;
SELECT * FROM DEPT_TCL;

-- 세션 : 데이터베이스 접속을 시작으로 해서 관련작업을 수행한 후 접속을 종료하기 까지의 전체 기간
--
DELETE FROM DEPT_TCL WHERE DEPTNO = 50;
COMMIT;

UPDATE DEPT_TCL DT 
SET DT.LOC = 'SEOUL'
WHERE DT.DEPTNO = 30;

-- 1) SEOUL UPDATE / (커밋,롤백)전 2) BUSAN 입력 => LOCK
UPDATE DEPT_TCL DT 
SET DT.LOC = 'BUSAN'
WHERE DT.DEPTNO = 30;

COMMIT;

-- DDL(데이터 정의어) - 즉시 반영(ROLLBACK, COMMIT x)
-- 테이블 정의
-- CREATE ,ALTER, DROP

-- CREATE TABLE  테이블명(
--	컬럼명1 타입,
--	컬럼명2 타입,
--)
-- 테이블명은 문자로 시작(숫자,특수문자 _,$,#, 한글)
-- SCOTT 안에서 동일한 테이블명은 존재 불가
-- 예약어는 테이블 이름으로 사용 불가(EX ORDER)
-- 컬럼명은 문자로 시작
-- 하나의 테이블 안에서 컬럼명 중복 불가
-- 자료형

-- 1) 숫자 NUMBER(전체자릿수,소숫점이하자릿수) EX) NUMBER(7,2) , NUMBER(8)

-- 2) 문자

-- VARCHAR2(N 바이트) : 가변길이 문자열 EX) VARCHAR2(20) : 영어 20문자, 한글 6문자 
-- CHAR(N 바이트) : 고정길이 문자열 EX) CHAR(20)
-- NCHAR(N 개) : 고정길이 유니코드 문자열 EX) NCHAR(20) : 한글, 영어 모두 20문자
-- NVARCHAR(N 개) : 가변길이 유니코드 문자열

-- 3) 날짜 : DATE, TIMESTMAP
-- 4) 대용량 데이터 :
--		CLOB : 대용량 문자 데이터
--		NCLOB : 대용량 유니코드 문자 데이터
--		BLOB : 대용량 바이너리 데이터

CREATE TABLE EMP_DDL(
	EMPNO NUMBER(4),
	ENAME VARCHAR2(10),
	JOB VARCHAR2(9),
	MGR NUMBER(4),
	HIREDATE DATE,
	SAL NUMBER(7,2),
	COMM NUMBER(7,2),
	DEPTNO NUMBER(2)
);

CREATE TABLE DEPT_DDL AS SELECT * FROM DEPT;

-- 변경
-- 컬럼 추가
-- ALTER TABLE 테이블명 ADD 추가할컬럼명 타입;
-- HP 컬럼 추가
ALTER TABLE EMP_DDL ADD HP VARCHAR2(20);
SELECT * FROM EMP_DDL;
-- 컬럼명 변경
-- ALTER TABLE 테이블명 RENAME COLUMN 기존 컬럼명 TO 변경 컬럼명;
-- HP => TEL 변경

ALTER TABLE EMP_DDL RENAME COLUMN HP TO TEL ;
SELECT * FROM EMP_DDL;
-- 자료형(자료타입의 길이) 변경 
-- ALTER TABLE 테이블명 MODIFY 컬럼명 변경할타입;
-- 사원번호 => 5자
ALTER TABLE EMP_DDL MODIFY EMPNO NUMBER(5);

-- 컬럼 제거
-- ALTER TABLE 테이블명 DROP COLUMN 컬럼명;
-- TEL 컬럼 제거
ALTER TABLE EMP_DDL DROP COLUMN TEL;

-- 테이블 이름 변경
-- RENAME 원본테이블명 TO 변경테이블명;
-- EMP_DDL => EMP_RENAME
RENAME EMP_DDL TO EMP_RENAME;

-- 테이블 삭제
-- DROP TABLE 테이블명;
DROP TABLE EMP_RENAME;

-- 오라클 객체
-- 데이터 사전
-- user_xxx
-- dba_xxx
-- all_xxx
-- v%_xxx

--scott 계정에서 사용할 수 있는 데이터 사전
SELECT * FROM dict ; 

SELECT table_name FROM user_tables ;
-- scott + 다른사람이 볼 수 있도록 허용된 객체들
SELECT owner, table_name FROM all_tables ;

SELECT table_name FROM dba_tables ;

-- 인덱스 : 데이터 검색 능력 향상
-- 데이터 검색 방법
-- 테이블 풀 스캔 
-- 인덱스 스캔

SELECT * FROM user_indexes ;

--  기본키이면 무조건 인덱스로 생성

-- 인덱스 생성
-- CREATE INDEX 인덱스이름 ON 테이블명(열이름)

CREATE INDEX IDX_EMP_SAL ON EMP(SAL);
DROP INDEX IDX_EMP_SAL;

SELECT * FROM EMP;


-- 뷰 : 가상 테이블
-- 편리성
-- 보안성

-- 20번 부서의 직원 조회 => 자주 사용한다면

SELECT * FROM EMP e WHERE e.DEPTNO =20;

-- CREATE VIEW 부이름(열이름1,2,3..)
-- AS (SELECT* FROM 테이블)


CREATE VIEW VM_EMP20 
AS (SELECT EMPNO,ENAME,JOB,DEPTNO FROM EMP E WHERE E.DEPTNO = 20);

SELECT * FROM VM_EMP20;

UPDATE VM_EMP20 VE SET JOB = 'SALESMAN' WHERE VE.EMPNO = 7566;
INSERT INTO VM_EMP20 ( EMPNO,ENAME,JOB,DEPTNO)
VALUES(7777,'홍길동','CLERK',20);
DELETE FROM VM_EMP20 WHERE EMPNO = 7777;

DROP VIEW VM_EMP20 ;

-- 읽기 전용 뷰 생성

CREATE VIEW VM_EMP20 
AS (
SELECT
	EMPNO,
	ENAME,
	JOB,
	DEPTNO
FROM
	EMP E
WHERE
	E.DEPTNO = 20) WITH READ ONLY;

-- 시퀀스(특정 규칙에 맞춰 연속 숫자를 생성하는 객체)
CREATE SEQUENCE SEQ_DEPT_SEQUENCE;
DROP SEQUENCE SEQ_DEPT_SEQUENCE;

CREATE TABLE DEPT_SEQUENCE AS SELECT * FROM DEPT WHERE 1<>1;

SELECT * FROM DEPT_SEQUENCE;

--DEPTNO 1 씩 증가로 삽입
INSERT INTO DEPT_SEQUENCE(DEPTNO,DNAME,LOC)
VALUES(SEQ_DEPT_SEQUENCE.NEXTVAL, 'DATABASE','SEOUL');

CREATE SEQUENCE SEQ_DEPT_SEQUENCE
INCREMENT BY 10
START WITH 10
MAXVALUE 90
MINVALUE 0
NOCYCLE CACHE 2;

INSERT INTO DEPT_SEQUENCE(DEPTNO,DNAME,LOC)
VALUES(SEQ_DEPT_SEQUENCE.NEXTVAL, 'DATABASE','SEOUL');

-- 현재 시퀀스 값 조회

SELECT SEQ_DEPT_SEQUENCE.CURRVAL FROM DUAL;

-- 제약조건
-- 테이블에 저장할 데이터를 제약하는 특수한 규칙
-- 1. NOT NULL
-- 2. UNIQUE
-- 3. PRIMARY KEY
-- 4. FOREIGN KEY
-- 5. CHECK
-- 6. DEFAULT

-- NOT NULL : 빈 값을 허용하지 않음
CREATE TABLE TABLE_NOTNULL(
	LOGIN_ID VARCHAR2(20) NOT NULL,
	LOGIN_PWD VARCHAR2(20) NOT NULL,
	TEL VARCHAR2(20)
);

INSERT INTO TABLE_NOTNULL(LOGIN_ID,LOGIN_PWD,TEL)
VALUES('TEST01','TEST01','010-1234-5678');

INSERT INTO TABLE_NOTNULL(LOGIN_ID,LOGIN_PWD,TEL)
VALUES('TEST02','TEST02',NULL);
UPDATE TABLE_NOTNULL SET TEL='010-4567-4586' WHERE LOGIN_ID='TEST02';

SELECT * FROM TABLE_NOTNULL;

-- 제약조건 추가
ALTER TABLE TABLE_NOTNULL MODIFY(TEL NOT NULL);

DROP TABLE TABLE_NOTNULL ;

-- 제약조건명을 부여하고싶다면
CREATE TABLE TABLE_NOTNULL(
	LOGIN_ID VARCHAR2(20) CONSTRAINT TBLNN_LOGIN_NN NOT NULL,
	LOGIN_PWD VARCHAR2(20) CONSTRAINT TBLNN_PWD_NN NOT NULL,
	TEL VARCHAR2(20) 
);

-- 제약조건명 변경

ALTER TABLE TABLE_NOTNULL MODIFY(TEL CONSTRAINT TBLNN_TEL_NN NOT NULL);

-- 제약조건 삭제

ALTER TABLE TABLE_NOTNULL DROP CONSTRAINT TBLNN_PWD_NN;

-- 2. UNIQUE : 지정한 열이 유일한 값을 가져야 함

CREATE TABLE TABLE_UNIQUE(
	LOGIN_ID VARCHAR2(20) UNIQUE,
	LOGIN_PWD VARCHAR2(20) NOT NULL,
	TEL VARCHAR2(20)
);

-- SQL Error [1] [23000]: ORA-00001: 무결성 제약 조건(SCOTT.SYS_C008549)에 위배됩니다
INSERT INTO TABLE_UNIQUE(LOGIN_ID,LOGIN_PWD,TEL)
VALUES('TEST01','TEST01','010-1234-5678');

-- UNIQUE 는 NULL값 허용
-- NULL 값은 중복의 의미가 없음
INSERT INTO TABLE_UNIQUE(LOGIN_ID,LOGIN_PWD,TEL)
VALUES(NULL,'TEST01','010-1234-5678');

INSERT INTO TABLE_UNIQUE(LOGIN_ID,LOGIN_PWD,TEL)
VALUES('TEST02','TEST02','010-1234-5678');

UPDATE TABLE_UNIQUE tu SET LOGIN_ID = 'TEST01' WHERE TU.LOGIN_ID = 'TEST02';

SELECT * FROM TABLE_UNIQUE TU;

-- PRIMARY KEY (기본키)
-- NOT NULL + UNIQUE

CREATE TABLE TABLE_PK(
	LOGIN_ID VARCHAR(20) PRIMARY KEY,
	LOGIN_PWD VARCHAR(20) NOT NULL,
	TEL VARCHAR(20)
);

INSERT INTO TABLE_PK(LOGIN_ID,LOGIN_PWD,TEL)
VALUES ('TEST01','TEST01','010-1234-5678');

-- 하나만 조회
-- WHERE PK = 1;
-- UNIQUE 한 값이라

-- 외래키 (FOREIGN KEY)
-- 다른 테이블의 열을 참조하여 존재하는 값만 삽입 가능

-- EMP, DEPT

CREATE TABLE DEPT_FK(
	DEPTNO NUMBER(2) PRIMARY KEY,
	DNAME VARCHAR2(14),
	LOC VARCHAR2(13)
);



CREATE TABLE EMP_FK(
	EMPNO NUMBER(4),
	ENAME VARCHAR2(10),
	JOB VARCHAR2(9),
	MGR NUMBER(4),
	HIREDATE DATE,
	SAL NUMBER(7,2),
	COMM NUMBER(7,2),
	DEPTNO NUMBER(2) REFERENCES DEPT_FK(DEPTNO)
);

INSERT INTO DEPT_FK(DEPTNO,DNAME,LOC)
VALUES(10,'DATABASE','SEOUL');


-- 무결성 제약조건(SCOTT.SYS_C008553)이 위배되었습니다- 부모 키가 없습니다
INSERT INTO EMP_FK(EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,COMM,DEPTNO)
VALUES (7201,'TEST1','MANAGER',7788,'2016-01-02',4500,NULL,10);

SELECT * FROM EMP_FK;

-- 무결성 제약조건(SCOTT.SYS_C008553)이 위배되었습니다- 자식 레코드가 발견되었습니다
DELETE FROM DEPT_FK WHERE DEPTNO = 10;

-- 삭제 시 자식 데이터 처리 방법 지정
-- ON DELETE CASCADE : 부모가 삭제되면 자식도 같이 삭제
-- ON DELETE SET NULL : 부모가 삭제되면 자식은 NULL로 변경

DROP TABLE EMP_PK; 
DROP TABLE DEPT_PK; 

CREATE TABLE DEPT_FK(
	DEPTNO NUMBER(2) CONSTRAINT DEPTFK_DEPTNO_PK PRIMARY KEY,
	DNAME VARCHAR2(14), 
	LOC VARCHAR2(13)
);

CREATE TABLE EMP_FK(
	EMPNO NUMBER(4),
	ENAME VARCHAR2(10),
	JOB VARCHAR2(9),
	MGR NUMBER(4),
	HIREDATE DATE,
	SAL NUMBER(7,2),
	COMM NUMBER(7,2),
	DEPTNO NUMBER(2) CONSTRAINT EMPFK_DEPTNO_PK REFERENCES DEPT_FK(DEPTNO) ON DELETE SET NULL
);

INSERT INTO DEPT_FK(DEPTNO,DNAME,LOC)
VALUES(10,'DATABASE','SEOUL');


-- 무결성 제약조건(SCOTT.SYS_C008553)이 위배되었습니다- 부모 키가 없습니다
INSERT INTO EMP_FK(EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,COMM,DEPTNO)
VALUES (7201,'TEST1','MANAGER',7788,'2016-01-02',4500,NULL,10);


DELETE FROM DEPT_FK WHERE DEPTNO = 10;

SELECT * FROM EMP_FK ef ;

-- 외래 키에 의해 참조되는 고유/기본 키가 테이블에 있습니다
DROP TABLE EMP_FK ;
DROP TABLE DEPT_FK;

-- 외래키 제약조건
-- 삽입 시 부모부터 데이터 삽입
-- 삭제 시 자식부터 삭제


-- DEPT_TMP 기본키 추가 DEPT_NO
ALTER TABLE DEPT_TMP MODIFY (DEPTNO PRIMARY KEY);

-- 이 열목록에 대해 일치하는 고유 또는 기본 키가 없습니다.
-- 참조하는 테이블의 열은 고유 또는 기본키여야 함 (UNIQUE OR PRIMARY KEY)
ALTER TABLE EMP_TMP ADD FOREIGN KEY (DEPTNO) REFERENCES DEPT_TMP(DEPTNO);

SELECT * FROM EMP_TMP;

-- CHECK : 설정한 조건식을 만족하는 데이터만 삽입 가능
-- 비밀번호가 8 자리이상이여야 한다.

CREATE TABLE TABLE_CHECK(
	LOGIN_ID VARCHAR(20) PRIMARY KEY,
	LOGIN_PWD VARCHAR(20) CHECK (LENGTH(LOGIN_PWD) >= 8),
	TEL VARCHAR(20)
);

-- 체크 제약조건(SCOTT.SYS_C008558)이 위배되었습니다
-- 8자리 미만;
INSERT INTO TABLE_CHECK(LOGIN_ID,LOGIN_PWD,TEL)
VALUES('TEST01','TEST01','010-1234-5678');

-- 성별 CHECK
CREATE TABLE TABLE_CHECK2(
	LOGIN_ID VARCHAR(20) PRIMARY KEY,
	LOGIN_PWD VARCHAR(20) CHECK (LENGTH(LOGIN_PWD) >= 8),
	GENDER VARCHAR2(10) CHECK (GENDER IN ('M','F')),
	TEL VARCHAR(20)
);

-- DEFAULT : 기본값 설정

CREATE TABLE TABLE_DEFAULT(
	LOGIN_ID VARCHAR(20) PRIMARY KEY,
	LOGIN_PWD VARCHAR(20) DEFAULT '1234',
	GENDER VARCHAR2(10),
	TEL VARCHAR(20)
);


INSERT INTO TABLE_DEFAULT(LOGIN_ID,TEL)
VALUES('TEST01','010-1234-5768');

SELECT * FROM TABLE_DEFAULT;

-- DEFAULT 는 NULL 값을 명시하는 경우에는 적용되지 않음
INSERT INTO TABLE_DEFAULT(LOGIN_ID,LOGIN_PWD,TEL)
VALUES('TEST02',NULL,'010-1234-5768');

-- 오라클 12C 버전부터
-- GENERATED BY DEFAULT AS IDENTITY : 1씩 증가
CREATE TABLE CATEGORY(
	CATEGORY_ID NUMBER GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
	CATEGORY_NAME VARCHAR2(50) NOT NULL
);

INSERT INTO CATEGORY(CATEGORY_NAME)
VALUES ('시사');

INSERT INTO CATEGORY(CATEGORY_NAME)
VALUES ('경제');

SELECT * FROM CATEGORY;























































































