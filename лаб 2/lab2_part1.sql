-- создание бд
CREATE DATABASE IF NOT EXISTS hospital_db;

-- переключение на бд
USE hospital_db;

-- создание ролей
CREATE ROLE IF NOT EXISTS 'admin_role';
CREATE ROLE IF NOT EXISTS 'doctor_role';
CREATE ROLE IF NOT EXISTS 'nurse_role';

-- назначение прав
GRANT ALL PRIVILEGES ON hospital_db.* TO 'admin_role';

-- врач может читать, добавлять и редактировать данные
GRANT SELECT, INSERT, UPDATE ON hospital_db.patients TO 'doctor_role';
GRANT SELECT, INSERT, UPDATE ON hospital_db.medical_history TO 'doctor_role';
GRANT SELECT, INSERT, UPDATE ON hospital_db.treatment_list TO 'doctor_role';
GRANT SELECT, INSERT, UPDATE ON hospital_db.operations TO 'doctor_role';

-- медсестра может просматривать пациентов и истории, редактирование назначений
GRANT SELECT ON hospital_db.patients TO 'nurse_role';
GRANT SELECT ON hospital_db.medical_history TO 'nurse_role';
GRANT SELECT, INSERT, UPDATE ON hospital_db.treatment_list TO 'nurse_role';

-- создание пользователей
CREATE USER IF NOT EXISTS 'admin_user'@'localhost' IDENTIFIED BY 'AdminPass123!';
CREATE USER IF NOT EXISTS 'dr_ivan'@'localhost' IDENTIFIED BY 'DrIvan2025!';
CREATE USER IF NOT EXISTS 'nurse_anna'@'localhost' IDENTIFIED BY 'NurseAnna2025!';

-- привязка ролей к пользователям
GRANT 'admin_role' TO 'admin_user'@'localhost';
GRANT 'doctor_role' TO 'dr_ivan'@'localhost';
GRANT 'nurse_role' TO 'nurse_anna'@'localhost';