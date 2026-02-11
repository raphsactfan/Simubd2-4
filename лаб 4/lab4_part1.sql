USE hospital_db;

-- 1 запрос для создания временной таблицы через переменную типа TABLE

-- Создать временную таблицу для записи новых пациентов, которых нужно добавить в систему позже. Записать туда два будущих пациента
DROP TEMPORARY TABLE IF EXISTS TEMP;

CREATE TEMPORARY TABLE TEMP (
    id INT AUTO_INCREMENT PRIMARY KEY,
    familia VARCHAR(50),
    imya VARCHAR(50),
    data_priema DATETIME NOT NULL
);

INSERT INTO TEMP (familia, imya, data_priema) VALUES
('Новиков', 'Степан', NOW()),
('Алексеева', 'Лидия', NOW());

SELECT * FROM TEMP;

-- 2 запроса с использованием условной конструкции IF

-- Подсчитать количество пациентов. Если более 3 – вывести сообщение «Пациентов много», иначе «Пациентов мало»
DROP PROCEDURE IF EXISTS check_patients;

DELIMITER //
CREATE PROCEDURE check_patients()
BEGIN
    DECLARE cnt INT;
    SELECT COUNT(*) INTO cnt FROM patients;

    IF cnt > 3 THEN
        SELECT 'Пациентов много' AS result;
    ELSE
        SELECT 'Пациентов мало' AS result;
    END IF;
END //
DELIMITER ;
-- вызов процедуры
CALL check_patients();

-- Определить средний возраст пациентов. Если > 30, то «Преобладают взрослые пациенты», иначе «Преобладают молодые пациенты»
DROP PROCEDURE IF EXISTS check_avg_age;

DELIMITER //
CREATE PROCEDURE check_avg_age()
BEGIN
    DECLARE avg_age DOUBLE;

    SELECT AVG(vozrast) INTO avg_age FROM patients;

    IF avg_age > 30 THEN
        SELECT CONCAT('Преобладают взрослые пациенты: ', ROUND(avg_age)) AS result;
    ELSE
        SELECT CONCAT('Преобладают молодые пациенты: ', ROUND(avg_age)) AS result;
    END IF;
END //
DELIMITER ;

CALL check_avg_age();

-- 2 запроса с использованием цикла WHILE

-- Пронумеровать и вывести всех врачей
DROP PROCEDURE IF EXISTS list_doctors_one_table;

DELIMITER //
CREATE PROCEDURE list_doctors_one_table()
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE max_id INT;

    DROP TEMPORARY TABLE IF EXISTS temp_doctors;
    CREATE TEMPORARY TABLE temp_doctors (doctors VARCHAR(255));

    SELECT MAX(kod_vracha) INTO max_id FROM doctors;

    WHILE i <= max_id DO
        INSERT INTO temp_doctors
        SELECT CONCAT(i, '. ', familia, ' ', imya)
        FROM doctors WHERE kod_vracha = i;
        SET i = i + 1;
    END WHILE;

    SELECT * FROM temp_doctors;
END //
DELIMITER ;

CALL list_doctors_one_table();
 
-- Пронумеровать и вывести всех пациентов
DROP PROCEDURE IF EXISTS list_patients_one_table;

DELIMITER //
CREATE PROCEDURE list_patients_one_table()
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE max_id INT;

    DROP TEMPORARY TABLE IF EXISTS temp_patients;
    CREATE TEMPORARY TABLE temp_patients (patients VARCHAR(255));

    SELECT MAX(kod_pacienta) INTO max_id FROM patients;

    WHILE i <= max_id DO
        INSERT INTO temp_patients
        SELECT CONCAT(i, '. ', familia, ' ', imya)
        FROM patients WHERE kod_pacienta = i;
        SET i = i + 1;
    END WHILE;

    SELECT * FROM temp_patients;
END //
DELIMITER ;

CALL list_patients_one_table();

-- 1 запрос для создания скалярной функции

-- Вернуть ФИО врача по его ID
DROP FUNCTION IF EXISTS get_doctor_name;

DELIMITER //
CREATE FUNCTION get_doctor_name(d_id INT)
RETURNS VARCHAR(200)
DETERMINISTIC
BEGIN
    RETURN (SELECT CONCAT(familia, ' ', imya, ' ', otchestvo)
            FROM doctors WHERE kod_vracha = d_id);
END //
DELIMITER ;

SELECT get_doctor_name(1) AS 'Полное имя';

-- 2 запроса для создания процедуры без параметров

-- Вывести всех врачей с их должностями
DROP PROCEDURE IF EXISTS show_doctors;

