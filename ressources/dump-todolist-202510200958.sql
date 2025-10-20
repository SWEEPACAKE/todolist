/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.7.2-MariaDB, for Win64 (AMD64)
--
-- Host: 192.168.56.56    Database: todolist
-- ------------------------------------------------------
-- Server version	12.0.2-MariaDB-ubu2204

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `checklistItem`
--

DROP TABLE IF EXISTS `checklistItem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `checklistItem` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `libelle` varchar(255) NOT NULL,
  `is_traite` tinyint(1) NOT NULL DEFAULT 0,
  `id_tache` int(11) NOT NULL,
  `id_user_create` int(11) NOT NULL,
  `date_create` date NOT NULL,
  `id_user_update` int(11) DEFAULT NULL,
  `date_update` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNQ` (`id`),
  KEY `checklistItem_id_tache_FK` (`id_tache`),
  KEY `checklistItem_id_user_create_FK` (`id_user_create`),
  KEY `checklistItem_id_user_update_FK` (`id_user_update`),
  CONSTRAINT `checklistItem_id_tache_FK` FOREIGN KEY (`id_tache`) REFERENCES `tache` (`id`),
  CONSTRAINT `checklistItem_id_user_create_FK` FOREIGN KEY (`id_user_create`) REFERENCES `utilisateur` (`id`),
  CONSTRAINT `checklistItem_id_user_update_FK` FOREIGN KEY (`id_user_update`) REFERENCES `utilisateur` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `checklistItem`
--

