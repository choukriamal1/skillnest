-- MySQL dump 10.13  Distrib 8.4.13, for Linux (x86_64)
--
-- Host: localhost    Database: skillnest
-- ------------------------------------------------------
-- Server version	8.4.13

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `lessons`
--

DROP TABLE IF EXISTS `lessons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lessons` (
  `id` int NOT NULL AUTO_INCREMENT,
  `titre` varchar(100) NOT NULL,
  `position` int NOT NULL,
  `duree_min` int NOT NULL,
  `course_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `course_id` (`course_id`),
  CONSTRAINT `lessons_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `lessons_chk_1` CHECK ((`position` > 0)),
  CONSTRAINT `lessons_chk_2` CHECK ((`duree_min` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lessons`
--

LOCK TABLES `lessons` WRITE;
/*!40000 ALTER TABLE `lessons` DISABLE KEYS */;
INSERT INTO `lessons` VALUES (1,'Introduction',1,15,1),(2,'Les bases',2,25,1),(3,'Exercices pratiques',3,30,1),(4,'Présentation',1,10,2),(5,'Les fondamentaux',2,20,2),(6,'Application pratique',3,35,2),(7,'Découverte',1,15,3),(8,'Concepts principaux',2,30,3),(9,'Projet pratique',3,40,3),(10,'Introduction',1,20,4),(11,'Apprentissage',2,25,4),(12,'Mise en pratique',3,35,4),(13,'Premiers pas',1,15,5),(14,'Approfondissement',2,30,5),(15,'Exercices',3,45,5),(16,'Présentation générale',1,10,6),(17,'Partie avancée',2,25,6),(18,'Projet final',3,50,6),(19,'Introduction',1,15,1),(20,'Les bases',2,25,1),(21,'Exercices pratiques',3,30,1),(22,'Présentation',1,10,2),(23,'Les fondamentaux',2,20,2),(24,'Application pratique',3,35,2),(25,'Découverte',1,15,3),(26,'Concepts principaux',2,30,3),(27,'Projet pratique',3,40,3),(28,'Introduction',1,20,4),(29,'Apprentissage',2,25,4),(30,'Mise en pratique',3,35,4),(31,'Premiers pas',1,15,5),(32,'Approfondissement',2,30,5),(33,'Exercices',3,45,5),(34,'Présentation générale',1,10,6),(35,'Partie avancée',2,25,6),(36,'Projet final',3,50,6),(37,'Introduction',1,15,1),(38,'Les bases',2,25,1),(39,'Exercices pratiques',3,30,1),(40,'Présentation',1,10,2),(41,'Les fondamentaux',2,20,2),(42,'Application pratique',3,35,2),(43,'Découverte',1,15,3),(44,'Concepts principaux',2,30,3),(45,'Projet pratique',3,40,3),(46,'Introduction',1,20,4),(47,'Apprentissage',2,25,4),(48,'Mise en pratique',3,35,4),(49,'Premiers pas',1,15,5),(50,'Approfondissement',2,30,5),(51,'Exercices',3,45,5),(52,'Présentation générale',1,10,6),(53,'Partie avancée',2,25,6),(54,'Projet final',3,50,6);
/*!40000 ALTER TABLE `lessons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `enrollments`
--

DROP TABLE IF EXISTS `enrollments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `enrollments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date_jour` date NOT NULL DEFAULT (curdate()),
  `progression` int NOT NULL DEFAULT '0',
  `user_id` int NOT NULL,
  `course_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `course_id` (`course_id`),
  CONSTRAINT `enrollments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `enrollments_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `enrollments_chk_1` CHECK ((`progression` between 0 and 100))
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enrollments`
--

LOCK TABLES `enrollments` WRITE;
/*!40000 ALTER TABLE `enrollments` DISABLE KEYS */;
INSERT INTO `enrollments` VALUES (1,'2026-12-24',20,2,1),(2,'2026-12-24',50,2,2),(3,'2026-12-24',0,2,3),(4,'2026-12-24',100,3,1),(5,'2026-12-24',30,3,2),(6,'2026-12-24',70,4,2),(7,'2026-12-24',40,4,3),(8,'2026-12-24',0,4,4),(9,'2026-12-24',60,5,1),(10,'2026-12-24',80,5,4),(11,'2026-12-24',100,6,2),(12,'2026-12-24',25,6,5),(13,'2026-12-24',50,7,3),(14,'2026-12-24',90,7,5),(15,'2026-12-24',10,8,1),(16,'2026-12-24',30,8,4),(17,'2026-12-24',0,8,6),(18,'2026-12-24',60,9,5),(19,'2026-12-24',100,9,6),(20,'2026-12-24',50,2,1),(21,'2026-12-24',20,2,1),(22,'2026-12-24',50,2,2),(23,'2026-12-24',0,2,3),(24,'2026-12-24',100,3,1),(25,'2026-12-24',30,3,2),(26,'2026-12-24',70,4,2),(27,'2026-12-24',40,4,3),(28,'2026-12-24',0,4,4),(29,'2026-12-24',60,5,1),(30,'2026-12-24',80,5,4),(31,'2026-12-24',100,6,2),(32,'2026-12-24',25,6,5),(33,'2026-12-24',50,7,3),(34,'2026-12-24',90,7,5),(35,'2026-12-24',10,8,1),(36,'2026-12-24',30,8,4),(37,'2026-12-24',0,8,6),(38,'2026-12-24',60,9,5),(39,'2026-12-24',100,9,6),(40,'2026-12-24',50,2,1),(41,'2026-12-24',20,2,1),(42,'2026-12-24',50,2,2),(43,'2026-12-24',0,2,3),(44,'2026-12-24',100,3,1),(45,'2026-12-24',30,3,2),(46,'2026-12-24',70,4,2),(47,'2026-12-24',40,4,3),(48,'2026-12-24',0,4,4),(49,'2026-12-24',60,5,1),(50,'2026-12-24',80,5,4),(51,'2026-12-24',100,6,2),(52,'2026-12-24',25,6,5),(53,'2026-12-24',50,7,3),(54,'2026-12-24',90,7,5),(55,'2026-12-24',10,8,1),(56,'2026-12-24',30,8,4),(57,'2026-12-24',0,8,6),(58,'2026-12-24',60,9,5),(59,'2026-12-24',100,9,6),(60,'2026-12-24',50,2,1);
/*!40000 ALTER TABLE `enrollments` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-24 11:20:30
