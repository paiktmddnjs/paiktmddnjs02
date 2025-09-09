/* 

 <시퀀스 SEQUENCE>
 자동으로 숫자를 발생시켜주는 역할을 하는 객체.

 주로 기본키로 사용되는 회원번호 , 사원번호, 게시글 번호, 택배운송장번호... 등에 활용됨.
 시퀀스를 사용하면 중복 없는 숫자값을 편리하게 관리할 수 있음.
 
 */
 
 /*
     1.시퀀스 객체 생성
     
     [표현식]
     CREATE SEQUENCE 시퀀스명
     [START WITH 시작숫자] -> 처음 발생시킬 시작값을 지정(기본값 1)
     [INCREMENT BY 증가값] -> 증가값을 지정할 수 있음(기본값 1)
     [MAXVALUES 최대값] -> 최대값 지정(기본값 매우큼)
     [MINVALUE 최소값] -> 최소값 지정(기본값 1)
     [CYCLE | NOCYCLE] -> 순환여부 (NOCYCLE)
     [CACHE | NOCACHE] -> 캐시메모리 사용 여부
     
     *캐시메모리 : 미리 일정량의 값들을 생성해서 메모리에 준비 -> 속도 향상
     
     예: CACHE 20 -> 시퀀스를 미리 20개 만들어두고 필요할 때 꺼내 씀

*/

CREATE SEQUENCE SEQ_TEST;

-- 현재 계정이 소유한 시퀀스들의 목록 확인
select * from user_sequences;

create sequence seq_empno
start with 300
increment by 5
maxvalue 310
nocycle
nocache;

/*
    2. 시퀀스 사용
    시퀀스명.NEXTVAL : 다음 숫자 발생(INCREMENT 만큼 증가)
    
    시퀀스명.CURRVAL : 가장 최근 생성된 값
    CURRVAL는 최초 사용시 오류 발생 -> NEXTVAL를 한번이라도 호출해야 사용가능

*/

select * from USER_SEQUENCES;


select SEQ_EMPNO.CURRVAL FROM DUAL;

select SEQ_EMPNO.NEXTVAL FROM DUAL; -- 300

select SEQ_EMPNO.CURRVAL FROM DUAL;

select SEQ_EMPNO.NEXTVAL FROM DUAL; -- 305

select SEQ_EMPNO.NEXTVAL FROM DUAL; -- 310


/* 
    
    3. 시퀀스 구조 변경
    
    ALTER SEQENCE 시퀀스명
    [ INCREMENT BY 증가값] -> 증가값을 지정할 수 있음(기본값 1)
    [ MAXVALUE 최대값] -> 최대값 지정(기본값 매우큼)
    [ MINVALUE 최소값] -> 최고값 지정( 기본값 1)
    [ CYCLE | NOCYCLE] -> 순환여부
    
    

*/


alter sequence seq_empno
increment by 10
maxvalue 400;

select * from user_sequences;
insert into employee
values(seq_empno.nextval, '최지구',  '701011-1234567', 'J7');



insert into employee (
    emp_id,
    emp_name,
    emp_no,
    job_code
    ) values (
    seq_empno.nextval, 
    '최지열',  
    '701011-1234567', 
    'J7'
);

drop sequence seq_test;
