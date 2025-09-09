-- 실습문제 --
-- 도서관리 프로그램을 만들기 위한 테이블들 만들기 --
-- 이때, 제약조건에 이름을 부여할 것
-- 각 컬럼에 주석 달기

-- 1. 출판사들에 대한 데이터를 담기 위한 출판사 테이블(TB_PUBLISHER)
-- 컬럼 : PUB_NO (출판사 번호) - 기본키 (PUBLISHER_PK)
--        PUB_NAME (출판사명) - NOT NULL (PUBLISHER_NN)
--        PHONE (출판사 전화번호) - 제약조건 없음
-- 샘플 3개 정도 생성
DROP TABLE TB_PUBLISHER CASCADE CONSTRAINTS;

create table TB_PUBLISHER (
        PUB_NO number constraint PUBLISHER_PK primary key,
        PUB_NAME varchar(30) constraint PBULISHER_NN not null,
        PHONE varchar2(13)
);

SELECT 
  TABLE_NAME, 
  COLUMN_NAME, 
  COMMENTS
FROM 
  USER_COL_COMMENTS
WHERE 
  TABLE_NAME= 'TB_PUBLISHER';


COMMENT ON COLUMN TB_PUBLISHER.PUB_NO IS '출판사 번호';
COMMENT ON COLUMN TB_PUBLISHER.PUB_NAME IS '출판사명';
COMMENT ON COLUMN TB_PUBLISHER.PHONE IS '출판사 전화번호';

insert into TB_PUBLISHER
values (1, '백승원', '010-1234-1234');
insert into TB_PUBLISHER
values (2, '백승원2', '010-1224-1234');
insert into TB_PUBLISHER
values (3, '백승원3', '010-1244-1234');
insert into TB_PUBLISHER
values (4, '백승원4', '010-1254-1234');
insert into TB_PUBLISHER
values (5, '백승원5', '010-1264-1234');

select * from TB_PUBLISHER;

-- 2. 도서들에 대한 데이터를 담기 위한 도서 테이블(TB_BOOK)
-- 컬럼 : BK_NO (도서번호) - 기본키 (BOOK_PK)
--        BK_TITLE (도서명) - NOT NULL (BOOK__NN_TITLE)
--        BK_AUTHOR (저자명) - NOT NULL (BOOK__NN_AUTHOR)
--        BK_PRICE (가격) - 제약조건 없음
--        BK_PUB_NO (출판사 번호) - 외래키 (BOOK_FK), TB_PUBLISHER 테이블 참조
--                                 이때 참조하고 있는 부모데이터 삭제 시 자식데이터도 삭제되도록 옵션 지정
-- 샘플 5개 정도 생성


drop table TB_BOOK cascade constraint;

create table TB_BOOK (
    BK_NO number constraint BOOK_PK primary key,
    BK_TITLE varchar2(30) constraint BOOK_NN_TITLE not null,
    BK_AUTHOR varchar2(30) constraint BOOK_NN_AUTHOR not null,
    BK_PRICE number ,
    BK_PUB_NO  number REFERENCES TB_PUBLISHER(PUB_NO)  ON DELETE CASCADE
    );

select * from TB_BOOK;

insert into TB_BOOK
values (1, '해리포터1', '캐롤', 3000, 1 );

insert into TB_BOOK
values (2, '해리포터2', '캐롤', 4000, 1 );

insert into TB_BOOK
values (3, '해리포터3', '캐롤', 3500, 2 );

insert into TB_BOOK
values (4, '해리포터4', '캐롤', 3200, 2 );

insert into TB_BOOK
values (5, '해리포터5', '캐롤', 4100, 3 );

COMMENT ON COLUMN TB_BOOK.BK_NO IS '도서번호';
COMMENT ON COLUMN TB_BOOK.BK_TITLE IS '도서명';
COMMENT ON COLUMN TB_BOOK.BK_AUTHOR IS '저자명';
COMMENT ON COLUMN TB_BOOK.BK_PRICE IS '가격';
COMMENT ON COLUMN TB_BOOK.BK_PUB_NO IS '출판사 번호';


