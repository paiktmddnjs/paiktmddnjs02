/*
    <PL/SQL>
    오라클 DBMS에서 사용하는 절차적 SQL 확장 언어다.
    일반 SQL의 단점을 보완해서 변수의 정의, 조건(IF), 반복(FOR, WHILE)등을 지원하여 다수의
    SQL문을 한번에 실행할 수 있음.
    PL/SQL은 블록구조를 사용함.
    
    
    PL/SQL 구조
    DECLARE -- (선택) 선언부 : 변수, 상수등을 선언
    BEGIN -- 실행부 : SQL문 또는 제어문등의 로직을 기술
    EXCEPTION  -- (선택)예외처리부 : 오류 발생시 처리 
    END;          -- PL/SQL의 마지막에 기술
*/

-- 출력을 활성화
set SERVEROUTPUT ON;


BEGIN
    DBMS_OUTPUT.PUT_LINE('HELLO ORACLE');
END;
/

-----------------------------------------------------------------
/*
        1. DECLARE 선언부
        변수및 상수를 선언하는 공간
        일반타입변수, 래퍼런스타입변수, ROW타입변수
        
      1_1)일반타입 변수 선언 및 초기화  
      DECLARE
                변수명 [CONSTANT] 자료형 [:= 초기값]
*/

DECLARE
  EID NUMBER;
  ENAME VARCHAR2(20);
  PI constant NUMBER := 3.14;
BEGIN
    EID := 800;
    ENAME := '최지원';
    
    DBMS_OUTPUT.PUT_LINE('EID : ' || EID);
    DBMS_OUTPUT.PUT_LINE('ENAE : ' || ENAME);
    DBMS_OUTPUT.PUT_LINE('PI : ' || PI);
END;
/




DECLARE
  EID NUMBER;
  ENAME VARCHAR2(20);
  PI constant NUMBER := 3.14;
BEGIN
    EID := &번호;
    ENAME := '&이름';
    
    DBMS_OUTPUT.PUT_LINE('EID : ' || EID);
    DBMS_OUTPUT.PUT_LINE('ENAME : ' || ENAME);
    DBMS_OUTPUT.PUT_LINE('PI : ' || PI);
END;
/

-------------------------------------------------------------------------------------------
/*
  1_2) 래퍼런스 타입 변수 : 어떤 테이블의 어떤 컬럼의 데이터타입을 참조해서 사용할지를 정하는 방식
*/


DECLARE
  EID EMPLOYEE.EMP_ID%TYPE;
  ENAME EMPLOYEE.EMP_NAME%TYPE;
  SAL EMPLOYEE.SALARY%TYPE := 3.14;
BEGIN
--    EID := 800;
--    ENAME := '최지원';
--    SAL := 1000000;
    
    SELECT EMP_ID, EMP_NAME, SALARY
    INTO EID, ENAME, SAL
    FROM EMPLOYEE
    WHERE EMP_ID = &사번;
    
    DBMS_OUTPUT.PUT_LINE('EID : ' || EID);
    DBMS_OUTPUT.PUT_LINE('ENAE : ' || ENAME);
    DBMS_OUTPUT.PUT_LINE('SAL : ' || SAL);
END;
/

---------------------------------------------------------------------------------------

/*
    레퍼런스타입 변수로 EID, ENAME, SAL, DTITLE을 선언하고
    각 자료형 EMPLYOEE(EMP_ID, EMP_NAME, JOB_CODE, SALARY), DEPARTMENT(DEPR_TITLE)을 참조하고
    사용자가 입력한 사번의 사번, 사원명, 직급코드, 급여, 부서명 조회 후 각 변수에 담아서 출력
*/

declare 
    eid employee.emp_id%type;
    ename employee.emp_name%type;
    jname employee.job_code%type;
    sal employee.salary%type;
    dtitle department.dept_title%type;

