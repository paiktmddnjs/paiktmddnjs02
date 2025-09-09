--- SQL01_SELECT(Basic) ---
--1
select department_name , category from tb_department;

--2
select class_name || '의 정원은 ' || count(student_no) || '명 입니다' from tb_class
join tb_student using(department_no)
group by class_name;

--3
select student_name, department_name from tb_student
join tb_department using(department_no)
where department_name like '%국어국문학과%' and ABSENCE_YN = 'Y' and substr(student_ssn , 8, 1) in ('2', '4') ;

--4
select student_name from tb_student
where student_no in ('A513079', 'A513090', 'A513091', 'A513110', 'A513119');

--5
SELECT department_name, category
FROM tb_department
WHERE capacity BETWEEN 20 AND 30;

--6
select PROFESSOR_NAME from tb_professor where DEPARTMENT_NO is null;

--7
select student_name from tb_student 
join tb_department using(department_no)
where department_no is null;

--8
select class_no from tb_class 
where PREATTENDING_CLASS_NO is not null;
--9
select distinct category from tb_department;

--10
select student_no, student_name, student_ssn from tb_student
where ABSENCE_YN = 'N' and student_no like 'A2%';

------------------------------------------------------------------------------------------------------------
--SQL02_SELECT(Funtion)

select student_no as 학번, student_name as 이름, ENTRANCE_DATE as 입학년도 from tb_student
join tb_department using(department_no)
where DEPARTMENT_NAME like '영어영문학과'
order by ENTRANCE_DATE;


select professor_name , PROFESSOR_SSN from tb_professor
where PROFESSOR_NAME not like '___';

select professor_name as 교수이름, EXTRACT(YEAR FROM SYSDATE) - + (1900 +to_number(substr(professor_ssn, 1,2))) as 교수나이
from tb_professor
order by 교수나이;

select substr(professor_name, 2,2) as 이름 from  tb_professor ;


select student_no , student_name from tb_student 
where extract(year from entrance_date) -
  CASE
      WHEN SUBSTR(student_ssn, 8, 1) IN ('1', '2') THEN 1900 + TO_NUMBER(SUBSTR(student_ssn, 1, 2))
      WHEN SUBSTR(student_ssn, 8, 1) IN ('3', '4') THEN 2000 + TO_NUMBER(SUBSTR(student_ssn, 1, 2))
    END > 19;



select to_char(to_date('2020-12-25', 'YYYY-MM-DD'), 'day') as "크리스마스 요일" from dual;



select  TO_CHAR(TO_DATE('99/10/11', 'YY/MM/DD'), 'YYYY"년" MM"월" DD"일"') as 날짜1,
        TO_CHAR(TO_DATE('49/10/11', 'YY/MM/DD'), 'YYYY"년" MM"월" DD"일"')as 날짜2,
        TO_CHAR(TO_DATE('99/10/11', 'RR/MM/DD'), 'RRRR"년" MM"월" DD"일"')as 날짜3,
        TO_CHAR(TO_DATE('99/10/11', 'RR/MM/DD'), 'RRRR"년" MM"월" DD"일"')as 날짜4
        from dual;
        
        
        
select student_no, student_name from tb_student where student_no not like 'A%';



select round(sum(point) / count(class_no), 1) as "평점" from tb_grade
join tb_student using(student_no)
where student_no = 'A517178';

select department_no as "학과번호" , count(student_no) as 학생수 from tb_department
join tb_student using(department_no)
group by department_name ,department_no;


select count(*) from tb_student s 
left join tb_class_professor c on s.COACH_PROFESSOR_NO = c.PROFESSOR_NO
where c.professor_no is null;


select substr(term_no,1,4) as 년도 , round(avg(point), 1) as "년도별 평점" from tb_grade
join tb_student using(student_no) 
where student_no = 'A112113'
group by substr(term_no,1,4); 

select department_no, count(student_no) from tb_department 
join tb_student using(department_no)
where ABSENCE_YN = 'Y'
group by department_no;


select student_name as 동일이름 , count(student_no) as "동명인 수"  from tb_student 
group by student_name
having count(student_name) = 2;

select substr(term_no,1,4) as 년도, substr(term_no, 3, 2) as 학기 , avg(point) as 평점, sum(point) as 총합 
from tb_grade
join tb_student using(student_no)
where student_no = 'A112113' and student_name = '김고운'
group by  substr(term_no,1,4) , substr(term_no, 3, 2) ;


------------------------------------------------------------------------------------------------------
---- [Additional SELECT - Option]

select student_name , student_address from tb_student
order by student_name;

select student_name , student_ssn from tb_student
where ABSENCE_YN = 'Y'
order by student_ssn desc;


select student_name as 학생이름, student_no as 학번, student_address as "거주지 주소"
from tb_student
where (student_address like '경기도%' or student_address like '강원도%') and student_no not like 'A%'
order by student_name;


select professor_name, professor_ssn from tb_professor 
join tb_department using(department_no)
where department_name = '법학과' 
order by to_number(substr(professor_ssn, 0,2))  asc;


select student_no, point 
from tb_student
join tb_grade using(student_no)
join tb_class using(class_no)
where substr(term_no, 1 ,5) like '2004%' and class_no = 'C3118100'
order by point desc , student_no desc; 


select student_no , student_name,  department_name 
from tb_student
join tb_department using(department_no)
order by student_name asc;


