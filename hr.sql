SELECT * FROM EMPLOYEES e ;

-- first_name , last_name , job_id 컬럼

SELECT e.FIRST_NAME ,e.LAST_NAME, e.JOB_ID 
FROM EMPLOYEES e ;

-- EMPLOYEES 에서 연봉이 12000 이상 되는 직원들의 LAST_NAME, SALARY 조회
SELECT e.LAST_NAME ,e.SALARY  FROM EMPLOYEES e 
WHERE e.SALARY > 12000 

-- 사원번호가 176인 직원의 LAST_NAME, DEPARTMENT_ID 조회
SELECT e.LAST_NAME ,e.DEPARTMENT_ID  FROM EMPLOYEES e 
WHERE e.EMPLOYEE_ID = 176;
-- 연복이 5000에서 12000 범위 이외인 사람들의 LAST_NAME, SALARY 조회
SELECT e.LAST_NAME , e.SALARY FROM EMPLOYEES e 
WHERE e.SALARY > 5000 AND e.SALARY < 12000
ORDER BY e.salary DESC; 

-- 20 번 or 50번 부서 근무 모든 사원의 last_name, department_no 오름차순 

SELECT e.LAST_NAME ,e.DEPARTMENT_ID FROM EMPLOYEES e 
WHERE e.DEPARTMENT_ID IN(20,50)
ORDER BY e.LAST_NAME , e.DEPARTMENT_ID ;

-- 커미션이 0보다 큰 사원들의 lastname salary commission_pct
--단, salary 내림차순, commission_pct 내림차순
SELECT e.LAST_NAME , e.SALARY , e.COMMISSION_PCT  FROM EMPLOYEES e 
WHERE e.COMMISSION_PCT > 0 
ORDER BY e.SALARY DESC , COMMISSION_PCT DESC;

-- salary 가 2500 or 3500 or 7000 이 아니며 job_id 가
-- sa_rep or st_clerk 인 직원 조회
SELECT * FROM EMPLOYEES e
WHERE e.SALARY NOT IN(2500,3500,7000) AND e.JOB_ID IN('SA_REP','ST_CLERK');

-- 2015년도에 고용된 직원 조회 후 입사일(hire_date) 기준 오름차순 정렬+
SELECT * FROM EMPLOYEES e 
WHERE e.HIRE_DATE  >= '2015-01-01' AND e.HIRE_DATE <= '2015-12-31'
ORDER BY e.HIRE_DATE ASC;


-- 20 or 50 번 부서에서 근무하는 모든 사원들의
-- lastname departno 오름차순
-- 단 salary 5000~12000
SELECT e.LAST_NAME , e.DEPARTMENT_ID 
FROM EMPLOYEES e 
WHERE e.DEPARTMENT_ID IN(20,50) AND e.SALARY BETWEEN 5000 AND 12000
ORDER BY e.LAST_NAME , e.DEPARTMENT_ID ;
-- 단 salary 5000~12000 가 아닌 직원들의
-- lastname salary 조회
SELECT e.LAST_NAME , e.SALARY 
FROM EMPLOYEES e 
WHERE e.SALARY NOT BETWEEN 5000 AND 12000;
-- 2015년도에 고용된 직워 조회 (between 사용)

SELECT *
FROM EMPLOYEES e 
WHERE e.HIRE_DATE BETWEEN '2015-01-01' AND '2015-12-31'
ORDER BY e.HIRE_DATE ;
-----------------------------------------------------------------------

-- last_name 에 u 가 포함된 사원들의 first_name,last_name,employee_id 조회
SELECT e.FIRST_NAME , e.LAST_NAME , e.EMPLOYEE_ID 
FROM EMPLOYEES e 
WHERE e.LAST_NAME LIKE '%u%';
-- last_name 의 네번째 글자가 a인 사원들의 employee_id, first_name, last,name 조회
SELECT e.FIRST_NAME , e.LAST_NAME , e.EMPLOYEE_ID 
FROM EMPLOYEES e 
WHERE e.LAST_NAME LIKE '___a%';
-- last_name 에 a 혹은 e 있는 사원들의 employee_id, first_name, last,name 조회
SELECT e.FIRST_NAME , e.LAST_NAME , e.EMPLOYEE_ID 
FROM EMPLOYEES e 
WHERE e.LAST_NAME LIKE '%a%' OR  e.LAST_NAME LIKE '%e%';

