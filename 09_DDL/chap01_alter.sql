-- 예제 1-1. 칼럼 추가
ALTER TABLE MEMBER
    ADD NAME VARCHAR2(10);

-- 예제 1-2. 제약조건 등을 포함한 칼럼 추가
ALTER TABLE MEMBER
    ADD AGE NUMBER DEFAULT 0 NOT NULL;

-- 예제 1-3. MEMBER 테이블에 주소와 관련된 3개 칼럼 추가
ALTER TABLE MEMBER
    ADD (
        ZIPCODE VARCHAR2(5),
        ADDRESS1 VARCHAR2(20),
        ADDRESS2 VARCHAR(20)
        );

-- 예제 2-1. MEMBER 테이블에 있는 칼럼의 속성값 변경
ALTER TABLE MEMBER
    MODIFY (AGE NUMBER(3));
-- 이전에 존재했던 제약조건과 DEFAULT는 어떻게 될까?
-- 중요!! MODIFY에서 지정하지 않은 속성에 대해서는 변경하지 않음

-- 예제 2-2. MEMBER 테이블에 있는 칼럼 속성값 여러개 변경
ALTER TABLE MEMBER
    MODIFY (
        AGE NUMBER(3),
        ZIPCODE VARCHAR2(5) NOT NULL,
        ADDRESS1 VARCHAR2(50) NOT NULL,
        ADDRESS2 VARCHAR2(50)
        );
-- ZIPCODE는 이미 VARCHAR2(5)이더라도 기재해줘야 함
-- NOT NULL을 부여하기 때문에 기존에 등록된 데이터 중 NULL인 것이 없어야 함

-- 예제 3-1. MEMBER 테이블에 있는 PHONE 칼럼의 이름을 TEL로 변경
ALTER TABLE MEMBER
    RENAME COLUMN PHONE TO TEL;
-- 여러개의 칼럼 변경? RENAME 키워드는 1개의 칼럼명만 변경 가능함

-- 예제 3-2. MEMBER6 테이블의 이름을 변경
ALTER TABLE MEMBER7
    RENAME TO MEMBER10;

-- 예제 4-1. MEMBER 테이블의 TEL 칼럼 삭제
ALTER TABLE MEMBER
    DROP COLUMN TEL;

-- 예제 4-2. MEMBER 테이블의 주소 관련 여러 칼럼 삭제
ALTER TABLE MEMBER
    DROP (ZIPCODE, ADDRESS1, ADDRESS2);

-- 예제 5-1. MEMBER 테이블 삭제
DROP TABLE MEMBER;

-- 예제 5-2. 관계를 맺고 이쓴ㄴ 테이블 삭제
-- 7강 create때 만든 테이블을 이용
-- USER_GRADE 테이블이 존재하며, MEMBER_FOREIGN1, MEMBER_FOREIGN2, MEMBER_FOREIGN3 이 참조 중
DROP TABLE USER_GRADE; -- 참조 중인 테이블이 있어서 오류 발생

DROP TABLE MEMBER_FOREIGN1;
DROP TABLE MEMBER_FOREIGN2;
DROP TABLE MEMBER_FOREIGN3;
DROP TABLE USER_GRADE;
-- 참조를 하고 있는 테이블을 지운 후 부모 테이블을 삭제