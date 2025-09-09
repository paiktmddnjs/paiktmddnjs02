

-- 1. 70년대 생(1970~1979) 중 여자이면서 전씨인 사원의 이름과 주민번호, 부서 명, 직급 조회  
select emp_name, emp_no, dept_title, job_name
from employee 
join department on (dept_code = dept_id)
join job using(job_code)
where substr(emp_no, 8, 1) = '2' and substr(emp_no, 1, 2) >= 70 and substr(emp_no, 1, 2) <= 79 
and emp_name like '전%';

-- 2. 이름에 ‘형’이 들어가는 사원의 사원 코드, 사원 명, 직급 조회  
select emp_id, emp_name, job_name
from employee
join job using (job_code)
where emp_name like '%형%';

-- 3. 부서코드가 D5이거나 D6인 사원의 사원 명, 직급 명, 부서 코드, 부서 명 조회  
select emp_name, job_name, dept_code, dept_title
from employee
join job using (job_code)
join department on (dept_code = dept_id)
where dept_code in ('D5', 'D6');

-- 4. 보너스를 받는 사원의 사원 명, 부서 명, 지역 명 조회  
select emp_name, dept_title, local_name
from employee
join department on (dept_code = dept_id)
join location on (location_id = local_code)
where bonus is not null;

-- 5. 사원 명, 직급 명, 부서 명, 지역 명 조회  
select emp_name , job_name, dept_title, local_name
from employee
join job using(job_code)
join department on (dept_code=dept_id)
join location on (location_id = local_code);

-- 6. 한국이나 일본에서 근무 중인 사원의 사원 명, 부서 명, 지역 명, 국가 명 조회  
select emp_name, dept_title, local_name, national_name
from employee
join department on (dept_code=dept_id)
join location on (location_id = local_code)
join national using(national_code)
where national_name in ('한국', '일본');

-- @@@@@@ 7. 한명의 사원과 같은 부서에서 일하는 사원의 이름 조회 (자체조인 활용)  @@@@@@@@@@@@
--    같은 부서에서 일하는 다른 사원의 이름을 조회하시오.  
--    단, 모든 사원이 자신의 부서에서 함께 일하는 다른 사원의 이름을 확인할 수 있어야 합니다.  
--    (예: 사원 A가 속한 부서에서 다른 사원 B의 이름을 조회)  

select e1.emp_name, e2.emp_name as "같은 부서 사원"
from employee e1
join employee e2 on (e1.dept_code = e2.dept_code)
where e1.emp_id != e2.emp_id
order by e1.emp_id;

-- 8. 보너스가 없고 직급 코드가 J4이거나 J7인 사원의 이름, 직급 명, 급여 조회 (NVL 이용)  
select emp_name, job_name, salary
from employee
join job using(job_code)
where nvl(bonus, 0) = 0 and job_code in ('J4', 'J7');

-- 9. 부서 명과 부서 별 급여 합계 조회  
select dept_title, sum(salary) 
from employee 
join department on (dept_code=dept_id)
group by dept_title;

-- 10. 부서 별 급여 합계가 전체 급여 총 합의 20%보다 많은 부서의 부서 명, 부서 별 급여 합계 조회  
select dept_title, sum(salary)
from employee 
join department on (dept_code=dept_id)
group by dept_title
having sum(salary) > (select sum(salary) * 0.2 from employee); 

-- 11. 나이 상 가장 막내의 사원 코드, 사원 명, 나이, 부서 명, 직급 명 조회  
select emp_id, emp_name, floor((sysdate - to_date(substr(emp_no, 1, 6), 'RRMMDD')) / 365) as age, dept_title, job_name
from employee
join department on (dept_code=dept_id)
join job using(job_code)
where floor((sysdate - to_date(substr(emp_no, 1, 6), 'RRMMDD')) / 365) = (select min(floor((sysdate - to_date(substr(emp_no, 1, 6), 'RRMMDD')) / 365)) from employee);