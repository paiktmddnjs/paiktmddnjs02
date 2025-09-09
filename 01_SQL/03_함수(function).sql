/*
    <함수 FUNCTION>
    전달된 컬럼값을 읽어들여서 함수(기능)를 실행한 결과를 반환
    
    - 단일행 함수 : N개의 값을 읽어들여서 N개의 결과값을 리턴(매행마다 함수실행결과를 반환)
    - 그룹함수 : N개의 값을 읽어들여서 1개의 결과값을 리턴(그룹을 지어 그룹별로 함수 실행 결과를 반환)
    
    >> SELECT 절에 단일행 함수와 그룹함수를 함께 사용하지 못한다.
    왜? 결과 행의 갯수가 서로 다르기 때문에 
    
    >> 함수를 사용할 수 있는 위치 : select절 wherer절 order by절 group by절 having절
    
*/

------------------------------------- 단일행 함수 -----------------------------------
/* 
    <문자처리함수>
    *LANGTH(컬럼 | '문자열') : 해당 문자열의 글자수를 반환
    *LANGTHB(컬럼 | '문자열') : 해당 문자열의 바이트수를 반환
    
    '최' '나' 'ㄱ' 한글은 글자당 3byte
    영문자, 숫자 , 특수문자 글자당 1byte
    
*/

select length('오라클'), LENGTH('오라클')
from DUAL;

select length('ORACLE'), length('oracle')
from dual;

select emp_name, length(emp_name), lenthb(email)
from employee;

/*
    *INSTR
    문자열로부터 특정 문자의 시작위치를 찾아서 반환
    
    INSTR(컬럼 | '문자열', '찾고자하는 문자'. ['찾을 위치의 시작값', 순번]) -> 결과는 NUMBER
    
    */
    
select INSTR('AABAACAABBAA' , 'B') FROM DUAL;
--찾을 위치의 시작 값 : 1 , 순번 : 1 -> 기본값
select instr('AABAACAABBAA' ,'B' ,1) from dual;
select instr('AABAACAABBAA', 'B', -1) from dual;
select instr('AABAACAABBAA' ,'B' , 1, 2) from dual;
select instr('AABAACAABBAA' ,'B' ,1, 3) from dual;

select email, instr(email , '@') as "@위치" from employee;


-------------------------------------------------------------------------------


/* 
    *SUBSTR
    문자열에서 특정 문자열을 추출해서 반환
    
    [표현법]
    SUBSTR(컬럼 | '문자열', 추출 시작위치, [추출문자 갯수])
*/

select SUBSTR('SHOWMETHEMONEY' , 7) from dual; -- 7번위치부터 끝까지
select SUBSTR('SHOWMETHEMONEY', 5, 2) from dual;
select SUBSTR('SHOWMETHEMONEY', 1, 6) from dual;
select SUBSTR('SHOWMETHEMONEY', -8, 3) from dual;

select emp_name, emp_no, substr(emp_no , 8, 1) as "성별"
from employee;

-- 사원들 중 여자사원들만 이름과 주민등록번호를 조회
select emp_name , emp_no
from employee
where substr(emp_no , 8, 1) in ('2', '4');

-- 함수 중첩사용 가능
-- 이메일_아이디부분만 추출
select emp_name, email, substr(EMAIL , 1, INSTR(EMAIL, '@') - 1)
from employee;

----------------------------------------------------------------------
/* 
    *LPAD / RPAD
    문자열을 조회할 떄 통일감 있게  조회하고자 정렬을 하는 함수
    
    [표현법]
    LPAD/RPAD(문자열, 최종적으로 반환할 문자열의 길이, [덧붙이고자 하는 문자])
    
*/


--30만큼의 길이 중 EMAIL 컬럼값은 오른쪽으로 정렬하고 나머지 부분은 공백으로 채운다.
select emp_name , LPAD(EMAIL, 30)
from employee;

select emp_name ,LPAD(EMAIL, 30, '#')
from employee;

select emp_name , RPAD(EMAIL, 30, '#')
from employee;

--사원들의 사원명, 주민등록번호("123456-1XXXXXX")
--select emp_name, RPAD(SUBSTR(EMP_NO, 1, 8), 14, 'X')
select emp_name, substr(emp_no,1, 8) || 'XXXXXX'
from employee;



/* 
    LTRIM/RTRIM
    문자열에서 특정 문자를 제거한 나머지를 반환
    
    [표현법]
    LTRIM/RTRIM(컬럼 | '문자열', [제거하고싶은 문자들])
    
    문자열의 왼쪽 또는 오른쪽에서 제거하고자하는 문자들을 찾아서 제거한 나머지 문자열 반환
    
*/

