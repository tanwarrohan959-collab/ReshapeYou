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
-- Table structure for table `class`
--

DROP TABLE IF EXISTS `class`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `class` (
  `ClassID` int NOT NULL AUTO_INCREMENT,
  `Class_Name` varchar(50) NOT NULL,
  `Difficulty_Level` enum('Beginner','Intermediate','Advanced') NOT NULL,
  `Duration_Minutes` int NOT NULL,
  PRIMARY KEY (`ClassID`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `class`
--

LOCK TABLES `class` WRITE;
/*!40000 ALTER TABLE `class` DISABLE KEYS */;
INSERT INTO `class` VALUES (1,'Strength Training 1','Intermediate',60),(2,'Strength Training 2','Intermediate',60),(3,'Strength Training 3','Intermediate',60),(4,'Zumba 1','Beginner',45),(5,'Zumba 2','Beginner',45),(6,'Zumba 3','Beginner',45),(7,'Yoga Flow 1','Beginner',60),(8,'Yoga Flow 2','Beginner',60),(9,'Yoga Flow 3','Beginner',60),(10,'HIIT Blast 1','Advanced',30),(11,'HIIT Blast 2','Advanced',30),(12,'HIIT Blast 3','Advanced',30),(13,'Boxing Fundamentals 1','Intermediate',60),(14,'Boxing Fundamentals 2','Intermediate',60),(15,'Boxing Fundamentals 3','Intermediate',60),(16,'Pilates Core 1','Beginner',55),(17,'Pilates Core 2','Beginner',55),(18,'Spin Express 1','Intermediate',40),(19,'Spin Express 2','Intermediate',40),(20,'Dance Cardio 1','Beginner',50),(21,'Dance Cardio 2','Beginner',50),(22,'CrossFit Intro 1','Advanced',45),(23,'CrossFit Intro 2','Advanced',45),(24,'Mobility & Stretch 1','Beginner',45),(25,'Mobility & Stretch 2','Beginner',45),(26,'Strength Training 4','Intermediate',60),(27,'Strength Training 5','Intermediate',60),(28,'Zumba 4','Beginner',45),(29,'Zumba 5','Beginner',45),(30,'Yoga Flow 4','Beginner',60),(31,'Yoga Flow 5','Beginner',60),(32,'HIIT Blast 4','Advanced',30),(33,'HIIT Blast 5','Advanced',30),(34,'Boxing Fundamentals 4','Intermediate',60),(35,'Boxing Fundamentals 5','Intermediate',60),(36,'Pilates Core 3','Beginner',55),(37,'Pilates Core 4','Beginner',55),(38,'Spin Express 3','Intermediate',40),(39,'Spin Express 4','Intermediate',40),(40,'Dance Cardio 3','Beginner',50),(41,'Dance Cardio 4','Beginner',50),(42,'CrossFit Intro 3','Advanced',45),(43,'CrossFit Intro 4','Advanced',45),(44,'Mobility & Stretch 3','Beginner',45),(45,'Mobility & Stretch 4','Beginner',45),(46,'Strength Training 6','Intermediate',60),(47,'Strength Training 7','Intermediate',60),(48,'Zumba 6','Beginner',45),(49,'Zumba 7','Beginner',45),(50,'Yoga Flow 6','Beginner',60),(51,'Yoga Flow 7','Beginner',60),(52,'HIIT Blast 6','Advanced',30),(53,'HIIT Blast 7','Advanced',30),(54,'Pilates Core 5','Beginner',55),(55,'Spin Express 5','Intermediate',40),(56,'CrossFit Intro 5','Advanced',45);
/*!40000 ALTER TABLE `class` ENABLE KEYS */;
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
