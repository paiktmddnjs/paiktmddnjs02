
/*
    <VIEW 뷰> 

    자주 사용하는 SELECT문을 하나의 가상 테이블처럼 지정해 놓은 객체.
    실제 데이터를 저장하지 않고, 정의된 SELECT문을 실행해서 데이터를 조회.
    복잡한 조인쿼리를 매번 작성하지않고 간단하게 재사용할 수 있음.
    
*/

-- 한국에서 근무하는 사원들의 사번, 이름, 부서명 , 급여, 근무국가 조회
SELECT EMP_ID, EMP_NAME, DEPT_TITLE, SALARY, NATIONAL_NAME
FROM EMPLOYEE
JOIN DEPARTMENT ON(DEPT_CODE = DEPT_ID)
JOIN LOCATION ON(LOCATION_ID = LOCAL_CODE)
JOIN NATIONAL USING(NATIONAL_CODE)
WHERE NATIONAL_NAME = '한국';

-- 러시아에서 근무하는 사원들의 사번 ,이름, 부서명, 급여, 근무국가 조회
SELECT EMP_ID, EMP_NAME, DEPT_TITLE, SALARY, NATIONAL_NAME
FROM EMPLOYEE
JOIN DEPARTMENT ON(DEPT_CODE = DEPT_ID)
JOIN LOCATION ON(LOCATION_ID = LOCAL_CODE)
JOIN NATIONAL USING(NATIONAL_CODE)
WHERE NATIONAL_NAME = '러시아';

/* 
    1. VIEW 생성삽ㅇ법
    
    [표현식]
    CREATE VIEW 뷰명
    AS 서브쿼리 

*/
GRANT CREATE VIEW TO C##SERVER;


CREATE VIEW vw_employee
as (SELECT EMP_ID, EMP_NAME, DEPT_TITLE, SALARY, NATIONAL_NAME
FROM EMPLOYEE
JOIN DEPARTMENT ON(DEPT_CODE = DEPT_ID)
JOIN LOCATION ON(LOCATION_ID = LOCAL_CODE)
JOIN NATIONAL USING(NATIONAL_CODE));



-- 인라인뷰로 호출
select * 
FROM (SELECT EMP_ID, EMP_NAME, DEPT_TITLE, SALARY, NATIONAL_NAME
FROM EMPLOYEE
JOIN DEPARTMENT ON(DEPT_CODE = DEPT_ID)
JOIN LOCATION ON(LOCATION_ID = LOCAL_CODE)
JOIN NATIONAL USING(NATIONAL_CODE)); 

-- 뷰 호출
-- 실제 실행되는 것은 서브쿼리(인라인뷰 형태)로 실행된다.
select * 
from vm_employee;


--한국에서 근무하는 사원들의 사번, 이름, 부서명, 급여, 근무국가 조회
select * 
from VM_EMPLOYEE
where national_name ='한국';


--일본에서 근무하는 사원들의 사번, 이름,  부서명, 급여, 근무국가 조회
select * 
from VM_EMPLOYEE
where national_name ='일본';


-- CREATE OR REPLACE VIEW 뷰명
-- VIEW가 없을 때는 생성 , 이미 존재한다면 수정할 수 있음.

create view vm_employee
as (select emp_id, emp_name, dept_title, salary, national_name, bonus
    from employee
    join department on (dept_code = dept_id)
    join location on(location_id = local_code)
    join national using(national_code));
    
------------------------------------------------------------------------------------------------
    
 /*
        뷰 컬럼에 연산식,함수식이 있는 경우 무조건 별칭을 지정해야 함.
*/

create or replace view VM_EMP_JOB
as (select emp_id, emp_name, job_name,
                decode(substr(emp_no, 8, 1), '1', '남', '2', '여') as "GENDER",
                EXTRACT(YEAR FROM SYSDATE) - EXTRACT(YEAR FROM HIRE_DATE) as "SERVICEYEAR"
                FROM employee
                JOIN JOB using(job_code));
                
                
                select * from vm_emp_job;
                
                
select * 
from vm_emp_job
where SERVICEYEAR >= 20;

DROP VIEW VM_EMP_JOB;


-------------------------------------------------------------------------------------------------------------------------

-- 생성된 뷰를 통해서 DML(INSERT, UPDATE, DELETE)사용가능함.
-- 뷰를 통해서 조작하면 실제 데이터가 담겨있는 테이블에 반영됨.
create or replace view VM_JOB
as (select jo_code, job_name
        from job);
        
        
select * from VM_JOB;  -- 가상의 논리 테이블 (실제 데이터가 저장되어있지 않음)
select * from job;

insert into vm_job values('J8', '인턴');
        
update vm_job
set job_name = '알바'
where job_code = 'J8';

/* 

DML 명령어 사용이 불가한 경우
1) 뷰에 없는 컬럼을 조작
2) 뷰에 정의되어있지 않은 컬럼 중에 NO NULL제약조건이 있는 컬럼이 있는 경우
3) 산술/함수식을 사용한 경우
4) 그룹함수나 GROUP BY절을 포함한 경우
5) DISTICT 구문이 포함된 경우
6) JOIN을 이용해서 다중테이블을 지전한 경우

    대부분 뷰는 조회를 목적으로 사용한다.

*/


-------------------------------------------------------------------------------------------

/* 
    VIEW 생성 옵션
    
    [상세표현식]
    CREATE [OR REPLCAE [FORCE | NOFORCE] VIEW 뷰명
    as 서브쿼리
    [with check option]
    [with read only]
    
    
    FORCE | NOFORCE
    > FORCE : 뷰 정의시 참조 테이블이 없어도 뷰를 생성 가능하게 함.
    > NOFORCE : 서브쿼리에 기술된 테이블 존재할 때만 뷰 생성 가능.(기본값)
    
    > with check option : 뷰의 WHERE 조건을 강제하여, 조건에 맞는 데이터만 수입/수정 가능하게 함.
    > with read only : 뷰에 대해서 조회만 가능하도록.

*/

-- 서브쿼리에 기술된 테이블이 존재하지 않아도 뷰는 우선 생성된다.
    create or replace FORCE view VW_EMP
    as (select tcode, tname, tcontent
    from TT);
    
    drop view vw_emp;
    
    select * from vw_emp;
    
create table TT(
    tcode number,
    tname varchar2(20),
    tcontent varchar2(30),
    );

-- VIEW CHECK OPTION
CREATE OR REPLACE VIEW VM_EMP
AS (SELECT * 
        FROM EMPLOYEE
        WHERE SALARY >= 3000000)
    with check option;
    
-- 뷰의 조건 안에서 동작하도록 강제함.   
update VM_EMP
set salary = 200000
where emp_id = 200;


-- with read only : 뷰는 읽기 전용으로 사용.
create or replace view vm_emp
as (select * 
    from employee
    where bonus is not null)
    with read only;
    
    select * from vm_emp;
    
    delete
    from vm_emp
    where emp_id = 200;
    
        
        
SELECT * FROM VM_EMP;

