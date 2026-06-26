select avg(MARKS) From Marks;
select sum(Marks) From Marks where student_id=4;
select m.mark_id,m.Marks,s.subject_name,st.student_name 
From Marks m
JOIN subjects s 
on m.subject_id=s.subject_id 
join students st
on m.student_id=st.student_id
order by mark_id asc;

select 
s.student_id,
s.student_name,
sum(m.marks) as Total_Marks,avg(m.marks) as avg_marks
From Students s
inner join marks m 
on 
m.student_id=s.student_id
group by 
s.student_id,s.student_name order by Total_Marks desc limit 3;

