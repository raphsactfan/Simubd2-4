USE hospital_db;

-- Создать функцию для выполнения четырех арифметических операций “+”, “- ”, “*” и “/” над целыми операндами типа bigint, 
-- выполнив кодирование и проверку
DROP FUNCTION IF EXISTS Calculator;
 
DELIMITER //
CREATE FUNCTION Calculator(
    Opd1 BIGINT,
    Opd2 BIGINT,
    Oprt CHAR(1)
)
RETURNS BIGINT
DETERMINISTIC
BEGIN
    DECLARE Result BIGINT;

    CASE Oprt
        WHEN '+' THEN SET Result = Opd1 + Opd2;
        WHEN '-' THEN SET Result = Opd1 - Opd2;
        WHEN '*' THEN SET Result = Opd1 * Opd2;
        WHEN '/' THEN 
            IF Opd2 <> 0 THEN
                SET Result = Opd1 / Opd2;
            ELSE
                SET Result = NULL;
            END IF;
        ELSE
            SET Result = 0;
    END CASE;

    RETURN Result;
END //
DELIMITER ;

SELECT Calculator(4, 5, '+') AS Plus,
       Calculator (10, 5, '-') AS Minus,
       Calculator(3, 7, '*') AS Mult,
       Calculator(64, 4, '/') AS Division;

-- Создать функцию, возвращающую таблицу с динамическим набором столбцов, выполнив кодирование и тестирование
DROP PROCEDURE IF EXISTS GetPatientsByCity;

DELIMITER //
CREATE PROCEDURE GetPatientsByCity(IN cityName VARCHAR(100))
BEGIN
    SELECT kod_pacienta, familia, imya, gorod
    FROM patients
    WHERE gorod = cityName
    ORDER BY familia, imya;
END //
DELIMITER ;

CALL GetPatientsByCity('Минск');

-- Создать функцию, разбивающую входную строку на подстроки, используя в качестве разделителя пробелы, выполнив кодирование и тестирование
DROP PROCEDURE ParseMedicines;

DELIMITER //
CREATE PROCEDURE ParseMedicines(IN input_string TEXT)
BEGIN
    DECLARE temp_string TEXT;
    DECLARE position INT;
    DECLARE counter INT DEFAULT 1;

    -- Удаляем возможные пробелы и лишние разделители
    SET input_string = TRIM(BOTH ';' FROM input_string);

    -- Создаём временную таблицу для вывода
    DROP TEMPORARY TABLE IF EXISTS temp_result;
    CREATE TEMPORARY TABLE temp_result (
        Nomer INT,
        Lekarstvo VARCHAR(255)
    );

    WHILE LENGTH(input_string) > 0 DO
        SET position = LOCATE(';', input_string);

        IF position > 0 THEN
            SET temp_string = TRIM(SUBSTRING(input_string, 1, position - 1));
            INSERT INTO temp_result VALUES (counter, temp_string);
            SET input_string = SUBSTRING(input_string, position + 1);
            SET counter = counter + 1;
        ELSE
            INSERT INTO temp_result VALUES (counter, TRIM(input_string));
            SET input_string = '';
        END IF;
    END WHILE;

    SELECT * FROM temp_result;
END //
DELIMITER ;

CALL ParseMedicines('Парацетамол;Ибупрофен;Амоксициллин');