begin
    select EMP_ID, EMP_NAME, JOB_CODE, SALARY , DEPT_TITLE
    into eid, ename, jname, sal, dtitle
    from employee
    join department on(DEPT_CODE = DEPT_ID)
    where emp_id = &사번;
    
        
    DBMS_OUTPUT.PUT_LINE('EID : ' || EID);
    DBMS_OUTPUT.PUT_LINE('ENAME : ' || ENAME);
    DBMS_OUTPUT.PUT_LINE('jname : ' || jname);
    DBMS_OUTPUT.PUT_LINE('SAL : ' || SAL);
    DBMS_OUTPUT.PUT_LINE('dtitle : ' || dtitle); 
end;
    
------------------------------------------------------------------------------

/* 
    1_3) ROW타입 변수 선언
    --테이블의 한 행에 대한 모든 컬럼값을 한번에 담을 수 있는 변수
    변수명 테이블명%ROWTYPE
*/

declare 
    e employee%rowtype;
begin
    select * 
    into e
    from employee
    where emp_id = &사번;
    
   DBMS_OUTPUT.PUT_LINE(E.EMP_ID || ', ' || E.EMP_NAME || ', ' || E.EMP_no || ', ' || nvl(E.BONUS,1));
end;
/

select * from employee where emp_id = 210;
---------------------------------------------------------------------------
/*
    2) BEGIN 실행부
    <조건문>
    1) 단일 IF(IF를 단독으로 사용할 때)
    IF 조건식 THEN 
        실행내용 
        END IF;
*/

//입력받은 사번에 해당하는 사원의 사번, 사원명, 직급코드, 보너스 조회
//+ 보너스를 받지않는 사원은 보너스를 지급받지 않는 사원입니다.
// 보너스를 받는 사원은 보너스 : XXX 출력

declare 
    eid employee.emp_id%type;
    ename employee.emp_name%type;
    jname employee.job_code%type;
    sal employee.salary%type;
    bonus employee.bonus%type;

begin
    select EMP_ID, EMP_NAME, JOB_CODE, SALARY , nvl(bonus, 0)
    into eid, ename, jname, sal, bonus
    from employee
    join department on(DEPT_CODE = DEPT_ID)
    where emp_id = &사번;
    
        
    DBMS_OUTPUT.PUT_LINE('사번 : ' || EID);
    DBMS_OUTPUT.PUT_LINE('이름 : ' || ENAME);
    DBMS_OUTPUT.PUT_LINE('급여 : ' || SAL);

    if bonus = 0
        then dbms_output.put_line('보너스를 지급받지 않는 사원입니다.');
        end if;
        
    if bonus != 0
        then dbms_output.put_line('보너스 : ' || bonus);
    end if;
        
end;
/

/*
    IF-ELSE조건식
    
    IF 조건식
        THEN 실행내용
    ELSE 
        실행내용 
    END IF;
*/

--래퍼런스 변수 (EID, ENAME, DTITLE, NCODE)를 생성하고
--각 테이블에서 EMP_ID, EMP_NAME , DEPT_TITLE, NATIONAL_CODE를 참조해라
--일반타입변수 TEAM을 문자열 타입으로 생성하고 사용자가 입력한 사원정보를 가져와서
--사번, 이름 ,부서명, 근무국가코드 조회 후에 각 변수에 대입.
--NCODE값이 KO일 경우 -> TEAM = 국내팀
--NCODE값이 KO가 아닐경우 -> TEAM = 해외팀 대입
--사번, 이름, 부서명, 소속(TEAM)을 출력

declare
    eid employee.emp_id%type;
    ename employee.emp_name%type;
    dtitle department.dept_title%TYPE;
    ncode location.national_code%type;
    team  VARCHAR2(20);
    

begin
    select EMP_ID, EMP_NAME, dept_title, national_code
    into eid, ename, dtitle, ncode
    from employee
    join department on(DEPT_CODE = DEPT_ID)
    join location on(location_id= local_code)
    where emp_id = &사번;

    if ncode = 'KO'
        then TEAM := '국내팀';
    
    else
         TEAM := '해외팀';
    end if;
        
            
    DBMS_OUTPUT.PUT_LINE('사번 : ' || EID);
    DBMS_OUTPUT.PUT_LINE('이름 : ' || ENAME);
    DBMS_OUTPUT.PUT_LINE('부서명: ' || dtitle);
    DBMS_OUTPUT.PUT_LINE('근무국가코드: ' || ncode);
    DBMS_OUTPUT.PUT_LINE('소속팀 : ' || team);
    
