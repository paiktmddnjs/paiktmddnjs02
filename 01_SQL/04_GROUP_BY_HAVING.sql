/*
    <GROUP BY>
    그룹기준을 제시할 수 있는 구문(해당 그룹기준별로 여러 그룹으로 묶을 수 있음)
    여러개의 값들을 하나의 그룹으로 묶어서 처리하는 목적으로 사용
    */
    
select sum(salary) from employee;

-- 그룹 : 부서별 
-- 각 부서별로 급여 총합
select dept_code, sum(salary)
from employee group by dept_code;

-- 각 부서별 사원수
select dept_code , count(*) , sum(salary)
from employee 
group by dept_code
order by dept_code;

-- GROUP BY절에 함수식 사용가능(그룹을 나눌 수 있는 기준만 넣어주면)
-- 남자사원과 여자사원의 수를 조회
select decode(substr(emp_no, 8, 1), '1', '남', '2', '여') ,count(*)
from employee
group by substr(emp_no , 8, 1);

-- GROUP BY절에 여러컬럼을 기술할 수 있음
-- 여러개의 컬럼을 기술하면 대랑 여러컬럼들 모두를 하나의 기준으로 사용함.
select dept_code , job_code , count(*)
from employee
group by dept_code, job_code;

/*
    <HAVING>
    그룹에 대한 조건을 제시할 때 사용되는 구문(주로 그룹함수식을 가지고 조건을 만든다.)
*/

--각 부서별 평균 급여(부서콬드, 평균급여)
select dept_code, round(avg(salary))
from employee
group by dept_code;

-- 각 부서별 평균급여가 300만원 이상인 부서들만 부서코드, 평균급여조회
-- where절이 group by 이전에 실행되므로 해당 코드는 300만원 이상의 급여를 받는 사람을 먼저 필터링한 후
--부서코드와 평균을 구한다.
select dept_code , round(avg(salary))
from employee
where salary >= 3000000
group by dept_code;


select dept_code , round(avg(salary))
from employee
group by dept_code
having avg(salary) >= 3000000;


-- 직급별 직급코드 , 총 급여합(단, 직급별 총급여합이 1000만원 이상인 직급만 조회)
select job_code, sum(salary) from employee group by job_code having sum(salary) >= 10000000;

-- 부서별 보너스를 받는 사원이 없는 부서의 부서코드
select dept_code, count(bonus) from employee where bonus is null group by dept_code;

select * from employee;

--------------------------------------------------------------------

