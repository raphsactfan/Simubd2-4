USE hospital_db;

-- Два запроса с использованием декартового произведения двух таблиц

-- Вывести все комбинации пациентов и врачей
SELECT patients.familia AS 'Пациент', doctors.familia AS 'Врач' FROM patients, doctors;
-- Вывести все комбинации операций и лекарств в листах лечения
SELECT operations.opisanie_operacii AS 'Операции', treatment_list.lekarstva AS 'Листы лечения' FROM operations, treatment_list;

-- Три запроса с использованием соединения двух таблиц по равенству

-- Вывести фамилии и имена пациентов вместе с их диагнозами
SELECT p.familia, p.imya, mh.diagnoz FROM patients p JOIN medical_history mh ON p.kod_pacienta = mh.kod_pacienta;
-- Вывести фамилии и имена врачей вместе с описанием операций, которые они проводили
SELECT d.familia, d.imya, o.opisanie_operacii FROM doctors d JOIN operations o ON d.kod_vracha = o.kod_vracha;
-- Вывести коды историй болезни и назначенные лекарства из листов лечения
SELECT mh.kod_istorii, mh.diagnoz, t.lekarstva FROM medical_history mh JOIN treatment_list t ON mh.kod_istorii = t.kod_istorii;

-- 2 запроса с использованием соединения двух таблиц по равенству и условием отбора

-- Вывести фамилии и имена пациентов старше 30 лет с их диагнозами
SELECT p.familia, p.imya, p.vozrast, mh.diagnoz FROM patients p JOIN medical_history mh ON p.kod_pacienta = mh.kod_pacienta WHERE p.vozrast > 30;
-- Вывести фамилии хирургов и описание операций, которые они проводили
SELECT d.familia, o.opisanie_operacii FROM doctors d JOIN operations o ON d.kod_vracha = o.kod_vracha WHERE d.dolzhnost = 'Хирург';

-- 2 запроса с использованием соединения по трём таблицам

-- Вывести фамилии пациентов, фамилии их врачей и диагнозы пациентов
SELECT p.familia AS 'Пациент', d.familia AS 'Врач', mh.diagnoz FROM patients p 
JOIN medical_history mh ON p.kod_pacienta = mh.kod_pacienta 
JOIN doctors d ON mh.kod_vracha = d.kod_vracha;
-- Вывести фамилии пациентов, даты их операций и фамилии врачей, которые эти операции проводили
SELECT p.familia AS 'Пациент', d.familia AS 'Врач', o.data_operacii AS 'Дата операции' FROM operations o 
JOIN patients p ON o.kod_pacienta = p.kod_pacienta 
JOIN doctors d ON o.kod_vracha = d.kod_vracha;

-- 2 запроса с использованием левого внешнего соединения

-- Вывести всех врачей и операции, которые они проводили
SELECT d.familia, o.opisanie_operacii FROM doctors d LEFT JOIN operations o ON d.kod_vracha = o.kod_vracha;
-- Вывести список всех врачей с указанием пациентов, которых они лечили
SELECT d.familia AS 'Врач', p.familia AS 'Пациент' FROM doctors d 
LEFT JOIN medical_history mh ON d.kod_vracha = mh.kod_vracha 
LEFT JOIN patients p ON mh.kod_pacienta = p.kod_pacienta;

-- 2 запроса с использованием правого внешнего соединения

-- Вывести все истории болезни и соответствующих пациентов, включая те, у которых не указан пациент
SELECT p.familia, mh.diagnoz FROM patients p RIGHT JOIN medical_history mh ON p.kod_pacienta = mh.kod_pacienta;
-- Вывести все операции и врачей, которые их проводили, включая те, у которых не указан врач
SELECT d.familia, o.opisanie_operacii FROM doctors d RIGHT JOIN operations o ON d.kod_vracha = o.kod_vracha;

-- 2 запроса с использованием симметричного соединения и удаление избыточности

-- Вывести все пары врачей с одинаковой должностью
SELECT d1.familia AS 'Врач1', d2.familia AS 'Врач2', d1.dolzhnost AS 'Должность' FROM doctors d1
JOIN doctors d2 ON d1.dolzhnost = d2.dolzhnost AND d1.kod_vracha < d2.kod_vracha;
-- Вывести пары врачей с одинаковым научным званием
SELECT d1.familia AS 'Врач1', d2.familia AS 'Врач2', d1.nauchnoe_zvanie AS 'Научное звание' FROM doctors d1
JOIN doctors d2 ON d1.nauchnoe_zvanie = d2.nauchnoe_zvanie AND d1.kod_vracha < d2.kod_vracha AND d1.nauchnoe_zvanie IS NOT NULL;