select LTRIM('  K  H   ') from dual; -- 앞에서부터 다른 문자가 나올때 까지 공백을 제거
select LTRIM('1234123KH123', '123') from dual;
select LTRIM('ACABACCAKHBA', 'ABC') from dual; -- 제거하고자하는 문자는 문자열이 아닌 문자들

/* 
    TRIM
    문자열의 앞/뒤/양쪽에 있는 저장한 문자들을 제거한 나머지 문자열 반환
    TRIM([LEADING | TRAILING | BOTH] 제거하고자하는 문자열 FROM 문자열)
*/

select TRIM('  K  H  ') FROM DUAL; --기본값 양쪽

select TRIM(BOTH 'z' FROM 'zzzzzK Hzzz') FROM DUAL; 
select TRIM(LEADING 'z' FROM 'zzzzzK Hzzz') FROM DUAL; 
select TRIM(TRAILING 'z' FROM 'zzzzzK Hzzz') FROM DUAL; 


--------------------------------------------------------------

/* 
    LOWER / UPPER / INITCAP
    LOWER : 모든 문자열을 소문자로 변경해서 반환
    UPPER : 모든 문자열을 대문자로 변경해서 반환
    INITCAP : 뜨어쓰기 기준 첫글자마다 대문자로 변경한 문자열 반환
        
*/

select LOWER('Welcome to my KH') from dual;
select UPPER('welcome to my kh') from dual;
select INITCAP('welcome to my kh') from dual;

/* 
    *CONCAT
    문자열 두개 전달받아서 하나로 합친 후 반환
    CONCAT(STR1, STR2)
*/

select CONCAT('가나다', 'ABC') FROM DUAL;
select '가나다' || 'ABC' FROM DUAL;

-------------------------------------------------------------------

/*

    *REPLACE
    특정문자열에서 특정부분을 다룬 부분으로 교체
    REPLACE(문자열, 찾을 문자열, 치환할 문자열)
    
*/

select EMAIL, REPLACE(EMAIL, 'C##SERVER', 'kh') as "치환된 문자열"
from employee;

---------------------------------------------------------------------
/*
    <숫자처리함수>
    *ABS
    숫자의 절대값을 구하는 함수
*/
select ABS(-10), ABS(10) FROM DUAL;

----------------------------------------------------------------------

/*
    *MOD
    두 수를 나눈 나머지값을 반환
    MOD(값, 나눌값)
*/

SELECT MOD(10, 3) FROM dual;

select mod(10.9 ,3) from dual;

/* 
     *ROUND
     반올림헌 결과를 반환
     ROUND(값, [위치])
     */
     
select ROUND(123.456) FROM DUAL; --기본차수는 소수점 첫번째 자리에서 반올림
select ROUND(123.456, 1) FROM DUAL; -- 위치값이 양수로 증가할수록 소주점 뒤로 한칸씪 이동한다.
select ROUND(123.456, -1) from dual; --위치값이 음수로 감소할수록 소수점 앞으로 한칸씩 이동한다.

/*
    *CEIL  
    올림처리를 위한 함수
    CEIL(값)
*/

select CEIL(123.456) FROM DUAL;

/*
    TRUNNC, FLOOR
    버림처리함수
    
    TRUNNC(값, 위치)
    FLOOR(값)
    
*/

select TRUNC(123.456) from dual;
select TRUNC(123.456, 1) from dual;
select TRUNC(123.456, -1) from dual;

/* 
    <날짜처리함수>
*/

--SYSDATE : 시스템의 현재 날짜 및 시간을 반환
select sysdate from dual;

--MONTHS_BETWEEN : 두 날짜 사이의 개월 수 
--사원들의 사원명, 입사일, 근무일수, 근무 개월 수
select emp_name, hire_date, FLOOR(sysdate - hire_date), CEIL(MONTHS_BETWEEN(sysdate, hire_date))
from employee;

--ADD_MONTHS : 특정 날짜에 개월수를 더한 값을 반환
select add_months(sysdate, 7) from dual;

--사원테이블에서 사원명, 입사일, 수습기간 종료일(입사일로부터 3개월 뒤) 조회
select emp_name, hire_date, add_months(hire_date, 3)
from employee;

--NEXT_DAY(DATE, 요일(문자 | 숫자)) : 특정 날짜 이후 가장 가까운 요일의 날짜를 반환
select next_day(sysdate , 2) from dual;
-- 0 : 일 ~ 6 : 토 
-- 1: 일 ~ 7 : 토
select NEXT_DAY(SYSDATE, '토요일') from dual;

alter session set nls_language = AMERICAN;
alter session set NLS_LANGUAGE = KOREAN;


