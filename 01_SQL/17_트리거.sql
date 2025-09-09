/*
    <트리거>
    특정 테이블에 대해 INSERT, UPDATE, DELETE와 같은 DML 이벤트가 발생했을떄
    자동으로 실행되는 PL/SQL코드 블록
    
    
  ex) 
  -회원 탈퇴시 기존의 회원테이블에 데이터를 delete하기 전에 항상 탈퇴한 회원들을
  저장하는 테이블에 INSERT 시켜줘야한다.
  - 신고횟수가 일정 수를 넘었을  묵시적으로 대아 회원을 블랙리스트 목록에 추가해야할 떄.
  
  트리거 특징
  - 사용자가 명시적으로 실행하지 않아도 자동 실행됨.
  - 데이터 무결성 , 로깅, 자동처리등에 유용.
  - 테이블 단위로 작성되며, 트리거 대상은 테이블.
  
  트리거 분류
  *시점(언제 실행되냐?)
  - BEFOR TRIGGER : 내가 지정한 테이블에 DML이벤트가 실행되기 전에 동작
  - AFTER TRIGGER : 내가 지정한 테이블에 DML이벤트가 실행된 직후에 동작
  
  * 적용대상(어디에 적용하는가?)
  - 문장 트리거 : 이벤트가 발생한 SQL문에 대해 딱 한번만 트리거 실행(FOR EACH ROW 없음)
  - 행 트리거 : 이벤트가 적용된 각 행마다 실행(FOR EACH ROW 필요)
  *행 트리거에서는 변경 전/후 데이터를 참조 가능
        - :OLD  = 기존행데이터
        - :NEW = 새로 들어오는 데이터   
        
        * [트리거 생성 표현식]
        create [or replcae] trigger 트리거명
        before | after   insert | update | delete
        on 테이블명 
        [FRO EACH ROW] -- 행트리거일 경우 표시
        [DECLARE 변수선언]
        Begin 
            실행할 내용
        [EXCEPTION. . .] -- 예외처리가능
        END;
        /
        
*/ 

set SERVERoutput on;

-- EMPLOYEE테이블에 새로운 행이 추가될떄마다 자동으로 '신입사원님 안녕하세요' 출력
     create or replace trigger trg_01
     after insert 
     on employee
     begin
        dbms_output.put_line('신입사원님 안녕하세요.');
     end;
     /
    
insert into employee(emp_id, emp_name, emp_no, job_code)
values(303, '김지만', '1213411-222222', 'J7');
------------------------------------------------------------------------------------

--입출고에 대한 데이터 기록(insert)될떄마다 해당 상품에 대한 재고수량을 매번 수정(UPDATE)
-- 상품테이블(재고), 입출고기록테이블

--1. 상품에 대한 데이터를 보관할 상품 테이블(TB_PRODUCT)
create table tb_product(
    pcode number primary key, --상품번호
    pname varchar2(30) not null, --상품명
    brand varchar2(30) not null, -- 제조사
    price Number, -- 가격
    stock number default 0 --재고
);

create sequence seq_pcode
start with 200
increment by 5;

insert into tb_product values (seq_pcode.nextval, '겔럭시s25', '삼성', 1500000, default);
insert into tb_product values (seq_pcode.nextval, '아이폰16', '애플', 1300000, default);
insert into tb_product values (seq_pcode.nextval, '대륙폰', '샤오미', 9900000, default);

--2. 상품 입출고 상세 이력 테이블 생성(TB_PRODETAIL)
--어떤 상품이 어떤 날짜에 몇개가 입/출고 되는지 기록
create table TB_PRODETAIL(
    detail_id number primary key, --이력번호
    pcode number references tb_product, --상품번호
    pdate date not null,       --입출고날짜
    amount number not null, --입출고 수량
    status char(3) check(status in('in','out'))
);

create sequence seq_decode;

insert into TB_PRODETAIL
VALUES(SEQ_DECODE.NEXTVAL, 200, SYSDATE, 10, 'in');

update tb_product
set stock = stock + 10
where pcode = 200;

commit;

insert into tb_prodetail
values(seq_decode.nextval, 205, sysdate , 20, 'in');

--205번 상품의 재고수량이 20증가
update tb_product
set stock = stock + 20
where pcode = 200;

--tb_prodetail테이블에 INSERT이벤트 발생시
--tb_product테이블에 매번 자동으로 재고수량을 UPDATE하는 트리거

/*
    --상품이 입고(IN) -> 해당 사품을 찾아서 재고수량 증가 UPDATE
    UPDATE TB_PRODUCT
    SET STOCK = STOCK + (Insert된 자료의 amount)
    WHERE PCODE = 205;
    
    -- 상품이 출고 (out) -> 해당 상품을 찾아서 재고수량 감소 update
    update tb_product
    set stock = stock - (insert된 자료의 amount)
    where pcode = (insert된 자료의 pcode);
*/
select * from tb_product;

create or replace trigger trg_02
after insert
on TB_PRODETAIL
FOR EACH ROW
BEGIN
 -- 실행할 문장
    if(:NEW.STATUS = 'in')
    then update tb_product
    set stock = stock + :new.amount
    where pcode = :new.pcode;
    else
        update tb_product
        set stock = stock - :new.amount
        where pcode = :new.pcode;
    end if;
 END;
 /
 
 
 --210번 상품이 오늘날짜로 7개 입고
 insert into tb_prodetail
 values (SEQ_DECODE.NEXTVAL, 210, sysdate, 7, 'in');
 
 --205번 상품이 오늘날짜로 5새 출고
  insert into tb_prodetail
 values (SEQ_DECODE.NEXTVAL, 205, sysdate, 4, 'on');
 
 