-- 1. 춘 기술대학교의 학과 이름과 계열을 표시하시오. 
-- *단, 출력 헤더는 "학과 명" , "계열"으로 표시하도록 한다.
select CLASS_NAME as "학과 명" , CATEGORY as "계열" 
from tb_class
join tb_department using(department_no) ;


--2. 학과의 학과 정원을 다음과 같은 형태로 화면에 출력한다.
select class_name || '의 정원은 ' || count(*) || '명 입니다.' from tb_class group by class_name;


--3. "국어국문학과"에 다니는 여학생 중 현재 휴학중인 여학생을 찾아달라는 요청이 들어왔다. 누구인가?
--(국문학과의 ‘학과코드’는 학과 테이블(TB_DEPARTMENT)을 조회해서 찾아 내도록 하자)
select STUDENT_NAME
from TB_DEPARTMENT
join tb_student using(department_no)
where DEPARTMENT_NAME like '%국어국문%' and ABSENCE_YN = 'Y' ;


--4. 도서관에서 대출 도서 장기 연체자 들을 찾아 이름을 게시하고자 한다. 
-- 그 대상자들의 학번이 다음과 같을 때 대상자들을 찾는 적절한 SQL 구문을 작성하시오.
--(A513079, A513090, A513091, A513110, A513119)
select student_name 
from tb_student
where student_no in ('A513079', 'A513090', 'A513091', 'A513110', 'A513119');

select * from TB_PROFESSOR;

--5. 입학정원이 20명 이상 30명 이하인 학과들의 학과 이름과 계열을 출력하시오.
SELECT  c.class_name , d.CATEGORY
FROM tb_class c
JOIN tb_student s ON c.department_no = s.department_no
JOIN tb_department d ON c.department_no = d.department_no
GROUP BY c.class_name, d.category
HAVING COUNT(s.student_no) BETWEEN 20 AND 30;

--6. 춘 기술대학교는 총장을 제외하고 모든 교수들이 소속 학과를 가지고 있다. 
-- 그럼 춘 기술대학교 총장의 이름을 알아낼 수 있는 SQL 문장을 작성하시오.
select PROFESSOR_NAME from tb_professor 
where department_no is null;

--7. 혹시 전산상의 착오로 학과가 지정되어 있지 않은 학생이 있는지 확인하고자 한다.
--  어떠한 SQL 문장을 사용하면 될 것인지 작성하시오.
select * from tb_student 
join tb_class using(department_no)
where class_name is null;


--8. 수강신청을 하려고 한다. 선수과목 여부를 확인해야 하는데, 
--   선수과목이 존재하는 과목들은 어떤 과목인지 과목번호를 조회해보시오.