--LAST_DAY(DATE) : 해당월의 마지막 날짜를 구해서 반화
select LAST_DAY(SYSDATE) from dual;

/*
    extract : 특정 날짜로부터 년1월1일 값만 추출해서 반환
    
    [표현법]
    extract(yearf not date) : 연도만 추출
    extract(month from date) : 월만 추출
    extract(DAY FROM DATE) : 일만추출
    
    */
    
-- 사원의 사원명, 입사년도, 입사월, 입사일 조회
select emp_name,
     extract(year from hire_date) as "입시년도",
        extract(Month from hire_date) as "입시월",
           extract(Day from hire_date) as "입시일"
from employee;
------------------------------------------------------

/* 
    <형변환 함수>
    *To_CHAR : 숫자타입 또는 날짜타입의 값을 문자타입으로 변환시켜주는 함수
    
    [표현법]
    TO_CHAR(숫자 | 문자, [포멧])
*/

-- 숫자 -> 문자
select TO_CHAR(1234) FROM DUAL;

select TO_CHAR(12, '99999') from dual; -- 9의 자리수만큼 공간 확보
select TO_CHAR(12, '00000') from dual; -- 0의 자리수만큼 공간 확보, 빈칸을 0으로 채움


select TO_CHAR(2000000, 'L9999999') from dual; -- 현재 설정된 나라의 로컬 화폐단위를 나타냄
select TO_CHAR(2000000, '9,999,999') from dual;

--날짜타입 -> 문자타입
select TO_CHAR(SYSDATE) from dual;
select TO_CHAR(SYSDATE, 'HH:MI:SS') from dual;
select TO_CHAR(SYSDATE, 'AM HH:MI:SS') from dual;
select TO_CHAR(SYSDATE, 'yyyy-mm-dd day dy HH:MI:SS') from dual;

select TO_CHAR(SYSDATE, 'YYYY"년" MM"월" DD"일" HH"시" MI"분" SS"초"') from dual;

--년도와 관련된 포멧
select TO_CHAR(sysdate, 'YYYY'),
         TO_CHAR(sysdate, 'RRRR'),
          TO_CHAR(sysdate, 'YY'),
           TO_CHAR(sysdate, 'YEAR')
FROM DUAL;

select TO_DATE('2025', 'yyyy'),
       TO_DATE('2025', 'RRRR'),
       TO_DATE('25', 'yy'),
       TO_DATE('25', 'RR'),
       TO_DATE('60', 'YY'), -- YY항상 입력 그대로 해석 -> 현재년도를 반영
       TO_DATE('60', 'RR')  -- 2자리 입력시 현재 세기를 기준으로 자동보정
FROM DUAL;


--월과 관련된 포맷
select TO_CHAR(SYSDATE, 'MM'),
        TO_CHAR(SYSDATE, 'MON'),
        TO_CHAR(SYSDATE, 'MONTH')
FROM DUAL;

--일과 관련된 포맷
select TO_CHAR(SYSDATE, 'DDD'), --오늘이 이번년도 몇번째 일수
        TO_CHAR(SYSDATE, 'DD'), -- 오늘일자
        TO_CHAR(SYSDATE, 'D') -- 요일
FROM DUAL;

-- 요일을 나타내는 포맷
select TO_CHAR(SYSDATE, 'D'),
        TO_CHAR(SYSDATE, 'DAY'),
        TO_CHAR(SYSDATE, 'DY')
FROM DUAL;



----------------------------------------------------------
/*
   TO_DATE : 숫자타입 또는 문자타입을 날짜타입으로 변경하는 함수
   TO_DATE(숫자 | 문자, [포맷]) -> DATE
*/
select TO_DATE(20100101) from dual;
select TO_DATE(611218) from dual; -- 기본적으로 연도를 2가지만 입력시 RR룰이 적용된다.

select TO_DATE(051010) FROM DUAL; -- 0으로 시작하는 숫자는 없다.
select TO_DATE('051010') FROM DUAL;

select TO_DATE('20020505 180500', 'YYYYMMDD HH24MISS') FROM DUAL;

--------------------------------------------------------------------------
/*
    TO_NUMBER : 문자타입의 데이터를 숫자타입으로 변환해서 변환.
    
    [표현법]
    TO_NUMBER(문자, [포맷])
*/

select TO_NUMBER('065431965841561') from dual;
select '1000' + '5000' from dual; --문자열 -> 숫자로 자동 형변환이 진행된다.
select TO_NUMBER('100,000', '999,999') FROM DUAL;

----------------------------------------------------------------