DELIMITER //
CREATE PROCEDURE show_doctors()
BEGIN
    SELECT familia, imya, otchestvo, dolzhnost
    FROM doctors;
END //
DELIMITER ;

CALL show_doctors();

-- Вывести список всех операций с ФИО пациента
DROP PROCEDURE IF EXISTS list_operations;

DELIMITER //
CREATE PROCEDURE list_operations()
BEGIN
    SELECT o.opisanie_operacii,
           p.familia, p.imya, p.otchestvo
    FROM operations o
    JOIN patients p ON p.kod_pacienta = o.kod_pacienta;
END //
DELIMITER ;

CALL list_operations();

-- 2 запроса для создания процедуры c входным параметром

-- Вывести все операции конкретного хирурга
DROP PROCEDURE IF EXISTS operations_by_doc;

DELIMITER //
CREATE PROCEDURE operations_by_doc(IN d_id INT)
BEGIN
    SELECT * FROM operations WHERE kod_vracha = d_id;
END //
DELIMITER ;

CALL operations_by_doc(3);

-- Вывести всех пациентов выбранного пола
DROP PROCEDURE IF EXISTS patients_by_gender;

DELIMITER //
CREATE PROCEDURE patients_by_gender(IN g ENUM('М','Ж'))
BEGIN
    SELECT familia, imya, vozrast FROM patients WHERE pol = g;
END //
DELIMITER ;

CALL patients_by_gender('Ж');

-- 2 запроса для создания процедуры c входными параметрами и RETURN

-- Создать процедуру, которая принимает код пациента и возвращает 0, если возраст > 30 и 1, если ≤ 30
DROP FUNCTION IF EXISTS check_patient_age_func;

DELIMITER //
CREATE FUNCTION check_patient_age_func(p_id INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE age INT;
    SELECT vozrast INTO age FROM patients WHERE kod_pacienta = p_id;

    IF age > 30 THEN
        RETURN 0;
    ELSE
        RETURN 1;
    END IF;
END //
DELIMITER ;

SELECT check_patient_age_func(2) AS result;

-- Создать функцию, которая принимает дату и возвращает количество заболеваний, зарегистрированных в эту дату
DROP FUNCTION IF EXISTS count_cases_by_date;

DELIMITER //
CREATE FUNCTION count_cases_by_date(d DATE)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE cnt INT;

    SELECT COUNT(*) INTO cnt
    FROM medical_history
    WHERE data_zabolevania = d;

    RETURN cnt;
END //
DELIMITER ;

SELECT count_cases_by_date('2025-03-01') AS 'Количество заболеваний';

-- 2 запроса для создания процедуры обновления данных в таблице базы данных UPDATE

-- Создать процедуру, которая изменяет адрес врача по ID
DROP PROCEDURE IF EXISTS update_doctor_address;

DELIMITER //
CREATE PROCEDURE update_doctor_address(IN d_id INT, IN new_address VARCHAR(150))
BEGIN
    UPDATE doctors
    SET adres = new_address
    WHERE kod_vracha = d_id;
END //
DELIMITER ;

CALL update_doctor_address(1, 'ул. Сурганова, 15');

-- Создать процедуру, увеличивающую стаж всех врачей на указанное количество лет
DROP PROCEDURE IF EXISTS increase_experience;

DELIMITER //
CREATE PROCEDURE increase_experience(IN add_years INT)
BEGIN
    UPDATE doctors
    SET stazh_raboty = stazh_raboty + add_years;
END //
DELIMITER ;

CALL increase_experience(2);

-- 2 запроса для создания процедуры извлечения данных из таблиц базы данных SELECT

-- Создать процедуру для получения истории болезни пациента по ID
DROP PROCEDURE IF EXISTS get_medical_history;

DELIMITER //
CREATE PROCEDURE get_medical_history(IN p_id INT)
BEGIN
    SELECT kod_istorii, diagnoz, data_zabolevania, data_vylechivania, vid_lechenia
    FROM medical_history
    WHERE kod_pacienta = p_id;
END //
DELIMITER ;

CALL get_medical_history(1);

-- Получить список пациентов, которых лечил конкретный врач
DROP PROCEDURE IF EXISTS get_patients_by_doctor;

DELIMITER //
CREATE PROCEDURE get_patients_by_doctor(IN d_id INT)
BEGIN
    SELECT DISTINCT p.familia, p.imya, p.otchestvo, m.diagnoz
    FROM patients p
    JOIN medical_history m ON p.kod_pacienta = m.kod_pacienta
    WHERE m.kod_vracha = d_id;
END //
DELIMITER ;

CALL get_patients_by_doctor(2);