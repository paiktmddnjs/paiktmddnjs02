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