CREATE DATABASE  IF NOT EXISTS `basketball_league` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `basketball_league`;
-- MySQL dump 10.13  Distrib 8.0.43, for macos15 (arm64)
--
-- Host: localhost    Database: basketball_league
-- ------------------------------------------------------
-- Server version	9.4.0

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
-- Table structure for table `Arenas`
--

DROP TABLE IF EXISTS `Arenas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Arenas` (
  `arena_id` int NOT NULL AUTO_INCREMENT,
  `arena_name` varchar(100) DEFAULT NULL,
  `capacity` int DEFAULT NULL,
  `built_year` int DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`arena_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Arenas`
--

LOCK TABLES `Arenas` WRITE;
/*!40000 ALTER TABLE `Arenas` DISABLE KEYS */;
INSERT INTO `Arenas` VALUES (1,'Crypto.com Arena',19000,NULL,'Los Angeles'),(2,'TD Garden',19156,NULL,'Boston'),(3,'Chase Center',18064,NULL,'San Francisco'),(4,'United Center',20917,NULL,'Chicago'),(5,'Kaseya Center',19600,NULL,'Miami'),(6,'Madison Square Garden',19812,NULL,'New York'),(7,'Barclays Center',17732,NULL,'Brooklyn'),(8,'Footprint Center',17071,NULL,'Phoenix'),(9,'Fiserv Forum',17341,NULL,'Milwaukee'),(10,'Ball Arena',19520,NULL,'Denver');
/*!40000 ALTER TABLE `Arenas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Coaches`
--

DROP TABLE IF EXISTS `Coaches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Coaches` (
  `staff_id` int NOT NULL AUTO_INCREMENT,
  `team_id` int DEFAULT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `role` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`staff_id`),
  KEY `team_id` (`team_id`),
  CONSTRAINT `coaches_ibfk_1` FOREIGN KEY (`team_id`) REFERENCES `Teams` (`team_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Coaches`
--

LOCK TABLES `Coaches` WRITE;
/*!40000 ALTER TABLE `Coaches` DISABLE KEYS */;
INSERT INTO `Coaches` VALUES (1,1,'Darvin','Ham','Head Coach'),(2,1,'Phil','Handy','Assistant Coach'),(3,1,'Chris','Jent','Assistant Coach'),(4,2,'Joe','Mazzulla','Head Coach'),(5,2,'Sam','Cassell','Assistant Coach'),(6,2,'Charles','Lee','Assistant Coach'),(7,3,'Steve','Kerr','Head Coach'),(8,3,'Kenny','Atkinson','Assistant Coach'),(9,4,'Billy','Donovan','Head Coach'),(10,4,'Chris','Fleming','Assistant Coach'),(11,5,'Erik','Spoelstra','Head Coach'),(12,5,'Chris','Quinn','Assistant Coach'),(13,6,'Tom','Thibodeau','Head Coach'),(14,6,'Johnnie','Bryant','Assistant Coach'),(15,7,'Jacque','Vaughn','Head Coach'),(16,7,'Kevin','Ollie','Assistant Coach'),(17,8,'Frank','Vogel','Head Coach'),(18,8,'Kevin','Young','Assistant Coach'),(19,9,'Doc','Rivers','Head Coach'),(20,9,'Dave','Joerger','Assistant Coach'),(21,10,'Mike','Malone','Head Coach'),(22,10,'David','Adelman','Assistant Coach');
/*!40000 ALTER TABLE `Coaches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Games`
--

DROP TABLE IF EXISTS `Games`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Games` (
  `game_id` int NOT NULL AUTO_INCREMENT,
  `date` date DEFAULT NULL,
  `season_id` int DEFAULT NULL,
  `home_team_id` int DEFAULT NULL,
  `away_team_id` int DEFAULT NULL,
  `home_score` int DEFAULT NULL,
  `away_score` int DEFAULT NULL,
  PRIMARY KEY (`game_id`),
  KEY `home_team_id` (`home_team_id`),
  KEY `away_team_id` (`away_team_id`),
  KEY `season_id` (`season_id`),
  CONSTRAINT `games_ibfk_1` FOREIGN KEY (`home_team_id`) REFERENCES `Teams` (`team_id`) ON DELETE CASCADE,
  CONSTRAINT `games_ibfk_2` FOREIGN KEY (`away_team_id`) REFERENCES `Teams` (`team_id`) ON DELETE CASCADE,
  CONSTRAINT `games_ibfk_3` FOREIGN KEY (`season_id`) REFERENCES `Seasons` (`season_id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Games`
--

LOCK TABLES `Games` WRITE;
/*!40000 ALTER TABLE `Games` DISABLE KEYS */;
INSERT INTO `Games` VALUES (1,'2023-10-24',2023,1,10,107,119),(2,'2023-10-24',2023,3,8,104,108),(3,'2023-10-25',2023,6,2,104,108),(4,'2023-10-25',2023,5,4,103,102),(5,'2023-10-26',2023,9,2,115,119),(6,'2023-10-27',2023,8,1,95,100),(7,'2023-10-27',2023,3,4,120,105),(8,'2023-10-28',2023,7,6,98,110),(9,'2023-10-28',2023,10,5,108,102),(10,'2023-10-29',2023,1,3,115,125),(11,'2023-11-01',2023,2,5,101,99),(12,'2023-11-02',2023,4,9,110,112),(13,'2023-11-03',2023,6,8,98,115),(14,'2023-11-04',2023,7,2,105,124),(15,'2023-11-05',2023,10,1,120,109),(16,'2023-11-06',2023,5,1,108,107),(17,'2023-11-07',2023,3,9,118,122),(18,'2023-11-08',2023,2,4,106,100),(19,'2023-11-09',2023,8,7,112,108),(20,'2023-11-10',2023,6,10,99,115),(21,'2023-11-11',2023,1,2,110,112),(22,'2023-11-12',2023,3,4,105,101),(23,'2023-11-13',2023,5,6,98,95),(24,'2023-11-14',2023,7,8,115,120),(25,'2023-11-15',2023,9,10,102,108);
/*!40000 ALTER TABLE `Games` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Player_Stats`
--

DROP TABLE IF EXISTS `Player_Stats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Player_Stats` (
  `player_id` int NOT NULL,
  `game_id` int NOT NULL,
  `points` int DEFAULT NULL,
  `assists` int DEFAULT NULL,
  `rebounds` int DEFAULT NULL,
  `minutes_played` int DEFAULT NULL,
  PRIMARY KEY (`player_id`,`game_id`),
  KEY `game_id` (`game_id`),
  CONSTRAINT `player_stats_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `Players` (`player_id`) ON DELETE CASCADE,
  CONSTRAINT `player_stats_ibfk_2` FOREIGN KEY (`game_id`) REFERENCES `Games` (`game_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Player_Stats`
--

LOCK TABLES `Player_Stats` WRITE;
/*!40000 ALTER TABLE `Player_Stats` DISABLE KEYS */;
INSERT INTO `Player_Stats` VALUES (1,21,9,1,6,28),(1,22,17,9,7,14),(1,23,31,6,5,16),(1,24,26,1,4,22),(1,25,8,5,4,13),(2,21,5,5,8,10),(2,22,31,8,9,20),(2,23,12,5,11,13),(2,24,22,8,4,15),(2,25,6,5,6,10),(3,21,19,1,3,11),(3,22,20,0,7,11),(3,23,26,8,1,13),(3,24,21,6,8,21),(3,25,5,8,4,16),(4,21,6,6,11,11),(4,22,34,1,6,21),(4,23,26,3,5,15),(4,24,33,0,4,25),(4,25,18,0,11,21),(5,21,34,9,7,15),(5,22,5,1,8,10),(5,23,32,5,0,22),(5,24,26,7,9,23),(5,25,17,8,2,15),(6,21,32,4,3,16),(6,22,13,8,2,24),(6,23,30,5,3,26),(6,24,9,1,1,14),(6,25,20,7,3,14),(7,21,7,9,7,14),(7,22,25,5,6,12),(7,23,9,9,4,29),(7,24,15,3,9,28),(7,25,23,1,11,19),(8,21,17,8,11,12),(8,22,32,2,4,11),(8,23,26,7,9,18),(8,24,18,4,9,22),(8,25,11,4,5,29),(9,21,23,3,11,26),(9,22,17,2,0,21),(9,23,32,7,2,22),(9,24,26,3,7,28),(9,25,29,7,1,18),(10,21,19,4,9,20),(10,22,30,1,4,16),(10,23,27,3,6,24),(10,24,32,8,3,12),(10,25,9,2,9,15),(11,21,18,5,4,10),(11,22,27,7,3,15),(11,23,20,6,7,16),(11,24,8,7,7,23),(11,25,15,1,7,21),(12,21,5,3,6,24),(12,22,26,1,9,15),(12,23,34,4,5,26),(12,24,18,5,7,12),(12,25,11,9,2,14),(13,21,22,2,6,25),(13,22,33,5,0,20),(13,23,29,6,7,17),(13,24,11,8,5,26),(13,25,34,7,11,18),(14,21,30,5,11,16),(14,22,7,6,9,15),(14,23,24,0,0,14),(14,24,30,1,2,18),(14,25,13,1,11,16),(15,21,34,0,4,22),(15,22,6,3,7,29),(15,23,19,4,0,22),(15,24,34,8,2,22),(15,25,27,7,3,17),(16,21,26,7,8,15),(16,22,30,4,7,28),(16,23,27,9,8,22),(16,24,34,8,3,28),(16,25,34,0,1,23),(17,21,26,5,9,12),(17,22,25,9,7,16),(17,23,34,6,1,26),(17,24,29,0,10,12),(17,25,12,4,3,17),(18,21,15,8,4,10),(18,22,30,0,10,29),(18,23,32,9,0,18),(18,24,7,5,4,13),(18,25,12,9,9,16),(19,21,27,0,0,10),(19,22,9,4,0,20),(19,23,27,9,6,24),(19,24,27,1,6,15),(19,25,6,1,8,13),(20,21,23,4,4,17),(20,22,7,7,5,14),(20,23,5,4,3,14),(20,24,12,0,6,20),(20,25,33,7,11,18),(21,21,11,1,10,29),(21,22,9,6,8,23),(21,23,8,9,2,17),(21,24,12,6,7,14),(21,25,31,2,7,14),(22,21,16,2,0,21),(22,22,28,3,2,14),(22,23,28,8,8,13),(22,24,10,0,6,23),(22,25,12,4,2,29),(23,21,13,3,9,28),(23,22,23,9,11,11),(23,23,32,4,7,23),(23,24,16,3,4,10),(23,25,25,6,2,14),(24,21,24,3,8,22),(24,22,24,0,3,16),(24,23,30,1,0,24),(24,24,22,2,3,24),(24,25,14,7,9,21),(25,21,13,3,8,23),(25,22,15,2,0,24),(25,23,23,0,7,26),(25,24,21,1,2,23),(25,25,31,5,0,20),(26,21,5,9,9,15),(26,22,15,3,10,16),(26,23,34,4,2,26),(26,24,33,6,5,19),(26,25,13,3,0,10),(27,21,20,1,3,28),(27,22,6,5,7,19),(27,23,7,1,7,21),(27,24,34,5,10,25),(27,25,27,0,11,25),(28,21,25,4,4,18),(28,22,5,8,1,29),(28,23,11,5,0,18),(28,24,19,8,9,20),(28,25,26,8,1,13),(29,21,27,6,2,26),(29,22,22,1,3,24),(29,23,5,8,3,27),(29,24,23,0,5,11),(29,25,32,2,9,29),(30,21,12,7,10,12),(30,22,17,6,1,20),(30,23,17,7,3,19),(30,24,30,6,6,26),(30,25,23,6,3,20),(31,21,31,2,8,23),(31,22,17,2,0,18),(31,23,15,4,4,15),(31,24,5,9,5,25),(31,25,33,4,2,24),(32,21,15,5,8,10),(32,22,10,6,10,18),(32,23,27,7,3,18),(32,24,9,5,1,10),(32,25,15,7,5,11),(33,21,33,7,9,27),(33,22,9,9,2,16),(33,23,7,9,3,21),(33,24,15,8,0,27),(33,25,31,3,0,16),(34,21,34,3,7,15),(34,22,12,3,10,20),(34,23,25,4,11,22),(34,24,5,0,5,10),(34,25,31,8,4,23),(35,21,24,7,11,15),(35,22,24,1,8,13),(35,23,32,3,11,23),(35,24,11,5,3,25),(35,25,18,4,9,19),(36,21,6,5,7,20),(36,22,6,8,2,21),(36,23,25,2,3,26),(36,24,6,8,3,23),(36,25,26,6,0,19),(37,21,5,2,2,12),(37,22,6,9,8,22),(37,23,14,0,5,11),(37,24,32,0,9,20),(37,25,28,3,4,26),(38,21,28,5,2,17),(38,22,11,1,2,19),(38,23,34,5,9,16),(38,24,10,2,6,12),(38,25,9,2,0,15),(39,21,33,5,9,14),(39,22,29,4,7,24),(39,23,13,1,10,27),(39,24,19,9,4,11),(39,25,12,1,11,19),(40,21,7,0,9,27),(40,22,29,6,11,26),(40,23,25,4,3,13),(40,24,32,1,11,15),(40,25,29,4,10,12),(41,21,18,3,2,14),(41,22,13,0,6,22),(41,23,14,4,0,11),(41,24,14,2,2,18),(41,25,5,4,2,26),(42,21,27,7,7,25),(42,22,21,6,6,23),(42,23,23,3,1,17),(42,24,10,2,11,27),(42,25,14,0,3,13),(43,21,5,6,1,21),(43,22,6,4,0,26),(43,23,31,2,8,22),(43,24,8,8,0,17),(43,25,34,6,1,28),(44,21,8,8,11,10),(44,22,30,3,0,15),(44,23,20,4,9,23),(44,24,11,6,5,17),(44,25,21,0,8,19),(45,21,33,2,7,13),(45,22,27,0,1,19),(45,23,12,5,10,27),(45,24,15,8,2,21),(45,25,18,0,11,22),(46,21,22,1,10,29),(46,22,32,2,5,21),(46,23,32,3,1,19),(46,24,28,0,8,17),(46,25,6,6,3,16),(47,21,25,1,9,22),(47,22,6,6,2,11),(47,23,22,6,7,13),(47,24,24,6,5,18),(47,25,14,6,3,20),(48,21,29,2,11,26),(48,22,28,7,6,15),(48,23,10,0,8,17),(48,24,13,3,1,15),(48,25,25,4,3,10),(49,21,24,9,8,28),(49,22,12,1,0,25),(49,23,28,1,3,10),(49,24,24,9,11,28),(49,25,15,3,5,18),(50,21,23,6,6,19),(50,22,20,4,8,12),(50,23,19,4,10,10),(50,24,31,2,4,16),(50,25,14,8,4,18);
/*!40000 ALTER TABLE `Player_Stats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Players`
--

DROP TABLE IF EXISTS `Players`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Players` (
  `player_id` int NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `height` varchar(10) DEFAULT NULL,
  `weight` int DEFAULT NULL,
  `draft_year` int DEFAULT NULL,
  `team_id` int DEFAULT NULL,
  `position_id` varchar(5) DEFAULT NULL,
  PRIMARY KEY (`player_id`),
  KEY `team_id` (`team_id`),
  KEY `position_id` (`position_id`),
  CONSTRAINT `players_ibfk_1` FOREIGN KEY (`team_id`) REFERENCES `Teams` (`team_id`) ON DELETE RESTRICT,
  CONSTRAINT `players_ibfk_2` FOREIGN KEY (`position_id`) REFERENCES `Positions` (`position_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Players`
--

LOCK TABLES `Players` WRITE;
/*!40000 ALTER TABLE `Players` DISABLE KEYS */;
INSERT INTO `Players` VALUES (1,'LeBron','James','6-9',250,2003,1,'SF'),(2,'Anthony','Davis','6-10',253,2012,1,'C'),(3,'Austin','Reaves','6-5',197,2021,1,'SG'),(4,'DAngelo','Russell','6-4',193,2015,1,'PG'),(5,'Rui','Hachimura','6-8',230,2019,1,'PF'),(6,'Jayson','Tatum','6-8',210,2017,2,'SF'),(7,'Jaylen','Brown','6-6',223,2016,2,'SG'),(8,'Jrue','Holiday','6-4',205,2009,2,'PG'),(9,'Derrick','White','6-4',190,2017,2,'SG'),(10,'Kristaps','Porzingis','7-2',240,2015,2,'C'),(11,'Steph','Curry','6-2',185,2009,3,'PG'),(12,'Klay','Thompson','6-6',215,2011,3,'SG'),(13,'Draymond','Green','6-6',230,2012,3,'PF'),(14,'Andrew','Wiggins','6-7',197,2014,3,'SF'),(15,'Chris','Paul','6-0',175,2005,3,'PG'),(16,'Zach','LaVine','6-5',200,2014,4,'SG'),(17,'DeMar','DeRozan','6-6',220,2009,4,'SF'),(18,'Nikola','Vucevic','6-10',260,2011,4,'C'),(19,'Lonzo','Ball','6-6',190,2017,4,'PG'),(20,'Alex','Caruso','6-5',186,2016,4,'SG'),(21,'Jimmy','Butler','6-7',230,2011,5,'SF'),(22,'Bam','Adebayo','6-9',255,2017,5,'C'),(23,'Tyler','Herro','6-5',195,2019,5,'SG'),(24,'Duncan','Robinson','6-7',215,2018,5,'SF'),(25,'Kevin','Love','6-8',251,2008,5,'PF'),(26,'Jalen','Brunson','6-2',190,2018,6,'PG'),(27,'Julius','Randle','6-8',250,2014,6,'PF'),(28,'RJ','Barrett','6-6',214,2019,6,'SG'),(29,'Josh','Hart','6-4',215,2017,6,'SG'),(30,'Mitchell','Robinson','7-0',240,2018,6,'C'),(31,'Mikal','Bridges','6-6',209,2018,7,'SF'),(32,'Cam','Johnson','6-8',210,2019,7,'PF'),(33,'Ben','Simmons','6-10',240,2016,7,'PG'),(34,'Nic','Claxton','6-11',215,2019,7,'C'),(35,'Cam','Thomas','6-4',210,2021,7,'SG'),(36,'Kevin','Durant','6-10',240,2007,8,'PF'),(37,'Devin','Booker','6-5',206,2015,8,'SG'),(38,'Bradley','Beal','6-4',207,2012,8,'SG'),(39,'Jusuf','Nurkic','7-0',290,2014,8,'C'),(40,'Grayson','Allen','6-4',198,2018,8,'SG'),(41,'Giannis','Antetokounmpo','6-11',242,2013,9,'PF'),(42,'Damian','Lillard','6-2',195,2012,9,'PG'),(43,'Khris','Middleton','6-7',222,2012,9,'SF'),(44,'Brook','Lopez','7-1',282,2008,9,'C'),(45,'Bobby','Portis','6-10',250,2015,9,'PF'),(46,'Nikola','Jokic','6-11',284,2014,10,'C'),(47,'Jamal','Murray','6-4',215,2016,10,'PG'),(48,'Aaron','Gordon','6-8',235,2014,10,'PF'),(49,'MP','Porter Jr','6-10',218,2018,10,'SF'),(50,'KCP','Caldwell-Pope','6-5',204,2013,10,'SG');
/*!40000 ALTER TABLE `Players` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Positions`
--

DROP TABLE IF EXISTS `Positions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Positions` (
  `position_id` varchar(5) NOT NULL,
  `position_name` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`position_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Positions`
--

LOCK TABLES `Positions` WRITE;
/*!40000 ALTER TABLE `Positions` DISABLE KEYS */;
INSERT INTO `Positions` VALUES ('C','Center'),('PF','Power Forward'),('PG','Point Guard'),('SF','Small Forward'),('SG','Shooting Guard');
/*!40000 ALTER TABLE `Positions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Seasons`
--

DROP TABLE IF EXISTS `Seasons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Seasons` (
  `season_id` int NOT NULL,
  `season_name` varchar(20) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  PRIMARY KEY (`season_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Seasons`
--

LOCK TABLES `Seasons` WRITE;
/*!40000 ALTER TABLE `Seasons` DISABLE KEYS */;
INSERT INTO `Seasons` VALUES (2022,'2022-2023','2022-10-18','2023-04-09'),(2023,'2023-2024','2023-10-24','2024-04-14');
/*!40000 ALTER TABLE `Seasons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Teams`
--

DROP TABLE IF EXISTS `Teams`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Teams` (
  `team_id` int NOT NULL,
  `team_name` varchar(50) NOT NULL,
  `city` varchar(50) DEFAULT NULL,
  `coach_name` varchar(50) DEFAULT NULL,
  `arena_id` int DEFAULT NULL,
  PRIMARY KEY (`team_id`),
  KEY `arena_id` (`arena_id`),
  CONSTRAINT `teams_ibfk_1` FOREIGN KEY (`arena_id`) REFERENCES `Arenas` (`arena_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Teams`
--

LOCK TABLES `Teams` WRITE;
/*!40000 ALTER TABLE `Teams` DISABLE KEYS */;
INSERT INTO `Teams` VALUES (1,'Lakers','Los Angeles','Darvin Ham',1),(2,'Celtics','Boston','Joe Mazzulla',2),(3,'Warriors','San Francisco','Steve Kerr',3),(4,'Bulls','Chicago','Billy Donovan',4),(5,'Heat','Miami','Erik Spoelstra',5),(6,'Knicks','New York','Tom Thibodeau',6),(7,'Nets','Brooklyn','Jacque Vaughn',7),(8,'Suns','Phoenix','Frank Vogel',8),(9,'Bucks','Milwaukee','Doc Rivers',9),(10,'Nuggets','Denver','Mike Malone',10);
/*!40000 ALTER TABLE `Teams` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-03 23:09:44
