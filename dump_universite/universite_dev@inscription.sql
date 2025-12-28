-- MySQLShell dump 2.0.1  Distrib Ver 8.0.44 for Win64 on x86_64 - for MySQL 8.0.44 (MySQL Community Server (GPL)), for Win64 (x86_64)
--
-- Host: localhost    Database: universite_dev    Table: inscription
-- ------------------------------------------------------
-- Server version	8.0.44

--
-- Table structure for table `inscription`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `inscription` (
  `id_inscription` int NOT NULL AUTO_INCREMENT,
  `id_etudiant` int NOT NULL,
  `id_cours` int NOT NULL,
  `date_inscription` date NOT NULL,
  `note` decimal(4,2) DEFAULT NULL,
  `statut` enum('EN_COURS','VALIDE','ECHEC') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'EN_COURS',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_inscription`),
  UNIQUE KEY `uq_insc` (`id_etudiant`,`id_cours`),
  KEY `fk_insc_cours` (`id_cours`),
  CONSTRAINT `fk_insc_cours` FOREIGN KEY (`id_cours`) REFERENCES `cours` (`id_cours`),
  CONSTRAINT `fk_insc_etudiant` FOREIGN KEY (`id_etudiant`) REFERENCES `etudiant` (`id_etudiant`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
