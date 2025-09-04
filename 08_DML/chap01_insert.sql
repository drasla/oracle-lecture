-- 예제 1. 입력할 열을 선택해서 값을 삽입
INSERT INTO EMP (EMPNO, ENAME, EMAIL, JOB, MGR, HIREDATE, SAL, COMM, DEPTNO)
VALUES (100, 'KIM', 'kim_cl@abc.com', 'CLERK', 7902, TO_DATE('1980-12-17', 'YYYY-MM-DD'), 800, NULL, 20);

-- 예제 2. 전체 열에 대해서 값을 삽입
-- 전체 열에 대해서 값을 삽입
INSERT INTO EMP
VALUES (200, 'PARK', 'MANAGER', 'park_ma@abc.com', 7839, TO_DATE('1983-03-04', 'YYYY-MM-DD'), 1600, NULL, 10);

-- 예제 3. 서브쿼리를 이용한 INSERT
-- EMP_01이라는 새로운 테이블 생성
CREATE TABLE EMP_01
(
    EMP_ID     NUMBER,
    EMP_NAME   VARCHAR2(30),
    DEPT_TITLE VARCHAR2(20)
);

-- EMP에서 값을 뽑아 EMP_01에 INSERT
INSERT INTO EMP_01
    (SELECT EMPNO, ENAME, DNAME
     FROM EMP
              LEFT JOIN DEPT ON (EMP.DEPTNO = DEPT.DEPTNO));