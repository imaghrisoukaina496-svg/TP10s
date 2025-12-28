-- Dump created by MySQL pump utility, version: 8.0.44, Win64 (x86_64)
-- Dump start time: Sun Dec 28 22:55:51 2025
-- Server version: 8.0.44

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE;
SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";
SET @@SESSION.SQL_LOG_BIN= 0;
SET @OLD_TIME_ZONE=@@TIME_ZONE;
SET TIME_ZONE='+00:00';
SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT;
SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS;
SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION;
SET NAMES utf8mb4;
CREATE DATABASE /*!32312 IF NOT EXISTS*/ `universite_prod` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
DROP TABLE IF EXISTS `universite_prod`.`cours`;
CREATE TABLE `universite_prod`.`cours` (
`id_cours` int NOT NULL AUTO_INCREMENT,
`code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
`intitule` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
`credits` tinyint NOT NULL,
`created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
PRIMARY KEY (`id_cours`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
;
DROP TABLE IF EXISTS `universite_prod`.`inscription`;
CREATE TABLE `universite_prod`.`inscription` (
`id_inscription` int NOT NULL AUTO_INCREMENT,
`id_etudiant` int NOT NULL,
`id_cours` int NOT NULL,
`date_inscription` date NOT NULL,
`note` decimal(4,2) DEFAULT NULL,
`statut` enum('EN_COURS','VALIDE','ECHEC') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'EN_COURS',
`created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
PRIMARY KEY (`id_inscription`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
;
INSERT INTO `universite_prod`.`inscription` VALUES (1,1,1,"2024-09-15",15.50,"VALIDE","2025-12-28 21:42:02"),(2,1,2,"2025-02-05",NULL,"EN_COURS","2025-12-28 21:42:02"),(3,2,1,"2025-01-12",12.00,"VALIDE","2025-12-28 21:42:02"),(4,2,3,"2024-10-01",9.75,"ECHEC","2025-12-28 21:42:02"),(5,3,1,"2025-03-20",NULL,"EN_COURS","2025-12-28 21:42:02"),(6,4,2,"2025-01-03",14.25,"VALIDE","2025-12-28 21:42:02");
USE `universite_prod`;
ALTER TABLE `universite_prod`.`inscription` ADD UNIQUE KEY `uq_insc` (`id_etudiant`,`id_cours`);
ALTER TABLE `universite_prod`.`inscription` ADD KEY `fk_insc_cours` (`id_cours`);
ALTER TABLE `universite_prod`.`inscription` ADD CONSTRAINT `fk_insc_cours` FOREIGN KEY (`id_cours`) REFERENCES `cours` (`id_cours`);
ALTER TABLE `universite_prod`.`inscription` ADD CONSTRAINT `fk_insc_etudiant` FOREIGN KEY (`id_etudiant`) REFERENCES `etudiant` (`id_etudiant`);
DROP TABLE IF EXISTS `universite_prod`.`etudiant`;
CREATE TABLE `universite_prod`.`etudiant` (
`id_etudiant` int NOT NULL AUTO_INCREMENT,
`matricule` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
`nom` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
`prenom` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
`email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
`date_naissance` date DEFAULT NULL,
`created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
PRIMARY KEY (`id_etudiant`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
;
INSERT INTO `universite_prod`.`cours` VALUES (1,"INF101","Bases de données MySQL",6,"2025-12-28 21:42:02"),(2,"INF102","Programmation SQL avancée",5,"2025-12-28 21:42:02"),(3,"MAT201","Statistiques",4,"2025-12-28 21:42:02");
USE `universite_prod`;
ALTER TABLE `universite_prod`.`cours` ADD UNIQUE KEY `code` (`code`);
INSERT INTO `universite_prod`.`etudiant` VALUES (1,"M2025-0001","EL AMRANI","Sara","sara.elamrani@exemple.ma","2003-04-12","2025-12-28 21:42:02"),(2,"M2025-0002","BENALI","Youssef","youssef.benali@exemple.ma","2002-11-03","2025-12-28 21:42:02"),(3,"M2025-0003","AIT LAHCEN","Imane","imane.aitlahcen@exemple.ma","2004-02-27","2025-12-28 21:42:02"),(4,"M2025-0004","HADDOU","Omar","omar.haddou@exemple.ma","2001-08-19","2025-12-28 21:42:02");
USE `universite_prod`;
ALTER TABLE `universite_prod`.`etudiant` ADD UNIQUE KEY `matricule` (`matricule`);
ALTER TABLE `universite_prod`.`etudiant` ADD UNIQUE KEY `email` (`email`);
SET TIME_ZONE=@OLD_TIME_ZONE;
SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT;
SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS;
SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
SET SQL_MODE=@OLD_SQL_MODE;
-- Dump end time: Sun Dec 28 22:55:51 2025
