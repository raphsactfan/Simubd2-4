USE hospital_db;

-- 3 простейших запроса с использованием операторов сравнения

-- Найти всех врачей, у которых стаж работы больше 10 лет
SELECT * FROM doctors WHERE stazh_raboty > 10;
-- Вывести пациентов, которым меньше 30 лет
SELECT familia, imya, vozrast FROM patients WHERE vozrast < 30;
-- Найти операции, проведённые после 1 марта 2025 года
SELECT opisanie_operacii, data_operacii FROM operations WHERE data_operacii > '2025-03-01';

-- 3 запроса с использованием логических операторов AND, OR и NOT

-- Найти пациентов из города Гродно или Витебск
SELECT familia, imya, gorod FROM patients WHERE (gorod = 'Гродно' OR gorod = 'Витебск');
-- Найти врачей, у которых есть научное звание и стаж работы более 8 лет
SELECT familia, imya, nauchnoe_zvanie, stazh_raboty FROM doctors WHERE nauchnoe_zvanie IS NOT NULL AND stazh_raboty > 8;
-- Вывести названия лекарств для пациентов, у которых состояние не среднее
SELECT lekarstva, sostoyanie FROM treatment_list WHERE NOT sostoyanie = 'Среднее';

-- 2 запроса на использование комбинации логических операторов

-- Найти хирургов или кардиологов, имеющих научное звание и стаж не менее 10 лет
SELECT familia, imya, dolzhnost, stazh_raboty, nauchnoe_zvanie FROM doctors WHERE (dolzhnost = 'Хирург' OR dolzhnost = 'Кардиолог') AND nauchnoe_zvanie IS NOT NULL AND stazh_raboty >= 10;
-- Вывести пациентов мужского пола из Минска или Бреста, которые старше 30 лет
SELECT familia, imya, gorod, vozrast, pol FROM patients WHERE (gorod = 'Минск' OR gorod = 'Брест') AND vozrast > 30 AND pol = 'М';

-- 2 запроса на использование выражений над столбцами

-- Вывести фамилию, имя и стаж работы врачей в месяцах
SELECT familia, imya, stazh_raboty * 12 AS stazh_v_mesyacah FROM doctors;
-- Вывести общее количество дней лечения каждого пациента
SELECT kod_pacienta, DATEDIFF(data_vylechivania, data_zabolevania) AS dni_lecheniya FROM medical_history;

-- 2 запроса с проверкой на принадлежность множеству

-- Найти врачей с должностями «Хирург» или «Кардиолог»
SELECT familia, imya, dolzhnost FROM doctors WHERE dolzhnost IN ('Хирург', 'Кардиолог');
-- Вывести пациентов, проживающих в городах Минск, Гродно или Витебск
SELECT familia, imya, gorod FROM patients WHERE gorod IN ('Минск', 'Гродно', 'Витебск');

-- 2 запроса с проверкой на принадлежность диапазону значений

-- Найти врачей со стажем работы от 8 до 12 лет
SELECT familia, imya, stazh_raboty FROM doctors WHERE stazh_raboty BETWEEN 8 AND 12;
-- Вывести пациентов в возрасте от 25 до 35 лет
SELECT familia, imya, vozrast FROM patients WHERE vozrast BETWEEN 25 AND 35;

-- 2 запроса с проверкой на соответствие шаблону

-- Найти врачей, чьи фамилии начинаются на букву «К»
SELECT familia, imya FROM doctors WHERE familia LIKE 'К%';
-- Найти пациентов, проживающих на улице, содержащей «бед»
SELECT familia, imya, adress FROM patients WHERE adress LIKE '%бед%';

-- 2 запроса с проверкой на неопределенное значение

-- Найти врачей, у которых нет научного звания
SELECT familia, imya, dolzhnost, nauchnoe_zvanie FROM doctors WHERE nauchnoe_zvanie IS NULL;
-- Найти записи истории болезни, где не указана дата выздоровления
SELECT kod_istorii, diagnoz, data_zabolevania, data_vylechivania FROM medical_history WHERE data_vylechivania IS NULL;

