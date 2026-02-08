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
-- Table structure for table `member`
--

DROP TABLE IF EXISTS `member`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `member` (
  `MemberID` int NOT NULL AUTO_INCREMENT,
  `First_Name` varchar(50) NOT NULL,
  `LastN_ame` varchar(50) NOT NULL,
  `DateOfBirth` date NOT NULL,
  `Gender` enum('Male','Female','Other') DEFAULT NULL,
  `Phone` varchar(20) NOT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `Address_Line` varchar(100) DEFAULT NULL,
  `City` varchar(50) DEFAULT NULL,
  `Postcode` varchar(10) DEFAULT NULL,
  `MembershipTypeID` int NOT NULL,
  `Join_Date` date NOT NULL,
  `Status` enum('Active','Frozen','Cancelled') DEFAULT 'Active',
  `AssignedTrainerID` int DEFAULT NULL,
  PRIMARY KEY (`MemberID`),
  UNIQUE KEY `Email` (`Email`),
  KEY `fk_member_trainer` (`AssignedTrainerID`),
  KEY `idx_member_membership` (`MembershipTypeID`),
  CONSTRAINT `fk_member_membership` FOREIGN KEY (`MembershipTypeID`) REFERENCES `membershiptype` (`MembershipTypeID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_member_trainer` FOREIGN KEY (`AssignedTrainerID`) REFERENCES `staff` (`StaffID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=111 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `member`
--

LOCK TABLES `member` WRITE;
/*!40000 ALTER TABLE `member` DISABLE KEYS */;
INSERT INTO `member` VALUES (1,'Priya','Mehta','1995-06-12','Female','07112 200001','member1@example.com','10 Hill Street','Glasgow','G1 1AA',2,'2025-01-05','Active',3),(2,'James','Wilson','1990-09-23','Male','07112 200002','member2@example.com','22 River Road','Glasgow','G1 1AB',1,'2025-01-06','Active',3),(3,'Aisha','Ali','1998-03-08','Female','07112 200003','member3@example.com','5 Park Lane','Glasgow','G1 1AC',3,'2025-01-07','Active',4),(4,'Tom','Fraser','1987-11-30','Male','07112 200004','member4@example.com','8 Queen Street','Glasgow','G1 1AD',4,'2025-01-08','Active',9),(5,'Neha','Singh','1993-12-19','Female','07112 200005','member5@example.com','3 King Close','Glasgow','G1 1AE',5,'2025-01-09','Frozen',4),(6,'Rahul','Verma','1994-04-15','Male','07112 200006','member6@example.com','12 Oak Avenue','Glasgow','G1 1AF',6,'2025-01-10','Active',6),(7,'Emily','Johnson','1997-07-21','Female','07112 200007','member7@example.com','7 Maple Street','Glasgow','G1 1AG',7,'2025-01-11','Active',7),(8,'Liam','Brown','1992-01-30','Male','07112 200008','member8@example.com','19 Birch Road','Glasgow','G1 1AH',8,'2025-01-12','Active',8),(9,'Sofia','Garcia','1999-05-10','Female','07112 200009','member9@example.com','4 Cedar Lane','Glasgow','G1 1AJ',9,'2025-01-13','Active',10),(10,'Oliver','Davis','1988-08-18','Male','07112 200010','member10@example.com','6 Elm Street','Glasgow','G1 1AK',10,'2025-01-14','Active',11),(11,'Isabella','Miller','1996-02-14','Female','07112 200011','member11@example.com','11 Pine Close','Glasgow','G1 1AL',11,'2025-01-15','Active',12),(12,'Noah','Martinez','1991-10-05','Male','07112 200012','member12@example.com','21 Willow Way','Glasgow','G1 1AM',12,'2025-01-16','Active',13),(13,'Mia','Hernandez','1998-09-09','Female','07112 200013','member13@example.com','9 Spruce Court','Glasgow','G1 1AN',13,'2025-01-17','Active',14),(14,'Ethan','Lopez','1989-03-03','Male','07112 200014','member14@example.com','15 Ash Drive','Glasgow','G1 1AP',14,'2025-01-18','Active',15),(15,'Ava','Gonzalez','1994-11-11','Female','07112 200015','member15@example.com','2 Ivy Street','Glasgow','G1 1AQ',15,'2025-01-19','Active',16),(16,'Lucas','Wilson','1993-07-07','Male','07112 200016','member16@example.com','14 Rose Lane','Glasgow','G1 1AR',16,'2025-01-20','Active',17),(17,'Amelia','Anderson','1997-01-01','Female','07112 200017','member17@example.com','18 Lily Road','Glasgow','G1 1AS',17,'2025-01-21','Active',18),(18,'Logan','Thomas','1990-06-06','Male','07112 200018','member18@example.com','20 Daisy Close','Glasgow','G1 1AT',18,'2025-01-22','Active',19),(19,'Harper','Taylor','1995-09-19','Female','07112 200019','member19@example.com','16 Poppy Place','Glasgow','G1 1AU',19,'2025-01-23','Active',20),(20,'Jacob','Moore','1992-02-22','Male','07112 200020','member20@example.com','30 Orchid Way','Glasgow','G1 1AW',20,'2025-01-24','Active',21),(21,'Ella','Jackson','1996-04-24','Female','07112 200021','member21@example.com','32 Tulip Court','Glasgow','G1 1AX',21,'2025-01-25','Active',22),(22,'Michael','Martin','1987-12-12','Male','07112 200022','member22@example.com','34 Violet Road','Glasgow','G1 1AY',22,'2025-01-26','Active',23),(23,'Grace','Lee','1999-08-08','Female','07112 200023','member23@example.com','36 Iris Street','Glasgow','G1 1AZ',23,'2025-01-27','Active',24),(24,'Henry','Perez','1991-03-13','Male','07112 200024','member24@example.com','38 Fern Lane','Glasgow','G1 1BA',24,'2025-01-28','Active',25),(25,'Chloe','Thompson','1993-05-15','Female','07112 200025','member25@example.com','40 Palm Avenue','Glasgow','G1 1BB',25,'2025-01-29','Active',26),(26,'Benjamin','White','1992-09-09','Male','07112 200026','member26@example.com','42 Oak Court','Glasgow','G1 1BC',26,'2025-01-30','Active',27),(27,'Lily','Harris','1998-10-10','Female','07112 200027','member27@example.com','44 Maple Road','Glasgow','G1 1BD',27,'2025-01-31','Active',28),(28,'Daniel','Sanchez','1989-11-20','Male','07112 200028','member28@example.com','46 Birch Street','Glasgow','G1 1BE',28,'2025-02-01','Active',29),(29,'Sofia','Clark','1994-01-18','Female','07112 200029','member29@example.com','48 Cedar Way','Glasgow','G1 1BF',29,'2025-02-02','Active',30),(30,'Jack','Ramirez','1988-02-28','Male','07112 200030','member30@example.com','50 Spruce Close','Glasgow','G1 1BG',30,'2025-02-03','Active',31),(31,'Scarlett','Lewis','1996-03-30','Female','07112 200031','member31@example.com','52 Elm Place','Glasgow','G1 1BH',31,'2025-02-04','Active',32),(32,'Samuel','Walker','1991-04-04','Male','07112 200032','member32@example.com','54 Pine Lane','Glasgow','G1 1BJ',32,'2025-02-05','Active',33),(33,'Hannah','Young','1997-05-05','Female','07112 200033','member33@example.com','56 Willow Road','Glasgow','G1 1BK',33,'2025-02-06','Active',34),(34,'Matthew','Hall','1993-06-06','Male','07112 200034','member34@example.com','58 Ash Street','Glasgow','G1 1BL',34,'2025-02-07','Active',35),(35,'Zara','Allen','1999-07-07','Female','07112 200035','member35@example.com','60 Ivy Close','Glasgow','G1 1BM',35,'2025-02-08','Active',36),(36,'Joseph','King','1987-08-08','Male','07112 200036','member36@example.com','62 Rose Court','Glasgow','G1 1BN',36,'2025-02-09','Active',37),(37,'Maya','Wright','1994-09-09','Female','07112 200037','member37@example.com','64 Lily Way','Glasgow','G1 1BP',37,'2025-02-10','Active',38),(38,'Owen','Scott','1989-10-10','Male','07112 200038','member38@example.com','66 Daisy Road','Glasgow','G1 1BQ',38,'2025-02-11','Active',39),(39,'Layla','Torres','1995-11-11','Female','07112 200039','member39@example.com','68 Poppy Street','Glasgow','G1 1BR',39,'2025-02-12','Active',40),(40,'Ryan','Nguyen','1992-12-12','Male','07112 200040','member40@example.com','70 Orchid Close','Glasgow','G1 1BS',40,'2025-02-13','Active',41),(41,'Ellie','Hill','1996-01-01','Female','07112 200041','member41@example.com','72 Tulip Lane','Glasgow','G1 1BT',41,'2025-02-14','Active',42),(42,'Luke','Green','1990-02-02','Male','07112 200042','member42@example.com','74 Violet Court','Glasgow','G1 1BU',42,'2025-02-15','Active',43),(43,'Abigail','Adams','1998-03-03','Female','07112 200043','member43@example.com','76 Iris Road','Glasgow','G1 1BW',43,'2025-02-16','Active',44),(44,'Jayden','Bennett','1991-04-04','Male','07112 200044','member44@example.com','78 Fern Close','Glasgow','G1 1BX',44,'2025-02-17','Active',45),(45,'Rosie','Gray','1997-05-05','Female','07112 200045','member45@example.com','80 Palm Street','Glasgow','G1 1BY',45,'2025-02-18','Active',46),(46,'Carter','Price','1988-06-06','Male','07112 200046','member46@example.com','82 Oak Lane','Glasgow','G1 1BZ',46,'2025-02-19','Active',47),(47,'Erin','Ross','1993-07-07','Female','07112 200047','member47@example.com','84 Maple Close','Glasgow','G1 1CA',47,'2025-02-20','Active',48),(48,'Blake','Hughes','1992-08-08','Male','07112 200048','member48@example.com','86 Birch Court','Glasgow','G1 1CB',48,'2025-02-21','Active',49),(49,'Nina','Foster','1999-09-09','Female','07112 200049','member49@example.com','88 Cedar Road','Glasgow','G1 1CC',49,'2025-02-22','Active',50),(50,'Tyler','Perry','1990-10-10','Male','07112 200050','member50@example.com','90 Spruce Street','Glasgow','G1 1CD',50,'2025-02-23','Active',51),(51,'Heidi','Russell','1995-11-11','Female','07112 200051','member51@example.com','92 Elm Road','Glasgow','G1 1CE',51,'2025-02-24','Active',52),(52,'Elliot','Burns','1989-12-12','Male','07112 200052','member52@example.com','94 Pine Close','Glasgow','G1 1CF',52,'2025-02-25','Active',53),(53,'Paige','Stone','1994-01-15','Female','07112 200053','member53@example.com','96 Willow Street','Glasgow','G1 1CG',53,'2025-02-26','Active',54),(54,'Reece','Hudson','1992-02-16','Male','07112 200054','member54@example.com','98 Ash Lane','Glasgow','G1 1CH',54,'2025-02-27','Active',55),(55,'Alicia','Reid','1997-03-17','Female','07112 200055','member55@example.com','100 Ivy Court','Glasgow','G1 1CJ',55,'2025-02-28','Cancelled',NULL);
/*!40000 ALTER TABLE `member` ENABLE KEYS */;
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