LOCK TABLES `checklistItem` WRITE;
/*!40000 ALTER TABLE `checklistItem` DISABLE KEYS */;
/*!40000 ALTER TABLE `checklistItem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `commentaire`
--

DROP TABLE IF EXISTS `commentaire`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `commentaire` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `commentaire` text NOT NULL,
  `id_tache` int(11) NOT NULL,
  `id_user_create` int(11) NOT NULL,
  `date_create` date NOT NULL,
  `id_user_update` int(11) DEFAULT NULL,
  `date_update` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNQ` (`id`),
  KEY `commentaire_id_tache_FK` (`id_tache`),
  KEY `commentaire_id_user_create_FK` (`id_user_create`),
  KEY `commentaire_id_user_update_FK` (`id_user_update`),
  CONSTRAINT `commentaire_id_tache_FK` FOREIGN KEY (`id_tache`) REFERENCES `tache` (`id`),
  CONSTRAINT `commentaire_id_user_create_FK` FOREIGN KEY (`id_user_create`) REFERENCES `utilisateur` (`id`),
  CONSTRAINT `commentaire_id_user_update_FK` FOREIGN KEY (`id_user_update`) REFERENCES `utilisateur` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `commentaire`
--

LOCK TABLES `commentaire` WRITE;
/*!40000 ALTER TABLE `commentaire` DISABLE KEYS */;
/*!40000 ALTER TABLE `commentaire` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `etat`
--

DROP TABLE IF EXISTS `etat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `etat` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `libelle` varchar(255) NOT NULL,
  `position` int(11) NOT NULL,
  `id_scrumboard` int(11) NOT NULL,
  `id_user_create` int(11) NOT NULL,
  `date_create` date NOT NULL,
  `id_user_update` int(11) DEFAULT NULL,
  `date_update` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNQ` (`id`),
  KEY `etat_id_scrumboard_FK` (`id_scrumboard`),
  KEY `etat_id_user_create_FK` (`id_user_create`),
  KEY `etat_id_user_update_FK` (`id_user_update`),
  CONSTRAINT `etat_id_scrumboard_FK` FOREIGN KEY (`id_scrumboard`) REFERENCES `scrumboard` (`id`),
  CONSTRAINT `etat_id_user_create_FK` FOREIGN KEY (`id_user_create`) REFERENCES `utilisateur` (`id`),
  CONSTRAINT `etat_id_user_update_FK` FOREIGN KEY (`id_user_update`) REFERENCES `utilisateur` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `etat`
--

LOCK TABLES `etat` WRITE;
/*!40000 ALTER TABLE `etat` DISABLE KEYS */;
INSERT INTO `etat` VALUES
(1,'A faire',1,2,10,'2025-09-25',NULL,NULL),
(2,'A faire',1,4,10,'2025-09-25',NULL,NULL),
(3,'A faire',1,5,10,'2025-09-25',NULL,NULL),
(4,'En cours',2,2,10,'2025-09-25',NULL,NULL),
(5,'En cours',2,4,10,'2025-09-25',NULL,NULL),
(6,'En cours',2,5,10,'2025-09-25',NULL,NULL),
(7,'Terminée',3,2,10,'2025-09-25',NULL,NULL),
(8,'Terminée',3,4,10,'2025-09-25',NULL,NULL),
(9,'Terminée',3,5,10,'2025-09-25',NULL,NULL);
/*!40000 ALTER TABLE `etat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `scrumboard`
--

DROP TABLE IF EXISTS `scrumboard`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `scrumboard` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nomProjet` varchar(255) NOT NULL,
  `deadline` date DEFAULT NULL,
  `id_user_create` int(11) NOT NULL,
  `date_create` date NOT NULL,
  `id_user_update` int(11) DEFAULT NULL,
  `date_update` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNQ` (`id`),
  KEY `scrumboard_id_user_create_FK` (`id_user_create`),
  KEY `scrumboard_id_user_update_FK` (`id_user_update`),
  CONSTRAINT `scrumboard_id_user_create_FK` FOREIGN KEY (`id_user_create`) REFERENCES `utilisateur` (`id`),
  CONSTRAINT `scrumboard_id_user_update_FK` FOREIGN KEY (`id_user_update`) REFERENCES `utilisateur` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `scrumboard`
--

LOCK TABLES `scrumboard` WRITE;
/*!40000 ALTER TABLE `scrumboard` DISABLE KEYS */;
INSERT INTO `scrumboard` VALUES
(2,'Mon Projet','2025-12-25',10,'2025-09-25',NULL,NULL),
(4,'Projet où j\'ai créé une tâche','2025-12-25',9,'2025-09-25',NULL,NULL),
(5,'Projet tâche à faire',NULL,9,'2025-09-25',NULL,NULL);
/*!40000 ALTER TABLE `scrumboard` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tache`
--

DROP TABLE IF EXISTS `tache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tache` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `titre` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `estimation` decimal(10,2) NOT NULL,
  `temps_passe` decimal(10,2) NOT NULL,
  `position` int(11) NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `id_etat` int(11) NOT NULL,
  `id_user_create` int(11) NOT NULL,
  `date_create` date NOT NULL,
  `id_user_update` int(11) DEFAULT NULL,
  `date_update` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNQ` (`id`),
  KEY `tache_id_etat_FK` (`id_etat`),
  KEY `tache_id_user_create_FK` (`id_user_create`),
  KEY `tache_id_user_update_FK` (`id_user_update`),
  CONSTRAINT `tache_id_etat_FK` FOREIGN KEY (`id_etat`) REFERENCES `etat` (`id`),
  CONSTRAINT `tache_id_user_create_FK` FOREIGN KEY (`id_user_create`) REFERENCES `utilisateur` (`id`),
  CONSTRAINT `tache_id_user_update_FK` FOREIGN KEY (`id_user_update`) REFERENCES `utilisateur` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tache`
--

LOCK TABLES `tache` WRITE;
/*!40000 ALTER TABLE `tache` DISABLE KEYS */;
INSERT INTO `tache` VALUES
(1,'TacheSurScrumboardCreate','Test',5.00,0.00,1,0,1,9,'2025-09-25',NULL,NULL),
(2,'TacheCreate','Test',5.00,0.00,1,0,2,10,'2025-09-25',NULL,NULL),
(3,'TacheAssignee','Test',5.00,0.00,1,1,3,9,'2025-09-25',NULL,NULL),
(4,'TacheTerminée','Tache terminée',5.00,5.00,1,1,7,10,'2025-09-25',NULL,NULL),
(5,'TacheTerminée2','Tache terminée',5.00,5.00,2,0,7,10,'2025-09-25',NULL,NULL),
(6,'TacheTerminée3','Tache terminée',5.00,5.00,1,1,8,10,'2025-09-25',NULL,NULL),
(7,'Nouvelle tâche','Ma nouvelle tâche',0.75,0.75,3,1,7,10,'2025-09-30',NULL,NULL),
(8,'Nouvelle tâche à faire','Bonjour Abdel',0.00,0.75,2,1,7,10,'2025-09-30',10,'2025-10-14'),
(10,'Test final','Le pari de la chance',0.00,0.00,2,1,7,10,'2025-09-30',10,'2025-10-09'),
(12,'Test qui met à jour le compte','ezgerhtrjytkuy',0.00,0.75,1,0,2,10,'2025-10-01',NULL,NULL),
(13,'Test en cours','Test en cours ajout poubelle',0.00,0.00,2,0,4,10,'2025-10-01',NULL,NULL),
(14,'Test génération HTML','Je teste',0.00,0.00,2,0,1,10,'2025-10-03',NULL,NULL),
(15,'Check','Check check check',0.00,0.00,2,0,1,10,'2025-10-03',NULL,NULL),
(16,'Tâche à tester','Insertioooooon',0.00,0.00,2,0,1,10,'2025-10-06',NULL,NULL),
(17,'Tâche passée en colonne \"en cours\"','Bijoure',0.00,0.00,2,1,7,10,'2025-10-09',10,'2025-10-14'),
(18,'Test novuelle','DUUUR',0.00,0.00,2,0,1,10,'2025-10-09',NULL,NULL),
(19,'Yoyoyoyo','yayayaya',0.00,0.00,3,0,1,10,'2025-10-09',NULL,NULL),
(20,'yeyeye','yiyiyiyi',0.00,0.00,4,0,1,10,'2025-10-09',NULL,NULL);
/*!40000 ALTER TABLE `tache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tache_utilisateur`
--

DROP TABLE IF EXISTS `tache_utilisateur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tache_utilisateur` (
  `id_utilisateur` int(11) NOT NULL,
  `id_tache` int(11) NOT NULL,
  PRIMARY KEY (`id_utilisateur`,`id_tache`),
  KEY `tache_utilisateur_id_tache_FK` (`id_tache`),
  CONSTRAINT `tache_utilisateur_id_FK` FOREIGN KEY (`id_utilisateur`) REFERENCES `utilisateur` (`id`),
  CONSTRAINT `tache_utilisateur_id_tache_FK` FOREIGN KEY (`id_tache`) REFERENCES `tache` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tache_utilisateur`
--

LOCK TABLES `tache_utilisateur` WRITE;
/*!40000 ALTER TABLE `tache_utilisateur` DISABLE KEYS */;
INSERT INTO `tache_utilisateur` VALUES
(10,3);
/*!40000 ALTER TABLE `tache_utilisateur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `utilisateur`
--

DROP TABLE IF EXISTS `utilisateur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `utilisateur` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(255) NOT NULL,
  `prenom` varchar(255) NOT NULL,
  `login` varchar(255) NOT NULL,
  `mot_de_passe` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNQ` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `utilisateur`
--

LOCK TABLES `utilisateur` WRITE;
/*!40000 ALTER TABLE `utilisateur` DISABLE KEYS */;
INSERT INTO `utilisateur` VALUES
(9,'test2','test2','test2','$2y$10$5CIDwlzsk7ehkoVfdvPq/u10FoWcwzxD8Qgo0idXJHAf8nm1Cwjhq','test2@mail.dev'),
(10,'DOE','John','JohnDoe','$2y$10$vyY24IeXRA01ES.qXmu5BOPJlsVvIV7tfF5A5scAhrfGaPML28dva','john.doe@mail.dev');
/*!40000 ALTER TABLE `utilisateur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'todolist'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2025-10-20  9:58:01
