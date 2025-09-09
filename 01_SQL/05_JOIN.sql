/* 

    <JOIN>
    두개 이상의 테이블에서 데이터를 조회하고자할 때 사용되는 구문
    조회 결과는 하나의 결과(RESULT SET)을 반환한다.
    
    관계형 데이터베이스에서는 최소한의 데이터를 각각의 테이블에 담고 있음
    (무작정 다 조회해 오는 것이 아니라 각 테이블간 연결고리(외래키)를 통해 데이터를 매칭시켜 조회)
    
    JOIN은 "오라클 전용구문" "ANSI 구문" 으로 나뉨
*/



-- 전체 사원들의 사번, 사원명, 부서코드, 부서명
select emp_id, emp_name, dept_code 
from employee;

select dept_id, dept_title
from department;

/* 
    1. 등가조인(EQUAL JOIN) / 내부조인(INNER JOIN)
    연결시키는 컬럼의 값이 일치하는 행들만 조회(일치하는 값이 없는 행은 조회 제외)
      
*/

--> 오라클 전용구문
--- FROM절에 조회하고자하는 테이블을 나열(, 구분)
--- where절에 매칭시킬 컬럼에 대한 조건을 제시
select emp_id, emp_name, dept_code , dept_title
from employee, department
where dept_code = dept_id;

---> ANSI 구문
-- FROM절에 기준이 되는 테이블 하나만 기술한다.
-- JOIN절에 같이 조인하고자하는 테이블을 기술 + 매칭시킬 컬럼에 대한 조건
-- [INNER] JOIN [USING/ON]

--1.연결할 두 컬럼명이 다른 경우 JOIN ON을 사용해서 연결할 컬럼명을 명시적으로 연결
select emp_id, emp_name, dept_code , dept_title
from employee
join department on (dept_code = dept_id);

--2. 연결할 두 컬럼명이 동일한 경우
--전체 사원들의 사번, 사원명, 직급코드, 직급명
select emp_id, emp_name, job_code, job_name
from employee 
--join job j on (e.job_code = j.job_code); 
join job using(job_code);

-- 직급이 대리인 사원의 사번, 사원명 , 직급명, 급여조회
select emp_id , emp_name, job_name, salary
from employee
join job using(job_code)
where job_name = '대리';

--------------------------------실습--------------------------------------
select * from location;

--1 부서가 인사관리부인 사원들의 사번, 이름, 보너스 조회
select emp_id, emp_name, bonus from employee join department on (dept_code = dept_id) 
where dept_title = '인사관리부';
--2 부서와 지역테이블을 참고하여 전체 부서의 부서코드 , 부서명, 지역코드, 지역명 조회
select dept_id, dept_title, local_code , local_name
from department
join location on (location_id = local_code);
--3. 보너스를 받는 사원들의 사번, 사원명, 보너스, 부서명 조회
select emp_id, emp_name, bonus, dept_title 
from employee 
join department on (dept_code = dept_id) 
where bonus is not null;
--4. 부서가 총무부가 아닌 사원들의 사원명, 급여 조회
select emp_name, salary , dept_title 
from employee 
join department on (dept_code = dept_id)
where dept_title != '총무부'; 


-----------------------------------------------------------------------------------------------

/*
    2. 외부조인(OUTER JOIN) / 포괄조인
    두 테이블간의 JOIN시 일치하지 않는 행도 포함시켜 조회 가능
    단, 반드시 LEFT/RIGHT를 지정해야된다.(어떤 테이블을 기준으로 할것인가)
*/
-- 외부조인과 비교할만한 내부조인
--사원명 , 부서명, 급여, 연봉
--부서배치를 받지않는 2명의 사원정보는 어떻게 되는가?
select emp_name, dept_title, salary, salary * 12
from employee
join department on (dept_code = dept_id);



--1) LEFT [OUTER] JOIN : 두 테이블 중 왼편에 기술된 테이블을 기준으로 JOIN
select emp_name, dept_title, salary, salary * 12
from employee
left join department on (dept_code = dept_id);

--오라클 구문
select emp_name, dept_title, salary, salary * 12
from employee, department
where dept_code = dept_id(+);

select * from employee;

--1) RIGHT [OUTER] JOIN : 두 테이블 중 오른편에 기술된 테이블을 기준으로 JOIN
select emp_name , dept_title, salary, salary * 12
from employee
right join department on (dept_code = dept_id);

--오라클 구문
select emp_name, dept_title, salary, salary * 12
from employee, department
where dept_code(+) = dept_id;

-- FULL [outer] JOIN : 두 테이블이 가진 모든행을 조회할 수 있다.

select emp_name , dept_title, salary, salary * 12
from employee
full join department on (dept_code = dept_id);


/*
    3. 비등가 조인
    매칭시킬 컬럼에 대한 조건 작성시 '='을 사용하지 않는 조인문
    
    범위(수치적 범위, 기간적 범위)를 기반으로 조인을 구현할 때 사용
    
*/

--사원명 , 급여, 급여레벨
select emp_name ,salary , sal_level
from employee
join sal_grade on (salary >= MIN_SAL AND salary <= max_sal);

/*
    4, 자체조인 (SEFT JOIN)
    같은 테이블을 다시한번 조인하는 경우
    - 하나의 테이블에서 서로 다른 두개의 행을 비교해야하는 경우 사용
    - 도일한 테이블을 조인하는 것이기 떄문에 별칭을 사용해서 구분해야한다.

*/

-- 전체 사원의 사원사번, 사원명, 사원부서코드 - EMPLOYEE E
--                   사수사번, 사수명, 사수부서코드 - EMPLOYEE M
select E.emp_id , E.emp_name, E.dept_code,
         M.emp_id, M.emp_name, M.dept_code
        from employee E
        left join employee M on (E.manager_id = M.emp_id);

/* 
        <다중조인>
        2개 이상의 테이블을 가지고 JOIN할 수 있음.
        
*/
-- 사번, 사원명, 부서명, 직급명
select emp_id, emp_name , dept_title, job_name
from employee
join department on (dept_code = dept_id)
join job using(job_code);


--- 사번, 사원명,  부서명, 지역명 조회
select emp_id, emp_name, dept_title, local_name
from employee
join department on (dept_code  = dept_id)
join location on (location_id = local_code);

--사번 , 사우너명, 부서명, 직급명 , 지역명, 국가명, 급여등급 조회
select emp_id, emp_name, dept_title, job_name, local_name, 
national_name, sal_level
from employee 
join department on (dept_code  = dept_id)
join job using(job_code)
join location on (location_id = local_code)
join national using(national_code)
join sal_grade on(salary between min_sal and max_sal);


------------------------------------------------------------------------------------------

/*
    내추럴 조인(NATUTAL JOIN)
    두 테이블간에 공통된 컬럼이름을 자동으로 기준을 정해서 자동으로 조인하는 방식
    ON이나 USING 조건을 지정하지 않아도 두 테이블간의 공통된 컬럼을 기반으로 조인
    
    동일한 컬럼명이 각 테이블에 존재하는 경우에만 정상적인 조인이 가능하다.
*/

select *
from employee
natural join job;







