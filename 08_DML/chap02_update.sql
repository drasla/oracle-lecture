-- 예제 4-1. 전체 요소에 대한 UPDATE
UPDATE EMP
SET SAL = SAL * 1.1;

-- 예제 4-2. 특정 조건에 대한 UPDATE
UPDATE EMP
SET SAL = SAL * 1.1
WHERE ENAME = 'SCOTT';

-- 예제 5. EMP 테이블에서 SMITH의 월급을 ALLEN의 월급과 동일하게 변경
UPDATE EMP
SET SAL = (SELECT SAL FROM EMP WHERE ENAME = 'ALLEN')
WHERE ENAME = 'SMITH';

-- 예제 6. EMP 테이블에서 부서가 US에 있는 사원들의 보너스를 1000으로 변경
UPDATE EMP E
SET E.COMM = 1000
WHERE E.DEPTNO IN (SELECT D.DEPTNO
                   FROM DEPT D
                            JOIN LOCATION L ON D.LOCATION_ID = L.LOCATION_ID
                   WHERE L.NATIONAL_CODE = 'US');

