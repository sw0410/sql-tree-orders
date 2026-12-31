# 나무 유통 데이터베이스

농장의 나무를 조경회사에 파는 유통회사가 **주문을 기록하고 조회하기 위한** 데이터베이스입니다. 데이터는 모두 가상입니다.

## 어떤 일을 처리하나

알고 싶은 것을 누르면 그 답을 찾은 쿼리의 실행 결과가 열립니다.

| 업무 | 이 DB로 알 수 있는 것 |
|---|---|
| 주문 확인 | [최근 주문은 어느 고객사 것인가](results/README.md#join-2) |
| 고객사 관리 | [한 번도 주문하지 않은 곳은 어디인가](results/README.md#join-4) |
| 판매 파악 | [가장 많이 나간 나무는 무엇인가](results/README.md#group-3) |
| 가격 관리 | [나무값을 올려도 이미 판 값은 그대로인가](results/README.md#update-1) |
| 주문 취소 | [취소된 항목만 지울 수 있나](results/README.md#delete-1) |

쿼리 15개는 [queries.sql](queries.sql), 전체 실행 결과는 [results](results/README.md)에 있습니다. 재고, 배송, 결제, 농장에서 사 오는 값은 다루지 않습니다.

## 어떻게 저장하나

![ERD: 표 5개와 1:N 관계 4개](erd.png)

- **고객사 정보는 한 곳에만** 적고, 주문은 고객사의 번호로 가리킵니다.
- 나무값이 올라도 **이미 판 값은 남도록** 주문항목에 판매단가를 따로 적습니다.
- 거래가 끊긴 고객사는 지우지 않고 '중단'으로 표시해 **주문 기록을 지킵니다**.

## 실행하기

SQLite 3이 필요합니다. 빈 폴더에 파일을 받은 뒤 실행합니다.

```
sqlite3 namu.db < schema.sql
sqlite3 namu.db < data.sql
sqlite3 -box namu.db < queries.sql
```

수정과 삭제 쿼리가 들어 있으므로, 다시 실행하려면 `namu.db`를 지우고 처음부터 만듭니다. DB에 직접 들어가 데이터를 바꿀 때는 먼저 `PRAGMA foreign_keys = ON;`으로 FK 검사를 켭니다.
