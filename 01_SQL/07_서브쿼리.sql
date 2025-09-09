/*
    *서브쿼리
    -하나의 SQL문 안에 포함된 또 다른 select문
    -메인 SQL문을 위해 보조 역할을 하는 쿼리
*/

 --서브쿼리 예시1) 노옹철 사원과 같은 부서에 속한 사원들 전체 조회

select *
from employee
where dept_code = ('노옹철사원의 부서코드');


--노옹철 사원의 부서코드?
select dept_code
from employee
where emp_name = '노옹철';


--위에 두 쿼리를 하나의 쿼리로 변경
select * 
from employee
where dept_code = ( select dept_code
                           from employee
                            where emp_name = '노옹철');

-- 서브쿼리 예시2)
-- 전 직원의 평균급여보다 더 많은 급여를 받는 사원들의 사번, 이름 직급코드, 급여 조회
select emp_id, emp_name, job_code , salary
from employee
where salary > ('전직원의 평균급여');

-- 전직원의 평균급여
select avg(salary)
from employee;

/*
    *서브쿼리 구문
    서브쿼리를 수행한 결과값이 몇행, 몇열로 나오느냐에 따라서 분류
    -- 단일행 서브쿼리 : 서브쿼리의 조회 결과값이 오로지 한개일 때
    -- 다중행 서브쿼리 : 서브쿼리의 조회 결과값이 여러행일 때
    -- 다중영 서브쿼리 : 서브쿼리의 조회 결과값이 한 행이지만 컬러밍 여러개일 떄
    -- 다중행 다중열 서브쿼리 : 서브쿼리의 조회 결과값이 여러행 여러 컬럼일 때
    
    >> 서브쿼리의 결과값에 따라서 서브쿼리 앞쪽에 연산자가 달라진다.
*/

/*
    1. 단일행 서브쿼리
    서브쿼리 결과로 값이 딱 1개일 때 (한행 한열)
    일반적으로 비교연잔와 함께 사용
    
    = != > <= ...

*/

--1) 전 직원의 평균급여보다 급여를 더 적게받는 사원들의 사원명, 직급코드, 급여 조회
SELECT emp_name, job_code, salary
FROM employee
WHERE salary < ( SELECT AVG(salary) FROM employee );


--2) 최저급여를 받는 사원의 사번, 이름, 급여, 입사일 조회
select emp_id, emp_name, salary, hire_date
from employee
where salary = (select min(salary) from employee);

--3) 노옹철 사원의 급여보다 급여를 많이받는 사원들의 사번, 이름, 부서명, 급여를 조회
select emp_id, emp_name, dept_title, salary
from employee 
join department on (dept_code = dept_id)
where salary >(select salary from employee 
where emp_name = '노옹철');

--4) 부서별 급여합이 가장 큰 부서의 부서코드, 급여합
select dept_code ,sum(salary)
from employee
join department on (dept_code = dept_id)
group by dept_code
having sum(salary) = (select max(sum(salary))
                            from employee
                            group by dept_code;
                            
                            

--5) '전지연'사원과 같은 부서의 사람들의 사번, 사원명, 전화번호, 입사일, 부서명 조회
-- 단 , 전지연사원은 제외
select emp_id, emp_name. phone. hire_date, dept_title
from employee
join departmnt in (dept_code = dept_id)
where dept_code = ( select deft_code
                            from emplyoee
                            where emp_name = '전지연')
                        and emp_name != '전지연';
                        
                        
                        
/* 
    2. 다중행 서브쿼리
    서브쿼리를 수행한 결과값이 여러행일때(컬럼은 한개)
    비교대상 IN(값~) : 여러개의 결과값 중 한개라도 일치하는 값이 있는가?
    비교대상 > any(값~) :  여러개의 결과값 중 한개라도 비교연상을 만족하는가?
    비교대상 >, <  ALL(값~) : 여러개의 결과값 모두가 비교연산을 만족하는가?
    위 3가지 연산자와 함계 사용하는 경우가 많음.
*/

--1) 유재식 또는 윤은해 사원과 같은 직급인 사원들의 사번, 사원명, 직급코드, 급여조회
SELECT EMP_ID, EMP_NAME, JOB_CODE, SALARY
FROM EMPLOYEE
WHERE JOB_CODE = 'J3' OR JOB_CODE = 'J7';

--단일행 서브쿼리 여러개를 통해 구현
SELECT EMP_ID, EMP_NAME, JOB_CODE, SALARY
FROM EMPLOYEE
WHERE JOB_CODE = (SELECT JOB_CODE
                    FROM EMPLOYEE
                    WHERE EMP_NAME = '유재식')
OR JOB_CODE = (SELECT JOB_CODE
                    FROM EMPLOYEE
                    WHERE EMP_NAME = '윤은해');

--IN절을 통해 다중행 서브쿼리로 처리할 수 있음
select emp_id,emp_name, job_code, salary
from employee
where job_code in (select job_code
                        from employee
                        where emp_name in ('유재식','윤은해'));
                        
--2) 대리직급임에도 과장직급의 최소급여보다 더 많이 받는 사원들의 사번, 이름, 직급, 급여 조회
--2_1) 대리직급들의 급여를 포함한 정보
select emp_id, emp_name, job_name, salary
from employee
join job using(job_code)
where job_name= '대리'
and salary > (select min(salary) 
                from employee
                join job using(job_code)
                where job_name = '과장');
                
--2_2) 과장들의 급여
select salary
from employee
join job using(job_code)
where job_name = '과장';

select emp_id, emp_name, job_name, salary
from employee
join job using(job_code)
where job_name= '대리'
and salary > any (select min(salary) 
                from employee
                join job using(job_code)
                where job_name = '과장');
                
   ----------------------------------------------------------------------------------
   
   