select class_name ,  department_name from tb_class
join tb_department using(department_no)
group by class_name, department_name;

 
 select class_name, professor_name from tb_professor 
 join tb_class using(department_no)
 group by class_name , professor_name;

 select class_name, professor_name , category
 from tb_professor 
 join tb_class using(department_no)
 join tb_department using(department_no)
 group by class_name , professor_name, category
 having CATEGORY like '%인문사회%';
 
 
 select student_no, student_name, round(avg(point) ,1)
 from tb_student
 join tb_department using(department_no)
 join tb_grade using(student_no)
 where department_name = '음악학과'
 group by  student_no, student_name;
 
 
 select department_name, student_name , PROFESSOR_NAME from tb_student
 join tb_department using(department_no)
 join tb_professor on COACH_PROFESSOR_NO = PROFESSOR_NO
 where student_no = 'A313047';
 
 
 select student_name, term_no from tb_student
 join tb_grade using(student_no)
 join tb_class using(department_no)
 where substr(term_no,1, 4) = 2007 and class_name = '인간관계론'; 


select class_name, department_name , professor_no from tb_class
join tb_department using(department_no)
left join tb_class_professor using(class_no)
where category like '%예체능%' and professor_no is null;

select distinct s.student_no, s.student_name , nvl(professor_name, '미지정') , department_name from tb_student s
left join tb_department using(department_no)
left join tb_professor using(department_no)
left join tb_class_professor cp on s.coach_professor_no = cp.professor_no
where department_name like '서%'
order by student_no desc;

select student_no , student_name, department_name, round(avg(point),2) from tb_student
left join tb_department using(department_no)
left join tb_grade using(student_no)
where absence_yn = 'N'
group by student_no ,student_name , department_name;
    

select class_no , class_name , round(avg(point),5) from tb_class
join tb_grade using(class_no)
join tb_department using(department_no)
where department_name like '%환경조경학과%'
group by class_no , class_name;



select student_name , student_address from tb_student
join tb_department using(department_no)
where department_name = 
                    (select department_name
                        from tb_department
                        join tb_student using(department_no)
                            where student_name = '최경희');
                            
          
        
select student_no , student_name from tb_student
join tb_department using(department_no)
join tb_grade using(student_no)
where department_name = '국어국문학과'
group by student_no , student_name
having sum(point) = (select MAX(total_point) 
                            from (
                                    select sum(point) as total_point
                                        from tb_grade
                                        join tb_student using(student_no)
                                        join tb_department using(department_no)
                                        WHERE department_name = '국어국문학과'
                                        group by student_no
                                        )
                                      );
                                
                                

select department_name , round(avg(point),1)
FROM tb_student 
JOIN tb_department using(department_no)
JOIN tb_grade using(student_no)
where category = (select category from tb_department 
                            where department_name = '환경조경학과')
group by department_name;


-------------------------------------------------------------------------
--SQL04_DDL

drop table tb_category;

create table TB_CATEGORY(
    name  varchar2(20),
    use_yn char(1) default 'Y'
);


create table TB_CLASS_TYPE(
    NO varchar2(5) primary key,
    name varchar2(10)
    );

alter table tb_category add primary key(name);

alter table TB_CLASS_TYPE modify name not null;

alter table TB_CLASS_TYPE modify no varchar2(10);
alter table tb_category modify name varchar2(20);


alter table TB_CLASS_TYPE rename column no to CLASS_TYPE_NO;
alter table TB_CLASS_TYPE rename column name to CLASS_TYPE_NAME;


ALTER TABLE TB_CATEGORY
ADD CONSTRAINT PK_CATEGORY_NAME UNIQUE (NAME);


insert into tb_category values ('공학', 'Y');
insert into tb_category values ('자연과학', 'Y');
insert into tb_category values ('의학', 'Y');
insert into tb_category values ('예체능', 'Y');
insert into tb_category values ('인문사회', 'Y');
commit;

select name from tb_category;

ALTER TABLE TB_DEPARTMENT ADD CONSTRAINT FK_DEPARTMENT_CATEGORY
FOREIGN KEY(CATEGORY) REFERENCES TB_CATEGORY(NAME);


CREATE VIEW VW_학생일반정보
AS
SELECT student_no, student_name, student_address
FROM tb_student;


create view vm_지도면담
as
select student_no, student_name, professor_name
from tb_student
left join tb_professor using(DEPARTMENT_NO)
join tb_department using(DEPARTMENT_NO)
group by student_no, student_name, professor_name;

create view vm_학과별학생수 
as
select department_name , count(student_no) as 학생수 from tb_department
join tb_student using(department_no)
group by department_name;


UPDATE VW_학생일반정보
SET student_name = '백승원'
WHERE student_no = 'A213046';


CREATE VIEW VW_학생일반정보
AS
SELECT student_no, student_name, student_address
FROM tb_student
WITH READ ONLY;



SELECT *
FROM (SELECT CLASS_NO , CLASS_NAME , COUNT(*) as 누적수강생수
      FROM TB_GRADE
           JOIN TB_CLASS USING(CLASS_NO)
      WHERE TERM_NO LIKE '2009%'
            OR TERM_NO LIKE '2008%'
            OR TERM_NO LIKE '2007%'
            OR TERM_NO LIKE '2006%'
            OR TERM_NO LIKE '2005%'
      GROUP BY CLASS_NO, CLASS_NAME
      ORDER BY 3 DESC)
WHERE ROWNUM <= 3;


select * from tb_class;