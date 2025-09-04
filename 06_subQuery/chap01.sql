-- 예제 1. 월급이 전체 평균보다 큰 데이터 조회하는 서브쿼리 예제
SELECT EMPNO, ENAME, JOB, SAL
FROM EMP
WHERE SAL >= (SELECT AVG(SAL) FROM EMP);

-- 예제 2. 이름이 JONES인 사람의 SAL보다 값이 크거나 같은 사원 조회
SELECT EMPNO, ENAME, JOB, SAL
FROM EMP
WHERE SAL >= (SELECT SAL FROM EMP WHERE ENAME = 'JONES');

-- 예제 3. 이름이 SCOTT인 사람의 입사일보다 빨리 입사한 사원 조회
SELECT EMPNO, ENAME, JOB, HIREDATE
FROM EMP
WHERE HIREDATE < (SELECT HIREDATE FROM EMP WHERE ENAME = 'SCOTT');

-- 예제 4. 각 부서별 최고 급여와 동일한 급여를 받는 사원 정보 조회
SELECT *
FROM EMP
WHERE SAL IN (SELECT MAX(SAL) FROM EMP GROUP BY DEPTNO);

-- 예제 5. 직급별 최소 급여를 받는 직원의 사번, 이름, 직급, 급여 조회
SELECT EMPNO, ENAME, JOB, SAL
FROM EMP
WHERE (JOB, SAL) IN (SELECT JOB, MIN(SAL) FROM EMP GROUP BY JOB);

-- 예제 6. 급여로 내림차순 정렬한 것 중, 상위 5개의 이름과 급여 조회
SELECT ROWNUM, ENAME, SAL
FROM (SELECT * FROM EMP ORDER BY SAL DESC)
WHERE ROWNUM <= 5;

-- 예제 7. 부서번호가 10인 사원 중, 부서명을 붙여서 출력
SELECT E.ENAME, E.DEPTNO, D.DNAME
FROM (SELECT * FROM EMP WHERE DEPTNO = 10) E, (SELECT * FROM DEPT) D
WHERE E.DEPTNO = D.DEPTNO;

-- 예제 8. 급여로 내림차순 정렬한 것 중, 상위 5개의 이름과 급여 조회를 WITH절로
WITH E AS (SELECT * FROM EMP ORDER BY SAL DESC)
SELECT ROWNUM, ENAME, SAL
FROM E
WHERE ROWNUM <= 5;

-- 예제 9. 급여로 내림차순 정렬한 것 중, 상위 10개의 이름과 급여 조회
-- RANK는 함수이며, OVER는 함수가 아닌 RANK의 속성을 나타내는 '절'임
WITH E AS (SELECT ENAME, SAL, RANK() OVER (ORDER BY SAL DESC) AS RANK FROM EMP)
SELECT *
FROM E
WHERE RANK <= 10;

-- 예제 10. 급여로 내림차순 정렬한 것 중, 상위 10개의 이름과 급여 조회
-- RANK는 함수이며, OVER는 함수가 아닌 RANK의 속성을 나타내는 '절'임
WITH E AS (SELECT ENAME, SAL, DENSE_RANK() OVER (ORDER BY SAL DESC) AS RANK FROM EMP)
SELECT *
FROM E
WHERE RANK <= 10;
