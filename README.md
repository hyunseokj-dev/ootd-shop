# ootd-shop

패션 종합몰 주문·재고 — 1단계 (Spring Boot · JdbcTemplate · MySQL · GitHub Actions)

## 실행

- 접속 정보: secret.properties.example을 secret.properties로 복사해 값을 채운다(커밋하지 않음). 같은 이름의 환경 변수로 넣어도 된다
- 테스트: ./gradlew test
- 동시성 측정: ./gradlew concurrencyTest (상품 상세 F06부터 생기는 태스크. 1단계는 실패가 예상 결과, 2단계 기준값)

## 결정 기록

설계서 원안과 다르게 구현한 것. PR 템플릿의 마지막 체크 항목이 이 표를 가리킨다.

| 날짜 | 기능 | 설계서 원안 | 구현 | 이유 |
|---|---|---|---|---|

## 측정 기록

| 날짜 | 테스트 | 조건 | 결과 | 비고 |
|---|---|---|---|---|