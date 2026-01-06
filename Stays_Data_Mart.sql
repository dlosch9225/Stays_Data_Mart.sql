-- MySQL dump 10.13  Distrib 8.0.44, for macos15 (arm64)
--
-- Host: localhost    Database: data_mart
-- ------------------------------------------------------
-- Server version	9.5.0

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '720de066-e359-11f0-b98a-d3c2545ac6d5:1-396';

--
-- Table structure for table `amenity`
--

DROP TABLE IF EXISTS `amenity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `amenity` (
  `amenity_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`amenity_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `amenity`
--

LOCK TABLES `amenity` WRITE;
/*!40000 ALTER TABLE `amenity` DISABLE KEYS */;
INSERT INTO `amenity` VALUES (1,'WiFi'),(2,'Air Conditioning'),(3,'Heating'),(4,'Kitchen'),(5,'Parking'),(6,'Pool'),(7,'Gym'),(8,'Washer'),(9,'Dryer'),(10,'Balcony'),(11,'Pet Friendly'),(12,'Desk'),(13,'Coffee Machine'),(14,'Garden'),(15,'Elevator'),(16,'WiFi'),(17,'Air Conditioning'),(18,'Heating'),(19,'Kitchen'),(20,'Parking'),(21,'Pool'),(22,'Gym'),(23,'Washer'),(24,'Dryer'),(25,'Balcony'),(26,'Pet Friendly'),(27,'Desk'),(28,'Coffee Machine'),(29,'Garden'),(30,'Elevator');
/*!40000 ALTER TABLE `amenity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `availability_slot`
--

DROP TABLE IF EXISTS `availability_slot`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `availability_slot` (
  `slot_id` int NOT NULL AUTO_INCREMENT,
  `room_id` int NOT NULL,
  `date` date NOT NULL,
  `is_available` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`slot_id`),
  KEY `room_id` (`room_id`),
  CONSTRAINT `availability_slot_ibfk_1` FOREIGN KEY (`room_id`) REFERENCES `room` (`room_id`)
) ENGINE=InnoDB AUTO_INCREMENT=193 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `availability_slot`
--

