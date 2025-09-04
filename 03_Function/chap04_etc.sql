-- 예제 1. NVL 함수를 사용하여 출력
SELECT EMPNO, ENAME, SAL, COMM, NVL(COMM, 0), SAL + NVL(COMM, 0)
FROM EMP;

-- 예제 2. HIREDATE에 SUBSTR을 사용하여 ~~년대생 출력
SELECT EMPNO,
       ENAME,
       HIREDATE,
       DECODE(SUBSTR(TO_CHAR(HIREDATE, 'YYYY'), 1, 3), '198', '80년대생', '199', '90년대생', '200', '00년대생', '기타')
FROM EMP;

-- 예제 3. 예제2를 CASE문으로
SELECT EMPNO,
       ENAME,
       HIREDATE,
       CASE SUBSTR(TO_CHAR(HIREDATE, 'YYYY'), 1, 3)
           WHEN '198' THEN '80년대생'
           WHEN '199' THEN '90년대생'
           WHEN '200' THEN '00년대생'
           ELSE '기타'
           END
FROM EMP;


-- 예제 4-1. SAL의 합계
SELECT SUM(SAL)
FROM EMP;

-- 예제 4-2. DEPTNO가 10인 사람들 중 보너스 포함 연봉 합계 조회
SELECT SUM(SAL*12+NVL(COMM, 0))
FROM EMP
WHERE DEPTNO = 10;


-- 예제 5-1. SAL의 평균
SELECT AVG(SAL)
FROM EMP;

-- 예제 5-2. DEPTNO가 10인 사람들 중 보너스 포함 연봉 평균 조회
SELECT AVG(SAL*12+NVL(COMM, 0))
FROM EMP
WHERE DEPTNO = 10;


-- 예제 6-1. SAL의 최소값과 최대값
SELECT MIN(SAL), MAX(SAL)
FROM EMP;

-- 예제 6-2. 가장 입사가 오래된 사람의 입사일과 가장 입사가 최근인 사람의 입사일 조회
SELECT MAX(HIREDATE), MIN(HIREDATE)
FROM EMP;


-- 에제 7-1. EMP 테이블에서 전체 사원 수 조회
SELECT COUNT(*)
FROM EMP;

-- 예제 7-2. EMP 테이블에서 DEPTNO = 10인 사원 수 조회
SELECT COUNT(*)
FROM EMP
WHERE DEPTNO = 10;