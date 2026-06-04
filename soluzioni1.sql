/*
Selezionare tutti gli studenti nati nel 1990 (160)
*/
SELECT `s`.*
FROM `students` AS `s`
WHERE `s`.`date_of_birth` LIKE '1990%';


/*
Selezionare tutti i corsi che valgono più di 10 crediti (479)
*/
SELECT `c`.*
FROM `courses` AS `c`
WHERE `c`.`cfu` > 10;

/*
Selezionare tutti gli studenti che hanno più di 30 anni
*/
SELECT `s`.*
FROM `students` AS `s`
WHERE `s`.`date_of_birth` < '1996-01-01';

/*
Selezionare tutti i corsi del primo semestre del primo anno di un qualsiasi corso di
laurea (286)
*/
SELECT `c`.*
FROM `courses` AS `c`
WHERE (`c`.`period` = 'I semestre') AND (`c`.`year` = 1 );

/*
Selezionare tutti gli appelli d'esame che avvengono nel pomeriggio (dopo le 14) del
20/06/2020 (21)
*/
SELECT `ex`.*
FROM `exams` AS `ex`
WHERE (`ex`.`date` = '2020-06-20') AND (`ex`.`hour` > '14:00:00');

/*
Selezionare tutti i corsi di laurea magistrale (38)
*/
SELECT `d`.*
FROM `degrees` AS `d`
WHERE `d`.`level` = 'magistrale';

/*
Da quanti dipartimenti è composta l'università? (12)
*/
SELECT COUNT(`depa`.`id`)
FROM `departments` AS `depa`;

/*
Quanti sono gli insegnanti che non hanno un numero di telefono? (50)
*/
SELECT COUNT(`t`.`id`)
FROM `teachers` AS `t`
WHERE `t`.`phone` IS NULL;
