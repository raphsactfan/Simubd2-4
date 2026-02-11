USE hospital_db;

-- 2 запроса с использованием функции COUNT

-- Посчитать количество всех врачей
SELECT COUNT(*) AS 'Всего врачей' FROM doctors;
-- Посчитать количество операций для каждого врача
SELECT kod_vracha AS 'Код врача', COUNT(*) AS 'Кол-во операций' FROM operations GROUP BY kod_vracha;

-- 2 запроса с использованием функции SUM;

-- Вывести суммарный стаж врачей по должностям
SELECT dolzhnost, SUM(stazh_raboty) AS 'Суммарный стаж' FROM doctors GROUP BY dolzhnost;
-- Вывести суммарное количество дней лечения пациентов по виду лечения
SELECT vid_lechenia, SUM(DATEDIFF(data_vylechivania, data_zabolevania)) AS 'Кол-во дней' FROM medical_history
WHERE data_vylechivania IS NOT NULL GROUP BY vid_lechenia;

-- 2 запроса с использованием функций UPPER, LOWER

-- Преобразовать фамилии пациентов в верхний регистр
SELECT UPPER(familia) AS familia_upper FROM patients;
-- Преобразовать имена врачей в нижний регистр
SELECT LOWER(imya) AS imya_lower FROM doctors;

-- 2 запроса с использованием временных функций;

-- Вывести количество дней, которое прошло с каждой операции
SELECT opisanie_operacii, data_operacii, DATEDIFF(CURDATE(), data_operacii) AS 'Дней с операции' FROM operations;
-- Вывести всех пациентов, заболевших в марте, и их диагноз
SELECT p.familia, m.diagnoz, m.data_zabolevania FROM medical_history m
JOIN patients p ON m.kod_pacienta = p.kod_pacienta WHERE MONTH(m.data_zabolevania) = 3;

-- 2 запроса с использованием группировки по одному столбцу

-- Вывести количество пациентов по городам
SELECT gorod, COUNT(*) AS num_patients FROM patients GROUP BY gorod;
-- Вывести количество пациентов каждого пола
SELECT pol, COUNT(kod_pacienta) AS 'Количество пациентов' FROM patients GROUP BY pol;

-- 2 запроса на использование группировки по нескольким столбцам

-- Вывести среднюю температуру пациентов по врачу и виду лечения
SELECT  mh.kod_vracha, mh.vid_lechenia, AVG(tl.temperatura) AS avg_temp FROM medical_history mh
JOIN treatment_list tl ON mh.kod_istorii = tl.kod_istorii GROUP BY mh.kod_vracha, mh.vid_lechenia;
-- Вывести количество листов лечения по состоянию и виду лечения
SELECT tl.sostoyanie, mh.vid_lechenia, COUNT(*) AS 'Кол-во листов' FROM treatment_list tl
JOIN medical_history mh ON tl.kod_istorii = mh.kod_istorii GROUP BY tl.sostoyanie, mh.vid_lechenia;

-- 2 запроса с использованием условия отбора групп HAVING

-- Вывести врачей с более чем 1 операцией
SELECT kod_vracha, COUNT(*) AS num_operations FROM operations GROUP BY kod_vracha HAVING COUNT(*) > 1;
-- Вывести состояния пациентов и их среднюю температуру для каждого состояния, где средняя температура выше 37
SELECT sostoyanie, AVG(temperatura) AS avg_temp FROM treatment_list GROUP BY sostoyanie HAVING AVG(temperatura) > 37.0;

-- 2 запроса с использованием фразы HAVING без фразы GROUP BY

-- Вывести количество врачей, если оно больше 3
SELECT COUNT(*) AS total_doctors FROM doctors HAVING COUNT(*) >= 3;
-- Вывести максимальный возраст пациента, если он больше 40
SELECT MAX(vozrast) AS 'Макс возраст' FROM patients HAVING MAX(vozrast) > 40;

-- 2 запроса с использованием сортировки по столбцу

-- Вывести врачей по стажу работы по убыванию
SELECT familia, imya, stazh_raboty FROM doctors ORDER BY stazh_raboty DESC;
-- Вывести пациентов по возрасту по возрастанию
SELECT familia, imya, vozrast FROM patients ORDER BY vozrast ASC;

-- 2 запроса на добавление новых данных в таблицу

INSERT INTO patients (familia, imya, otchestvo, adress, gorod, vozrast, pol)
VALUES ('Новиков', 'Алексей', 'Сергеевич', 'ул. Новая, 10', 'Минск', 40, 'М');
INSERT INTO doctors (familia, imya, otchestvo, dolzhnost, stazh_raboty, nauchnoe_zvanie, adres)
VALUES ('Смирнова', 'Елена', 'Павловна', 'Терапевт', 5, NULL, 'ул. Лесная, 7');

-- 2 запроса на добавление новых данных по результатам запроса в качестве вставляемого значения

-- Добавить новую операцию для пациента «Петров», назначив врача «Иванов»
INSERT INTO operations (opisanie_operacii, kod_vracha, kod_pacienta, data_operacii, rezultat_operacii)
VALUES ( 'Удаление миндалин', (SELECT kod_vracha FROM doctors WHERE familia = 'Иванов'),
(SELECT kod_pacienta FROM patients WHERE familia = 'Петров'), '2025-06-15', 'Успешно' );
-- Добавить новый лист лечения для пациента «Петров», взяв kod_istorii из его истории болезни
INSERT INTO treatment_list (kod_istorii, data_lecheniya, lekarstva, temperatura, davlenie, sostoyanie)
VALUES ( (SELECT kod_istorii FROM medical_history WHERE kod_pacienta = (SELECT kod_pacienta FROM patients WHERE familia = 'Петров')), 
'2025-06-01', 'Анальгин', 37.5, '120/80', 'Среднее' );

-- 2 запроса на обновление существующих данных в таблице

-- Повысить стаж всех врачей на 1 год
UPDATE doctors SET stazh_raboty = stazh_raboty + 1;
-- Изменить город для пациента Андрей Петров
UPDATE patients SET gorod = 'Брест' WHERE familia = 'Петров' AND imya = 'Андрей';

-- 2 запроса на обновление существующих данных по результатам подзапроса во фразе WHERE

-- Повысить стаж врачей, которые сделали больше 1 операции
UPDATE doctors SET stazh_raboty = stazh_raboty + 1 WHERE kod_vracha IN ( SELECT kod_vracha FROM operations GROUP BY kod_vracha HAVING COUNT(*) > 1 );
-- Обновить результат операции на «Успешно» для всех пациентов с диагнозом «Катаракта»
UPDATE operations SET rezultat_operacii = 'Успешно' WHERE kod_pacienta IN ( SELECT kod_pacienta FROM medical_history WHERE diagnoz = 'Болезнь сердца' );

-- 2 запроса на удаление существующих данных

-- Удалить пациентов младше 30 лет
DELETE FROM patients WHERE vozrast < 30;
-- Удалить все листы лечения с состоянием «Легкое»
DELETE FROM treatment_list WHERE sostoyanie = 'Легкое';




