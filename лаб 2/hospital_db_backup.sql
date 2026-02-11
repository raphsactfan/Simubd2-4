-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: hospital_db
-- ------------------------------------------------------
-- Server version	8.3.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `doctors`
--

DROP TABLE IF EXISTS `doctors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctors` (
  `kod_vracha` int NOT NULL AUTO_INCREMENT,
  `familia` varchar(50) NOT NULL,
  `imya` varchar(50) NOT NULL,
  `otchestvo` varchar(50) DEFAULT NULL,
  `dolzhnost` varchar(100) NOT NULL,
  `stazh_raboty` int NOT NULL,
  `nauchnoe_zvanie` varchar(100) DEFAULT NULL,
  `adres` varchar(150) NOT NULL,
  PRIMARY KEY (`kod_vracha`),
  CONSTRAINT `doctors_chk_1` CHECK ((`stazh_raboty` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctors`
--

LOCK TABLES `doctors` WRITE;
/*!40000 ALTER TABLE `doctors` DISABLE KEYS */;
INSERT INTO `doctors` VALUES (1,'Иванов','Пётр','Сергеевич','Хирург',10,'Кандидат наук','ул. Ленина, 10'),(2,'Сидорова','Анна','Павловна','Терапевт',7,NULL,'ул. Советская, 5'),(3,'Козлов','Игорь','Алексеевич','Офтальмолог',15,'Доктор наук','ул. Победы, 23'),(4,'Михайлов','Владимир','Иванович','Кардиолог',9,NULL,'ул. Гагарина, 1'),(5,'Поляков','Денис','Юрьевич','Хирург',12,'Кандидат наук','ул. Парковая, 8');
/*!40000 ALTER TABLE `doctors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medical_history`
--

DROP TABLE IF EXISTS `medical_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medical_history` (
  `kod_istorii` int NOT NULL AUTO_INCREMENT,
  `kod_pacienta` int NOT NULL,
  `kod_vracha` int NOT NULL,
  `diagnoz` varchar(255) NOT NULL,
  `data_zabolevania` date NOT NULL,
  `data_vylechivania` date DEFAULT NULL,
  `vid_lechenia` enum('Амбулаторное','Стационарное') NOT NULL,
  PRIMARY KEY (`kod_istorii`),
  KEY `kod_pacienta` (`kod_pacienta`),
  KEY `kod_vracha` (`kod_vracha`),
  CONSTRAINT `medical_history_ibfk_1` FOREIGN KEY (`kod_pacienta`) REFERENCES `patients` (`kod_pacienta`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `medical_history_ibfk_2` FOREIGN KEY (`kod_vracha`) REFERENCES `doctors` (`kod_vracha`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medical_history`
--

LOCK TABLES `medical_history` WRITE;
/*!40000 ALTER TABLE `medical_history` DISABLE KEYS */;
INSERT INTO `medical_history` VALUES (1,1,2,'Аппендицит','2025-01-10','2025-01-20','Стационарное'),(2,2,3,'Нос искривлен','2025-02-05','2025-02-25','Стационарное'),(3,3,3,'Катаракта','2025-03-01','2025-03-15','Стационарное'),(4,4,4,'Болезнь сердца','2025-03-25','2025-04-15','Стационарное'),(5,5,2,'Поясничная грыжа','2025-05-10','2025-05-25','Амбулаторное');
/*!40000 ALTER TABLE `medical_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `operations`
--

DROP TABLE IF EXISTS `operations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `operations` (
  `kod_operacii` int NOT NULL AUTO_INCREMENT,
  `opisanie_operacii` varchar(255) NOT NULL,
  `kod_vracha` int NOT NULL,
  `kod_pacienta` int NOT NULL,
  `data_operacii` date NOT NULL,
  `rezultat_operacii` varchar(255) NOT NULL,
  PRIMARY KEY (`kod_operacii`),
  KEY `kod_vracha` (`kod_vracha`),
  KEY `kod_pacienta` (`kod_pacienta`),
  CONSTRAINT `operations_ibfk_1` FOREIGN KEY (`kod_vracha`) REFERENCES `doctors` (`kod_vracha`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `operations_ibfk_2` FOREIGN KEY (`kod_pacienta`) REFERENCES `patients` (`kod_pacienta`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `operations`
--

LOCK TABLES `operations` WRITE;
/*!40000 ALTER TABLE `operations` DISABLE KEYS */;
INSERT INTO `operations` VALUES (1,'Удаление аппендицита',1,1,'2025-01-12','Успешно'),(2,'Коррекция носа',3,2,'2025-02-18','Без осложнений'),(3,'Удаление катаракты',3,3,'2025-03-10','Успешно'),(4,'Операция на сердце',4,4,'2025-04-02','Осложнений нет'),(5,'Удаление грыжи',1,5,'2025-05-20','Быстрое восстановление');
/*!40000 ALTER TABLE `operations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients`
--

DROP TABLE IF EXISTS `patients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients` (
  `kod_pacienta` int NOT NULL AUTO_INCREMENT,
  `familia` varchar(50) NOT NULL,
  `imya` varchar(50) NOT NULL,
  `otchestvo` varchar(50) DEFAULT NULL,
  `adress` varchar(150) NOT NULL,
  `gorod` varchar(100) NOT NULL,
  `vozrast` int NOT NULL,
  `pol` enum('М','Ж') NOT NULL,
  PRIMARY KEY (`kod_pacienta`),
  CONSTRAINT `patients_chk_1` CHECK ((`vozrast` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients`
--

LOCK TABLES `patients` WRITE;
/*!40000 ALTER TABLE `patients` DISABLE KEYS */;
INSERT INTO `patients` VALUES (1,'Петров','Андрей','Николаевич','ул. Октябрьская, 3','Минск',35,'М'),(2,'Кузнецова','Мария','Игоревна','ул. Калинина, 12','Гродно',29,'Ж'),(3,'Смирнов','Егор','Сергеевич','ул. Лермонтова, 5','Брест',41,'М'),(4,'Соколова','Дарья','Викторовна','ул. Победы, 20','Витебск',33,'Ж'),(5,'Федоров','Олег','Павлович','ул. Кирова, 15','Могилёв',27,'М');
/*!40000 ALTER TABLE `patients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `treatment_list`
--

DROP TABLE IF EXISTS `treatment_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `treatment_list` (
  `kod_lista` int NOT NULL AUTO_INCREMENT,
  `kod_istorii` int DEFAULT NULL,
  `data_lecheniya` date NOT NULL,
  `lekarstva` varchar(255) NOT NULL,
  `temperatura` decimal(4,1) NOT NULL,
  `davlenie` varchar(10) NOT NULL,
  `sostoyanie` enum('Тяжелое','Среднее','Легкое') NOT NULL,
  PRIMARY KEY (`kod_lista`),
  KEY `kod_istorii` (`kod_istorii`),
  CONSTRAINT `treatment_list_ibfk_1` FOREIGN KEY (`kod_istorii`) REFERENCES `medical_history` (`kod_istorii`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `treatment_list_chk_1` CHECK ((`temperatura` between 34.0 and 44.0)),
  CONSTRAINT `treatment_list_chk_2` CHECK (regexp_like(`davlenie`,_utf8mb4'^[0-9]{2,3}/[0-9]{2,3}$'))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `treatment_list`
--

LOCK TABLES `treatment_list` WRITE;
/*!40000 ALTER TABLE `treatment_list` DISABLE KEYS */;
INSERT INTO `treatment_list` VALUES (1,1,'2025-01-12','Парацетамол',37.8,'125/80','Среднее'),(2,2,'2025-02-10','Називин',36.9,'120/75','Легкое'),(3,3,'2025-03-05','Тобрекс, Ибупрофен',37.2,'118/76','Среднее'),(4,4,'2025-04-05','Нитроглицерин',38.0,'140/90','Тяжелое'),(5,5,'2025-05-15','Ибупрофен',36.8,'122/78','Легкое');
/*!40000 ALTER TABLE `treatment_list` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-22 14:20:12
