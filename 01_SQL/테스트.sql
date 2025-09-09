-- (TECHER 테이블)
DROP TABLE teacher CASCADE CONSTRAINTS;
CREATE TABLE TEACHER (
    teacher_id NUMBER PRIMARY KEY,
    name VARCHAR2(10),
    email VARCHAR2(30) CONSTRAINT email_uq UNIQUE,
    hire_date DATE,
    subject VARCHAR2(20)
);

COMMENT ON COLUMN TEACHER.Teacher_id IS '강사 고유번호';
COMMENT ON COLUMN TEACHER.name IS '강사 이름';
COMMENT ON COLUMN TEACHER.email IS '이메일';
COMMENT ON COLUMN TEACHER.hire_date IS '입사일';
COMMENT ON COLUMN TEACHER.subject IS '전공 분야';


INSERT INTO teacher
VALUES (110, '홍길동', 'asd@naver.com', TO_DATE('2025-12-03', 'YYYY-MM-DD'), '소프트웨어');
INSERT INTO teacher
VALUES (111, '홍골동', 'aaa@naver.com', TO_DATE('2025-07-03', 'YYYY-MM-DD'), '인공지능');
INSERT INTO teacher
VALUES (112, '나선우', 'ddd@naver.com', TO_DATE('2025-04-13', 'YYYY-MM-DD'), '자료구조');
INSERT INTO teacher
VALUES (113, '긴무동', 'cccc@naver.com', TO_DATE('2025-01-03', 'YYYY-MM-DD'), '알고리즘');
INSERT INTO teacher
VALUES (114, '백길동', 'fff@naver.com', TO_DATE('2025-04-03', 'YYYY-MM-DD'), '파이썬');

-----------------------------------------------------------------------------------------------------------
-- (LECTUER 테이블)
DROP TABLE LECTURE CASCADE CONSTRAINTS;

CREATE TABLE LECTURE (
    lecture_id   NUMBER PRIMARY KEY,
    title        VARCHAR2(40),
    teacher_id   NUMBER,
    index_count  NUMBER DEFAULT 0,
    category     VARCHAR2(10) CHECK (category IN ('java', 'sql')),
    start_date   DATE,
    end_date     DATE,
    CONSTRAINT fk_teacher FOREIGN KEY (teacher_id) REFERENCES TEACHER(teacher_id)
);

COMMENT ON COLUMN LECTURE.lecture_id IS '강의 고유번호';
COMMENT ON COLUMN LECTURE.title IS '강의 제목';
COMMENT ON COLUMN LECTURE.teacher_id IS '강의 담당 강사 ID';
COMMENT ON COLUMN LECTURE.index_count IS '수강인원';
COMMENT ON COLUMN LECTURE.category IS '강의 분류';
COMMENT ON COLUMN LECTURE.start_date IS '강의 시작일';
COMMENT ON COLUMN LECTURE.end_date IS '강의 종료일';


insert into lecture values (1, '소프트웨어란 무엇인가??',110, 1 , 
'java', to_date('2026-05-13', 'YY-MM-DD'), to_date('2026-08-13', 'YY-MM-DD' ));
insert into lecture values (2, '컴퓨터의 역사',110, 2 , 
'sql', to_date('2026-05-13', 'YY-MM-DD'), to_date('2026-08-13', 'YY-MM-DD' ));
insert into lecture values (3, '컴퓨터의 구조란?',112, 4 , 
'sql', to_date('2026-02-13', 'YY-MM-DD'), to_date('2026-04-13', 'YY-MM-DD' ));
insert into lecture values (4, '컴퓨터란?',112, 2 , 
'java', to_date('2026-02-13', 'YY-MM-DD'), to_date('2026-04-13', 'YY-MM-DD' ));
insert into lecture values (5, 'CPU의 구조?',113, 0 , 
'java', to_date('2026-05-13', 'YY-MM-DD'), to_date('2026-08-13', 'YY-MM-DD' ));
----------------------------------------------------------------------------------------------------------------------------
--( student 테이블)
DROP TABLE student CASCADE CONSTRAINTS;