-- manager_id 가 없는 직원들의 last_name, job_id 조회
SELECT e.LAST_NAME ,e.FIRST_NAME 
FROM EMPLOYEES e
WHERE e.MANAGER_ID IS NULL;

-- ST-CLERK 인 직업 id 를 가진 사원이 없는 부서 id 조회(단, 부서번호 null 인 경우 제외)
SELECT e.DEPARTMENT_ID, e.EMPLOYEE_ID
FROM EMPLOYEES e
WHERE e.JOB_ID NOT IN 'ST-CLERK' AND e.DEPARTMENT_ID IS NOT NULL ;
-- commission_pct null 이 아닌 사원들 중에 commission = salary * comission_pct 구한후
--employee_id, first_name,job_id 조회

SELECT e.EMPLOYEE_ID , e.FIRST_NAME , e.JOB_ID , SALARY * COMMISSION_PCT AS COMMISSION
FROM EMPLOYEES e 
WHERE e.COMMISSION_PCT IS NOT NULL  ;

-- 문자열 함수
-- first_name 이 Curtis 인 사람의 first_name,last_name,email,phone_number,job_id
-- 단, job_id 의 결과는 소문자로 출력
SELECT e.FIRST_NAME ,e.LAST_NAME ,e.EMAIL ,e.PHONE_NUMBER ,LOWER(e.JOB_ID) 
FROM EMPLOYEES e 
WHERE e.FIRST_NAME = 'Curtis';
-- 부서번호가 60,70,80,90 인 사원의 employee_id, first_name, hire_date, job_id 를 조회
-- 단, job_id 가 IT_PROG 인 사원의 경우 '프로그래머' 로 변경하여 출력
SELECT e.EMPLOYEE_ID , 
e.FIRST_NAME ,
e.HIRE_DATE ,
REPLACE(e.JOB_ID ,'IT_PROG','프로그래머')
FROM EMPLOYEES e 
WHERE e.DEPARTMENT_ID IN(60,70,80,90);

-- JOB_ID가 AD_PRES, PU_CLERK 인 사원들의 EMPLOYEE_ID, FIRST_NAME,LAST_NAME,DEPARTMENT_ID
-- JOB_ ID 를 조회. 단, 사원명은 FRIST_NAME,LAST_NAME 을 연결하여 출력(사이에 공백 하나 포함)
SELECT e.EMPLOYEE_ID , e.FIRST_NAME || ' ' || e.LAST_NAME , e.DEPARTMENT_ID,JOB_ID 
FROM EMPLOYEES e 
WHERE e.JOB_ID IN ('AD_PRES','PU_CLERK');



-- 입사 10주년 되는 날짜 출력
-- 사원번호, 이름(first last), 입사일
SELECT e.EMPLOYEE_ID , e.FIRST_NAME ,e.LAST_NAME, ADD_MONTHs(e.HIRE_DATE  , 120)
FROM employees e;

-- 회사 내의 최대연봉 및 최소연봉 차이를 조회(SAL_GAP)
SELECT MAX(e.SALARY * 12), min(e.SALARY * 12),
MAX(e.SALARY * 12)-min(e.SALARY * 12) sal_gap
FROM EMPLOYEES e ;
-- 매니저로 근무하는 사원들의 총 수 조회('매니저수')
-- 
SELECT count(DISTINCT e.MANAGER_ID)"매니저수"
FROM EMPLOYEES e ;

-- 부서별 급여의 평균 연봉 출력(평균은 반올림)
-- 부서번호, 평균
SELECT e.department_id,round(AVG(e.salary))
FROM EMPLOYEES e
GROUP BY e.DEPARTMENT_ID 
ORDER BY e.DEPARTMENT_ID 
;

-- 부서별 동일한 직업을 가진 사원들의 총 수를 출력
-- 부서번호, job
SELECT e.department_id,count(*)
FROM EMPLOYEES e
GROUP BY e.DEPARTMENT_ID , e.JOB_ID 
ORDER BY e.DEPARTMENT_ID ,e.JOB_ID 
;

