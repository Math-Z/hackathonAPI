-- MySQL dump 10.13  Distrib 8.0.43, for Linux (x86_64)
--
-- Host: localhost    Database: hackathon
-- ------------------------------------------------------
-- Server version	8.0.43-0ubuntu0.24.04.2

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
-- Table structure for table `doctrine_migration_versions`
--

DROP TABLE IF EXISTS `doctrine_migration_versions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctrine_migration_versions` (
  `version` varchar(191) COLLATE utf8mb3_unicode_ci NOT NULL,
  `executed_at` datetime DEFAULT NULL,
  `execution_time` int DEFAULT NULL,
  PRIMARY KEY (`version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctrine_migration_versions`
--

LOCK TABLES `doctrine_migration_versions` WRITE;
/*!40000 ALTER TABLE `doctrine_migration_versions` DISABLE KEYS */;
INSERT INTO `doctrine_migration_versions` VALUES ('DoctrineMigrations\\Version20251015133215','2025-10-15 13:32:31',201),('DoctrineMigrations\\Version20251016061331','2025-10-16 06:13:47',31),('DoctrineMigrations\\Version20251016095518','2025-10-16 09:55:39',105),('DoctrineMigrations\\Version20251017082719','2025-10-17 08:27:38',51);
/*!40000 ALTER TABLE `doctrine_migration_versions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipe`
--

DROP TABLE IF EXISTS `equipe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipe` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lien_prototype` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `projet_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_2449BA15C18272` (`projet_id`),
  CONSTRAINT `FK_2449BA15C18272` FOREIGN KEY (`projet_id`) REFERENCES `projet` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipe`
--

LOCK TABLES `equipe` WRITE;
/*!40000 ALTER TABLE `equipe` DISABLE KEYS */;
INSERT INTO `equipe` VALUES (1,'equipe0','https://prototype.equipe0.com',10),(2,'equipe1','https://prototype.equipe1.com',2),(3,'equipe2','https://prototype.equipe2.com',3),(4,'equipe3','https://prototype.equipe3.com',3),(5,'equipe4','https://prototype.equipe4.com',4);
/*!40000 ALTER TABLE `equipe` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hackathon`
--

DROP TABLE IF EXISTS `hackathon`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hackathon` (
  `id` int NOT NULL AUTO_INCREMENT,
  `organisateur_id` int NOT NULL,
  `date_heure_debut` datetime NOT NULL,
  `date_heure_fin` datetime NOT NULL,
  `lieu` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ville` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `theme` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_8B3AF64FD936B2FA` (`organisateur_id`),
  CONSTRAINT `FK_8B3AF64FD936B2FA` FOREIGN KEY (`organisateur_id`) REFERENCES `organisateur` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hackathon`
--

LOCK TABLES `hackathon` WRITE;
/*!40000 ALTER TABLE `hackathon` DISABLE KEYS */;
INSERT INTO `hackathon` VALUES (1,2,'2025-10-17 08:41:15','2025-10-19 08:41:15','Lieu 0','Ville 0','Thème 0'),(2,2,'2025-10-17 08:41:15','2025-10-19 08:41:15','Lieu 1','Ville 1','Thème 1'),(3,2,'2025-10-17 08:41:15','2025-10-19 08:41:15','Lieu 2','Ville 2','Thème 2'),(4,3,'2025-10-17 08:41:15','2025-10-19 08:41:15','Lieu 3','Ville 3','Thème 3'),(5,3,'2025-10-17 08:41:15','2025-10-19 08:41:15','Lieu 4','Ville 4','Thème 4');
/*!40000 ALTER TABLE `hackathon` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inscription`
--

DROP TABLE IF EXISTS `inscription`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inscription` (
  `num` int NOT NULL AUTO_INCREMENT,
  `hackathon_id` int NOT NULL,
  `participant_id` int NOT NULL,
  `equipe_id` int DEFAULT NULL,
  `date` datetime NOT NULL,
  `competence` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`num`),
  KEY `IDX_5E90F6D6996D90CF` (`hackathon_id`),
  KEY `IDX_5E90F6D69D1C3019` (`participant_id`),
  KEY `IDX_5E90F6D66D861B89` (`equipe_id`),
  CONSTRAINT `FK_5E90F6D66D861B89` FOREIGN KEY (`equipe_id`) REFERENCES `equipe` (`id`),
  CONSTRAINT `FK_5E90F6D6996D90CF` FOREIGN KEY (`hackathon_id`) REFERENCES `hackathon` (`id`),
  CONSTRAINT `FK_5E90F6D69D1C3019` FOREIGN KEY (`participant_id`) REFERENCES `participant` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inscription`
--

LOCK TABLES `inscription` WRITE;
/*!40000 ALTER TABLE `inscription` DISABLE KEYS */;
INSERT INTO `inscription` VALUES (1,1,46,3,'2025-10-17 08:41:15','Compétence 0'),(2,3,99,5,'2025-10-17 08:41:15','Compétence 1'),(3,2,45,3,'2025-10-17 08:41:15','Compétence 2'),(4,4,70,5,'2025-10-17 08:41:15','Compétence 3'),(5,3,77,3,'2025-10-17 08:41:15','Compétence 4'),(6,5,51,4,'2025-10-17 08:41:15','Compétence 5'),(7,2,27,3,'2025-10-17 08:41:15','Compétence 6'),(8,1,84,5,'2025-10-17 08:41:15','Compétence 7'),(9,2,67,4,'2025-10-17 08:41:15','Compétence 8'),(10,1,52,2,'2025-10-17 08:41:15','Compétence 9'),(11,5,7,2,'2025-10-17 08:41:15','Compétence 10'),(12,4,75,4,'2025-10-17 08:41:15','Compétence 11'),(13,3,26,5,'2025-10-17 08:41:15','Compétence 12'),(14,4,67,5,'2025-10-17 08:41:15','Compétence 13'),(15,4,41,1,'2025-10-17 08:41:15','Compétence 14'),(16,2,12,3,'2025-10-17 08:41:15','Compétence 15'),(17,1,4,4,'2025-10-17 08:41:15','Compétence 16'),(18,2,60,2,'2025-10-17 08:41:15','Compétence 17'),(19,3,32,1,'2025-10-17 08:41:15','Compétence 18'),(20,4,68,3,'2025-10-17 08:41:15','Compétence 19'),(21,4,26,4,'2025-10-17 08:41:15','Compétence 20'),(22,3,94,4,'2025-10-17 08:41:15','Compétence 21'),(23,3,16,2,'2025-10-17 08:41:15','Compétence 22'),(24,5,70,3,'2025-10-17 08:41:15','Compétence 23'),(25,5,94,5,'2025-10-17 08:41:15','Compétence 24'),(26,2,42,1,'2025-10-17 08:41:15','Compétence 25'),(27,2,22,4,'2025-10-17 08:41:15','Compétence 26'),(28,2,50,2,'2025-10-17 08:41:15','Compétence 27'),(29,4,93,1,'2025-10-17 08:41:15','Compétence 28'),(30,5,93,1,'2025-10-17 08:41:15','Compétence 29'),(31,1,15,5,'2025-10-17 08:41:15','Compétence 30'),(32,3,89,2,'2025-10-17 08:41:15','Compétence 31'),(33,1,62,5,'2025-10-17 08:41:15','Compétence 32'),(34,3,62,2,'2025-10-17 08:41:15','Compétence 33'),(35,5,91,5,'2025-10-17 08:41:15','Compétence 34'),(36,3,19,1,'2025-10-17 08:41:15','Compétence 35'),(37,2,9,2,'2025-10-17 08:41:15','Compétence 36'),(38,4,70,2,'2025-10-17 08:41:15','Compétence 37'),(39,2,30,2,'2025-10-17 08:41:15','Compétence 38'),(40,3,39,2,'2025-10-17 08:41:15','Compétence 39'),(41,4,20,3,'2025-10-17 08:41:15','Compétence 40'),(42,1,99,5,'2025-10-17 08:41:15','Compétence 41'),(43,4,99,4,'2025-10-17 08:41:15','Compétence 42'),(44,5,82,1,'2025-10-17 08:41:15','Compétence 43'),(45,2,80,4,'2025-10-17 08:41:15','Compétence 44'),(46,2,12,1,'2025-10-17 08:41:15','Compétence 45'),(47,3,46,5,'2025-10-17 08:41:15','Compétence 46'),(48,4,81,5,'2025-10-17 08:41:15','Compétence 47'),(49,4,100,2,'2025-10-17 08:41:15','Compétence 48'),(50,1,28,1,'2025-10-17 08:41:15','Compétence 49'),(51,1,18,5,'2025-10-17 08:41:15','Compétence 50'),(52,3,42,2,'2025-10-17 08:41:15','Compétence 51'),(53,3,49,5,'2025-10-17 08:41:15','Compétence 52'),(54,5,39,4,'2025-10-17 08:41:15','Compétence 53'),(55,5,26,4,'2025-10-17 08:41:15','Compétence 54'),(56,4,46,3,'2025-10-17 08:41:15','Compétence 55'),(57,3,22,5,'2025-10-17 08:41:15','Compétence 56'),(58,5,11,3,'2025-10-17 08:41:15','Compétence 57'),(59,3,59,5,'2025-10-17 08:41:15','Compétence 58'),(60,2,67,1,'2025-10-17 08:41:15','Compétence 59'),(61,3,91,1,'2025-10-17 08:41:15','Compétence 60'),(62,1,33,3,'2025-10-17 08:41:15','Compétence 61'),(63,2,8,1,'2025-10-17 08:41:15','Compétence 62'),(64,2,75,1,'2025-10-17 08:41:15','Compétence 63'),(65,4,15,3,'2025-10-17 08:41:15','Compétence 64'),(66,5,46,1,'2025-10-17 08:41:15','Compétence 65'),(67,3,49,5,'2025-10-17 08:41:15','Compétence 66'),(68,5,31,4,'2025-10-17 08:41:15','Compétence 67'),(69,3,57,3,'2025-10-17 08:41:15','Compétence 68'),(70,3,71,4,'2025-10-17 08:41:15','Compétence 69'),(71,3,80,1,'2025-10-17 08:41:15','Compétence 70'),(72,3,32,3,'2025-10-17 08:41:15','Compétence 71'),(73,1,16,1,'2025-10-17 08:41:15','Compétence 72'),(74,5,83,5,'2025-10-17 08:41:15','Compétence 73'),(75,2,72,4,'2025-10-17 08:41:15','Compétence 74'),(76,3,84,2,'2025-10-17 08:41:15','Compétence 75'),(77,1,32,3,'2025-10-17 08:41:15','Compétence 76'),(78,1,56,5,'2025-10-17 08:41:15','Compétence 77'),(79,1,3,4,'2025-10-17 08:41:15','Compétence 78'),(80,1,15,4,'2025-10-17 08:41:15','Compétence 79'),(81,4,66,2,'2025-10-17 08:41:15','Compétence 80'),(82,2,29,3,'2025-10-17 08:41:15','Compétence 81'),(83,1,35,1,'2025-10-17 08:41:15','Compétence 82'),(84,5,7,5,'2025-10-17 08:41:15','Compétence 83'),(85,1,20,3,'2025-10-17 08:41:15','Compétence 84'),(86,2,40,5,'2025-10-17 08:41:15','Compétence 85'),(87,2,28,3,'2025-10-17 08:41:15','Compétence 86'),(88,2,6,4,'2025-10-17 08:41:15','Compétence 87'),(89,4,2,2,'2025-10-17 08:41:15','Compétence 88'),(90,1,84,1,'2025-10-17 08:41:15','Compétence 89'),(91,2,19,4,'2025-10-17 08:41:15','Compétence 90'),(92,1,44,5,'2025-10-17 08:41:15','Compétence 91'),(93,5,21,5,'2025-10-17 08:41:15','Compétence 92'),(94,4,99,1,'2025-10-17 08:41:15','Compétence 93'),(95,1,10,3,'2025-10-17 08:41:15','Compétence 94'),(96,5,73,4,'2025-10-17 08:41:15','Compétence 95'),(97,5,52,5,'2025-10-17 08:41:15','Compétence 96'),(98,1,35,4,'2025-10-17 08:41:15','Compétence 97'),(99,5,35,3,'2025-10-17 08:41:15','Compétence 98');
/*!40000 ALTER TABLE `inscription` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `messenger_messages`
--

DROP TABLE IF EXISTS `messenger_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `messenger_messages` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `body` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `headers` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue_name` varchar(190) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL COMMENT '(DC2Type:datetime_immutable)',
  `available_at` datetime NOT NULL COMMENT '(DC2Type:datetime_immutable)',
  `delivered_at` datetime DEFAULT NULL COMMENT '(DC2Type:datetime_immutable)',
  PRIMARY KEY (`id`),
  KEY `IDX_75EA56E0FB7336F0` (`queue_name`),
  KEY `IDX_75EA56E0E3BD61CE` (`available_at`),
  KEY `IDX_75EA56E016BA31DB` (`delivered_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `messenger_messages`
--

LOCK TABLES `messenger_messages` WRITE;
/*!40000 ALTER TABLE `messenger_messages` DISABLE KEYS */;
/*!40000 ALTER TABLE `messenger_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `organisateur`
--

DROP TABLE IF EXISTS `organisateur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `organisateur` (
  `id` int NOT NULL AUTO_INCREMENT,
  `statut` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nom` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `site_web` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `organisateur`
--

LOCK TABLES `organisateur` WRITE;
/*!40000 ALTER TABLE `organisateur` DISABLE KEYS */;
INSERT INTO `organisateur` VALUES (1,'1','organisateur0','https://www.organisateur0.com','org0@example.com'),(2,'1','organisateur1','https://www.organisateur1.com','org1@example.com'),(3,'1','organisateur2','https://www.organisateur2.com','org2@example.com'),(4,'1','organisateur3','https://www.organisateur3.com','org3@example.com');
/*!40000 ALTER TABLE `organisateur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `participant`
--

DROP TABLE IF EXISTS `participant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `participant` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `prenom` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telephone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_naissance` date NOT NULL,
  `lien_portfolio` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_D79F6B11E7927C74` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `participant`
--

LOCK TABLES `participant` WRITE;
/*!40000 ALTER TABLE `participant` DISABLE KEYS */;
INSERT INTO `participant` VALUES (1,'participant0','prenom0','part0@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio0.com'),(2,'participant1','prenom1','part1@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio1.com'),(3,'participant2','prenom2','part2@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio2.com'),(4,'participant3','prenom3','part3@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio3.com'),(5,'participant4','prenom4','part4@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio4.com'),(6,'participant5','prenom5','part5@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio5.com'),(7,'participant6','prenom6','part6@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio6.com'),(8,'participant7','prenom7','part7@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio7.com'),(9,'participant8','prenom8','part8@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio8.com'),(10,'participant9','prenom9','part9@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio9.com'),(11,'participant10','prenom10','part10@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio10.com'),(12,'participant11','prenom11','part11@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio11.com'),(13,'participant12','prenom12','part12@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio12.com'),(14,'participant13','prenom13','part13@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio13.com'),(15,'participant14','prenom14','part14@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio14.com'),(16,'participant15','prenom15','part15@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio15.com'),(17,'participant16','prenom16','part16@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio16.com'),(18,'participant17','prenom17','part17@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio17.com'),(19,'participant18','prenom18','part18@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio18.com'),(20,'participant19','prenom19','part19@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio19.com'),(21,'participant20','prenom20','part20@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio20.com'),(22,'participant21','prenom21','part21@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio21.com'),(23,'participant22','prenom22','part22@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio22.com'),(24,'participant23','prenom23','part23@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio23.com'),(25,'participant24','prenom24','part24@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio24.com'),(26,'participant25','prenom25','part25@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio25.com'),(27,'participant26','prenom26','part26@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio26.com'),(28,'participant27','prenom27','part27@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio27.com'),(29,'participant28','prenom28','part28@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio28.com'),(30,'participant29','prenom29','part29@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio29.com'),(31,'participant30','prenom30','part30@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio30.com'),(32,'participant31','prenom31','part31@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio31.com'),(33,'participant32','prenom32','part32@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio32.com'),(34,'participant33','prenom33','part33@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio33.com'),(35,'participant34','prenom34','part34@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio34.com'),(36,'participant35','prenom35','part35@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio35.com'),(37,'participant36','prenom36','part36@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio36.com'),(38,'participant37','prenom37','part37@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio37.com'),(39,'participant38','prenom38','part38@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio38.com'),(40,'participant39','prenom39','part39@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio39.com'),(41,'participant40','prenom40','part40@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio40.com'),(42,'participant41','prenom41','part41@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio41.com'),(43,'participant42','prenom42','part42@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio42.com'),(44,'participant43','prenom43','part43@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio43.com'),(45,'participant44','prenom44','part44@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio44.com'),(46,'participant45','prenom45','part45@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio45.com'),(47,'participant46','prenom46','part46@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio46.com'),(48,'participant47','prenom47','part47@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio47.com'),(49,'participant48','prenom48','part48@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio48.com'),(50,'participant49','prenom49','part49@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio49.com'),(51,'participant50','prenom50','part50@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio50.com'),(52,'participant51','prenom51','part51@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio51.com'),(53,'participant52','prenom52','part52@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio52.com'),(54,'participant53','prenom53','part53@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio53.com'),(55,'participant54','prenom54','part54@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio54.com'),(56,'participant55','prenom55','part55@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio55.com'),(57,'participant56','prenom56','part56@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio56.com'),(58,'participant57','prenom57','part57@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio57.com'),(59,'participant58','prenom58','part58@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio58.com'),(60,'participant59','prenom59','part59@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio59.com'),(61,'participant60','prenom60','part60@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio60.com'),(62,'participant61','prenom61','part61@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio61.com'),(63,'participant62','prenom62','part62@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio62.com'),(64,'participant63','prenom63','part63@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio63.com'),(65,'participant64','prenom64','part64@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio64.com'),(66,'participant65','prenom65','part65@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio65.com'),(67,'participant66','prenom66','part66@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio66.com'),(68,'participant67','prenom67','part67@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio67.com'),(69,'participant68','prenom68','part68@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio68.com'),(70,'participant69','prenom69','part69@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio69.com'),(71,'participant70','prenom70','part70@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio70.com'),(72,'participant71','prenom71','part71@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio71.com'),(73,'participant72','prenom72','part72@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio72.com'),(74,'participant73','prenom73','part73@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio73.com'),(75,'participant74','prenom74','part74@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio74.com'),(76,'participant75','prenom75','part75@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio75.com'),(77,'participant76','prenom76','part76@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio76.com'),(78,'participant77','prenom77','part77@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio77.com'),(79,'participant78','prenom78','part78@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio78.com'),(80,'participant79','prenom79','part79@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio79.com'),(81,'participant80','prenom80','part80@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio80.com'),(82,'participant81','prenom81','part81@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio81.com'),(83,'participant82','prenom82','part82@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio82.com'),(84,'participant83','prenom83','part83@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio83.com'),(85,'participant84','prenom84','part84@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio84.com'),(86,'participant85','prenom85','part85@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio85.com'),(87,'participant86','prenom86','part86@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio86.com'),(88,'participant87','prenom87','part87@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio87.com'),(89,'participant88','prenom88','part88@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio88.com'),(90,'participant89','prenom89','part89@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio89.com'),(91,'participant90','prenom90','part90@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio90.com'),(92,'participant91','prenom91','part91@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio91.com'),(93,'participant92','prenom92','part92@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio92.com'),(94,'participant93','prenom93','part93@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio93.com'),(95,'participant94','prenom94','part94@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio94.com'),(96,'participant95','prenom95','part95@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio95.com'),(97,'participant96','prenom96','part96@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio96.com'),(98,'participant97','prenom97','part97@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio97.com'),(99,'participant98','prenom98','part98@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio98.com'),(100,'participant99','prenom99','part99@example.com','+33 6 12 34 56 78','1998-09-08','https://portfolio99.com');
/*!40000 ALTER TABLE `participant` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `projet`
--

DROP TABLE IF EXISTS `projet`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `projet` (
  `id` int NOT NULL AUTO_INCREMENT,
  `hackathon_id` int NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `retenu` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_50159CA9996D90CF` (`hackathon_id`),
  CONSTRAINT `FK_50159CA9996D90CF` FOREIGN KEY (`hackathon_id`) REFERENCES `hackathon` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `projet`
--

LOCK TABLES `projet` WRITE;
/*!40000 ALTER TABLE `projet` DISABLE KEYS */;
INSERT INTO `projet` VALUES (1,1,'Description du projet 0',0),(2,1,'Description du projet 1',0),(3,2,'Description du projet 2',0),(4,2,'Description du projet 3',0),(5,4,'Description du projet 4',0),(6,5,'Description du projet 5',0),(7,1,'Description du projet 6',0),(8,2,'Description du projet 7',0),(9,5,'Description du projet 8',0),(10,5,'Description du projet 9',0);
/*!40000 ALTER TABLE `projet` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `roles` json NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_IDENTIFIER_EMAIL` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (3,'referent@test.fr','$2y$13$QNiJgJU/.0ZiyApYvofmtOJXqAOEvu9z7uKR9Zyy56rF19XRnMsj6','[\"ROLE_USER\"]');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-04 10:49:57