end;
/

--3) IF 조건식
--      THEN 실행내용
--   ELSE IF 조건식2
--      THEN 실행내용
--   ...
--  [ELSE 실행내용]
-- END; /

declare 
    score number;
    grade varchar2(1);
begin
    score := &점수;
    
    IF SCORE >= 90
        then grade := 'A';
    ELSIF SCORE >= 80
        then grade := 'B';
    ELSIF SCORE >= 60
        then GRADE := 'D';
    else
        grade := 'F';
    END IF;

    DBMS_OUTPUT.PUT_LINE('당신의 점수는 ' || score || '점 이며, 학점은 : ' || grade || '학점입니다.');

end;
/

------------------------------------------------------------------------------------
/*
        <반복문>
        1) BASIC LOOP문
        
        LOOP
            반복하고싶은 실행문
            *EXIT WHEN 탈출조건
        
        END LOOP;
        
        *탈출조건은 조건식과 함께 EXIT; 구문을 사용하거나
        1) IF 조건식 THEN EXIT; END IF;
        2) EXIT WHEN 조건식;

*/


/*
declare 
    number := 0;
begin
    loop
    i := i + 1;
    dbms_output.put_line(i);
    exit when i = 10;
    end loop;
end;
/
*/

declare 
  i number := 0;
begin
    loop
    i := i + 1;
    dbms_output.put_line(i);
    if i = 10
      then exit;
      end if;
    end loop;
end;
/

----------------------------------------------------------------------
/* 
    2) FOR LOO문(획수가 정해진 반복)
    [표현식]
    for 변수 in [reverse] 초기값. . . . 최종값
    loop 
        반복할 코드
        end loop;
*/
-- i에서 1부터 10을 부여해서 각각 반복문내의 코드를 실행함.
-- reverse를 사용하면 역순으로 부여한다!.(ex. 10 ,9 ,8, 7 .....)
begin
    --for i in 1..10
   for i in reverse 1.. 10
    loop
        dbms_output.put_line(i);
        end loop;
    end;
    /
    
drop table test;

create table test (
    tno number primary key,
    tdate date
    );
    
    create sequence seq_tno;
    
    begin
        for i in 1..100
        loop
            insert into test values(seq_tno.nextval, sysdate + i);
        end loop;
    end;
    /
    
    
    select * from test;
    
------------------------------------------------------------------
    
/*

    while loop문
    
    [표현식]
    while 반복문이 수행될 조건
    loop 
        반복할 명령어
    end loop;
*/

declare 
   i number := 0;
begin 
    while i < 10
    loop
        dbms_output.put_line(i);
        i := i +1; --탈출조건방향의 증감식
        end loop;
end;
/

-----------------------------------------------------------------------------
/* 
    3. 예외처리부
    예외(exception) : 실행중 발생하는 오류
  
    EXCEPTION 
        WHEN 예외명1 THEN 처리구문1;
        WHEN 예외명2 THEN 처리구문2;
         . . .
        *시스템 예외(오라클이 미리 설정해둔 에외)
        -NO_DATA_FOUND : SELECT한 결과가 한행도 없을때
        -TOO_MANT_ROWS : SELECT한 결과가 여러행일 경우
        -ZERO_DIVIDE : 0으로 나눌경우
        -DUP_VAL_ON_INDEX : UNIQUE제약조건 위배
        . . .
*/

-- 사용자가 입력한 수로 10을 나눗셈한 결과를 출력
declare 
    result number;
begin
    result := 10/&숫자;
    dbms_output.put_line('결과 : ' || result);
exception
  --  when zero_divide then dbms_output.put_line('나누기 연산자는 0으로 나눌 수 없습니다');    
    when others then dbms_output.put_line('예외가 발생하였습니다');
 end;
/

declare 
 i number;
 begin 
    update employee
    set emp_id = &변경할사번
    where emp_name = '노옹철';
exception
    when zero_divide then dbms_output.put_line('나누기 연산자는 0으로 나눌 수 없습니다');    
    when dup_val_on_index then dbms_output.put_line('이미 존재하는 사원번호입니다. ');
end;
/

