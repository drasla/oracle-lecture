-- 예제1. 선택한 열의 문자열 길이 구하기
SELECT ENAME, LENGTH(ENAME)
FROM EMP;

-- 예제2. 사원 이름의 길이가 5 이상인 행 출력
SELECT ENAME
FROM EMP
WHERE LENGTH(ENAME) >= 5;

-- 예제3. 사원 이름의 BYTE수 구하기
SELECT ENAME, LENGTHB(ENAME)
FROm EMP;

-- 예제4-1. 사원 이름에 S가 있는 데이터 조회
SELECT *
FROM EMP
WHERE INSTR(ENAME, 'S') > 0;

-- 예제 4-2. LIKE로 변경
SELECT *
FROM EMP
WHERE ENAME LIKE '%S%';

-- 예제 5-1. LPAD를 사용하여 ENAME을 10자리의 오른쪽 정렬하기
SELECT ENAME, LPAD(ENAME, 10)
FROM EMP

-- 예제 5-2. RPAD를 사용하여 ENAME을 10자리의 왼쪽 정렬, 빈자리는 *로 표기
SELECT ENAME, RPAD(ENAME, 10, '*')
FROM EMP;

-- 예제 6. LTRIM과 RTRIM을 사용하기
SELECT ENAME, LTRIM(ENAME, 'S'), RTRIM(ENAME, 'H')
FROM EMP;

-- 예제 7. TRIM
-- TRIM(STRING) : 양 쪽에서 공백 제거
SELECT TRIM('  공백제거  ') FROM DUAL;
-- TRIM(CHAR FROM STRING) : 양 쪽에서 지정 문자열 제거
SELECT TRIM('Z' FROM 'ZZZ문자제거ZZ') FROM DUAL;
-- TRIM(위치 CHAR FROM STRING) : 위치 쪽에서 지정 문자열 제거
SELECT TRIM(LEADING 'Z' FROM 'ZZZ문자제거ZZ') FROM DUAL;


-- 예제 8. SUBSTR
-- SUBSTR 사용하여 5번째 문자부터 2글자
SELECT SUBSTR('SHOWMETHEMONEY', 5, 2) FROM DUAL;
-- SUBSTR 사용하여 뒤에서 8번째 문자부터 3글자
SELECT SUBSTR('SHOWMETHEMONEY', -8, 3) FROM DUAL;
-- SUBSTR 사용하여 두번째 글자부터 5글자
SELECT SUBSTR('쇼 미 더 머니', 2, 5) FROM DUAL;


-- 예제 9. LOWER, UPPER, INITCAP
-- LOWER 사용
SELECT LOWER('Hello World') FROM DUAL;
-- UPPER 사용
SELECT UPPER('Hello World') FROM DUAL;
-- INITCAP 사용
SELECT INITCAP('Hello World') FROM DUAL;


-- 예제 10. CONCAT
-- ‘가나다라'와 ‘ABCD’ 합치기
SELECT CONCAT('가나다라', 'ABCD') FROM DUAL;

-- 예제 11. REPLACE
-- ‘서울시 강남구 역삼동'에서 ‘서울시'를 ‘서울특별시'로 변경
SELECT REPLACE('서울시 강남구 역삼동', '서울시', '서울특별시') FROM DUAL;

