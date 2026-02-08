-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: reshapeyou
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff` (
  `StaffID` int NOT NULL AUTO_INCREMENT,
  `First_Name` varchar(50) NOT NULL,
  `Last_Name` varchar(50) NOT NULL,
  `Role` enum('Manager','Reception','Trainer','Maintenance') NOT NULL,
  `Hire_Date` date NOT NULL,
  `End_Date` date DEFAULT NULL,
  `Phone` varchar(20) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `Specialisation` varchar(100) DEFAULT NULL,
  `HourlyRate` decimal(7,2) DEFAULT NULL,
  `ActiveFlag` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`StaffID`),
  UNIQUE KEY `Email` (`Email`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff`
--

LOCK TABLES `staff` WRITE;
/*!40000 ALTER TABLE `staff` DISABLE KEYS */;
INSERT INTO `staff` VALUES (1,'Rohan','Sharma','Manager','2024-01-10',NULL,'07111 100001','staff1@reshapeyou.com','Operations',25.00,1),(2,'Sara','Khan','Reception','2024-02-01',NULL,'07111 100002','staff2@reshapeyou.com','Front Desk',12.50,1),(3,'Lewis','Brown','Trainer','2024-02-15',NULL,'07111 100003','staff3@reshapeyou.com','Strength',20.00,1),(4,'Anita','Patel','Trainer','2024-03-01',NULL,'07111 100004','staff4@reshapeyou.com','Yoga',19.00,1),(5,'Mark','Jones','Maintenance','2024-03-05',NULL,'07111 100005','staff5@reshapeyou.com','Equipment',14.00,1),(6,'Emma','Clark','Trainer','2024-03-10',NULL,'07111 100006','staff6@reshapeyou.com','Zumba',18.50,1),(7,'David','Wilson','Trainer','2024-03-12',NULL,'07111 100007','staff7@reshapeyou.com','Boxing',19.50,1),(8,'Olivia','Hall','Reception','2024-03-15',NULL,'07111 100008','staff8@reshapeyou.com','Memberships',12.75,1),(9,'Noah','Roberts','Trainer','2024-03-18',NULL,'07111 100009','staff9@reshapeyou.com','HIIT',19.25,1),(10,'Mia','Edwards','Trainer','2024-03-20',NULL,'07111 100010','staff10@reshapeyou.com','Pilates',18.75,1),(11,'Ethan','Walker','Maintenance','2024-03-22',NULL,'07111 100011','staff11@reshapeyou.com','Cleaning',13.50,1),(12,'Ava','Thompson','Trainer','2024-03-24',NULL,'07111 100012','staff12@reshapeyou.com','Spin',18.90,1),(13,'Liam','White','Trainer','2024-03-26',NULL,'07111 100013','staff13@reshapeyou.com','CrossFit',20.50,1),(14,'Isla','Harris','Reception','2024-03-28',NULL,'07111 100014','staff14@reshapeyou.com','Sales',12.60,1),(15,'Jacob','Martin','Trainer','2024-03-30',NULL,'07111 100015','staff15@reshapeyou.com','MMA',21.00,1),(16,'Sophie','Lewis','Trainer','2024-04-01',NULL,'07111 100016','staff16@reshapeyou.com','Yoga',19.25,1),(17,'Mason','Young','Maintenance','2024-04-03',NULL,'07111 100017','staff17@reshapeyou.com','Repairs',14.25,1),(18,'Chloe','King','Trainer','2024-04-05',NULL,'07111 100018','staff18@reshapeyou.com','Dance',18.40,1),(19,'Logan','Scott','Trainer','2024-04-07',NULL,'07111 100019','staff19@reshapeyou.com','Strength',20.10,1),(20,'Lily','Green','Reception','2024-04-09',NULL,'07111 100020','staff20@reshapeyou.com','Admin',12.40,1),(21,'Harry','Baker','Trainer','2024-04-11',NULL,'07111 100021','staff21@reshapeyou.com','Boxing',19.80,1),(22,'Grace','Adams','Trainer','2024-04-13',NULL,'07111 100022','staff22@reshapeyou.com','Cardio',18.60,1),(23,'Oscar','Nelson','Trainer','2024-04-15',NULL,'07111 100023','staff23@reshapeyou.com','Strength',20.20,1),(24,'Freya','Carter','Trainer','2024-04-17',NULL,'07111 100024','staff24@reshapeyou.com','Yoga',19.30,1),(25,'Leo','Mitchell','Maintenance','2024-04-19',NULL,'07111 100025','staff25@reshapeyou.com','Maintenance',14.10,1),(26,'Ella','Perez','Trainer','2024-04-21',NULL,'07111 100026','staff26@reshapeyou.com','Zumba',18.55,1),(27,'Joshua','Robinson','Trainer','2024-04-23',NULL,'07111 100027','staff27@reshapeyou.com','Spin',18.95,1),(28,'Poppy','Turner','Reception','2024-04-25',NULL,'07111 100028','staff28@reshapeyou.com','Front Desk',12.55,1),(29,'Daniel','Phillips','Trainer','2024-04-27',NULL,'07111 100029','staff29@reshapeyou.com','HIIT',19.35,1),(30,'Ruby','Campbell','Trainer','2024-04-29',NULL,'07111 100030','staff30@reshapeyou.com','Dance',18.70,1),(31,'Arthur','Parker','Trainer','2024-05-01',NULL,'07111 100031','staff31@reshapeyou.com','CrossFit',20.40,1),(32,'Evie','Evans','Trainer','2024-05-03',NULL,'07111 100032','staff32@reshapeyou.com','Pilates',18.65,1),(33,'James','Collins','Maintenance','2024-05-05',NULL,'07111 100033','staff33@reshapeyou.com','Equipment',14.30,1),(34,'Harper','Stewart','Trainer','2024-05-07',NULL,'07111 100034','staff34@reshapeyou.com','Yoga',19.15,1),(35,'Theo','Morris','Trainer','2024-05-09',NULL,'07111 100035','staff35@reshapeyou.com','Strength',20.05,1),(36,'Millie','Rogers','Reception','2024-05-11',NULL,'07111 100036','staff36@reshapeyou.com','Sales',12.45,1),(37,'Aria','Reed','Trainer','2024-05-13',NULL,'07111 100037','staff37@reshapeyou.com','Cardio',18.80,1),(38,'Harrison','Cook','Trainer','2024-05-15',NULL,'07111 100038','staff38@reshapeyou.com','Boxing',19.60,1),(39,'Rosie','Morgan','Trainer','2024-05-17',NULL,'07111 100039','staff39@reshapeyou.com','Zumba',18.50,1),(40,'Jaxon','Bell','Trainer','2024-05-19',NULL,'07111 100040','staff40@reshapeyou.com','Strength',20.30,1),(41,'Imogen','Murphy','Trainer','2024-05-21',NULL,'07111 100041','staff41@reshapeyou.com','Yoga',19.05,1),(42,'Louie','Bailey','Maintenance','2024-05-23',NULL,'07111 100042','staff42@reshapeyou.com','Cleaning',13.70,1),(43,'Phoebe','Rivera','Trainer','2024-05-25',NULL,'07111 100043','staff43@reshapeyou.com','Spin',18.85,1),(44,'Riley','Cooper','Trainer','2024-05-27',NULL,'07111 100044','staff44@reshapeyou.com','HIIT',19.45,1),(45,'Sienna','Richardson','Reception','2024-05-29',NULL,'07111 100045','staff45@reshapeyou.com','Admin',12.35,1),(46,'Adam','Cox','Trainer','2024-05-31',NULL,'07111 100046','staff46@reshapeyou.com','Strength',20.15,1),(47,'Matilda','Howard','Trainer','2024-06-02',NULL,'07111 100047','staff47@reshapeyou.com','Dance',18.60,1),(48,'Ryan','Ward','Trainer','2024-06-04',NULL,'07111 100048','staff48@reshapeyou.com','Boxing',19.70,1),(49,'Eliza','Torres','Trainer','2024-06-06',NULL,'07111 100049','staff49@reshapeyou.com','Yoga',19.10,1),(50,'Finn','Peterson','Maintenance','2024-06-08',NULL,'07111 100050','staff50@reshapeyou.com','Repairs',14.20,1),(51,'Nancy','Gray','Trainer','2024-06-10',NULL,'07111 100051','staff51@reshapeyou.com','Zumba',18.45,1),(52,'Caleb','Ramirez','Trainer','2024-06-12',NULL,'07111 100052','staff52@reshapeyou.com','Spin',18.90,1),(53,'Lottie','James','Reception','2024-06-14',NULL,'07111 100053','staff53@reshapeyou.com','Front Desk',12.50,1),(54,'Jude','Watson','Trainer','2024-06-16',NULL,'07111 100054','staff54@reshapeyou.com','HIIT',19.55,1),(55,'Bella','Brooks','Trainer','2024-06-18',NULL,'07111 100055','staff55@reshapeyou.com','Pilates',18.70,1);
/*!40000 ALTER TABLE `staff` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-08 17:14:15
