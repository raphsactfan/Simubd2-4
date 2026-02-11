USE hospital_db;

-- удаление таблиц, если они уже существуют
DROP TABLE IF EXISTS treatment_list;
DROP TABLE IF EXISTS medical_history;
DROP TABLE IF EXISTS operations;
DROP TABLE IF EXISTS patients;
DROP TABLE IF EXISTS doctors;

-- таблица с врачами
CREATE TABLE doctors (
  kod_vracha INT AUTO_INCREMENT PRIMARY KEY,
  familia VARCHAR(50) NOT NULL,
  imya VARCHAR(50) NOT NULL,
  otchestvo VARCHAR(50),
  dolzhnost VARCHAR(100) NOT NULL,
  stazh_raboty INT NOT NULL CHECK (stazh_raboty >= 0),
  nauchnoe_zvanie VARCHAR(100),
  adres VARCHAR(150) NOT NULL
);

-- таблица с пациентами
CREATE TABLE patients (
  kod_pacienta INT AUTO_INCREMENT PRIMARY KEY,
  familia VARCHAR(50) NOT NULL,
  imya VARCHAR(50) NOT NULL,
  otchestvo VARCHAR(50),
  adress VARCHAR(150) NOT NULL,
  gorod VARCHAR(100) NOT NULL,
  vozrast INT NOT NULL CHECK (vozrast > 0),
  pol VARCHAR(5) NOT NULL CHECK (pol IN ('М', 'Ж'))
);

-- таблица с операциями
CREATE TABLE operations (
  kod_operacii INT AUTO_INCREMENT PRIMARY KEY,
  opisanie_operacii VARCHAR(255) NOT NULL,
  kod_vracha INT NOT NULL,
  kod_pacienta INT NOT NULL,
  data_operacii DATE NOT NULL,
  rezultat_operacii VARCHAR(255) NOT NULL,
  FOREIGN KEY (kod_vracha) REFERENCES doctors(kod_vracha)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  FOREIGN KEY (kod_pacienta) REFERENCES patients(kod_pacienta)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

-- таблица с историей болезни
CREATE TABLE medical_history (
  kod_istorii INT AUTO_INCREMENT PRIMARY KEY,
  kod_pacienta INT NOT NULL,
  kod_vracha INT NOT NULL,
  diagnoz VARCHAR(255) NOT NULL,
  data_zabolevania DATE NOT NULL,
  data_vylechivania DATE,
  vid_lechenia VARCHAR(20) NOT NULL CHECK (vid_lechenia IN ('Амбулаторное', 'Стационарное')),
  FOREIGN KEY (kod_pacienta) REFERENCES patients(kod_pacienta)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  FOREIGN KEY (kod_vracha) REFERENCES doctors(kod_vracha)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

-- таблица с листом лечения
CREATE TABLE treatment_list (
  kod_lista INT AUTO_INCREMENT PRIMARY KEY,
  kod_istorii INT,
  data_lecheniya DATE NOT NULL,
  lekarstva VARCHAR(255) NOT NULL,
  temperatura DECIMAL(4,1) NOT NULL CHECK (temperatura BETWEEN 34.0 AND 44.0),
  davlenie VARCHAR(10) NOT NULL CHECK (davlenie REGEXP '^[0-9]{2,3}/[0-9]{2,3}$'),
  sostoyanie VARCHAR(10) NOT NULL CHECK (sostoyanie IN ('Тяжелое', 'Среднее', 'Легкое')),
  FOREIGN KEY (kod_istorii) REFERENCES medical_history(kod_istorii)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

-- ==================
-- ДАННЫЕ ДЛЯ ТАБЛИЦ
-- ==================

-- ВРАЧИ
INSERT INTO doctors (familia, imya, otchestvo, dolzhnost, stazh_raboty, nauchnoe_zvanie, adres)
VALUES
('Иванов', 'Пётр', 'Сергеевич', 'Хирург', 10, 'Кандидат наук', 'ул. Ленина, 10'),
('Сидорова', 'Анна', 'Павловна', 'Терапевт', 7, NULL, 'ул. Советская, 5'),
('Козлов', 'Игорь', 'Алексеевич', 'Офтальмолог', 15, 'Доктор наук', 'ул. Победы, 23'),
('Михайлов', 'Владимир', 'Иванович', 'Кардиолог', 9, NULL, 'ул. Гагарина, 1'),
('Поляков', 'Денис', 'Юрьевич', 'Хирург', 12, 'Кандидат наук', 'ул. Парковая, 8');

-- ПАЦИЕНТЫ
INSERT INTO patients (familia, imya, otchestvo, adress, gorod, vozrast, pol)
VALUES
('Петров', 'Андрей', 'Николаевич', 'ул. Октябрьская, 3', 'Минск', 35, 'М'),
('Кузнецова', 'Мария', 'Игоревна', 'ул. Калинина, 12', 'Гродно', 29, 'Ж'),
('Смирнов', 'Егор', 'Сергеевич', 'ул. Лермонтова, 5', 'Брест', 41, 'М'),
('Соколова', 'Дарья', 'Викторовна', 'ул. Победы, 20', 'Витебск', 33, 'Ж'),
('Федоров', 'Олег', 'Павлович', 'ул. Кирова, 15', 'Могилёв', 27, 'М');

-- ОПЕРАЦИИ
INSERT INTO operations (opisanie_operacii, kod_vracha, kod_pacienta, data_operacii, rezultat_operacii)
VALUES
('Удаление аппендицита', 1, 1, '2025-01-12', 'Успешно'),
('Коррекция носа', 3, 2, '2025-02-18', 'Без осложнений'),
('Удаление катаракты', 3, 3, '2025-03-10', 'Успешно'),
('Операция на сердце', 4, 4, '2025-04-02', 'Осложнений нет'),
('Удаление грыжи', 1, 5, '2025-05-20', 'Быстрое восстановление');

-- ИСТОРИИ БОЛЕЗНЕЙ
INSERT INTO medical_history (kod_pacienta, kod_vracha, diagnoz, data_zabolevania, data_vylechivania, vid_lechenia)
VALUES
(1, 2, 'Аппендицит', '2025-01-10', '2025-01-20', 'Стационарное'),
(2, 3, 'Нос искривлен', '2025-02-05', '2025-02-25', 'Стационарное'),
(3, 3, 'Катаракта', '2025-03-01', '2025-03-15', 'Стационарное'),
(4, 4, 'Болезнь сердца', '2025-03-25', NULL, 'Стационарное'),
(5, 2, 'Поясничная грыжа', '2025-05-10', '2025-05-25', 'Амбулаторное');

-- ЛИСТЫ ЛЕЧЕНИЯ
INSERT INTO treatment_list (kod_istorii, data_lecheniya, lekarstva, temperatura, davlenie, sostoyanie)
VALUES
(1, '2025-01-12', 'Парацетамол', 37.8, '125/80', 'Среднее'),
(2, '2025-02-10', 'Називин', 36.9, '120/75', 'Легкое'),
(3, '2025-03-05', 'Тобрекс, Ибупрофен', 37.2, '118/76', 'Среднее'),
(4, '2025-04-05', 'Нитроглицерин', 38.0, '140/90', 'Тяжелое'),
(5, '2025-05-15', 'Ибупрофен', 36.8, '122/78', 'Легкое');
