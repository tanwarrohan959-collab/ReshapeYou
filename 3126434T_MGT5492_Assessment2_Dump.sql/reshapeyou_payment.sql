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
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `Payment_ID` int NOT NULL AUTO_INCREMENT,
  `MemberID` int NOT NULL,
  `Payment_Date` date NOT NULL,
  `Amount` decimal(7,2) NOT NULL,
  `Payment_Method` enum('Cash','Card','Online') NOT NULL,
  `Payment_Type` enum('Membership','PT Package','Drop-in','Other') NOT NULL,
  `Reference_Number` varchar(50) DEFAULT NULL,
  `ProcessedByStaffID` int DEFAULT NULL,
  PRIMARY KEY (`Payment_ID`),
  KEY `fk_payment_staff` (`ProcessedByStaffID`),
  KEY `idx_payment_member_date` (`MemberID`,`Payment_Date`),
  KEY `idx_payment_type` (`Payment_Type`),
  CONSTRAINT `fk_payment_member` FOREIGN KEY (`MemberID`) REFERENCES `member` (`MemberID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_payment_staff` FOREIGN KEY (`ProcessedByStaffID`) REFERENCES `staff` (`StaffID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
INSERT INTO `payment` VALUES (1,1,'2025-02-28',55.00,'Card','Membership','INV-0001',2),(2,2,'2025-02-28',30.00,'Online','Membership','INV-0002',2),(3,3,'2025-02-28',90.00,'Card','Membership','INV-0003',2),(4,4,'2025-02-28',25.00,'Cash','Membership','INV-0004',8),(5,5,'2025-02-28',28.00,'Card','Membership','INV-0005',8),(6,6,'2025-03-01',30.00,'Card','Membership','INV-0006',8),(7,7,'2025-03-01',50.00,'Online','Membership','INV-0007',20),(8,8,'2025-03-01',90.00,'Card','Membership','INV-0008',20),(9,9,'2025-03-01',25.00,'Cash','Membership','INV-0009',20),(10,10,'2025-03-01',28.00,'Online','Membership','INV-0010',20),(11,11,'2025-03-02',30.00,'Card','Membership','INV-0011',28),(12,12,'2025-03-02',50.00,'Card','Membership','INV-0012',28),(13,13,'2025-03-02',90.00,'Online','Membership','INV-0013',28),(14,14,'2025-03-02',25.00,'Cash','Membership','INV-0014',28),(15,15,'2025-03-02',28.00,'Card','Membership','INV-0015',28),(16,16,'2025-03-03',30.00,'Card','Membership','INV-0016',36),(17,17,'2025-03-03',50.00,'Online','Membership','INV-0017',36),(18,18,'2025-03-03',90.00,'Card','Membership','INV-0018',36),(19,19,'2025-03-03',25.00,'Cash','Membership','INV-0019',36),(20,20,'2025-03-03',28.00,'Online','Membership','INV-0020',36),(21,21,'2025-03-04',30.00,'Card','Membership','INV-0021',45),(22,22,'2025-03-04',50.00,'Card','Membership','INV-0022',45),(23,23,'2025-03-04',90.00,'Online','Membership','INV-0023',45),(24,24,'2025-03-04',25.00,'Cash','Membership','INV-0024',45),(25,25,'2025-03-04',28.00,'Card','Membership','INV-0025',45),(26,26,'2025-03-05',30.00,'Card','Membership','INV-0026',53),(27,27,'2025-03-05',50.00,'Online','Membership','INV-0027',53),(28,28,'2025-03-05',90.00,'Card','Membership','INV-0028',53),(29,29,'2025-03-05',25.00,'Cash','Membership','INV-0029',53),(30,30,'2025-03-05',28.00,'Online','Membership','INV-0030',53),(31,31,'2025-03-06',90.00,'Card','PT Package','PT-0031',2),(32,32,'2025-03-06',40.00,'Card','Drop-in','DR-0032',8),(33,33,'2025-03-06',15.00,'Cash','Drop-in','DR-0033',20),(34,34,'2025-03-06',20.00,'Online','Other','OT-0034',28),(35,35,'2025-03-06',90.00,'Card','PT Package','PT-0035',36),(36,36,'2025-03-07',30.00,'Card','Membership','INV-0036',45),(37,37,'2025-03-07',50.00,'Online','Membership','INV-0037',53),(38,38,'2025-03-07',90.00,'Card','Membership','INV-0038',2),(39,39,'2025-03-07',25.00,'Cash','Membership','INV-0039',8),(40,40,'2025-03-07',28.00,'Online','Membership','INV-0040',20),(41,41,'2025-03-08',30.00,'Card','Membership','INV-0041',28),(42,42,'2025-03-08',50.00,'Card','Membership','INV-0042',36),(43,43,'2025-03-08',90.00,'Online','Membership','INV-0043',45),(44,44,'2025-03-08',25.00,'Cash','Membership','INV-0044',53),(45,45,'2025-03-08',28.00,'Card','Membership','INV-0045',2),(46,46,'2025-03-09',30.00,'Card','Membership','INV-0046',8),(47,47,'2025-03-09',50.00,'Online','Membership','INV-0047',20),(48,48,'2025-03-09',90.00,'Card','Membership','INV-0048',28),(49,49,'2025-03-09',25.00,'Cash','Membership','INV-0049',36),(50,50,'2025-03-09',28.00,'Online','Membership','INV-0050',45),(51,51,'2025-03-10',90.00,'Card','PT Package','PT-0051',3),(52,52,'2025-03-10',40.00,'Card','Drop-in','DR-0052',6),(53,53,'2025-03-10',15.00,'Cash','Drop-in','DR-0053',9),(54,54,'2025-03-10',20.00,'Online','Other','OT-0054',12),(55,55,'2025-03-10',90.00,'Card','PT Package','PT-0055',15),(56,3,'2025-03-26',25.00,'Cash','Membership',NULL,NULL),(57,3,'2025-03-26',25.00,'Cash','Membership',NULL,NULL);
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-08 17:14:14