LOCK TABLES `availability_slot` WRITE;
/*!40000 ALTER TABLE `availability_slot` DISABLE KEYS */;
INSERT INTO `availability_slot` VALUES (39,1,'2026-02-01',1),(40,1,'2026-02-02',1),(41,1,'2026-02-03',1),(42,2,'2026-02-01',1),(43,2,'2026-02-02',0),(44,3,'2026-02-01',1),(45,3,'2026-02-02',1),(46,4,'2026-02-01',1),(47,4,'2026-02-02',1),(48,5,'2026-02-01',1),(49,5,'2026-02-02',1),(50,6,'2026-02-01',1),(51,6,'2026-02-02',0),(52,7,'2026-02-01',1),(53,7,'2026-02-02',1),(54,8,'2026-02-01',1),(55,8,'2026-02-02',1),(56,1,'2026-02-04',1),(57,1,'2026-02-05',1),(58,2,'2026-02-03',1),(59,2,'2026-02-04',1),(60,3,'2026-02-03',1),(61,3,'2026-02-04',0),(62,4,'2026-02-03',1),(63,4,'2026-02-04',1),(64,5,'2026-02-03',1),(65,5,'2026-02-04',1),(66,6,'2026-02-03',0),(67,6,'2026-02-04',1),(68,7,'2026-02-03',1),(69,7,'2026-02-04',1),(70,8,'2026-02-03',1),(71,8,'2026-02-04',0),(72,9,'2026-02-01',1),(73,9,'2026-02-02',1),(74,10,'2026-02-01',1),(75,10,'2026-02-02',1),(76,11,'2026-02-01',1),(77,11,'2026-02-02',0),(78,12,'2026-02-01',1),(79,12,'2026-02-02',1),(80,13,'2026-02-01',1),(81,13,'2026-02-02',1),(82,14,'2026-02-01',1),(83,14,'2026-02-02',0),(84,15,'2026-02-01',1),(85,15,'2026-02-02',1),(86,16,'2026-02-01',1),(87,16,'2026-02-02',1),(88,17,'2026-02-01',1),(89,17,'2026-02-02',1),(90,18,'2026-02-01',1),(91,18,'2026-02-02',1),(92,19,'2026-02-01',1),(93,19,'2026-02-02',1),(94,20,'2026-02-01',1),(95,20,'2026-02-02',1),(96,1,'2026-02-04',1),(97,1,'2026-02-05',1),(98,2,'2026-02-03',1),(99,2,'2026-02-04',1),(100,3,'2026-02-03',1),(101,3,'2026-02-04',0),(102,4,'2026-02-03',1),(103,4,'2026-02-04',1),(104,5,'2026-02-03',1),(105,5,'2026-02-04',1),(106,6,'2026-02-03',0),(107,6,'2026-02-04',1),(108,7,'2026-02-03',1),(109,7,'2026-02-04',1),(110,8,'2026-02-03',1),(111,8,'2026-02-04',0),(112,9,'2026-02-01',1),(113,9,'2026-02-02',1),(114,10,'2026-02-01',1),(115,10,'2026-02-02',1),(116,11,'2026-02-01',1),(117,11,'2026-02-02',0),(118,12,'2026-02-01',1),(119,12,'2026-02-02',1),(120,13,'2026-02-01',1),(121,13,'2026-02-02',1),(122,14,'2026-02-01',1),(123,14,'2026-02-02',0),(124,15,'2026-02-01',1),(125,15,'2026-02-02',1),(126,16,'2026-02-01',1),(127,16,'2026-02-02',1),(128,17,'2026-02-01',1),(129,17,'2026-02-02',1),(130,18,'2026-02-01',1),(131,18,'2026-02-02',1),(132,19,'2026-02-01',1),(133,19,'2026-02-02',1),(134,20,'2026-02-01',1),(135,20,'2026-02-02',1),(136,1,'2026-02-04',1),(137,1,'2026-02-05',1),(138,2,'2026-02-03',1),(139,2,'2026-02-04',1),(140,3,'2026-02-03',1),(141,3,'2026-02-04',0),(142,4,'2026-02-03',1),(143,4,'2026-02-04',1),(144,5,'2026-02-03',1),(145,5,'2026-02-04',1),(146,6,'2026-02-03',0),(147,6,'2026-02-04',1),(148,7,'2026-02-03',1),(149,7,'2026-02-04',1),(150,8,'2026-02-03',1),(151,8,'2026-02-04',0),(152,9,'2026-02-01',1),(153,9,'2026-02-02',1),(154,10,'2026-02-01',1),(155,10,'2026-02-02',1),(156,11,'2026-02-01',1),(157,11,'2026-02-02',0),(158,12,'2026-02-01',1),(159,12,'2026-02-02',1),(160,13,'2026-02-01',1),(161,13,'2026-02-02',1),(162,14,'2026-02-01',1),(163,14,'2026-02-02',0),(164,15,'2026-02-01',1),(165,15,'2026-02-02',1),(166,16,'2026-02-01',1),(167,16,'2026-02-02',1),(168,17,'2026-02-01',1),(169,17,'2026-02-02',1),(170,18,'2026-02-01',1),(171,18,'2026-02-02',1),(172,19,'2026-02-01',1),(173,19,'2026-02-02',1),(174,20,'2026-02-01',1),(175,20,'2026-02-02',1),(176,1,'2026-02-01',1),(177,1,'2026-02-02',1),(178,1,'2026-02-03',1),(179,2,'2026-02-01',1),(180,2,'2026-02-02',0),(181,3,'2026-02-01',1),(182,3,'2026-02-02',1),(183,4,'2026-02-01',1),(184,4,'2026-02-02',1),(185,5,'2026-02-01',1),(186,5,'2026-02-02',1),(187,6,'2026-02-01',1),(188,6,'2026-02-02',0),(189,7,'2026-02-01',1),(190,7,'2026-02-02',1),(191,8,'2026-02-01',1),(192,8,'2026-02-02',1);
/*!40000 ALTER TABLE `availability_slot` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `booking`
--

DROP TABLE IF EXISTS `booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking` (
  `booking_id` int NOT NULL AUTO_INCREMENT,
  `guest_id` int NOT NULL,
  `room_id` int NOT NULL,
  `check_in` date NOT NULL,
  `check_out` date NOT NULL,
  `total_price` decimal(10,2) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'confirmed',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`booking_id`),
  KEY `guest_id` (`guest_id`),
  KEY `room_id` (`room_id`),
  CONSTRAINT `booking_ibfk_1` FOREIGN KEY (`guest_id`) REFERENCES `guest_profile` (`guest_id`),
  CONSTRAINT `booking_ibfk_2` FOREIGN KEY (`room_id`) REFERENCES `room` (`room_id`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking`
--

LOCK TABLES `booking` WRITE;
/*!40000 ALTER TABLE `booking` DISABLE KEYS */;
INSERT INTO `booking` VALUES (31,11,1,'2026-02-01','2026-02-05',320.00,'completed','2026-01-04 09:02:45'),(32,12,2,'2026-02-03','2026-02-07',260.00,'completed','2026-01-04 09:02:45'),(33,13,3,'2026-02-10','2026-02-15',325.00,'confirmed','2026-01-04 09:02:45'),(34,14,4,'2026-02-12','2026-02-14',190.00,'completed','2026-01-04 09:02:45'),(35,15,5,'2026-03-01','2026-03-06',550.00,'completed','2026-01-04 09:02:45'),(36,16,6,'2026-03-05','2026-03-09',340.00,'confirmed','2026-01-04 09:02:45'),(37,17,7,'2026-03-10','2026-03-15',600.00,'completed','2026-01-04 09:02:45'),(38,18,8,'2026-03-20','2026-03-25',720.00,'completed','2026-01-04 09:02:45'),(39,19,1,'2026-04-01','2026-04-05',360.00,'cancelled','2026-01-04 09:02:45'),(40,20,3,'2026-04-10','2026-04-14',300.00,'completed','2026-01-04 09:02:45'),(41,11,9,'2026-04-05','2026-04-08',210.00,'completed','2026-01-04 12:23:15'),(42,12,10,'2026-04-10','2026-04-14',360.00,'completed','2026-01-04 12:23:15'),(43,13,11,'2026-04-15','2026-04-18',270.00,'completed','2026-01-04 12:23:15'),(44,14,12,'2026-04-20','2026-04-25',500.00,'completed','2026-01-04 12:23:15'),(45,15,13,'2026-05-01','2026-05-05',420.00,'completed','2026-01-04 12:23:15'),(46,16,14,'2026-05-10','2026-05-15',550.00,'confirmed','2026-01-04 12:23:15'),(47,17,15,'2026-05-12','2026-05-16',480.00,'completed','2026-01-04 12:23:15'),(48,18,16,'2026-05-20','2026-05-24',520.00,'completed','2026-01-04 12:23:15'),(49,19,17,'2026-06-01','2026-06-06',650.00,'completed','2026-01-04 12:23:15'),(50,20,18,'2026-06-10','2026-06-14',430.00,'completed','2026-01-04 12:23:15'),(51,11,9,'2026-04-05','2026-04-08',210.00,'completed','2026-01-04 12:26:02'),(52,12,10,'2026-04-10','2026-04-14',360.00,'completed','2026-01-04 12:26:02'),(53,13,11,'2026-04-15','2026-04-18',270.00,'completed','2026-01-04 12:26:02'),(54,14,12,'2026-04-20','2026-04-25',500.00,'completed','2026-01-04 12:26:02'),(55,15,13,'2026-05-01','2026-05-05',420.00,'completed','2026-01-04 12:26:02'),(56,16,14,'2026-05-10','2026-05-15',550.00,'confirmed','2026-01-04 12:26:02'),(57,17,15,'2026-05-12','2026-05-16',480.00,'completed','2026-01-04 12:26:02'),(58,18,16,'2026-05-20','2026-05-24',520.00,'completed','2026-01-04 12:26:02'),(59,19,17,'2026-06-01','2026-06-06',650.00,'completed','2026-01-04 12:26:02'),(60,20,18,'2026-06-10','2026-06-14',430.00,'completed','2026-01-04 12:26:02');
/*!40000 ALTER TABLE `booking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `coupon`
--

DROP TABLE IF EXISTS `coupon`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `coupon` (
  `coupon_id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(50) NOT NULL,
  `discount_percentage` decimal(5,2) NOT NULL,
  `valid_from` date DEFAULT NULL,
  `valid_until` date DEFAULT NULL,
  PRIMARY KEY (`coupon_id`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coupon`
--

LOCK TABLES `coupon` WRITE;
/*!40000 ALTER TABLE `coupon` DISABLE KEYS */;
INSERT INTO `coupon` VALUES (1,'WELCOME10',10.00,'2026-01-01','2026-12-31'),(2,'NOMAD20',20.00,'2026-03-01','2026-06-30'),(3,'SPRING15',15.00,'2026-04-01','2026-05-31'),(4,'SUMMER25',25.00,'2026-07-01','2026-08-31'),(5,'WEEKEND5',5.00,'2026-02-01','2026-12-31'),(6,'LONGSTAY30',30.00,'2026-01-15','2026-12-31'),(7,'EXPERIENCE10',10.00,'2026-03-01','2026-09-30'),(8,'HOSTBONUS5',5.00,'2026-01-01','2026-12-31'),(9,'LASTMIN15',15.00,'2026-10-01','2026-12-31'),(10,'EARLYBIRD20',20.00,'2026-01-01','2026-03-31');
/*!40000 ALTER TABLE `coupon` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dispute`
--

DROP TABLE IF EXISTS `dispute`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dispute` (
  `dispute_id` int NOT NULL AUTO_INCREMENT,
  `booking_id` int NOT NULL,
  `opened_by_id` int NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'open',
  `opened_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `closed_at` datetime DEFAULT NULL,
  PRIMARY KEY (`dispute_id`),
  KEY `booking_id` (`booking_id`),
  KEY `opened_by_id` (`opened_by_id`),
  CONSTRAINT `dispute_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`),
  CONSTRAINT `dispute_ibfk_2` FOREIGN KEY (`opened_by_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dispute`
--

LOCK TABLES `dispute` WRITE;
/*!40000 ALTER TABLE `dispute` DISABLE KEYS */;
INSERT INTO `dispute` VALUES (4,32,12,'Noise complaints during the stay.','closed','2026-02-08 10:00:00',NULL),(5,36,16,'Payment status not updated.','open','2026-03-01 09:00:00',NULL),(6,39,19,'Cancellation fee disagreement.','resolved','2026-03-05 11:30:00',NULL),(7,41,11,'Question about cleaning fee.','resolved','2026-04-09 10:00:00',NULL),(8,42,12,'Minor billing discrepancy.','closed','2026-04-15 11:15:00',NULL),(9,46,16,'Host payout delay.','open','2026-05-01 09:30:00',NULL),(10,49,19,'Guest requested partial refund.','resolved','2026-06-08 14:20:00',NULL),(11,41,11,'Question about cleaning fee.','resolved','2026-04-09 10:00:00',NULL),(12,42,12,'Minor billing discrepancy.','closed','2026-04-15 11:15:00',NULL),(13,46,16,'Host payout delay.','open','2026-05-01 09:30:00',NULL),(14,49,19,'Guest requested partial refund.','resolved','2026-06-08 14:20:00',NULL);
/*!40000 ALTER TABLE `dispute` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `experience`
--

DROP TABLE IF EXISTS `experience`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `experience` (
  `experience_id` int NOT NULL AUTO_INCREMENT,
  `partner_id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text,
  `category` varchar(50) DEFAULT NULL,
  `duration_min` int DEFAULT NULL,
  PRIMARY KEY (`experience_id`),
  KEY `partner_id` (`partner_id`),
  CONSTRAINT `experience_ibfk_1` FOREIGN KEY (`partner_id`) REFERENCES `partner_profile` (`partner_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `experience`
--

LOCK TABLES `experience` WRITE;
/*!40000 ALTER TABLE `experience` DISABLE KEYS */;
INSERT INTO `experience` VALUES (1,1,'Remote Work Tour Berlin','Guided tour of coworking spaces and cafes suited for remote workers.','city_tour',180),(2,2,'Leipzig Tech Walk','City walk visiting tech hubs, coworking spaces and meetup spots.','city_tour',150),(3,3,'Lisbon Cowork Day Pass','Day pass and intro session at a local coworking space.','cowork',480),(4,1,'Alpine Hiking Intro','Half-day hiking experience for beginners near Innsbruck.','outdoor',240),(5,2,'Porto Coffee & Code','Coffee tasting combined with focused coding sessions.','workshop',180);
/*!40000 ALTER TABLE `experience` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `experience_booking`
--

DROP TABLE IF EXISTS `experience_booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `experience_booking` (
  `exp_booking_id` int NOT NULL AUTO_INCREMENT,
  `schedule_id` int NOT NULL,
  `guest_id` int NOT NULL,
  `total_price` decimal(10,2) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'confirmed',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`exp_booking_id`),
  KEY `schedule_id` (`schedule_id`),
  KEY `guest_id` (`guest_id`),
  CONSTRAINT `experience_booking_ibfk_1` FOREIGN KEY (`schedule_id`) REFERENCES `experience_schedule` (`schedule_id`),
  CONSTRAINT `experience_booking_ibfk_2` FOREIGN KEY (`guest_id`) REFERENCES `guest_profile` (`guest_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `experience_booking`
--

LOCK TABLES `experience_booking` WRITE;
/*!40000 ALTER TABLE `experience_booking` DISABLE KEYS */;
INSERT INTO `experience_booking` VALUES (1,1,11,35.00,'completed','2026-01-04 12:33:25'),(2,2,12,35.00,'completed','2026-01-04 12:33:25'),(3,3,13,25.00,'completed','2026-01-04 12:33:25'),(4,4,14,40.00,'completed','2026-01-04 12:33:25'),(5,5,15,50.00,'completed','2026-01-04 12:33:25'),(6,6,16,30.00,'confirmed','2026-01-04 12:33:25');
/*!40000 ALTER TABLE `experience_booking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `experience_location`
--

DROP TABLE IF EXISTS `experience_location`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `experience_location` (
  `location_id` int NOT NULL AUTO_INCREMENT,
  `experience_id` int NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`location_id`),
  KEY `experience_id` (`experience_id`),
  CONSTRAINT `experience_location_ibfk_1` FOREIGN KEY (`experience_id`) REFERENCES `experience` (`experience_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `experience_location`
--

LOCK TABLES `experience_location` WRITE;
/*!40000 ALTER TABLE `experience_location` DISABLE KEYS */;
INSERT INTO `experience_location` VALUES (1,1,'Cozy Cowork Loft','Karl-Liebknecht-Str. 12','Leipzig','Germany'),(2,1,'Rooftop Work Lounge','Martin-Luther-Ring 5','Leipzig','Germany'),(3,2,'Vintage Vinyl Bar','Revaler Str. 99','Berlin','Germany'),(4,2,'Indie Records Corner','Oranienstr. 45','Berlin','Germany'),(5,3,'Community Art Studio','Carrer de Blai 5','Barcelona','Spain'),(6,3,'Creative Hub Poblenou','Carrer de Pere IV 230','Barcelona','Spain'),(7,4,'Mindful Retreat Cabin','Waldweg 7','Harz','Germany'),(8,4,'Lakeside Meditation Deck','Seeufer 3','Harz','Germany'),(9,5,'Language Café Centro','Gran Vía 21','Madrid','Spain'),(10,5,'Cowork & Coffee Spot','Calle del Pez 14','Madrid','Spain');
/*!40000 ALTER TABLE `experience_location` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `experience_schedule`
--

DROP TABLE IF EXISTS `experience_schedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `experience_schedule` (
  `schedule_id` int NOT NULL AUTO_INCREMENT,
  `experience_id` int NOT NULL,
  `start_time` datetime NOT NULL,
  `end_time` datetime NOT NULL,
  `capacity` int DEFAULT NULL,
  PRIMARY KEY (`schedule_id`),
  KEY `experience_id` (`experience_id`),
  CONSTRAINT `experience_schedule_ibfk_1` FOREIGN KEY (`experience_id`) REFERENCES `experience` (`experience_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `experience_schedule`
--

LOCK TABLES `experience_schedule` WRITE;
/*!40000 ALTER TABLE `experience_schedule` DISABLE KEYS */;
INSERT INTO `experience_schedule` VALUES (1,1,'2026-03-01 10:00:00','2026-03-01 13:00:00',10),(2,1,'2026-03-05 14:00:00','2026-03-05 17:00:00',10),(3,2,'2026-03-02 15:00:00','2026-03-02 18:00:00',12),(4,3,'2026-03-03 09:00:00','2026-03-03 17:00:00',15),(5,4,'2026-03-04 08:00:00','2026-03-04 12:00:00',8),(6,5,'2026-03-06 10:00:00','2026-03-06 13:00:00',10);
/*!40000 ALTER TABLE `experience_schedule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guest_profile`
--

DROP TABLE IF EXISTS `guest_profile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `guest_profile` (
  `guest_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `verification_status` varchar(20) DEFAULT 'pending',
  PRIMARY KEY (`guest_id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `guest_profile_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guest_profile`
--

LOCK TABLES `guest_profile` WRITE;
/*!40000 ALTER TABLE `guest_profile` DISABLE KEYS */;
INSERT INTO `guest_profile` VALUES (11,1,'+4915111111111','1995-05-10','verified'),(12,2,'+4915222222222','1990-03-21','verified'),(13,5,'+4915333333333','1993-07-15','pending'),(14,6,'+4915444444444','1988-11-02','verified'),(15,9,'+4915555555555','1996-09-09','verified'),(16,10,'+4915666666666','1992-01-30','pending'),(17,13,'+4915777777777','1994-04-18','verified'),(18,14,'+4915888888888','1989-08-25','verified'),(19,18,'+4915999999999','1991-06-12','pending'),(20,19,'+4915000000000','1997-12-01','verified');
/*!40000 ALTER TABLE `guest_profile` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guest_reward_enrolment`
--

DROP TABLE IF EXISTS `guest_reward_enrolment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `guest_reward_enrolment` (
  `guest_id` int NOT NULL,
  `program_id` int NOT NULL,
  `enrolled_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`guest_id`,`program_id`),
  KEY `idx_guest_reward_guest` (`guest_id`),
  KEY `idx_guest_reward_prog` (`program_id`),
  CONSTRAINT `guest_reward_enrolment_ibfk_1` FOREIGN KEY (`guest_id`) REFERENCES `guest_profile` (`guest_id`),
  CONSTRAINT `guest_reward_enrolment_ibfk_2` FOREIGN KEY (`program_id`) REFERENCES `reward_program` (`program_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guest_reward_enrolment`
--

LOCK TABLES `guest_reward_enrolment` WRITE;
/*!40000 ALTER TABLE `guest_reward_enrolment` DISABLE KEYS */;
INSERT INTO `guest_reward_enrolment` VALUES (11,1,'2026-01-06 14:58:07'),(11,2,'2026-01-06 14:58:07'),(12,1,'2026-01-06 14:58:07'),(12,3,'2026-01-06 14:58:07'),(13,1,'2026-01-06 14:58:07'),(13,2,'2026-01-06 14:58:07'),(14,1,'2026-01-06 14:58:07'),(14,3,'2026-01-06 14:58:07'),(15,1,'2026-01-06 14:58:07'),(15,2,'2026-01-06 14:58:07'),(16,1,'2026-01-06 14:58:07'),(16,3,'2026-01-06 14:58:07'),(17,1,'2026-01-06 14:58:07'),(17,2,'2026-01-06 14:58:07'),(18,1,'2026-01-06 14:58:07'),(18,3,'2026-01-06 14:58:07'),(19,1,'2026-01-06 14:58:07'),(19,2,'2026-01-06 14:58:07'),(20,1,'2026-01-06 14:58:07'),(20,3,'2026-01-06 14:58:07');
/*!40000 ALTER TABLE `guest_reward_enrolment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `host_profile`
--

DROP TABLE IF EXISTS `host_profile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `host_profile` (
  `host_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `display_name` varchar(100) DEFAULT NULL,
  `bio` text,
  `verification_status` varchar(20) DEFAULT 'pending',
  PRIMARY KEY (`host_id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `host_profile_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `host_profile`
--

LOCK TABLES `host_profile` WRITE;
/*!40000 ALTER TABLE `host_profile` DISABLE KEYS */;
INSERT INTO `host_profile` VALUES (1,3,'Carla Homes','Host focused on creative stays.','verified'),(2,4,'David Lofts','Urban apartments near city centers.','verified'),(3,7,'Helen Retreats','Quiet places for remote workers.','verified'),(4,8,'Ian Spaces','Mix of studios and shared rooms.','pending'),(5,15,'Paula Suites','Business-friendly apartments.','verified'),(6,16,'Quentin Villas','Premium villas for long stays.','verified'),(7,20,'Ulrich Studios','Compact studios across Germany.','pending');
/*!40000 ALTER TABLE `host_profile` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `income_record`
--

DROP TABLE IF EXISTS `income_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `income_record` (
  `income_id` int NOT NULL AUTO_INCREMENT,
  `host_id` int NOT NULL,
  `booking_id` int NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `recorded_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`income_id`),
  KEY `host_id` (`host_id`),
  KEY `booking_id` (`booking_id`),
  CONSTRAINT `income_record_ibfk_1` FOREIGN KEY (`host_id`) REFERENCES `host_profile` (`host_id`),
  CONSTRAINT `income_record_ibfk_2` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `income_record`
--

LOCK TABLES `income_record` WRITE;
/*!40000 ALTER TABLE `income_record` DISABLE KEYS */;
INSERT INTO `income_record` VALUES (11,1,31,256.00,'2026-01-04 09:56:30'),(12,1,32,208.00,'2026-01-04 09:56:30'),(13,2,33,260.00,'2026-01-04 09:56:30'),(14,3,34,152.00,'2026-01-04 09:56:30'),(15,4,35,440.00,'2026-01-04 09:56:30'),(16,5,36,272.00,'2026-01-04 09:56:30'),(17,6,37,480.00,'2026-01-04 09:56:30'),(18,7,38,576.00,'2026-01-04 09:56:30'),(19,1,39,288.00,'2026-01-04 09:56:30'),(20,2,40,240.00,'2026-01-04 09:56:30'),(21,1,41,168.00,'2026-01-04 12:23:15'),(22,2,42,288.00,'2026-01-04 12:23:15'),(23,3,43,216.00,'2026-01-04 12:23:15'),(24,4,44,400.00,'2026-01-04 12:23:15'),(25,5,45,336.00,'2026-01-04 12:23:15'),(26,6,46,440.00,'2026-01-04 12:23:15'),(27,7,47,384.00,'2026-01-04 12:23:15'),(28,1,48,416.00,'2026-01-04 12:23:15'),(29,2,49,520.00,'2026-01-04 12:23:15'),(30,3,50,344.00,'2026-01-04 12:23:15'),(31,1,41,168.00,'2026-01-04 12:26:28'),(32,2,42,288.00,'2026-01-04 12:26:28'),(33,3,43,216.00,'2026-01-04 12:26:28'),(34,4,44,400.00,'2026-01-04 12:26:28'),(35,5,45,336.00,'2026-01-04 12:26:28'),(36,6,46,440.00,'2026-01-04 12:26:28'),(37,7,47,384.00,'2026-01-04 12:26:28'),(38,1,48,416.00,'2026-01-04 12:26:28'),(39,2,49,520.00,'2026-01-04 12:26:28'),(40,3,50,344.00,'2026-01-04 12:26:28');
/*!40000 ALTER TABLE `income_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `level_tier`
--

DROP TABLE IF EXISTS `level_tier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `level_tier` (
  `level_id` int NOT NULL AUTO_INCREMENT,
  `program_id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `min_points` int DEFAULT NULL,
  PRIMARY KEY (`level_id`),
  KEY `idx_level_tier_program` (`program_id`),
  CONSTRAINT `level_tier_ibfk_1` FOREIGN KEY (`program_id`) REFERENCES `reward_program` (`program_id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `level_tier`
--

LOCK TABLES `level_tier` WRITE;
/*!40000 ALTER TABLE `level_tier` DISABLE KEYS */;
INSERT INTO `level_tier` VALUES (1,1,'Bronze',0),(2,1,'Silver',500),(3,1,'Gold',1000),(4,1,'Platinum',2000),(5,1,'Diamond',3000),(6,1,'Elite',5000),(7,1,'Legend',8000),(8,2,'Starter',0),(9,2,'Trusted',300),(10,2,'Pro',800),(11,2,'Premium',1500),(12,2,'Partner',2500),(13,2,'Champion',3500),(14,2,'Icon',5000),(15,3,'Beta',0),(16,3,'Early Bird',200),(17,3,'Ambassador',600),(18,3,'Insider',1200),(19,3,'Advocate',2000),(20,3,'Influencer',3000),(21,3,'Pioneer',4500);
/*!40000 ALTER TABLE `level_tier` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `message`
--

DROP TABLE IF EXISTS `message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `message` (
  `message_id` int NOT NULL AUTO_INCREMENT,
  `thread_id` int NOT NULL,
  `sender_id` int NOT NULL,
  `receiver_id` int NOT NULL,
  `content` text NOT NULL,
  `sent_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`message_id`),
  KEY `idx_message_thread_id` (`thread_id`),
  KEY `idx_message_sender_id` (`sender_id`),
  KEY `idx_message_receiver_id` (`receiver_id`),
  CONSTRAINT `message_ibfk_1` FOREIGN KEY (`thread_id`) REFERENCES `message_thread` (`thread_id`),
  CONSTRAINT `message_ibfk_2` FOREIGN KEY (`sender_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `message_ibfk_3` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `message`
--

LOCK TABLES `message` WRITE;
/*!40000 ALTER TABLE `message` DISABLE KEYS */;
INSERT INTO `message` VALUES (81,21,21,25,'Hi, is the cowork loft quiet in the mornings?','2026-01-06 14:52:43'),(82,21,25,21,'Yes, mornings are usually very quiet and focused.','2026-01-06 14:52:43'),(83,22,22,26,'Can I bring my dog to the vinyl bar meetup?','2026-01-06 14:52:43'),(84,22,26,22,'Dogs are welcome on the terrace area only.','2026-01-06 14:52:43'),(85,23,23,27,'Is there vegan lunch available during the retreat?','2026-01-06 14:52:43'),(86,23,27,23,'Yes, we offer a full vegetarian and vegan menu.','2026-01-06 14:52:43'),(87,24,24,28,'Do you provide invoices for company bookings?','2026-01-06 14:52:43'),(88,24,28,24,'Sure, we can issue invoices with VAT details.','2026-01-06 14:52:43'),(89,25,21,25,'Do you have phone-free areas in the loft?','2026-01-06 14:52:43'),(90,25,25,21,'We keep the back room as a quiet, phone-free zone.','2026-01-06 14:52:43'),(91,26,22,26,'Is the vinyl meetup beginner-friendly?','2026-01-06 14:52:43'),(92,26,26,22,'Absolutely, we explain everything from scratch.','2026-01-06 14:52:43'),(93,27,23,27,'How fast is the WiFi at the retreat?','2026-01-06 14:52:43'),(94,27,27,23,'Average speed is 200 Mbps, stable enough for calls.','2026-01-06 14:52:43'),(95,28,24,28,'Can I extend my stay by one day?','2026-01-06 14:52:43'),(96,28,28,24,'Yes, we have availability for the extra night.','2026-01-06 14:52:43'),(97,29,21,25,'Is there a place to store luggage before check-in?','2026-01-06 14:52:43'),(98,29,25,21,'Yes, you can leave it at the cowork reception.','2026-01-06 14:52:43'),(99,30,22,26,'Do you offer any student discounts?','2026-01-06 14:52:43'),(100,30,26,22,'We can offer 10% off with a valid student ID.','2026-01-06 14:52:43');
/*!40000 ALTER TABLE `message` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `message_thread`
--

DROP TABLE IF EXISTS `message_thread`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `message_thread` (
  `thread_id` int NOT NULL AUTO_INCREMENT,
  `parent_thread_id` int DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`thread_id`),
  KEY `parent_thread_id` (`parent_thread_id`),
  CONSTRAINT `message_thread_ibfk_1` FOREIGN KEY (`parent_thread_id`) REFERENCES `message_thread` (`thread_id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `message_thread`
--

LOCK TABLES `message_thread` WRITE;
/*!40000 ALTER TABLE `message_thread` DISABLE KEYS */;
INSERT INTO `message_thread` VALUES (21,NULL,'2026-01-06 14:50:43'),(22,NULL,'2026-01-06 14:50:43'),(23,NULL,'2026-01-06 14:50:43'),(24,NULL,'2026-01-06 14:50:43'),(25,NULL,'2026-01-06 14:50:43'),(26,NULL,'2026-01-06 14:50:43'),(27,NULL,'2026-01-06 14:50:43'),(28,NULL,'2026-01-06 14:50:43'),(29,NULL,'2026-01-06 14:50:43'),(30,NULL,'2026-01-06 14:50:43'),(31,NULL,'2026-01-06 14:50:43'),(32,NULL,'2026-01-06 14:50:43'),(33,NULL,'2026-01-06 14:50:43'),(34,NULL,'2026-01-06 14:50:43'),(35,NULL,'2026-01-06 14:50:43'),(36,NULL,'2026-01-06 14:50:43'),(37,NULL,'2026-01-06 14:50:43'),(38,NULL,'2026-01-06 14:50:43'),(39,NULL,'2026-01-06 14:50:43'),(40,NULL,'2026-01-06 14:50:43');
/*!40000 ALTER TABLE `message_thread` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `partner_profile`
--

DROP TABLE IF EXISTS `partner_profile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `partner_profile` (
  `partner_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `company_name` varchar(100) DEFAULT NULL,
  `contact_phone` varchar(30) DEFAULT NULL,
  `verification_status` varchar(20) DEFAULT 'pending',
  PRIMARY KEY (`partner_id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `partner_profile_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `partner_profile`
--

LOCK TABLES `partner_profile` WRITE;
/*!40000 ALTER TABLE `partner_profile` DISABLE KEYS */;
INSERT INTO `partner_profile` VALUES (1,11,'Linda Tours','+491601111111','verified'),(2,12,'Mario Experiences','+491602222222','verified'),(3,17,'Rosa Local Services','+491603333333','pending');
/*!40000 ALTER TABLE `partner_profile` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `booking_id` int NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_date` datetime NOT NULL,
  `method` varchar(30) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`payment_id`),
  KEY `booking_id` (`booking_id`),
  CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
INSERT INTO `payment` VALUES (11,31,320.00,'2026-01-20 10:15:00','card','succeeded'),(12,32,260.00,'2026-01-25 09:30:00','card','succeeded'),(13,33,325.00,'2026-01-30 16:05:00','paypal','succeeded'),(14,34,190.00,'2026-02-01 11:45:00','card','succeeded'),(15,35,550.00,'2026-02-15 14:00:00','card','succeeded'),(16,36,340.00,'2026-02-20 09:10:00','bank_transfer','pending'),(17,37,600.00,'2026-02-25 12:20:00','card','succeeded'),(18,38,720.00,'2026-03-01 18:30:00','paypal','succeeded'),(19,39,360.00,'2026-03-10 08:00:00','card','refunded'),(20,40,300.00,'2026-03-15 13:40:00','card','succeeded'),(21,41,210.00,'2026-03-20 10:00:00','card','succeeded'),(22,42,360.00,'2026-03-25 11:30:00','card','succeeded'),(23,43,270.00,'2026-03-30 09:15:00','paypal','succeeded'),(24,44,500.00,'2026-04-05 14:45:00','card','succeeded'),(25,45,420.00,'2026-04-15 16:10:00','card','succeeded'),(26,46,550.00,'2026-04-20 12:00:00','bank_transfer','pending'),(27,47,480.00,'2026-04-25 10:20:00','card','succeeded'),(28,48,520.00,'2026-04-30 18:05:00','paypal','succeeded'),(29,49,650.00,'2026-05-10 09:40:00','card','succeeded'),(30,50,430.00,'2026-05-20 13:25:00','card','succeeded'),(31,41,210.00,'2026-03-20 10:00:00','card','succeeded'),(32,42,360.00,'2026-03-25 11:30:00','card','succeeded'),(33,43,270.00,'2026-03-30 09:15:00','paypal','succeeded'),(34,44,500.00,'2026-04-05 14:45:00','card','succeeded'),(35,45,420.00,'2026-04-15 16:10:00','card','succeeded'),(36,46,550.00,'2026-04-20 12:00:00','bank_transfer','pending'),(37,47,480.00,'2026-04-25 10:20:00','card','succeeded'),(38,48,520.00,'2026-04-30 18:05:00','paypal','succeeded'),(39,49,650.00,'2026-05-10 09:40:00','card','succeeded'),(40,50,430.00,'2026-05-20 13:25:00','card','succeeded');
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pricing_rule`
--

DROP TABLE IF EXISTS `pricing_rule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pricing_rule` (
  `pricing_id` int NOT NULL AUTO_INCREMENT,
  `property_id` int NOT NULL,
  `season_id` int NOT NULL,
  `price_factor` decimal(5,2) NOT NULL,
  PRIMARY KEY (`pricing_id`),
  KEY `property_id` (`property_id`),
  KEY `season_id` (`season_id`),
  CONSTRAINT `pricing_rule_ibfk_1` FOREIGN KEY (`property_id`) REFERENCES `property` (`property_id`),
  CONSTRAINT `pricing_rule_ibfk_2` FOREIGN KEY (`season_id`) REFERENCES `season` (`season_id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pricing_rule`
--

LOCK TABLES `pricing_rule` WRITE;
/*!40000 ALTER TABLE `pricing_rule` DISABLE KEYS */;
INSERT INTO `pricing_rule` VALUES (1,1,1,0.90),(2,1,2,1.00),(3,1,3,1.20),(4,1,4,1.30),(5,2,1,0.85),(6,2,2,1.00),(7,2,3,1.10),(8,2,4,1.20),(9,3,1,0.90),(10,3,2,1.05),(11,3,3,1.25),(12,3,4,1.30),(13,4,1,0.95),(14,4,2,1.05),(15,4,3,1.30),(16,4,4,1.40),(17,5,1,0.95),(18,5,2,1.10),(19,5,3,1.30),(20,5,4,1.40),(21,6,1,0.90),(22,6,2,1.05),(23,6,3,1.25),(24,6,4,1.35),(25,7,1,0.95),(26,7,2,1.10),(27,7,3,1.35),(28,7,4,1.45),(29,1,1,0.90),(30,1,2,1.00),(31,1,3,1.20),(32,1,4,1.30),(33,2,1,0.85),(34,2,2,1.00),(35,2,3,1.10),(36,2,4,1.20),(37,3,1,0.90),(38,3,2,1.05),(39,3,3,1.25),(40,3,4,1.30),(41,4,1,0.95),(42,4,2,1.05),(43,4,3,1.30),(44,4,4,1.40),(45,5,1,0.95),(46,5,2,1.10),(47,5,3,1.30),(48,5,4,1.40),(49,6,1,0.90),(50,6,2,1.05),(51,6,3,1.25),(52,6,4,1.35),(53,7,1,0.95),(54,7,2,1.10),(55,7,3,1.35),(56,7,4,1.45);
/*!40000 ALTER TABLE `pricing_rule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `promotion`
--

DROP TABLE IF EXISTS `promotion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `promotion` (
  `promotion_id` int NOT NULL AUTO_INCREMENT,
  `coupon_id` int DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  PRIMARY KEY (`promotion_id`),
  KEY `idx_promotion_coupon` (`coupon_id`),
  CONSTRAINT `promotion_ibfk_1` FOREIGN KEY (`coupon_id`) REFERENCES `coupon` (`coupon_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `promotion`
--

LOCK TABLES `promotion` WRITE;
/*!40000 ALTER TABLE `promotion` DISABLE KEYS */;
INSERT INTO `promotion` VALUES (1,1,'Welcome discount','10% off first stay for new guests.','2026-01-01','2026-03-31'),(2,2,'Spring nomad promo','20% off for long stays in spring.','2026-03-01','2026-04-30'),(3,3,'City break special','15% off city studios midweek.','2026-04-01','2026-06-30'),(4,4,'Summer remote work','25% off on stays over 10 nights.','2026-07-01','2026-08-31'),(5,5,'Weekend test offer','5% off any weekend stay.','2026-02-01','2026-12-31'),(6,6,'Long-stay focus','30% off for stays over 30 nights.','2026-01-15','2026-12-31'),(7,7,'Experience add-on','10% off on selected experiences.','2026-03-01','2026-09-30'),(8,8,'Host bonus campaign','Platform fee reduction for top hosts.','2026-01-01','2026-12-31'),(9,9,'Last-minute fill-up','15% off last-minute bookings.','2026-10-01','2026-12-31'),(10,10,'Early bird campaign','20% off early bookings.','2026-01-01','2026-02-28');
/*!40000 ALTER TABLE `promotion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `property`
--

DROP TABLE IF EXISTS `property`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `property` (
  `property_id` int NOT NULL AUTO_INCREMENT,
  `host_id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text,
  `city` varchar(100) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  `base_price` decimal(10,2) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `is_active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`property_id`),
  KEY `host_id` (`host_id`),
  CONSTRAINT `property_ibfk_1` FOREIGN KEY (`host_id`) REFERENCES `host_profile` (`host_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `property`
--

LOCK TABLES `property` WRITE;
/*!40000 ALTER TABLE `property` DISABLE KEYS */;
INSERT INTO `property` VALUES (1,1,'Creative Loft Berlin','Loft with dedicated workspace.','Berlin','Germany',80.00,'2026-01-04 08:38:08',1),(2,2,'City Studio Leipzig','Compact studio ideal for solo travellers.','Leipzig','Germany',65.00,'2026-01-04 08:38:08',1),(3,3,'Remote Hub Lisbon','Apartment near coworking spaces.','Lisbon','Portugal',90.00,'2026-01-04 08:38:08',1),(4,4,'Mountain Cabin Innsbruck','Cabin with great hiking access.','Innsbruck','Austria',95.00,'2026-01-04 08:38:08',1),(5,5,'Business Flat Munich','Modern flat close to business district.','Munich','Germany',110.00,'2026-01-04 08:38:08',1),(6,6,'Coastal Apartment Porto','Sea view with balcony and workspace.','Porto','Portugal',85.00,'2026-01-04 08:38:08',1),(7,7,'Nomad Villa Valencia','Spacious villa for long stays.','Valencia','Spain',120.00,'2026-01-04 08:38:08',1),(8,1,'Creative Loft Berlin','Loft with dedicated workspace.','Berlin','Germany',80.00,'2026-01-04 12:37:27',1),(9,2,'City Studio Leipzig','Compact studio ideal for solo travellers.','Leipzig','Germany',65.00,'2026-01-04 12:37:27',1),(10,3,'Remote Hub Lisbon','Apartment near coworking spaces.','Lisbon','Portugal',90.00,'2026-01-04 12:37:27',1),(11,4,'Mountain Cabin Innsbruck','Cabin with great hiking access.','Innsbruck','Austria',95.00,'2026-01-04 12:37:27',1),(12,5,'Business Flat Munich','Modern flat close to business district.','Munich','Germany',110.00,'2026-01-04 12:37:27',1),(13,6,'Coastal Apartment Porto','Sea view with balcony and workspace.','Porto','Portugal',85.00,'2026-01-04 12:37:27',1),(14,7,'Nomad Villa Valencia','Spacious villa for long stays.','Valencia','Spain',120.00,'2026-01-04 12:37:27',1);
/*!40000 ALTER TABLE `property` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `property_amenity`
--

DROP TABLE IF EXISTS `property_amenity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `property_amenity` (
  `pa_id` int NOT NULL AUTO_INCREMENT,
  `property_id` int NOT NULL,
  `amenity_id` int NOT NULL,
  PRIMARY KEY (`pa_id`),
  KEY `property_id` (`property_id`),
  KEY `amenity_id` (`amenity_id`),
  CONSTRAINT `property_amenity_ibfk_1` FOREIGN KEY (`property_id`) REFERENCES `property` (`property_id`),
  CONSTRAINT `property_amenity_ibfk_2` FOREIGN KEY (`amenity_id`) REFERENCES `amenity` (`amenity_id`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `property_amenity`
--

LOCK TABLES `property_amenity` WRITE;
/*!40000 ALTER TABLE `property_amenity` DISABLE KEYS */;
INSERT INTO `property_amenity` VALUES (1,1,1),(2,1,4),(3,1,12),(4,2,1),(5,2,2),(6,2,4),(7,3,1),(8,3,4),(9,3,12),(10,4,1),(11,4,3),(12,4,5),(13,5,1),(14,5,2),(15,5,10),(16,6,1),(17,6,4),(18,6,10),(19,7,1),(20,7,4),(21,7,5),(22,7,13),(23,1,1),(24,1,4),(25,1,12),(26,2,1),(27,2,2),(28,2,4),(29,3,1),(30,3,4),(31,3,12),(32,4,1),(33,4,3),(34,4,5),(35,5,1),(36,5,2),(37,5,10),(38,6,1),(39,6,4),(40,6,10),(41,7,1),(42,7,4),(43,7,5),(44,7,13);
/*!40000 ALTER TABLE `property_amenity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rating_criterion`
--

DROP TABLE IF EXISTS `rating_criterion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rating_criterion` (
  `criterion_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`criterion_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rating_criterion`
--

LOCK TABLES `rating_criterion` WRITE;
/*!40000 ALTER TABLE `rating_criterion` DISABLE KEYS */;
INSERT INTO `rating_criterion` VALUES (6,'Cleanliness'),(7,'Communication'),(8,'Location'),(9,'Value'),(10,'Workspace'),(11,'Cleanliness'),(12,'Communication'),(13,'Location'),(14,'Value'),(15,'Workspace'),(16,'Cleanliness'),(17,'Communication'),(18,'Location'),(19,'Value'),(20,'Workspace');
/*!40000 ALTER TABLE `rating_criterion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `review`
--

DROP TABLE IF EXISTS `review`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `review` (
  `review_id` int NOT NULL AUTO_INCREMENT,
  `booking_id` int NOT NULL,
  `author_guest_id` int NOT NULL,
  `host_id` int NOT NULL,
  `rating_overall` int NOT NULL,
  `comment` text,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`review_id`),
  KEY `booking_id` (`booking_id`),
  KEY `author_guest_id` (`author_guest_id`),
  KEY `host_id` (`host_id`),
  CONSTRAINT `review_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`),
  CONSTRAINT `review_ibfk_2` FOREIGN KEY (`author_guest_id`) REFERENCES `guest_profile` (`guest_id`),
  CONSTRAINT `review_ibfk_3` FOREIGN KEY (`host_id`) REFERENCES `host_profile` (`host_id`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review`
--

LOCK TABLES `review` WRITE;
/*!40000 ALTER TABLE `review` DISABLE KEYS */;
INSERT INTO `review` VALUES (15,31,11,1,5,'Great loft with a perfect workspace.','2026-01-04 09:46:27'),(16,32,12,1,4,'Nice place, a bit noisy at night.','2026-01-04 09:46:27'),(17,34,14,3,5,'Amazing cabin and views.','2026-01-04 09:46:27'),(18,35,15,4,5,'Excellent flat for business trips.','2026-01-04 09:46:27'),(19,37,17,6,4,'Good internet and comfy bed.','2026-01-04 09:46:27'),(20,38,18,7,5,'Fantastic villa for a remote work retreat.','2026-01-04 09:46:27'),(21,40,20,3,4,'Comfortable and convenient stay.','2026-01-04 09:46:27'),(22,41,11,1,5,'Perfect desk setup for deep work.','2026-01-04 12:23:15'),(23,42,12,2,4,'Good location for public transport.','2026-01-04 12:23:15'),(24,43,13,3,4,'Quiet apartment, reliable WiFi.','2026-01-04 12:23:15'),(25,44,14,4,5,'Cabin was spotless and cozy.','2026-01-04 12:23:15'),(26,45,15,5,5,'Great flat for client meetings.','2026-01-04 12:23:15'),(27,47,17,6,4,'Nice sea view and fast internet.','2026-01-04 12:23:15'),(28,48,18,7,5,'Ideal villa for a project sprint.','2026-01-04 12:23:15'),(29,49,19,1,4,'Loft was bright, a bit warm.','2026-01-04 12:23:15'),(30,50,20,3,4,'Lisbon stay very convenient.','2026-01-04 12:23:15'),(31,41,11,1,5,'Perfect desk setup for deep work.','2026-01-04 12:26:36'),(32,42,12,2,4,'Good location for public transport.','2026-01-04 12:26:36'),(33,43,13,3,4,'Quiet apartment, reliable WiFi.','2026-01-04 12:26:36'),(34,44,14,4,5,'Cabin was spotless and cozy.','2026-01-04 12:26:36'),(35,45,15,5,5,'Great flat for client meetings.','2026-01-04 12:26:36'),(36,47,17,6,4,'Nice sea view and fast internet.','2026-01-04 12:26:36'),(37,48,18,7,5,'Ideal villa for a project sprint.','2026-01-04 12:26:36'),(38,49,19,1,4,'Loft was bright, a bit warm.','2026-01-04 12:26:36'),(39,50,20,3,4,'Lisbon stay very convenient.','2026-01-04 12:26:36');
/*!40000 ALTER TABLE `review` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reward_program`
--

DROP TABLE IF EXISTS `reward_program`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reward_program` (
  `program_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` text,
  PRIMARY KEY (`program_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reward_program`
--

LOCK TABLES `reward_program` WRITE;
/*!40000 ALTER TABLE `reward_program` DISABLE KEYS */;
INSERT INTO `reward_program` VALUES (1,'Remote Nomad Points','Points for each completed stay and experience.'),(2,'Host Loyalty Boost','Rewards for highly rated and active hosts.'),(3,'Early Adopter Perks','Perks for early users testing new features.');
/*!40000 ALTER TABLE `reward_program` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room`
--

DROP TABLE IF EXISTS `room`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room` (
  `room_id` int NOT NULL AUTO_INCREMENT,
  `property_id` int NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `room_type` varchar(50) DEFAULT NULL,
  `capacity` int DEFAULT NULL,
  PRIMARY KEY (`room_id`),
  KEY `property_id` (`property_id`),
  CONSTRAINT `room_ibfk_1` FOREIGN KEY (`property_id`) REFERENCES `property` (`property_id`)
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room`
--

LOCK TABLES `room` WRITE;
/*!40000 ALTER TABLE `room` DISABLE KEYS */;
INSERT INTO `room` VALUES (1,1,'Main Loft','private',2),(2,1,'Guest Room','private',1),(3,2,'Studio','private',1),(4,3,'Cozy Room','private',2),(5,4,'Mountain Suite','private',4),(6,5,'Business Room','private',2),(7,6,'Sea View Room','private',3),(8,7,'Nomad Suite','private',5),(9,1,'Loft Corner Desk','private',1),(10,2,'Studio Mezzanine','private',2),(11,3,'Remote Hub Room B','private',1),(12,4,'Cabin Loft','private',2),(13,5,'Business Meeting Room','private',3),(14,6,'Sea View Junior Suite','private',2),(15,7,'Nomad Twin Room','private',2),(16,1,'Creative Loft Annex','private',2),(17,2,'City Studio Extra','private',1),(18,3,'Lisbon Flex Room','private',2),(19,4,'Innsbruck Small Room','private',1),(20,5,'Munich Compact Room','private',1),(21,1,'Loft Corner Desk','private',1),(22,2,'Studio Mezzanine','private',2),(23,3,'Remote Hub Room B','private',1),(24,4,'Cabin Loft','private',2),(25,5,'Business Meeting Room','private',3),(26,6,'Sea View Junior Suite','private',2),(27,7,'Nomad Twin Room','private',2),(28,1,'Creative Loft Annex','private',2),(29,2,'City Studio Extra','private',1),(30,3,'Lisbon Flex Room','private',2),(31,4,'Innsbruck Small Room','private',1),(32,5,'Munich Compact Room','private',1),(33,1,'Loft Corner Desk','private',1),(34,2,'Studio Mezzanine','private',2),(35,3,'Remote Hub Room B','private',1),(36,4,'Cabin Loft','private',2),(37,5,'Business Meeting Room','private',3),(38,6,'Sea View Junior Suite','private',2),(39,7,'Nomad Twin Room','private',2),(40,1,'Creative Loft Annex','private',2),(41,2,'City Studio Extra','private',1),(42,3,'Lisbon Flex Room','private',2),(43,4,'Innsbruck Small Room','private',1),(44,5,'Munich Compact Room','private',1),(45,1,'Loft Corner Desk','private',1),(46,2,'Studio Mezzanine','private',2),(47,3,'Remote Hub Room B','private',1),(48,4,'Cabin Loft','private',2),(49,5,'Business Meeting Room','private',3),(50,6,'Sea View Junior Suite','private',2),(51,7,'Nomad Twin Room','private',2),(52,1,'Creative Loft Annex','private',2),(53,2,'City Studio Extra','private',1),(54,3,'Lisbon Flex Room','private',2),(55,4,'Innsbruck Small Room','private',1),(56,5,'Munich Compact Room','private',1),(57,1,'Main Loft','private',2),(58,1,'Guest Room','private',1),(59,2,'Studio','private',1),(60,3,'Cozy Room','private',2),(61,4,'Mountain Suite','private',4),(62,5,'Business Room','private',2),(63,6,'Sea View Room','private',3),(64,7,'Nomad Suite','private',5);
/*!40000 ALTER TABLE `room` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `season`
--

DROP TABLE IF EXISTS `season`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `season` (
  `season_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  PRIMARY KEY (`season_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `season`
--

LOCK TABLES `season` WRITE;
/*!40000 ALTER TABLE `season` DISABLE KEYS */;
INSERT INTO `season` VALUES (1,'Low','2026-01-10','2026-03-31'),(2,'Shoulder','2026-04-01','2026-06-30'),(3,'High','2026-07-01','2026-09-30'),(4,'Holiday','2026-12-15','2027-01-10'),(5,'Low','2026-01-10','2026-03-31'),(6,'Shoulder','2026-04-01','2026-06-30'),(7,'High','2026-07-01','2026-09-30'),(8,'Holiday','2026-12-15','2027-01-10');
/*!40000 ALTER TABLE `season` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `support_ticket`
--

DROP TABLE IF EXISTS `support_ticket`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `support_ticket` (
  `ticket_id` int NOT NULL AUTO_INCREMENT,
  `dispute_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  `subject` varchar(200) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'open',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `closed_at` datetime DEFAULT NULL,
  PRIMARY KEY (`ticket_id`),
  KEY `idx_support_ticket_user` (`user_id`),
  KEY `idx_support_ticket_disp` (`dispute_id`),
  CONSTRAINT `support_ticket_ibfk_1` FOREIGN KEY (`dispute_id`) REFERENCES `dispute` (`dispute_id`),
  CONSTRAINT `support_ticket_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `support_ticket`
--

LOCK TABLES `support_ticket` WRITE;
/*!40000 ALTER TABLE `support_ticket` DISABLE KEYS */;
INSERT INTO `support_ticket` VALUES (21,4,12,'Noise complaint follow-up','closed','2026-02-09 10:00:00','2026-02-10 12:00:00'),(22,5,16,'Payment status not updated','open','2026-03-01 09:30:00',NULL),(23,6,19,'Cancellation fee clarification','resolved','2026-03-06 11:00:00','2026-03-08 15:00:00'),(24,7,11,'Cleaning fee explanation','resolved','2026-04-10 09:15:00','2026-04-11 11:45:00'),(25,8,12,'Minor billing discrepancy follow-up','closed','2026-04-16 10:20:00','2026-04-17 14:05:00'),(26,9,16,'Host payout delay escalation','open','2026-05-02 08:40:00',NULL),(27,10,19,'Partial refund negotiation','resolved','2026-06-09 12:30:00','2026-06-10 16:10:00'),(28,NULL,1,'Issue accessing booking history','open','2026-01-15 08:45:00',NULL),(29,NULL,2,'Question about invoice details','closed','2026-01-20 09:10:00','2026-01-21 10:30:00'),(30,NULL,5,'Need help changing dates','resolved','2026-02-01 14:20:00','2026-02-02 09:00:00'),(31,NULL,6,'App shows wrong language','closed','2026-02-05 16:05:00','2026-02-06 11:15:00'),(32,NULL,9,'Refund timeline question','open','2026-02-10 10:40:00',NULL),(33,NULL,10,'Difficulty leaving a review','resolved','2026-02-12 13:30:00','2026-02-13 12:20:00'),(34,NULL,13,'Change payment method','closed','2026-02-18 15:00:00','2026-02-19 09:45:00'),(35,NULL,14,'Account verification delay','open','2026-02-20 10:10:00',NULL),(36,NULL,18,'Confusing pricing breakdown','resolved','2026-02-25 11:50:00','2026-02-26 16:30:00'),(37,NULL,19,'Calendar not syncing','closed','2026-03-01 09:05:00','2026-03-02 10:00:00'),(38,NULL,3,'Host payout timing','open','2026-03-03 08:30:00',NULL),(39,NULL,4,'Question about dispute process','resolved','2026-03-04 14:15:00','2026-03-05 10:20:00'),(40,NULL,7,'Incorrect property description','closed','2026-03-06 16:45:00','2026-03-07 12:10:00');
/*!40000 ALTER TABLE `support_ticket` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transaction`
--

DROP TABLE IF EXISTS `transaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transaction` (
  `transaction_id` int NOT NULL AUTO_INCREMENT,
  `booking_id` int NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `type` varchar(30) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`transaction_id`),
  KEY `booking_id` (`booking_id`),
  CONSTRAINT `transaction_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`)
) ENGINE=InnoDB AUTO_INCREMENT=151 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transaction`
--

LOCK TABLES `transaction` WRITE;
/*!40000 ALTER TABLE `transaction` DISABLE KEYS */;
INSERT INTO `transaction` VALUES (61,31,320.00,'guest_charge','2026-01-04 09:54:12'),(62,31,256.00,'host_payout','2026-01-04 09:54:12'),(63,31,64.00,'platform_fee','2026-01-04 09:54:12'),(64,32,260.00,'guest_charge','2026-01-04 09:54:12'),(65,32,208.00,'host_payout','2026-01-04 09:54:12'),(66,32,52.00,'platform_fee','2026-01-04 09:54:12'),(67,33,325.00,'guest_charge','2026-01-04 09:54:12'),(68,33,260.00,'host_payout','2026-01-04 09:54:12'),(69,33,65.00,'platform_fee','2026-01-04 09:54:12'),(70,34,190.00,'guest_charge','2026-01-04 09:54:12'),(71,34,152.00,'host_payout','2026-01-04 09:54:12'),(72,34,38.00,'platform_fee','2026-01-04 09:54:12'),(73,35,550.00,'guest_charge','2026-01-04 09:54:12'),(74,35,440.00,'host_payout','2026-01-04 09:54:12'),(75,35,110.00,'platform_fee','2026-01-04 09:54:12'),(76,36,340.00,'guest_charge','2026-01-04 09:54:12'),(77,36,272.00,'host_payout','2026-01-04 09:54:12'),(78,36,68.00,'platform_fee','2026-01-04 09:54:12'),(79,37,600.00,'guest_charge','2026-01-04 09:54:12'),(80,37,480.00,'host_payout','2026-01-04 09:54:12'),(81,37,120.00,'platform_fee','2026-01-04 09:54:12'),(82,38,720.00,'guest_charge','2026-01-04 09:54:12'),(83,38,576.00,'host_payout','2026-01-04 09:54:12'),(84,38,144.00,'platform_fee','2026-01-04 09:54:12'),(85,39,360.00,'guest_charge','2026-01-04 09:54:12'),(86,39,288.00,'host_payout','2026-01-04 09:54:12'),(87,39,72.00,'platform_fee','2026-01-04 09:54:12'),(88,40,300.00,'guest_charge','2026-01-04 09:54:12'),(89,40,240.00,'host_payout','2026-01-04 09:54:12'),(90,40,60.00,'platform_fee','2026-01-04 09:54:12'),(91,41,210.00,'guest_charge','2026-01-04 12:23:15'),(92,41,168.00,'host_payout','2026-01-04 12:23:15'),(93,41,42.00,'platform_fee','2026-01-04 12:23:15'),(94,42,360.00,'guest_charge','2026-01-04 12:23:15'),(95,42,288.00,'host_payout','2026-01-04 12:23:15'),(96,42,72.00,'platform_fee','2026-01-04 12:23:15'),(97,43,270.00,'guest_charge','2026-01-04 12:23:15'),(98,43,216.00,'host_payout','2026-01-04 12:23:15'),(99,43,54.00,'platform_fee','2026-01-04 12:23:15'),(100,44,500.00,'guest_charge','2026-01-04 12:23:15'),(101,44,400.00,'host_payout','2026-01-04 12:23:15'),(102,44,100.00,'platform_fee','2026-01-04 12:23:15'),(103,45,420.00,'guest_charge','2026-01-04 12:23:15'),(104,45,336.00,'host_payout','2026-01-04 12:23:15'),(105,45,84.00,'platform_fee','2026-01-04 12:23:15'),(106,46,550.00,'guest_charge','2026-01-04 12:23:15'),(107,46,440.00,'host_payout','2026-01-04 12:23:15'),(108,46,110.00,'platform_fee','2026-01-04 12:23:15'),(109,47,480.00,'guest_charge','2026-01-04 12:23:15'),(110,47,384.00,'host_payout','2026-01-04 12:23:15'),(111,47,96.00,'platform_fee','2026-01-04 12:23:15'),(112,48,520.00,'guest_charge','2026-01-04 12:23:15'),(113,48,416.00,'host_payout','2026-01-04 12:23:15'),(114,48,104.00,'platform_fee','2026-01-04 12:23:15'),(115,49,650.00,'guest_charge','2026-01-04 12:23:15'),(116,49,520.00,'host_payout','2026-01-04 12:23:15'),(117,49,130.00,'platform_fee','2026-01-04 12:23:15'),(118,50,430.00,'guest_charge','2026-01-04 12:23:15'),(119,50,344.00,'host_payout','2026-01-04 12:23:15'),(120,50,86.00,'platform_fee','2026-01-04 12:23:15'),(121,41,210.00,'guest_charge','2026-01-04 12:26:19'),(122,41,168.00,'host_payout','2026-01-04 12:26:19'),(123,41,42.00,'platform_fee','2026-01-04 12:26:19'),(124,42,360.00,'guest_charge','2026-01-04 12:26:19'),(125,42,288.00,'host_payout','2026-01-04 12:26:19'),(126,42,72.00,'platform_fee','2026-01-04 12:26:19'),(127,43,270.00,'guest_charge','2026-01-04 12:26:19'),(128,43,216.00,'host_payout','2026-01-04 12:26:19'),(129,43,54.00,'platform_fee','2026-01-04 12:26:19'),(130,44,500.00,'guest_charge','2026-01-04 12:26:19'),(131,44,400.00,'host_payout','2026-01-04 12:26:19'),(132,44,100.00,'platform_fee','2026-01-04 12:26:19'),(133,45,420.00,'guest_charge','2026-01-04 12:26:19'),(134,45,336.00,'host_payout','2026-01-04 12:26:19'),(135,45,84.00,'platform_fee','2026-01-04 12:26:19'),(136,46,550.00,'guest_charge','2026-01-04 12:26:19'),(137,46,440.00,'host_payout','2026-01-04 12:26:19'),(138,46,110.00,'platform_fee','2026-01-04 12:26:19'),(139,47,480.00,'guest_charge','2026-01-04 12:26:19'),(140,47,384.00,'host_payout','2026-01-04 12:26:19'),(141,47,96.00,'platform_fee','2026-01-04 12:26:19'),(142,48,520.00,'guest_charge','2026-01-04 12:26:19'),(143,48,416.00,'host_payout','2026-01-04 12:26:19'),(144,48,104.00,'platform_fee','2026-01-04 12:26:19'),(145,49,650.00,'guest_charge','2026-01-04 12:26:19'),(146,49,520.00,'host_payout','2026-01-04 12:26:19'),(147,49,130.00,'platform_fee','2026-01-04 12:26:19'),(148,50,430.00,'guest_charge','2026-01-04 12:26:19'),(149,50,344.00,'host_payout','2026-01-04 12:26:19'),(150,50,86.00,'platform_fee','2026-01-04 12:26:19');
/*!40000 ALTER TABLE `transaction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_referral`
--

DROP TABLE IF EXISTS `user_referral`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_referral` (
  `referral_id` int NOT NULL AUTO_INCREMENT,
  `referred_user_id` int NOT NULL,
  `referrer_user_id` int NOT NULL,
  `referred_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`referral_id`),
  KEY `referred_user_id` (`referred_user_id`),
  KEY `referrer_user_id` (`referrer_user_id`),
  CONSTRAINT `user_referral_ibfk_1` FOREIGN KEY (`referred_user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `user_referral_ibfk_2` FOREIGN KEY (`referrer_user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_referral`
--

LOCK TABLES `user_referral` WRITE;
/*!40000 ALTER TABLE `user_referral` DISABLE KEYS */;
INSERT INTO `user_referral` VALUES (1,2,1,'2026-01-04 08:32:55'),(2,5,1,'2026-01-04 08:32:55'),(3,6,3,'2026-01-04 08:32:55'),(4,9,3,'2026-01-04 08:32:55'),(5,10,4,'2026-01-04 08:32:55');
/*!40000 ALTER TABLE `user_referral` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_role`
--

DROP TABLE IF EXISTS `user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_role` (
  `role_id` int NOT NULL AUTO_INCREMENT,
  `role_name` varchar(50) NOT NULL,
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `role_name` (`role_name`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_role`
--

LOCK TABLES `user_role` WRITE;
/*!40000 ALTER TABLE `user_role` DISABLE KEYS */;
INSERT INTO `user_role` VALUES (1,'guest'),(2,'host'),(3,'partner');
/*!40000 ALTER TABLE `user_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_role_assignment`
--

DROP TABLE IF EXISTS `user_role_assignment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_role_assignment` (
  `user_id` int NOT NULL,
  `role_id` int NOT NULL,
  PRIMARY KEY (`user_id`,`role_id`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `user_role_assignment_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `user_role_assignment_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `user_role` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_role_assignment`
--

LOCK TABLES `user_role_assignment` WRITE;
/*!40000 ALTER TABLE `user_role_assignment` DISABLE KEYS */;
INSERT INTO `user_role_assignment` VALUES (1,1),(2,1),(5,1),(6,1),(9,1),(10,1),(13,1),(14,1),(18,1),(19,1),(3,2),(4,2),(7,2),(8,2),(15,2),(16,2),(20,2),(11,3),(12,3),(17,3);
/*!40000 ALTER TABLE `user_role_assignment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_socialaccount`
--

DROP TABLE IF EXISTS `user_socialaccount`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_socialaccount` (
  `account_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `platform` varchar(50) NOT NULL,
  `handle` varchar(100) DEFAULT NULL,
  `profile_url` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`account_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `user_socialaccount_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_socialaccount`
--

LOCK TABLES `user_socialaccount` WRITE;
/*!40000 ALTER TABLE `user_socialaccount` DISABLE KEYS */;
INSERT INTO `user_socialaccount` VALUES (1,1,'Instagram','@alice_travels','https://instagram.com/alice_travels'),(2,3,'LinkedIn','carla-homes','https://linkedin.com/in/carla-homes'),(3,7,'Instagram','@helen_retreats','https://instagram.com/helen_retreats'),(4,11,'Website','Linda Tours','https://lindatours.example.com'),(5,12,'Website','Mario Experiences','https://marioexp.example.com');
/*!40000 ALTER TABLE `user_socialaccount` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `preferred_lang` varchar(10) DEFAULT 'en',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'alice_guest','alice@example.com','hash1','en','2026-01-04 08:32:55'),(2,'bob_guest','bob@example.com','hash2','en','2026-01-04 08:32:55'),(3,'carla_host','carla@example.com','hash3','en','2026-01-04 08:32:55'),(4,'david_host','david@example.com','hash4','en','2026-01-04 08:32:55'),(5,'eva_guest','eva@example.com','hash5','de','2026-01-04 08:32:55'),(6,'felix_guest','felix@example.com','hash6','es','2026-01-04 08:32:55'),(7,'helen_host','helen@example.com','hash7','en','2026-01-04 08:32:55'),(8,'ian_host','ian@example.com','hash8','en','2026-01-04 08:32:55'),(9,'julia_guest','julia@example.com','hash9','en','2026-01-04 08:32:55'),(10,'kevin_guest','kevin@example.com','hash10','en','2026-01-04 08:32:55'),(11,'linda_partner','linda@example.com','hash11','en','2026-01-04 08:32:55'),(12,'mario_partner','mario@example.com','hash12','es','2026-01-04 08:32:55'),(13,'nina_guest','nina@example.com','hash13','en','2026-01-04 08:32:55'),(14,'oscar_guest','oscar@example.com','hash14','en','2026-01-04 08:32:55'),(15,'paula_host','paula@example.com','hash15','en','2026-01-04 08:32:55'),(16,'quentin_host','quentin@example.com','hash16','en','2026-01-04 08:32:55'),(17,'rosa_partner','rosa@example.com','hash17','en','2026-01-04 08:32:55'),(18,'sam_guest','sam@example.com','hash18','en','2026-01-04 08:32:55'),(19,'tina_guest','tina@example.com','hash19','en','2026-01-04 08:32:55'),(20,'ulrich_host','ulrich@example.com','hash20','de','2026-01-04 08:32:55'),(21,'guest11','guest11@example.com','hash11','en','2026-01-04 19:09:33'),(22,'guest12','guest12@example.com','hash12','en','2026-01-04 19:09:33'),(23,'guest13','guest13@example.com','hash13','en','2026-01-04 19:09:33'),(24,'guest14','guest14@example.com','hash14','en','2026-01-04 19:09:33'),(25,'host21','host21@example.com','hash21','en','2026-01-04 19:09:33'),(26,'host22','host22@example.com','hash22','en','2026-01-04 19:09:33'),(27,'host23','host23@example.com','hash23','en','2026-01-04 19:09:33'),(28,'host24','host24@example.com','hash24','en','2026-01-04 19:09:33');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wishlist`
--

DROP TABLE IF EXISTS `wishlist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wishlist` (
  `wishlist_id` int NOT NULL AUTO_INCREMENT,
  `guest_id` int NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`wishlist_id`),
  KEY `idx_wishlist_guest_id` (`guest_id`),
  CONSTRAINT `wishlist_ibfk_1` FOREIGN KEY (`guest_id`) REFERENCES `guest_profile` (`guest_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wishlist`
--

LOCK TABLES `wishlist` WRITE;
/*!40000 ALTER TABLE `wishlist` DISABLE KEYS */;
INSERT INTO `wishlist` VALUES (1,11,'Berlin remote stays','2026-01-06 14:53:41'),(2,12,'Mountain cabins','2026-01-06 14:53:41'),(3,13,'Sea-view apartments','2026-01-06 14:53:41'),(4,14,'City studios','2026-01-06 14:53:41'),(5,15,'Long-stay friendly','2026-01-06 14:53:41'),(6,16,'Pet-friendly places','2026-01-06 14:53:41'),(7,17,'Quiet work hubs','2026-01-06 14:53:41'),(8,18,'Weekend escapes','2026-01-06 14:53:41'),(9,19,'Flexible cancellation','2026-01-06 14:53:41'),(10,20,'Budget options','2026-01-06 14:53:41'),(11,11,'Coffee & code spots','2026-01-06 14:53:41'),(12,12,'Creative lofts','2026-01-06 14:53:41'),(13,13,'Beach coworking','2026-01-06 14:53:41'),(14,14,'Family-friendly stays','2026-01-06 14:53:41'),(15,15,'Business trips','2026-01-06 14:53:41'),(16,16,'Summer escapes','2026-01-06 14:53:41'),(17,17,'Winter retreats','2026-01-06 14:53:41'),(18,18,'Conference visits','2026-01-06 14:53:41'),(19,19,'Experiment stays','2026-01-06 14:53:41'),(20,20,'Local experiences','2026-01-06 14:53:41');
/*!40000 ALTER TABLE `wishlist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wishlist_item`
--

DROP TABLE IF EXISTS `wishlist_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wishlist_item` (
  `item_id` int NOT NULL AUTO_INCREMENT,
  `wishlist_id` int NOT NULL,
  `property_id` int NOT NULL,
  `added_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`item_id`),
  KEY `wishlist_id` (`wishlist_id`),
  KEY `idx_wishlist_item_prop` (`property_id`),
  CONSTRAINT `wishlist_item_ibfk_1` FOREIGN KEY (`wishlist_id`) REFERENCES `wishlist` (`wishlist_id`),
  CONSTRAINT `wishlist_item_ibfk_2` FOREIGN KEY (`property_id`) REFERENCES `property` (`property_id`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wishlist_item`
--

LOCK TABLES `wishlist_item` WRITE;
/*!40000 ALTER TABLE `wishlist_item` DISABLE KEYS */;
INSERT INTO `wishlist_item` VALUES (1,1,1,'2026-01-06 14:53:50'),(2,1,2,'2026-01-06 14:53:50'),(3,1,3,'2026-01-06 14:53:50'),(4,2,4,'2026-01-06 14:53:50'),(5,2,5,'2026-01-06 14:53:50'),(6,3,6,'2026-01-06 14:53:50'),(7,3,7,'2026-01-06 14:53:50'),(8,4,2,'2026-01-06 14:53:50'),(9,4,3,'2026-01-06 14:53:50'),(10,5,1,'2026-01-06 14:53:50'),(11,5,5,'2026-01-06 14:53:50'),(12,6,1,'2026-01-06 14:53:50'),(13,6,4,'2026-01-06 14:53:50'),(14,7,3,'2026-01-06 14:53:50'),(15,7,6,'2026-01-06 14:53:50'),(16,8,4,'2026-01-06 14:53:50'),(17,8,7,'2026-01-06 14:53:50'),(18,9,5,'2026-01-06 14:53:50'),(19,9,6,'2026-01-06 14:53:50'),(20,10,7,'2026-01-06 14:53:50'),(21,10,1,'2026-01-06 14:53:50'),(22,11,1,'2026-01-06 14:53:50'),(23,11,6,'2026-01-06 14:53:50'),(24,12,1,'2026-01-06 14:53:50'),(25,12,2,'2026-01-06 14:53:50'),(26,13,6,'2026-01-06 14:53:50'),(27,13,7,'2026-01-06 14:53:50'),(28,14,2,'2026-01-06 14:53:50'),(29,14,4,'2026-01-06 14:53:50'),(30,15,5,'2026-01-06 14:53:50'),(31,15,3,'2026-01-06 14:53:50'),(32,16,7,'2026-01-06 14:53:50'),(33,16,6,'2026-01-06 14:53:50'),(34,17,4,'2026-01-06 14:53:50'),(35,17,5,'2026-01-06 14:53:50'),(36,18,3,'2026-01-06 14:53:50'),(37,18,2,'2026-01-06 14:53:50'),(38,19,2,'2026-01-06 14:53:50'),(39,19,1,'2026-01-06 14:53:50'),(40,20,7,'2026-01-06 14:53:50'),(41,20,4,'2026-01-06 14:53:50');
/*!40000 ALTER TABLE `wishlist_item` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-06 16:34:43
