#docenti che insegnano nel corso di Laurea di Lettere

select  *
from teachers t
	join course_teacher ct
		on ct.teacher_id = t.id
	join courses c
		on ct.course_id = c.id
	join degrees d
		on c.degree_id = d.id
where d.name = 'Corso di Laurea in Lettere'
order by t.name;


#inseriamo un corso di laurea fittizzio

insert into degrees (department_id, name, level, address, email, website)
	values (1, 'Laurea in Scienza della Vita', 'magistrale', 'Via ultima stella a desta', 'magic@gmail.com', 'http://www.scienzadellavita.com');
    

#inseriamo un dipartimento fittizzio

insert into departments (name, address, phone, email, website, head_of_department)
	values ('disney' , 'via de gasperi 58', '3332222478' , 'pipporeal@gmail.com', 'sito', 'Pippo');


select * 
from departments depa
left join degrees d
	on d.department_id = depa.id;

# from + join -> where -> group by -> having -> select -> order by -> limit

select s.id, s.name, s.surname, s.registration_number, avg(ex.vote) as media, min(ex.vote) as voto_min, max(ex.vote) as voto_max, count(*) as esami_dati
from students s
	join exam_student ex
		on s.id = ex.student_id
	join exams e
		on e.id = ex.exam_id
group by s.id, s.name, s.surname, s.registration_number
having voto_min >= 18
order by s.name;


select t.id, t.name, t.surname, count(*) as num_corsi 
from teachers t
	join course_teacher ct 
		on ct.teacher_id = t.id
	join courses c
		on c.id = ct.course_id
group by t.id, t.name, t.surname, t.office_number
having num_corsi > 10;


select s.name, count(*) as count
from students s
group by s.name
order by count asc;


select *
from students s
where s.name in (
	select s1.name as name
	from students s1
	group by s1.name
	order by name
)
order by s.name


