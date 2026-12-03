-- MySQL dump 10.13  Distrib 8.0.27, for macos11 (x86_64)
--
-- Host: localhost    Database: vishing_detection_db
-- ------------------------------------------------------
-- Server version	8.0.27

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
-- Table structure for table `industries`
--

DROP TABLE IF EXISTS `industries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `industries` (
  `industry_id` int NOT NULL AUTO_INCREMENT,
  `industry_name` varchar(100) NOT NULL,
  PRIMARY KEY (`industry_id`),
  UNIQUE KEY `industry_name` (`industry_name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tactics`
--

DROP TABLE IF EXISTS `tactics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tactics` (
  `tactic_id` int NOT NULL AUTO_INCREMENT,
  `tactic_name` varchar(150) NOT NULL,
  PRIMARY KEY (`tactic_id`),
  UNIQUE KEY `tactic_name` (`tactic_name`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sources`
--

DROP TABLE IF EXISTS `sources`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sources` (
  `source_id` int NOT NULL AUTO_INCREMENT,
  `source_name` varchar(150) NOT NULL,
  `source_url` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`source_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `phrases`
--

DROP TABLE IF EXISTS `phrases`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `phrases` (
  `phrase_id` int NOT NULL AUTO_INCREMENT,
  `industry_id` int NOT NULL,
  `tactic_id` int NOT NULL,
  `source_id` int DEFAULT NULL,
  `phrase_text` text NOT NULL,
  `information_targeted` varchar(255) DEFAULT NULL,
  `action_requested` text,
  `urgency_present` tinyint(1) DEFAULT '0',
  `review_status` varchar(50) DEFAULT 'Needs verification',
  `notes` text,
  PRIMARY KEY (`phrase_id`),
  KEY `industry_id` (`industry_id`),
  KEY `tactic_id` (`tactic_id`),
  KEY `source_id` (`source_id`),
  CONSTRAINT `phrases_ibfk_1` FOREIGN KEY (`industry_id`) REFERENCES `industries` (`industry_id`),
  CONSTRAINT `phrases_ibfk_2` FOREIGN KEY (`tactic_id`) REFERENCES `tactics` (`tactic_id`),
  CONSTRAINT `phrases_ibfk_3` FOREIGN KEY (`source_id`) REFERENCES `sources` (`source_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Temporary view structure for view `vishing_phrase_analysis`
--

DROP TABLE IF EXISTS `vishing_phrase_analysis`;
/*!50001 DROP VIEW IF EXISTS `vishing_phrase_analysis`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vishing_phrase_analysis` AS SELECT 
 1 AS `phrase_id`,
 1 AS `phrase_text`,
 1 AS `industry_name`,
 1 AS `tactic_name`,
 1 AS `source`,
 1 AS `information_targeted`,
 1 AS `action_requested`,
 1 AS `urgency_present`,
 1 AS `review_status`,
 1 AS `notes`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `vishing_phrase_analysis`
--

/*!50001 DROP VIEW IF EXISTS `vishing_phrase_analysis`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vishing_phrase_analysis` AS select `p`.`phrase_id` AS `phrase_id`,`p`.`phrase_text` AS `phrase_text`,`i`.`industry_name` AS `industry_name`,`t`.`tactic_name` AS `tactic_name`,coalesce(`s`.`source_name`,'Not recorded') AS `source`,`p`.`information_targeted` AS `information_targeted`,`p`.`action_requested` AS `action_requested`,`p`.`urgency_present` AS `urgency_present`,`p`.`review_status` AS `review_status`,`p`.`notes` AS `notes` from (((`phrases` `p` join `industries` `i` on((`p`.`industry_id` = `i`.`industry_id`))) join `tactics` `t` on((`p`.`tactic_id` = `t`.`tactic_id`))) left join `sources` `s` on((`p`.`source_id` = `s`.`source_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 20:40:37