-- 3. 회원에 대한 데이터를 담기 위한 회원 테이블(TB_MEMBER)
-- 컬럼 : MEMBER_NO (회원번호) - 기본키 (MEMBER_PK)
--        MEMBER_ID (아이디) - 중복금지 (MEMBER_UQ_ID)
--        MEMBER_PWD (비밀번호) - NOT NULL (MEMBER_NN_PWD)
--        MEMBER_NAME (회원명) - NOT NULL (MEMBER_NN_NAME)
--        GENDER (성별) - M 또는 F로 제한 (MEMBER_CK_GEN)
--        ADDRESS (주소) - 제약조건 없음
--        PHONE (연락처) - 제약조건 없음
--        STATUS (탈퇴여부) - 기본값 N, N 또는 Y만 허용 (MEMBER_CK_STA)
--        ENROLL_DATE (가입일) - 기본값 SYSDATE, NOT NULL (MEMBER_NN_EN)

-- 샘플 5개 정도 생성

drop table TB_MEMBER cascade constraint;

create table TB_MEMBER (
        MEMBER_NO number    constraint MEMBER_PK primary key,
        MEMBER_ID char(20)      constraint MEMBER_UQ_ID not null unique,
        MEMBER_PWD VARCHAR2(50)     constraint MEMBER_NN_PWD not null,
        MEMBER_NAME VARCHAR2(50)    constraint MEMBER_NN_NAME not null,
        GENDER char(3)      constraint MEMBER_CK_GEN check(GENDER in ('M','F')),
        ADDRESS varchar(30),
        PHONE varchar2(13),
        STATUS char(1)      default 'N' constraint MEMBER_CK_STA  check(STATUS in ('N','Y')),
        ENROLL_DATE date    default SYSDATE not null
 );
        
select * from tb_member;

insert into TB_MEMBER values(200, 'USER01', 'PASS01', '최지원', 'M', NULL, NULL, DEFAULT, DEFAULT);
insert into TB_MEMBER values(201, 'USER02', 'PASS01', '최지원1', 'M', NULL, NULL, DEFAULT, DEFAULT);
insert into TB_MEMBER values(202, 'USER03', 'PASS01', '최지원2', 'M', NULL, NULL, DEFAULT, DEFAULT);
insert into TB_MEMBER values(203, 'USER04', 'PASS01', '최지원3', 'M', NULL, NULL, DEFAULT, DEFAULT);
insert into TB_MEMBER values(204, 'USER05', 'PASS01', '최지원4', 'M', NULL, NULL, DEFAULT, DEFAULT);


-- 4. 어떤 회원이 어떤 도서를 대여했는지에 대한 대여목록 테이블(TB_RENT)
-- 컬럼 : RENT_NO (대여번호) - 기본키 (RENT_PK)
--        RENT_MEM_NO (대여회원번호) - 외래키 (RENT_FK_MEM), TB_MEMBER 참조
--                                     부모 데이터 삭제 시 자식데이터 값이 NULL이 되도록 지정
--        RENT_BOOK_NO (대여도서번호) - 외래키 (RENT_FK_BOOK), TB_BOOK 참조
--                                      부모 데이터 삭제 시 자식데이터 값이 NULL이 되도록 지정
--        RENT_DATE (대여일) - 기본값 SYSDATE

-- 샘플 3개 정도 생성
drop table TM_RENT;

    create table TB_RENT(
        RENT_NO number              primary key,
        RENT_MEM_NO number,
        RENT_BOOK_NO number,     
        RENT_DATE date               default SYSDATE,
        CONSTRAINT RENT_FK_MEM FOREIGN KEY(RENT_MEM_NO) REFERENCES TB_MEMBER ON DELETE SET NULL,
        CONSTRAINT RENT_FK_BOOK FOREIGN KEY(RENT_BOOK_NO) REFERENCES TB_BOOK ON DELETE SET NULL
    );

select * from TB_RENT;


-- 대여목록 조회
-- TB_RENT, TB_MEMBER, TB_BOOK 테이블을 JOIN하여 대여 정보를 조회
select * from TB_PUBLISHER
left join TB_BOOK on (BK_PUB_NO = PUB_NO);

select * from TB_BOOK
left join TB_PUBLISHER on (BK_PUB_NO = PUB_NO);




