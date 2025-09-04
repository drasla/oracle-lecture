-- 예제 1.
-- 10.9의 절대값 확인
SELECT ABS(10.9) FROM DUAL;
-- -10.9의 절대값 확인
SELECT ABS(-10.9) FROM DUAL;


-- 예제 2.
-- 10을 3으로 나눈 나머지
SELECT MOD(10, 3) FROM DUAL;
-- 10.9를 3으로 나눈 나머지
SELECT MOD(-10.9, 3) FROM DUAL;


-- 예제 3.
-- 10.11을 반올림
SELECT ROUND(10.11) FROM DUAL;
-- -10.61을 소숫점 둘째자리에서 반올림
SELECT ROUND(-10.61, 2) FROM DUAL;


-- 예제 4.
-- 10.11을 버림
SELECT FLOOR(10.11) FROM DUAL;
-- -10.61을 버림
SELECT FLOOR(-10.61) FROM DUAL;


-- 예제 5.
-- 10.11을 버림
SELECT TRUNC(10.11) FROM DUAL;
-- -10.61을 소숫점 둘째자리에서 버림
SELECT TRUNC(-10.613, 2) FROM DUAL;


-- 예제 6.
-- 10.11을 올림
SELECT CEIL(10.11) FROM DUAL;
-- -10.61을 올림
SELECT CEIL(-10.61) FROM DUAL;