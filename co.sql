-- orders 테이블의 모든 컬럼 조회
SELECT * FROM ORDERS o ;
-- 주문번호와 주문일시만 조회
SELECT o.ORDER_ID , o.ORDER_TMS  FROM ORDERS o; 
-- 주문상태가 open 인 주문ㅁ나 조회
SELECT * FROM ORDERS o 
WHERE o.ORDER_STATUS  ='OPEN';
-- 주문상태가 cancelled or refunded 인 주문만 조회
SELECT * FROM orders o
WHERE o.ORDER_STATUS IN('CANCELLED','REFUNDED');
-- store_id 가 1 인 주문 중에서 주문상태가 complete 가 아닌
-- 주문 조회
SELECT * FROM ORDERS o 
WHERE o.STORE_ID = 1 AND o.ORDER_STATUS !='COMPLETE';
-- 2022년 1월 1일 이후 주문된 건만 조회
SELECT * FROM ORDERS o 
WHERE o.ORDER_TMS >= '2022-01-01';
-- 전체 주문을 최신 주문일시 순으로 정렬하여 조회
SELECT * 
FROM ORDERS o 
ORDER BY o.ORDER_TMS DESC ;

-- CUSTOMERS 테이블

SELECT * FROM CUSTOMERS c ;


-- 이름이 'K' 로 시작하는 고객의 CUSTOMER_ID, FULL_NAME 조회
SELECT C.CUSTOMER_ID , C.FULL_NAME 
FROM CUSTOMERS c 
WHERE C.FULL_NAME  LIKE 'K%';
-- 이름이 'son' 로 끝나는 고객의 CUSTOMER_ID, FULL_NAME 조회
SELECT C.CUSTOMER_ID, C.FULL_NAME
FROM CUSTOMERS c 
WHERE C.FULL_NAME LIKE '%son';
-- 이메일에서 '@' 앞 부분(아이디) 추출하기
SELECT  SUBSTR(c.EMAIL_ADDRESS ,1,instr(c.EMAIL_ADDRESS ,'@')-1) email_id
FROM CUSTOMERS c  ;
-- 이름에서 공백 위치 찾기
SELECT c.CUSTOMER_ID ,c.FULL_NAME ,INSTR(c.FULL_NAME,' ')
FROM CUSTOMERS c ;
-- 이름과 이메일을 하나의 문자열로 합치기
-- ex) name (name@gmail.com)
SELECT c.CUSTOMER_ID ,c.FULL_NAME || '(' || c.EMAIL_ADDRESS || ')' AS name_with_email
FROM CUSTOMERS c ;
-- 이름 앞, 뒤 공백 제거후 조회(customer_id, full_name)
SELECT c.CUSTOMER_ID , trim(c.FULL_NAME)
FROM CUSTOMERS c ;
-- customer_id를 5자리로, 빈자리는 0으로 채우기
SELECT lpad(c.CUSTOMER_ID,5,'0')
FROM CUSTOMERS c ;
-- PRODUCTS 테이블

-- 상품명에 'Shirt' 가 포함된 상품 정보 조회
SELECT *
FROM products p
WHERE p.PRODUCT_NAME LIKE '%Shirt%';
-- 상품명에 Boy 로 시작하는 상품 정보 조회
SELECT *
FROM products p
WHERE p.PRODUCT_NAME LIKE 'Boy%';
-- 상품명 앞 10글자만 추출 후 short_name 컬럼명으로 추출
SELECT SUBSTR(p.PRODUCT_NAME,1,10) short_name
FROM PRODUCTS p ;
--상품명 20자 초과시 앞 20자+'...'
-- case~when 사용(컬럼명 display_name)
SELECT p.PRODUCT_ID,
CASE
	WHEN length(p.product_name) > 20 THEN substr(p.PRODUCT_NAME,1,20) || '...'
	ELSE p.PRODUCT_NAME 
	END  AS display_name
FROM products p;
-- 상품명 길이가 짝수/홀수 인 상품 구분
-- product_id,name,상품명 길이 (name_len 으로 지정),
-- 짝수,홀수 컬럼명은 len_type 으로 지정
-- case~when 사용
SELECT p.PRODUCT_ID ,p.PRODUCT_NAME ,length(p.PRODUCT_ID ) name_len,
CASE 
	WHEN mod(LENGTH(p.product_id),2) = 0 THEN '짝수'
	ELSE '홀수'
END AS len_type
FROM products p;
-- SOTRE 테이블

-- WEB_ADDRESS 가 NULL 이 아니면서 'https'로 시작하는 매장 조회
-- store_id, store_name, web-address 조회
SELECT s.STORE_ID , s.STORE_NAME , s.WEB_ADDRESS 
FROM STORES s
WHERE s.WEB_ADDRESS IS NOT NULL AND s.WEB_ADDRESS LIKE 'https%';


-- ORDERS 테이블
-- ORDER_ID 를 'ORD-00001' 형태로
-- ORDER_ID,'ORD-00001' (ORDER_CODE 컬럼명 사용) 추출
SELECT o.order_id,'ORD-' || LPAD(o.ORDER_ID,5,'0') ORDER_CODE
FROM ORDERS o ;