-- 매니저가 없는 사원들(manager_id)은 제외하고 매니저가 관리하는 사원들 중에서 최소 급여를 받는 사원들 조회
-- 단, 매니저가 관리하는 사원 중에서 연봉이 6000 미만인 사원은 제외
SELECT e.MANAGER_ID ,min(e.SALARY)
FROM EMPLOYEES e
WHERE e.MANAGER_ID IS NOT NULL 
GROUP BY e.MANAGER_ID 
HAVING min(e.SALARY) >= 6000
ORDER BY e.MANAGER_ID;

-- 실행순서
-- FROM => WHERE => GROUP BY => HAVING => SELECT => ORDER BY => 최종결과에서 N개 가져오기

-- 자신의 담당 매니저의 입사일보다 빠른 입사자 찾기
-- self join
SELECT e.EMPLOYEE_ID AS 사번, e.FIRST_NAME AS 이름, e.MANAGER_ID AS 매니저아이디,
e.HIRE_DATE AS 내 입사일, e2.FIRST_NAME AS 매니저 이름, e2.HIRE_DATE 
FROM EMPLOYEES e JOIN EMPLOYEES e2 
ON e.MANAGER_ID  = e2.EMPLOYEE_ID
WHERE e2.HIRE_DATE > e.HIRE_DATE 
;

-- 위치 아이디가 1700인 사원들의 LAST_NAME,DEPARTMENT_ID,SALARY 조회
-- E,D
SELECT e.LAST_NAME , e.DEPARTMENT_ID , e.SALARY 
FROM EMPLOYEES e JOIN DEPARTMENTS d ON e.DEPARTMENT_ID = d.DEPARTMENT_ID 
WHERE d.LOCATION_ID = 1700;


-- Executive 부서에 근무하는 모든 사원들의 부서번호, LAST_NAME,
-- DEPARTMENT_ID,SALARY,JOB_ID 조회
SELECT e.LAST_NAME , e.DEPARTMENT_ID , e.SALARY ,e.JOB_ID 
FROM EMPLOYEES e JOIN DEPARTMENTS d ON e.DEPARTMENT_ID = d.DEPARTMENT_ID 
WHERE d.DEPARTMENT_NAME = 'Executive';

-- 각 사원별 소속 부서에서 자신보다 늦게 고용되었으나 더 많은 연봉을 받는 사원이 존재하는 사원정보 조회
-- 사번, 이름(FIRST, LAST)
SELECT DISTINCT e1.EMPLOYEE_ID ,e1.FIRST_NAME|| ' ' ||e1.LAST_NAME ,e2.EMPLOYEE_ID ,e2.FIRST_NAME|| ' ' ||e2.LAST_NAME  
FROM EMPLOYEES e1 JOIN EMPLOYEES e2
ON e1.EMPLOYEE_ID = e2.EMPLOYEE_ID 
WHERE e1.HIRE_DATE < e2.HIRE_DATE AND e1.SALARY < e2.SALARY ;

-- 도시 이름이 T로 시작하는 지역에 사는 사원들의 사번, LAST_NAME, 부서번호 조회
--
SELECT e.EMPLOYEE_ID ,e.LAST_NAME ,d.DEPARTMENT_ID , l.CITY 
FROM DEPARTMENTS d JOIN EMPLOYEES e ON d.DEPARTMENT_ID = e.DEPARTMENT_ID 
JOIN locations l ON d.LOCATION_ID = l.LOCATION_ID 
WHERE l.CITY LIKE 'T%';

-- 서브쿼리
-- JOB_ID 가 'SA_MAN'인 사원들의 최대 연봉보다 높게 받는 사원들의 정보 조회
-- 사원번호,LAST_NAME,JOB_ID,SALARY 조회
SELECT E.EMPLOYEE_ID ,e.LAST_NAME ,e.FIRST_NAME ,e.SALARY 
FROM EMPLOYEES e 
WHERE E.SALARY >
(SELECT MAX(E2.SALARY) FROM EMPLOYEES e2 WHERE E2.JOB_ID ='SA_MAN' );

SELECT E.EMPLOYEE_ID ,e.LAST_NAME ,e.FIRST_NAME ,e.SALARY 
FROM EMPLOYEES e 
WHERE E.SALARY > SOME 
(SELECT E2.SALARY FROM EMPLOYEES e2 WHERE E2.JOB_ID ='SA_MAN' );