/*
    <NULL처리 함수>
*/
--NVL(컬럼, 해당컬럼이 NULL일 경우 보여줄 값
SELECT EMP_NAME, BONUS, NVL(BONUS, 0)
FROM EMPLOYEE;

--전 사원의 이름, 보너스 포함 연봉 조회
select emp_name ,(SALARY + (SALARY * NVL(BONUS , 0))) * 12
from employee;

--NVL2(컬럼, 반환값1, 반환값2)
--반환값1 : 해당 컬럼이 존재하면 보여줄 값
--반환값2 : 해당 컬럼이 존재하지 않으면 보여줄 값
select emp_name, bonus, NVL2(BONUS, 'O' , 'X')
from employee;

--NULLIF(비교대상1, 비교대상2)
-- 두값이 일치하면 NULL반환, 일치하지 않으면 비교대상1 반환
SELECT NULLIF('123','123') from dual;
SELECT NULLIF('123', '456') from dual;
-------------------------------------------------------------------
/*
    [선택함수]
    DECODE(비교하고자하는 대상, 비교값1, 결과값1, 비교값2, 결과값2...... )
*/

-- 사번 ,사원명, 주민등록번호, 성별
select emp_id, emp_name, emp_no,
        DECODE(SUBSTR(EMP_NO, 8, 1), '1', '남', '2', '여', '3', '남', '4', '여', '잘못입력') as 성별
        from employee;
    

-- 직원의 이름 , 기존급여, 인상된 급여 조회(각 직급별로 차등인상)
-- 직급이 J7은 급여를 10%인상(SALARY * 1.1)
-- 직급이 J6은 급여를 15%인상(SALARY * 1.1)
-- 직급이 J5은 급여를 20%인상(SALARY * 1.2)
-- 그 외 직원들은 급여를 5%인상(SALARY * 1.05)


select emp_name, job_code, salary as "인상전", 
    DECODE(JOB_CODE,
            'J7', SALARY * 1.1,
            'J6', SALARY * 1.15,
            'J5', SALARY * 1.2,
            SALARY * 1.05) as "인상후"
from employee;
            
/*
    CASE문
    SQL에서 조건에 따라 값을 분기하고 싶을 떄 사용하는 구문
    
    [표현밥]
    CASE
        WHEN 조건1 THEN 결과1
        WHEN 조건2 THEN 결과2
        ...
        ELSE 기본결과
        END
*/

select EMP_NAME, SALARY,
     CASE
     WHEN SALARY >= 5000000 THEN '시니어'
     WHEN SALARY >= 3500000 THEN '미들'
     else '주니어'
     END as 등급
     from employee;
    
-----------------------------------------------------------------------

-- <그룹함수>

--1. SUM(숫자타입컬럼) : 해당 컬럼값들의 총 합계를 구해서 반환해주는 함수

--직원들의 모든 급여의 합
select SUM(salary) from employee;

-- 남자사원들의 총 급여
select sum(salary)
from employee 
where SUBSTR(emp_no, 8, 1) in ('1','3');

-- 부서코드가 D5인 부서 사람들의 총 연봉(급여 * 12)
select sum(Salary * 12)
from employee
where dept_code = 'D5';

--2. AVG(NUMBER) : 해당 컬럼값들의 평균을 구해서 반환
select AVG(SALARY)
from employee;

--3. MIN(모든 타입 가능) : 해당 컬럼값 중 가장 작은 값을 구해서 반환
select min(emp_name) , min(salary), min(hire_date)
from employee;

--4. MAX(모든 타입 가능) : 해당 컬럼값 중 가장 큰 값을 구해서 반환
select max(emp_name) , max(salary) , Max(hire_date)
from employee;

--5. count(* | 컬럼 | DISTINCT 컬럼) : 해당 조건에 맞는 행의 갯수를 세서 반환
-- count(*) : 조회된 결과에 모든 행의 갯수를 반환
-- count(컬럼) : 제시한 컬럼값이 NULL이 아닌것만 행의 수를 세서 반환
-- count(Distinct 컬럼) : 해당 컬럼값에서 중복을 제거한 후 행의 갯수를 세서 반환

-- 전체사원 수
select count(*) from employee;
-- 여자인 사원수
select count(*) from employee where SUBSTR(emp_no , 8, 1) in ('2', '4');

--보너스를 받는 사원의 수
select count(*) from employee; -- BONUS컬럼의 값이 NULL이 아닌 데이터만 카운트를 함.
--where bonus is not null;

--현재 사원들이 총 몇개의 부서에 분포되어 있는지 알려줘.
select count(distinct dept_code) from employee;

--------------------------------------------------------

/*                  (순서)
select *              --3
from 테이블            --1
where 조건식           --2
order by 정렬기준      --4
*/




