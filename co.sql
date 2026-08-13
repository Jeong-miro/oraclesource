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

-- 모든 주문에 대해 주문한 고객의 이름을 함께 출력(order,customers)
SELECT o.*, c.FULL_NAME  
FROM ORDERS o JOIN customers c
ON o.ORDER_ID = c.CUSTOMER_ID
ORDER BY o.ORDER_ID ;

-- 모든 주문에 대해 주문이 발생한 매장 이름(STORE_NAME)을 함께 조회
SELECT o.* , s.STORE_NAME 
FROM ORDERS o JOIN STORES s 
ON o.STORE_ID = s.STORE_ID    
ORDER BY o.ORDER_ID  ;

-- 모든 주문상세(ORDER_ITEMS)에 대해 상품명(PRODUCT_NAME) 조회
SELECT oi.* , p.PRODUCT_name 
FROM ORDER_ITEMS oi JOIN PRODUCTS p
ON oi.PRODUCT_ID = p.PRODUCT_ID 
ORDER BY oi.PRODUCT_ID ;
;

-- 모든 배송에 대해 배송받는 고객의 이름 조회
SELECT c.FULL_NAME , s.DELIVERY_ADDRESS 
FROM CUSTOMERS c JOIN SHIPMENTS s 
ON c.CUSTOMER_ID = s.CUSTOMER_ID ;

-- 재고(inventory) + 매장이름 + 상품명 
SELECT  s.STORE_NAME  , p.PRODUCT_NAME, i.PRODUCT_INVENTORY 
FROM INVENTORY i JOIN STORES s ON i.STORE_ID = s.STORE_ID 
JOIN PRODUCTS p  ON p.PRODUCT_ID = i.PRODUCT_ID ;


-- 고객이름, 주문일시(order_tms), 매장이름 조회
SELECT c.FULL_NAME , o.ORDER_TMS , s.STORE_NAME 
FROM CUSTOMERS c JOIN ORDERS o ON c.CUSTOMER_ID = o.CUSTOMER_ID 
JOIN STORES s ON o.STORE_ID = s.STORE_ID;


-- 각 주문 상세 건에 대해 고객이름, 상품명, 수량을 조회
-- customers, orders,order_items,products
SELECT c.FULL_NAME  , p.PRODUCT_NAME , oi.QUANTITY  
FROM CUSTOMERS c JOIN orders o ON c.CUSTOMER_ID = o.CUSTOMER_ID
JOIN ORDER_ITEMS oi ON o.ORDER_ID = oi.ORDER_ID
JOIN PRODUCTS p ON oi.PRODUCT_ID = p.PRODUCT_ID;


-- 각 배송 건에 대해 고객이름, 배송지, 매장이름 조회
SELECT c.CUSTOMER_ID , s.DELIVERY_ADDRESS  , s2.STORE_NAME 
FROM SHIPMENTS s JOIN STORES s2 ON s.STORE_ID = s2.STORE_ID
JOIN CUSTOMERS c ON s.CUSTOMER_ID = c.CUSTOMER_ID;

SELECT c.FULL_NAME , s.DELIVERY_ADDRESS , s2.STORE_NAME 
FROM SHIPMENTS s JOIN CUSTOMERS c ON s.CUSTOMER_ID = c.CUSTOMER_ID
JOIN STORES s2 ON s.STORE_ID = s2.STORE_ID;

-- 각 주문 상세 건에 대해 상품명과 그 상품을 실제로 배송한 배송상태(shipments_status)를 조회
SELECT oi.ORDER_ID , oi.LINE_ITEM_ID ,p.PRODUCT_NAME ,s.SHIPMENT_STATUS 
FROM ORDER_ITEMS oi JOIN PRODUCTS p ON oi.PRODUCT_ID = p.PRODUCT_ID
JOIN SHIPMENTS s ON oi.SHIPMENT_ID = s.SHIPMENT_ID;

-- left join
-- 한번도 주문하지 않은 고객이 있는지 조회(customers, orders)
SELECT *
FROM CUSTOMERS c LEFT JOIN ORDERS o 
ON c.CUSTOMER_ID = o.CUSTOMER_ID
WHERE o.ORDER_ID IS NULL ;
-- 아직 배송정보가 없는 주문 상세건 조회(order_items,shipments)
SELECT oi.ORDER_ID ,oi.PRODUCT_ID ,s.SHIPMENT_ID 
FROM ORDER_ITEMS oi LEFT JOIN SHIPMENTS s 
ON oi.SHIPMENT_ID = s.SHIPMENT_ID
WHERE oi.SHIPMENT_ID IS NULL ;
-- 어떤 매장에도 배송된 적 없는 고객 정보 조회(customers,shipments)
SELECT c.CUSTOMER_ID ,c.FULL_NAME 
FROM CUSTOMERS c LEFT JOIN SHIPMENTS s 
ON c.CUSTOMER_ID = s.CUSTOMER_ID
WHERE s.SHIPMENT_ID IS NULL ; 
-- sum, count, avg 등 사용
-- 고객 별 총 주문건수
-- customer_id, full_name, 5건
SELECT c.CUSTOMER_ID , c.FULL_NAME , count(o.order_id) 
FROM CUSTOMERS c JOIN ORDERS o ON c.CUSTOMER_ID = o.CUSTOMER_ID
GROUP BY c.customer_ID ,c.FULL_NAME 
ORDER BY c.CUSTOMER_ID ;
-- 매장별 재고 등록 상품수와 총 재고수량 조회
SELECT  s.STORE_ID ,s.STORE_NAME ,count(i.PRODUCT_ID ) AS product_count, sum(i.PRODUCT_INVENTORY  ) AS total_inventory
FROM STORES s  JOIN INVENTORY i
ON s.STORE_ID =i.STORE_ID  
GROUP BY s.STORE_ID ,s.STORE_NAME   
ORDER BY s.STORE_ID  ;

-- 고객별 총 구매 금액 (unit_price * quantity) 을 구하고 금액이 높은순으로 정렬

SELECT c.CUSTOMER_ID ,c.FULL_NAME ,sum(oi.QUANTITY * oi.UNIT_PRICE ) AS total_amount
FROM CUSTOMERS c JOIN ORDERS o ON c.CUSTOMER_ID = o.CUSTOMER_ID
JOIN ORDER_ITEMS oi ON o.ORDER_ID = oi.ORDER_ID 
GROUP BY c.CUSTOMER_ID ,c.FULL_NAME
ORDER BY TOTAL_AMOUNT DESC ;
-- 매장별 매출 순위를 매기기(stores + orders + order_items)

SELECT s.STORE_ID , s.STORE_NAME ,sum(oi.QUANTITY * oi.UNIT_PRICE ) AS total_amount
FROM orders o JOIN stores s ON o.store_id =  s.STORE_ID  
JOIN ORDER_ITEMS oi ON o.ORDER_ID = oi.ORDER_ID 
GROUP BY  s.STORE_ID , s.STORE_NAME
ORDER BY TOTAL_AMOUNT desc ;