create table student (

student_id number primary key,
name varchar2(10),
grade number,
email varchar2(40),
join_date date
);

COMMENT ON COLUMN student.student_id IS '수강생 고유번호';
COMMENT ON COLUMN student.name IS '수강생 이름';
COMMENT ON COLUMN student.grade IS '학년 ';
COMMENT ON COLUMN student.email IS '수강생 이메일';
COMMENT ON COLUMN student.join_date IS '등록일';

insert into student 
values (2020113045, '백승원', 4,'paiktmddnjs@naver.com' , to_date('2026-04-13', 'YY-MM-DD'));
insert into student 
values (2021113024, '장원석', 3,'asassa@naver.com' , to_date('2026-04-13', 'YY-MM-DD'));
insert into student 
values (2022112042, '이수진', 2, 'qqqqqq@naver.com' , to_date('2026-04-13', 'YY-MM-DD'));
insert into student 
values (2020111025, '김민서', 4,'bbbbbb@naver.com' , to_date('2026-01-13', 'YY-MM-DD'));
insert into student 
values (2020112345, '최민석', 4, 'HHHHH@naver.com' , to_date('2026-01-13', 'YY-MM-DD'));



--------------------------------------------------------------------------------------------------------------------

--(ENROLLMENT 테이블)


create table enrollment (
enroll_id number primary key,
student_id number,
lecture_id number ,
enroll_date date,
status char(1) check(status in ('Y','N')),
grade_score number,
CONSTRAINT fk_student FOREIGN KEY (student_id) REFERENCES student(student_id),
 CONSTRAINT fk_lecture FOREIGN KEY (lecture_id) REFERENCES lecture(lecture_id)
);

COMMENT ON COLUMN enrollment.enroll_id IS '수강기록고유번호';
COMMENT ON COLUMN enrollment.student_id IS '수강생 ID';
COMMENT ON COLUMN enrollment.lecture_id IS '강의 ID';
COMMENT ON COLUMN enrollment.enroll_date IS '수강 등록일';
COMMENT ON COLUMN enrollment.status IS '수강상태';
COMMENT ON COLUMN enrollment.grade_score IS '성적 점수';

insert into enrollment 
values (2231, 2020113045 , 2 , to_date('2026-04-13', 'YY-MM-DD'), 'Y', 90);

insert into enrollment 
values (2232, 2021113024 , 3 , to_date('2026-04-13', 'YY-MM-DD'), 'Y', 90);

insert into enrollment 
values (2233, 2021113024 , 3 , to_date('2026-01-13', 'YY-MM-DD'), 'Y', 88);

insert into enrollment 
values (2234, 2020111025 , 4 , to_date('2026-01-13', 'YY-MM-DD'), 'N', 77);

insert into enrollment 
values (2235, 2020111025 , 2 , to_date('2026-04-13', 'YY-MM-DD'), 'N', 60);

commit;
-------------------------------------------------------------------------------------------------------------------
----  (select 문)

--1
select title, count(student_id) from lecture
left join enrollment using(lecture_id)
left join student using(student_id)
group by title
HAVING
    count(student_id) >= 1
order by count(student_id) desc;

--2
select title, name,  status from lecture
join enrollment using(lecture_id)
join teacher using(teacher_id)
where student_id = 2020113045 and status = 'Y';  // 1001번 대신 다른 번호로 설정함!

--3
select subject, count(lecture_id) as "전공별로 담당중인 강의 개수" from lecture
join teacher using(teacher_id)
group by subject
having COUNT(lecture_id) > 0
order by subject asc ;

--4
select title, avg(grade_score) from enrollment 
join lecture using(lecture_id) 
group by title
having avg(grade_score) >= 80;

--5
CREATE OR REPLACE TRIGGER TRG_ENROLLMENT
AFTER insert or delete on enrollment
FOR EACH ROW
BEGIN
    if inserting then
   UPDATE lecture
    SET index_count = index_count + 1
    WHERE lecture_id = :OLD.lecture_id;
    
   elsif deleting then
   UPDATE lecture
    SET index_count = index_count - 1
    WHERE lecture_id = :OLD.lecture_id;
end if;
END;
/