-- 커미션을 받는 사원들의 부서와 연봉이 동일한 사원들의 정보 조회
-- 사원번호,LAST_NAME,JOB_ID,SALARY,부서번호 조회
SELECT E.EMPLOYEE_ID ,e.LAST_NAME ,e.JOB_ID ,e.SALARY ,e.DEPARTMENT_ID 
FROM EMPLOYEES e 
WHERE (E.DEPARTMENT_ID , e.SALARY) IN  
	(SELECT E2.DEPARTMENT_ID , E2.SALARY 
	FROM EMPLOYEES e2 
	WHERE E2.COMMISSION_PCT IS NOT NULL )
ORDER BY E.SALARY DESC;

-- from 절 서브쿼리
-- 회사 전체 평균 연봉보다 더 받는 사원들 중 LAST_NAME에 u가 들어있는 사원들이 근무하는 부서에서
-- 커미션을 받는 사원들의 부서와 연봉이 동일한 사원들의 정보 조회
-- 사원번호,LAST_NAME,JOB_ID,SALARY 조회
SELECT E.EMPLOYEE_ID ,e.LAST_NAME ,e.JOB_ID ,e.SALARY ,e.DEPARTMENT_ID 
FROM EMPLOYEES e 
JOIN (SELECT DISTINCT E2.DEPARTMENT_ID FROM EMPLOYEES E2 WHERE E2.SALARY >
(SELECT ROUND(AVG(E3.SALARY))
FROM EMPLOYEES e3) AND E2.LAST_NAME LIKE '%u%' ) DEPT
ON E.DEPARTMENT_ID = DEPT.DEPARTMENT_ID;

-- 위치 id가 1700인 사원들의 급여,커미션 추출 후 추출된 사원들의 급여와 커미션이 동일한 사원정보조회
-- 사원번호, FIRST_NAME + LAST_NAME,부서번호, SALARY 조회
SELECT E.EMPLOYEE_ID, E.FIRST_NAME || ' ' || E.LAST_NAME , E.DEPARTMENT_ID , E.SALARY 
FROM EMPLOYEES e 
WHERE (E.SALARY, NVL(E.COMMISSION_PCT ,0)) IN (
SELECT E2.SALARY, NVL(E2.COMMISSION_PCT ,0)
FROM EMPLOYEES e2 JOIN DEPARTMENTS d ON E2.DEPARTMENT_ID = D.DEPARTMENT_ID 
WHERE D.LOCATION_ID = 1700
);


-- 스칼라 서브쿼리
-- 총 사원수 및 각 년도별로 고용된 사원들의 총 숫자 조회
-- 총사원수 2011입사자 2012입사자
SELECT DISTINCT (SELECT COUNT(*)FROM EMPLOYEES e ) 총사원수,
(SELECT COUNT(*)FROM EMPLOYEES e WHERE TO_CHAR(E.HIRE_DATE,'YYYY' )='2011' ) "2011입사자",
(SELECT COUNT(*)FROM EMPLOYEES e WHERE TO_CHAR(E.HIRE_DATE,'YYYY' )='2012' ) "2012입사자",
(SELECT COUNT(*)FROM EMPLOYEES e WHERE TO_CHAR(E.HIRE_DATE,'YYYY' )='2013' ) "2013입사자",
(SELECT COUNT(*)FROM EMPLOYEES e WHERE TO_CHAR(E.HIRE_DATE,'YYYY' )='2014' ) "2014입사자",
(SELECT COUNT(*)FROM EMPLOYEES e WHERE TO_CHAR(E.HIRE_DATE,'YYYY' )='2015' ) "2015입사자",
(SELECT COUNT(*)FROM EMPLOYEES e WHERE TO_CHAR(E.HIRE_DATE,'YYYY' )='2016' ) "2016입사자",
(SELECT COUNT(*)FROM EMPLOYEES e WHERE TO_CHAR(E.HIRE_DATE,'YYYY' )='2017' ) "2017입사자",
(SELECT COUNT(*)FROM EMPLOYEES e WHERE TO_CHAR(E.HIRE_DATE,'YYYY' )='2018' ) "2018입사자"
FROM EMPLOYEES e ;







