/*
    select *                          ---5
    from 테이블                        ---1
    where 조건식                       ---2
    group by 그룹기준 컬럼 | 함수식      ---3
    having 조건식                      ---4 
    orderb by 정렬기준                  ---6
    (오라클에서는 존재x)LIMIT
*/
select * from employee;
--1. JOB 테이블의 모든 정보 조회
select * from job;
--2. JOB 테이블의 직급 이름 조회
select job_name from job;
--3. DEPARTMENT 테이블의 모든 정보 조회
select * from department;
--4. EMPLOYEE 테이블의 직원명, 이메일, 전화번호, 고용일 조회
select emp_name, email, phone, hire_date from employee;
--5. EMPLOYEE 테이블의 고용일, 사원 이름, 월급 조회
select hire_date, emp_name, salary from employee;
--6. EMPLOYEE 테이블에서 이름, 연봉, 총수령액(보너스포함), 실수령액(총수령액 - (연봉*세금 3%)) 조회
select emp_name, salary * 12 , (salary + (salary * NVL(bonus,0)))* 12,  (salary + (salary * NVL(bonus,0)))* 12-((salary*12)*0.03) 
from employee;
--7. EMPLOYEE 테이블에서 SAL_LEVEL이 S1인 사원의 이름, 월급, 고용일, 연락처 조회
select emp_name, salary, hire_date, phone from employee join SAL_GRADE on(salary between MIN_SAL and MAX_SAL)
where SAL_LEVEL = 'S1';
--8. EMPLOYEE 테이블에서 실수령액(6번 참고)이 5천만원 이상인 사원의 이름, 월급, 실수령액, 고용일 조회
select emp_name, salary,  (salary + (salary * NVL(bonus,0)))* 12-((salary*12)*0.03) , hire_date from employee where (salary + (salary * NVL(bonus,0)))* 12-((salary*12)*0.03) >= 60000000;
--9. EMPLOYEE 테이블에 월급이 4000000 이상이고 JOB_CODE가 J2인 사원의 전체 컬럼 조회
select * from employee where job_code = 'J2' and salary >= 4000000;
--10. EMPLOYEE 테이블에 DEPT_CODE가 D9이거나 D5인 사원 중 고용일이 02년 1월 1일보다 빠른 사원의 이름, 부서코드, 고용일 조회
select emp_name, dept_code, hire_date from employee where dept_code in ('D9','D5') and hire_date < '02/01/01';
--11. EMPLOYEE 테이블에 고용일이 90/01/01 ~ 01/01/01인 사원의 전체 내용 조회
select * from employee where hire_date >= to_date('1990-01-01', 'yyyy-mm-dd') and hire_date <= to_date('2001-01-01', 'yyyy-mm-dd') ;
--12. EMPLOYEE 테이블에서 이름 끝이 '연'으로 끝나는 사원의 이름 조회
select emp_name from employee where emp_name like '%연';
--13. EMPLOYEE 테이블에서 전화번호 처음 3자리가 010이 아닌 사원의 이름, 전화번호를 조회
select emp_name , phone from employee where phone not like '010%';
--14. EMPLOYEE 테이블에서 메일주소 '_'의 앞이 4자이면서 DEPT_CODE가 D9 또는 D6이고 고용일이 90/01/01 ~ 00/12/01이고, 급여가 270만 이상인 사원의 전체를 조회
select * from employee where email like '____/_%' escape '/' and dept_code in ('D9','D6') and hire_date >= ('90/01/01') and hire_date <= ('00/12/01') 
and salary >= 2700000;
--15. EMPLOYEE 테이블에서 사원명과 직원의 주민번호를 이용하여 생년, 생월, 생일 조회
select emp_name, substr(emp_no,1,2) as yy , substr(emp_no,3,2) as mm, substr(emp_no,5,2) as dd from employee ;
--16. EMPLOYEE 테이블에서 사원명, 주민번호 조회 (단, 주민번호는 생년월일만 보이게 하고 '-' 다음 값은 '*'로 바꾸기)
select emp_name , substr(replace(emp_no, '-','*'), 1,6) from employee;
--17. EMPLOYEE 테이블에서 사원명, 입사일-오늘, 오늘-입사일 조회 (단, 각 별칭은 근무일수1, 근무일수2가 되도록 하고 모두 정수(내림), 양수가 되도록 처리)
select emp_name ,  FLOOR(ABS(hire_date - SYSDATE)) as 근무일수1,  FLOOR(ABS(SYSDATE - hire_date)) as 근무일수2 from employee;
--18. EMPLOYEE 테이블에서 사번이 홀수인 직원들의 정보 모두 조회
select * from employee where MOD(emp_id , 2) != 0;
--19. EMPLOYEE 테이블에서 근무 년수가 20년 이상인 직원 정보 조회
select emp_name, emp_no , FLOOR((sysdate - hire_date) / 365) from employee where (sysdate - hire_date) / 365 >= 20;
--20. EMPLOYEE 테이블에서 사원명, 급여 조회 (단, 급여는 '9,000,000' 형식으로 표시)
select emp_name , to_char(salary, '9,999,999') from employee; 
--21. EMPLOYEE 테이블에서 직원 명, 부서코드, 생년월일, 나이(만) 조회 (단, 생년월일은 주민번호에서 추출해서 00년 00월 00일로 출력되게 하며 나이는 주민번호에서 출력해서 날짜데이터로 변환한 다음 계산)
select  emp_name, dept_code,  '19'||substr(emp_no,1,2)||'년'||substr(emp_no,3,2)||'월'||substr(emp_no,5,2)||'일' as 생년월일 , EXTRACT(YEAR FROM SYSDATE)-(1900 + to_number(substr(emp_no,1,2))) as 나이 from employee; 
--22. EMPLOYEE 테이블에서 부서코드가 D5, D6, D9인 사원만 조회하되 D5면 총무부, D6면 기획부, D9면 영업부로 처리 (단, 부서코드 오름차순으로 정렬)
select emp_name, emp_no ,decode(dept_code , 'D5', '총무부', 'D6', '기획부', 'D9', '영업부') as "처리된 영업부" from employee where dept_code in ('D5','D6','D9');
--23. EMPLOYEE 테이블에서 사번이 201번인 사원의 사원명, 주민번호 앞자리, 주민번호 뒷자리, 주민번호 앞자리와 뒷자리의 합 조회
select emp_name, substr(emp_no, 1,6), substr(emp_no, 8,6), substr(emp_no, 1,6) || substr(emp_no, 8,6) from employee where emp_id = 201;
--24. EMPLOYEE 테이블에서 부서코드가 D5인 직원의 보너스 포함 연봉 합 조회
select sum((salary + salary * nvl(bonus, 0)) * 12) as "보너스 포함 연봉 합" 
from employee 
where dept_code = 'D5';

--25. EMPLOYEE 테이블에서 직원들의 입사일로부터 년도만 가지고 각 년도별 입사 인원수 조회 (전체 직원 수, 2001년, 2002년, 2003년, 2004년)
select count(*) as 인원수 ,NVL(TO_CHAR(hire_date, 'YYYY'), '전체') as "입사 년도별" 
from employee 
group by rollup(TO_CHAR(hire_date, 'YYYY')) 
having NVL(TO_CHAR(hire_date, 'YYYY'), '전체') in ('2001' ,'2002','2003','2004', '전체');

select count(*) ,  
   count(decode(extract(year from hire_date) , 2001, 1, NULL)) as "2001년",
   count(decode(extract(year from hire_date) , 2002, 1, NULL)) as "2002년",
   count(decode(extract(year from hire_date) , 2003, 1, NULL)) as "2003년",
   count(decode(extract(year from hire_date) , 2004, 1, NULL)) as "2004년"
from employee



