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
-- Table structure for table `membershiptype`
--

DROP TABLE IF EXISTS `membershiptype`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `membershiptype` (
  `MembershipTypeID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(50) NOT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `Monthly_Fee` decimal(7,2) NOT NULL,
  `MaxClasses_PerWeek` int DEFAULT NULL,
  `IncludesPTSessions` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`MembershipTypeID`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `membershiptype`
--

LOCK TABLES `membershiptype` WRITE;
/*!40000 ALTER TABLE `membershiptype` DISABLE KEYS */;
INSERT INTO `membershiptype` VALUES (1,'Standard 1','Standard access plan 1',30.00,3,0),(2,'Standard 2','Standard access plan 2',30.00,3,0),(3,'Standard 3','Standard access plan 3',30.00,3,0),(4,'Standard 4','Standard access plan 4',30.00,3,0),(5,'Standard 5','Standard access plan 5',30.00,3,0),(6,'Standard 6','Standard access plan 6',30.00,3,0),(7,'Standard 7','Standard access plan 7',30.00,3,0),(8,'Standard 8','Standard access plan 8',30.00,3,0),(9,'Standard 9','Standard access plan 9',30.00,3,0),(10,'Standard 10','Standard access plan 10',30.00,3,0),(11,'Premium 11','Premium access plan 11',50.00,7,0),(12,'Premium 12','Premium access plan 12',50.00,7,0),(13,'Premium 13','Premium access plan 13',50.00,7,0),(14,'Premium 14','Premium access plan 14',50.00,7,0),(15,'Premium 15','Premium access plan 15',50.00,7,0),(16,'Premium 16','Premium access plan 16',50.00,7,0),(17,'Premium 17','Premium access plan 17',50.00,7,0),(18,'Premium 18','Premium access plan 18',50.00,7,0),(19,'Premium 19','Premium access plan 19',50.00,7,0),(20,'Premium 20','Premium access plan 20',50.00,7,0),(21,'PT Plus 21','PT Plus plan 21',90.00,7,1),(22,'PT Plus 22','PT Plus plan 22',90.00,7,1),(23,'PT Plus 23','PT Plus plan 23',90.00,7,1),(24,'PT Plus 24','PT Plus plan 24',90.00,7,1),(25,'PT Plus 25','PT Plus plan 25',90.00,7,1),(26,'PT Plus 26','PT Plus plan 26',90.00,7,1),(27,'PT Plus 27','PT Plus plan 27',90.00,7,1),(28,'PT Plus 28','PT Plus plan 28',90.00,7,1),(29,'PT Plus 29','PT Plus plan 29',90.00,7,1),(30,'PT Plus 30','PT Plus plan 30',90.00,7,1),(31,'Weekend 31','Weekend-only access 31',25.00,2,0),(32,'Weekend 32','Weekend-only access 32',25.00,2,0),(33,'Weekend 33','Weekend-only access 33',25.00,2,0),(34,'Weekend 34','Weekend-only access 34',25.00,2,0),(35,'Weekend 35','Weekend-only access 35',25.00,2,0),(36,'Weekend 36','Weekend-only access 36',25.00,2,0),(37,'Weekend 37','Weekend-only access 37',25.00,2,0),(38,'Morning 38','Morning access plan 38',28.00,4,0),(39,'Morning 39','Morning access plan 39',28.00,4,0),(40,'Morning 40','Morning access plan 40',28.00,4,0),(41,'Morning 41','Morning access plan 41',28.00,4,0),(42,'Morning 42','Morning access plan 42',28.00,4,0),(43,'Morning 43','Morning access plan 43',28.00,4,0),(44,'Morning 44','Morning access plan 44',28.00,4,0),(45,'Corporate 45','Corporate plan 45',60.00,7,0),(46,'Corporate 46','Corporate plan 46',60.00,7,0),(47,'Corporate 47','Corporate plan 47',60.00,7,0),(48,'Corporate 48','Corporate plan 48',60.00,7,0),(49,'Student 49','Student plan 49',25.00,4,0),(50,'Student 50','Student plan 50',25.00,4,0),(51,'Student 51','Student plan 51',25.00,4,0),(52,'Student 52','Student plan 52',25.00,4,0),(53,'Student 53','Student plan 53',25.00,4,0),(54,'Student 54','Student plan 54',25.00,4,0),(55,'Student 55','Student plan 55',25.00,4,0);
/*!40000 ALTER TABLE `membershiptype` ENABLE KEYS */;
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
