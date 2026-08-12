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























