-- 나무 유통 DB (농장 -> 유통회사 -> 조경회사)
-- 가리켜지는 표를 먼저, 가리키는 표를 나중에 만든다.

-- 한 줄 = 나무를 사는 조경회사 하나
CREATE TABLE 고객사 (
  id       INTEGER PRIMARY KEY,
  이름     TEXT NOT NULL,
  전화번호 TEXT,
  거래상태 TEXT NOT NULL  -- '거래중' 또는 '중단'
);

-- 한 줄 = 나무를 파는 농장 하나
CREATE TABLE 농장 (
  id       INTEGER PRIMARY KEY,
  이름     TEXT NOT NULL
);

-- 한 줄 = 나무 종류 하나
CREATE TABLE 나무 (
  id       INTEGER PRIMARY KEY,
  이름     TEXT NOT NULL UNIQUE,  -- 같은 나무가 두 줄이면 어느 줄이 맞는지 알 수 없다
  현재가격 INTEGER NOT NULL
);

-- 한 줄 = 주문 하나
CREATE TABLE 주문 (
  id       INTEGER PRIMARY KEY,
  고객사id INTEGER NOT NULL REFERENCES 고객사(id),
  날짜     TEXT NOT NULL
);

-- 한 줄 = 주문 하나에 담긴 항목 하나
CREATE TABLE 주문항목 (
  id       INTEGER PRIMARY KEY,
  주문id   INTEGER NOT NULL REFERENCES 주문(id),
  나무id   INTEGER NOT NULL REFERENCES 나무(id),
  농장id   INTEGER NOT NULL REFERENCES 농장(id),
  그루수   INTEGER NOT NULL,
  판매단가 INTEGER NOT NULL
);