/* 
        3. 다중열 서브쿼리
        결과값은 한 행이지만 나열된 컬럼수가 여러개일 경우(두개 이상의 컬럼)
*/

--1) 하이유 사원과 값은 부서코드, 같은 직급코드에 해당하는 사원들 조회
-- 사원명, 부서코드 , 직급코드, 입사일
select emp_name, dept_code, job_code, hire_date
from employee
where dept_code = (select dept_code
                            from employee
                            where emp_name = '하이유')
and job_code = (select Job_code
                        from employee
                        where emp_name = '하이유');


-- 다중열 서브쿼리
-- 튜플비교 : 두개 이상의 열(컬럼)을 조합해서 비교하는 방식
select emp_name , dept_code , job_code, hire_date
from employee
where (dept_Code , job_code) = (select dept_code, job_code
from employee
where emp_name = '하이유');

-- '박나라' 사원과 값은 직급코드 , 같은 사수를 가지고 있는 사원들의 사번, 사원명, 직급코드, 사수번호를 조회
--단 , 박나라 제외
select emp_id, emp_name, job_code, emp_no
from employee
where (job_code, manager_id) = (select job_code, manager_id
from employee 
where emp_name = '박나라');


/*  

        4. 다중행 다중열 서브쿼리
        서브쿼리의 조회 결과값이 여러행 여러열일 경우
*/
--1) 각 직급별 최소급여를 받는 사원조회(사번, 사원명, 직급코드, 급여)
--> 각 직급별 사원의 사번, 사원명, 직급코드, 급여
select emp_id , emp_name, job_code, salary
from employee;

--> 각 직급별 최소급여
select job_code , min(salary)
from employee
group by job_code;

--각 직급별 최소급여를 받는 사원조회(사번, 사원명, 직급코드, 급여)
select emp_id , emp_name, job_code, salary
from employee
where (job_code = 'J1' and salary = 800000)
        or  (job_code = 'J2' and salary = 370000)
          or  (job_code = 'J4' and salary = 155000)
            or  (job_code = 'J3' and salary = 340000)
              or  (job_code = 'J7' and salary = 138000)
                or  (job_code = 'J5' and salary = 220000)
                  or  (job_code = 'J6' and salary = 200000);
                  
                  
 -- 다중행 다중열 서브쿼리 구성
 select emp_id, emp_name, job_code, salary
 from employee
 where (job_code, salary) in (select job_code, min(salary)
                                     from employee
                                        group by job_code);

-- 각 부서별 최고급여를 받는 사원들의 사번 , 사원명, 부서코드 급여
select emp_id , emp_name, job_code, salary
from employee
where (dept_code, salary) in (select dept_code, max(salary)
                                        from employee
                                        group by dept_code);


-- 각 부서별 급여 합계가 전체 급여 총 합의 20%보다 많은 부서의 부서명, 부서별 급여 합계 조회
select dept_title , sum(salary) as "부서별 급여 합계"
from employee
join department on (dept_id = dept_code)
group by dept_title 
having sum(salary) > (select sum(salary) * 0.2 from employee);


------------------------------------------------------------------------------------------------------------

/* 
    5. 인라인 뷰
    FROM절에서 서브쿼리를 작성한 것
    서브쿼리에 수행 결과를 마치 테이블처럼 사용.
 */
 
 select * 
 from employee;
 
 --사원들의 사번, 이름, 보너스포함 연봉, 부서코드 조회
 -- 단, 보너스 포함 연봉이 NULL이면 안됨
 -- 단, 보너스포함 연봉이 3000만원 이상인 사원들만 조회
 
select emp_id, emp_name,
            salary + (salary * nvl(bonus , 0)) * 12 as "연봉", dept_code
            from employee
            where (salary + (salary * nvl(bonus, 0))) * 12 >= 30000000;
            
-- 연봉이 가장 높은 순으로 5명만 조회

 select ROWNUM , emp_id, emp_name,
            salary + (salary * nvl(bonus , 0)) * 12 as "연봉", dept_code
            from employee
            where (salary + (salary * nvl(bonus, 0))) * 12 >= 30000000
    order by 연봉 desc;
    
    --LIMIT 5 : oracle 지원하지 않는 문법
    
    --ROWNUIM : 오라클에서 기본적으로 제공하느 컬럼, 조회된 순서대로 1부터 순번을 부여해줍니다.
            --  (단, ROWNUM은 이미 from절에서 결정이됨.)  
    -- 인라이뷰를 통해서 TOP_N분석 : 상위 몇개만 조회
    -- 전 직원 중 급여가 가장 높은 직원 5명
    select rownum, emp_name, salary
    from employee
    order by salary desc;
    
    --> order by절이 수행된 결과를 가지고 rownum 부여 : 상위 5명
    select *
    from (select emp_name, salary
               from employee
                order by salary desc)
    where rownum <= 5;        
 
--가장 최근에 입사한 사윈 명 조회(사원명, 급여, 입사일)
select * from (select emp_name, salary, hire_date
from employee
order by hire_DATE DESC)
where rownum <= 5;

--각 부서별 평균급여가 높은 3개의 부서 조회
select dept_code, salary_avg 
from (select dept_code , avg(salary) as salary_avg
from employee
group by dept_code
order by avg(salary) desc)
where rownum <= 3;

-- 부서별 평균급여가 270만원을 초과하는 부서들에 대해서
-- 부서코드, 부서별 총 급여함, 부서별 평균급여, 부서별 사원수 조회
select dept_code, sum(salary), avg(salary), count(*)
from employee
group by dept_code
having avg(salary) > 27000000;


select *
from (select dept_code, sum(salary), avg(salary) as salary_avg, count(*)
        from employee
        group by dept_code)
        where salary_avg > 2700000;
        
        
        
        
        

