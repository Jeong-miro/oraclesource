-- 대소문자 구별 X
-- 비밀번호는 대소문자 구별 O 
ALTER SESSION SET "_oracle_script"=TRUE;

SELECT * FROM dba_tables ;
SELECT * FROM dba_users WHERE username = 'SCOTT';

-- SCOTT 에게 VIEW 생성 권한만 부여
GRANT CREATE VIEW TO SCOTT;

-- 사용자 관리
-- 사용자 생성
-- CREATE USER 사용자이름 IDENTIFID BY 비밀번호;

-- 공통 사용자 또는 롤 이름이 부적합합니다.
-- 'C##' 키워드 앞에 붙이기
CREATE USER TEST_USER1 IDENTIFIED BY 12345;
CREATE USER C##TEST_USER1 IDENTIFIED BY 12345;
DROP USER C##TEST_USER1 ;

-- 'C##' 없이 사용자 생성
ALTER SESSION SET "_oracle_script"=TRUE;
CREATE USER TEST_USER2 IDENTIFIED BY 12345;

GRANT CREATE SESSION TO TEST_USER2;

-- 개별권한 묶어서 관리 => 롤 ROLE
-- 필수 권한 한꺼번에 주기
GRANT CONNECT, RESOURCE TO TEST_USER2;

-- 권한 취소
REVOKE CONNECT, RESOURCE FROM TEST_USER2;

DROP USER TEST_USER2 CASCADE;
-- PYTHON 사용자 
CREATE USER PYTHON_USER IDENTIFIED BY 12345
DEFAULT TABLESPACE USERS
TEMPORARY TABLESPACE TEMP
QUOTA 10M ON USERS;


-- 비밀번호 변경
ALTER USER PYTHON_USER IDENTIFIED BY 54321;

-- 오라클은 사용자별로 객체 생성
-- 스키마 : 관계, 데이터 구조, 제약조건 등 데이터를 관리하고자 정의한 데이터베이스 구조 범위
-- 사용자 == 스키마










