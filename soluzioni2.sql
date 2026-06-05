#ESERCIZI JOIN

#1. Selezionare tutti gli studenti iscritti al Corso di Laurea in Economia

select *
from students s
	join degrees d
		on d.id = s.degree_id
where d.name = 'Corso di Laurea in Economia'
order by s.name;


#2. Selezionare tutti i Corsi di Laurea Magistrale del Dipartimento di Neuroscienze

select *
from degrees d
	join departments depa
		on depa.id = d.department_id
where d.level = 'magistrale' and depa.name = 'Dipartimento di Neuroscienze';

#3. Selezionare tutti i corsi in cui insegna Fulvio Amato (id=44)

select c.id, c.name, c.period, c.year, c.cfu, concat(t.name, ' ' , t.surname) as teacher_fullname
from courses c
	join course_teacher ct
		on ct.course_id = c.id
	join teachers t
		on t.id = ct.teacher_id
where t.id = 44;

/*
4. Selezionare tutti gli studenti con i dati relativi al corso di laurea a cui
sono iscritti e il relativo dipartimento, in ordine alfabetico per cognome e
nome
*/
select s.*, d.name, d.level, depa.name
from students s
	join degrees d
		on d.id = s.degree_id
	join departments depa 
		on depa.id = d.department_id
order by s.name, s.surname;

#5. Selezionare tutti i corsi di laurea con i relativi corsi e insegnanti

select *
from degrees d
	join courses c
		on c.degree_id = d.id
	join course_teacher ct
		on ct.course_id = c.id
	join teachers t
		on t.id = ct.teacher_id;

#6. Selezionare tutti i docenti che insegnano nel Dipartimento di Matematica (54)

select distinct t.*
from teachers t
	join course_teacher ct
		on ct.teacher_id = t.id
	join courses c
		on c.id = ct.course_id
	join degrees d
		on d.id = c.degree_id
	join departments depa
		on depa.id = d.department_id
where depa.name = 'Dipartimento di Matematica';


/*
7. BONUS: Selezionare per ogni studente il numero di tentativi sostenuti
per ogni esame, stampando anche il voto massimo. Successivamente,
filtrare i tentativi con voto minimo 18.
*/

select s.id, concat(s.name, ' ', s.surname) as fullname, s.registration_number, count(s.id) as exam_trys, max(es.vote) as max_vote
from students s
	join exam_student es
		on es.student_id = s.id
	join exams e
		on e.id = es.exam_id
group by s.id, s.name, s.surname, s.registration_number
having min(es.vote) >= 18
order by fullname;


#ESERCIZI GROUP BY

#1. Contare quanti iscritti ci sono stati ogni anno

select count(*)
from students s
group by year(s.enrolment_date);

#2. Contare gli insegnanti che hanno l'ufficio nello stesso edificio

select t.office_address, count(*) as office_qty
from teachers t
group by t.office_address;

#3. Calcolare la media dei voti di ogni appello d'esame

select e.id, avg(es.vote)
from exams e
	join exam_student es
		on es.exam_id = e.id
group by e.id;

#4. Contare quanti corsi di laurea ci sono per ogni dipartimento

select  depa.name, count(*) as degrees_qty
from degrees d
	join departments depa
		on depa.id = d.department_id
group by d.department_id, depa.name;