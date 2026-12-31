-- 나무 유통 DB 쿼리 모음

-- [기본 조회 1] 한 그루에 20만 원 이상인 나무의 이름과 가격
SELECT 이름, 현재가격
FROM 나무
WHERE 현재가격 >= 200000;

-- [기본 조회 2] 거래가 중단된 고객사의 이름과 전화번호
SELECT 이름, 전화번호
FROM 고객사
WHERE 거래상태 = '중단';

-- [기본 조회 3] 가장 최근 주문 3건의 날짜와 고객사id
SELECT 날짜, 고객사id
FROM 주문
ORDER BY 날짜 DESC
LIMIT 3;

-- [기본 조회 4] 한 번에 15그루 이상 나간 주문항목을 많이 나간 순서로
SELECT 나무id, 그루수
FROM 주문항목
WHERE 그루수 >= 15
ORDER BY 그루수 DESC;

-- [조인 1] 한 번에 15그루 이상 나간 나무의 이름과 그루수 (INNER JOIN)
SELECT 나무.이름, 주문항목.그루수
FROM 주문항목
JOIN 나무 ON 주문항목.나무id = 나무.id
WHERE 주문항목.그루수 >= 15
ORDER BY 주문항목.그루수 DESC;

-- [조인 2] 가장 최근 주문 3건의 날짜와 고객사 이름 (INNER JOIN)
SELECT 주문.날짜, 고객사.이름
FROM 주문
JOIN 고객사 ON 주문.고객사id = 고객사.id
ORDER BY 주문.날짜 DESC
LIMIT 3;

-- [조인 3] 모든 고객사와 주문 날짜, 주문이 없는 고객사도 포함 (LEFT JOIN)
SELECT 고객사.이름, 주문.날짜
FROM 고객사
LEFT JOIN 주문 ON 고객사.id = 주문.고객사id;

-- [조인 4] 한 번도 주문하지 않은 고객사의 이름과 전화번호 (LEFT JOIN + IS NULL)
SELECT 고객사.이름, 고객사.전화번호
FROM 고객사
LEFT JOIN 주문 ON 고객사.id = 주문.고객사id
WHERE 주문.고객사id IS NULL;

-- [집계 1] 고객사별 주문 횟수
SELECT 고객사id, COUNT(*)
FROM 주문
GROUP BY 고객사id;

-- [집계 2] 주문이 없는 곳까지 포함한 고객사별 주문 횟수 (LEFT JOIN + GROUP BY)
SELECT 고객사.이름, COUNT(주문.id)
FROM 고객사
LEFT JOIN 주문 ON 고객사.id = 주문.고객사id
GROUP BY 고객사.id;

-- [집계 3] 나무별로 나간 그루수의 합계, 많은 순서로 (JOIN + GROUP BY + SUM)
SELECT 나무.이름, SUM(주문항목.그루수)
FROM 주문항목
JOIN 나무 ON 주문항목.나무id = 나무.id
GROUP BY 나무.id
ORDER BY SUM(주문항목.그루수) DESC;

-- [서브쿼리 1] 평균 가격보다 비싼 나무
SELECT 이름, 현재가격
FROM 나무
WHERE 현재가격 > (SELECT AVG(현재가격) FROM 나무);

-- [수정 1] 소나무의 현재가격을 35만 원으로 올리기
UPDATE 나무
SET 현재가격 = 350000
WHERE 이름 = '소나무';

-- [삭제 1] 도담건설이 12번 주문에서 취소한 소나무 6그루 지우기
DELETE FROM 주문항목
WHERE id = 20;

-- [인덱스 1] 고객사별로 주문을 빠르게 찾기 위한 인덱스
CREATE INDEX 주문_고객사별
ON 주문(고객사id);

-- 인덱스를 쓰는지 확인: SCAN 주문 → SEARCH 주문 USING INDEX
-- EXPLAIN QUERY PLAN은 SQLite 전용 문법
EXPLAIN QUERY PLAN
SELECT * FROM 주문
WHERE 고객사id = 1;
