-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: torneo
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `agentes`
--

DROP TABLE IF EXISTS `agentes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `agentes` (
  `id_agente` int NOT NULL AUTO_INCREMENT,
  `nombre_agente` varchar(100) NOT NULL,
  `rol` varchar(50) NOT NULL,
  `habilidad_ult` varchar(100) NOT NULL,
  PRIMARY KEY (`id_agente`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `agentes`
--

LOCK TABLES `agentes` WRITE;
/*!40000 ALTER TABLE `agentes` DISABLE KEYS */;
INSERT INTO `agentes` VALUES (1,'Jett','Duelista','Tormenta de cuchillas'),(2,'Sage','Centinela','Resurrección'),(3,'Phoenix','Duelista','Renacer en llamas'),(4,'Raze','Duelista','Bomba explosiva'),(5,'Reyna','Duelista','Emperatriz'),(6,'Brimstone','Controlador','Ataque orbital'),(7,'Viper','Controlador','Pozo de la víbora'),(8,'Omen','Controlador','Desde las sombras'),(9,'Cypher','Centinela','Trampa neural'),(10,'Killjoy','Centinela','Torreta');
/*!40000 ALTER TABLE `agentes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipos`
--

DROP TABLE IF EXISTS `equipos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipos` (
  `id_equipo` int NOT NULL AUTO_INCREMENT,
  `nombre_equipo` varchar(100) NOT NULL,
  `region` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_equipo`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipos`
--

LOCK TABLES `equipos` WRITE;
/*!40000 ALTER TABLE `equipos` DISABLE KEYS */;
INSERT INTO `equipos` VALUES (1,'Team Liquid','EMEA'),(2,'Sentinels','North America'),(3,'Fnatic','EU'),(4,'KRÜ Esports','LATAM'),(5,'G2 Esports','EU'),(6,'Leviatan','LATAM');
/*!40000 ALTER TABLE `equipos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estadisticas_jugador_partida`
--

DROP TABLE IF EXISTS `estadisticas_jugador_partida`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estadisticas_jugador_partida` (
  `id_estadistica` int NOT NULL AUTO_INCREMENT,
  `id_jugador` int DEFAULT NULL,
  `id_partida` int DEFAULT NULL,
  `id_agente` int DEFAULT NULL,
  `asesinatos` int DEFAULT '0',
  `muertes` int DEFAULT '0',
  `asistencias` int DEFAULT '0',
  `daño_total` int DEFAULT '0',
  PRIMARY KEY (`id_estadistica`),
  KEY `id_jugador` (`id_jugador`),
  KEY `id_partida` (`id_partida`),
  KEY `id_agente` (`id_agente`),
  CONSTRAINT `estadisticas_jugador_partida_ibfk_1` FOREIGN KEY (`id_jugador`) REFERENCES `jugadores` (`id_jugador`),
  CONSTRAINT `estadisticas_jugador_partida_ibfk_2` FOREIGN KEY (`id_partida`) REFERENCES `partidas` (`id_partida`),
  CONSTRAINT `estadisticas_jugador_partida_ibfk_3` FOREIGN KEY (`id_agente`) REFERENCES `agentes` (`id_agente`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estadisticas_jugador_partida`
--

LOCK TABLES `estadisticas_jugador_partida` WRITE;
/*!40000 ALTER TABLE `estadisticas_jugador_partida` DISABLE KEYS */;
INSERT INTO `estadisticas_jugador_partida` VALUES (1,1,1,1,15,5,7,2000),(2,2,1,2,10,7,10,1500),(8,3,1,10,7,5,12,5000),(9,3,3,2,4,3,10,6500),(10,3,3,5,5,7,11,7000),(11,4,2,7,9,6,9,2300),(12,4,2,8,4,4,13,800);
/*!40000 ALTER TABLE `estadisticas_jugador_partida` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jugadores`
--

DROP TABLE IF EXISTS `jugadores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jugadores` (
  `id_jugador` int NOT NULL AUTO_INCREMENT,
  `nombre_jugador` varchar(100) NOT NULL,
  `nickname` varchar(50) NOT NULL,
  `id_equipo` int DEFAULT NULL,
  PRIMARY KEY (`id_jugador`),
  UNIQUE KEY `nickname` (`nickname`),
  KEY `id_equipo` (`id_equipo`),
  CONSTRAINT `jugadores_ibfk_1` FOREIGN KEY (`id_equipo`) REFERENCES `equipos` (`id_equipo`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jugadores`
--

LOCK TABLES `jugadores` WRITE;
/*!40000 ALTER TABLE `jugadores` DISABLE KEYS */;
INSERT INTO `jugadores` VALUES (1,'Lucas Pérez','luke_pro',1),(2,'Andrés Gómez','andyg',1),(3,'Ana López','analo',2),(4,'María Sánchez','mariaS',2),(5,'Carlos Herrera','cherrera',3),(6,'Juan Medina','juanmed',3),(7,'Lucas Martínez','lmartinez',4),(8,'Sofía González','sofiagonz',4),(9,'Nicolas Silva','nsilva',5),(10,'Martin Torres','mtorres',5),(11,'Diego Ramirez','dramirez',6),(12,'Federico Castro','fcastro',6);
/*!40000 ALTER TABLE `jugadores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mapas`
--

DROP TABLE IF EXISTS `mapas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mapas` (
  `id_mapa` int NOT NULL AUTO_INCREMENT,
  `nombre_mapa` varchar(100) NOT NULL,
  `tipo_mapa` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_mapa`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mapas`
--

LOCK TABLES `mapas` WRITE;
/*!40000 ALTER TABLE `mapas` DISABLE KEYS */;
INSERT INTO `mapas` VALUES (1,'Ascent','Bomb Site'),(2,'Bind','Bomb Site'),(3,'Haven','Bomb Site'),(4,'Icebox','Bomb Site'),(5,'Fracture','Bomb Site');
/*!40000 ALTER TABLE `mapas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `partidas`
--

DROP TABLE IF EXISTS `partidas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `partidas` (
  `id_partida` int NOT NULL AUTO_INCREMENT,
  `id_equipo_1` int DEFAULT NULL,
  `id_equipo_2` int DEFAULT NULL,
  `id_mapa` int DEFAULT NULL,
  `fecha_partida` date NOT NULL,
  `ganador_partida` int DEFAULT NULL,
  PRIMARY KEY (`id_partida`),
  KEY `id_equipo_1` (`id_equipo_1`),
  KEY `id_equipo_2` (`id_equipo_2`),
  KEY `id_mapa` (`id_mapa`),
  CONSTRAINT `partidas_ibfk_1` FOREIGN KEY (`id_equipo_1`) REFERENCES `equipos` (`id_equipo`),
  CONSTRAINT `partidas_ibfk_2` FOREIGN KEY (`id_equipo_2`) REFERENCES `equipos` (`id_equipo`),
  CONSTRAINT `partidas_ibfk_3` FOREIGN KEY (`id_mapa`) REFERENCES `mapas` (`id_mapa`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `partidas`
--

LOCK TABLES `partidas` WRITE;
/*!40000 ALTER TABLE `partidas` DISABLE KEYS */;
INSERT INTO `partidas` VALUES (1,1,2,1,'2024-09-27',1),(2,1,3,1,'2024-09-15',3),(3,2,4,2,'2024-09-16',2),(4,1,4,1,'2024-10-10',1),(5,2,3,3,'2024-10-12',3);
/*!40000 ALTER TABLE `partidas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rondas`
--

DROP TABLE IF EXISTS `rondas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rondas` (
  `id_ronda` int NOT NULL AUTO_INCREMENT,
  `id_partida` int DEFAULT NULL,
  `numero_ronda` int NOT NULL,
  `ganador_ronda` int DEFAULT NULL,
  PRIMARY KEY (`id_ronda`),
  KEY `id_partida` (`id_partida`),
  CONSTRAINT `rondas_ibfk_1` FOREIGN KEY (`id_partida`) REFERENCES `partidas` (`id_partida`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rondas`
--

LOCK TABLES `rondas` WRITE;
/*!40000 ALTER TABLE `rondas` DISABLE KEYS */;
INSERT INTO `rondas` VALUES (1,1,1,1),(2,1,2,2),(3,1,3,1),(4,3,1,2),(5,3,2,4),(6,2,1,3);
/*!40000 ALTER TABLE `rondas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `stats`
--

DROP TABLE IF EXISTS `stats`;
/*!50001 DROP VIEW IF EXISTS `stats`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `stats` AS SELECT 
 1 AS `id_estadistica`,
 1 AS `id_jugador`,
 1 AS `id_partida`,
 1 AS `id_agente`,
 1 AS `asesinatos`,
 1 AS `muertes`,
 1 AS `asistencias`,
 1 AS `daño_total`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `stats`
--

/*!50001 DROP VIEW IF EXISTS `stats`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`fran`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `stats` AS select `estadisticas_jugador_partida`.`id_estadistica` AS `id_estadistica`,`estadisticas_jugador_partida`.`id_jugador` AS `id_jugador`,`estadisticas_jugador_partida`.`id_partida` AS `id_partida`,`estadisticas_jugador_partida`.`id_agente` AS `id_agente`,`estadisticas_jugador_partida`.`asesinatos` AS `asesinatos`,`estadisticas_jugador_partida`.`muertes` AS `muertes`,`estadisticas_jugador_partida`.`asistencias` AS `asistencias`,`estadisticas_jugador_partida`.`da�o_total` AS `da�o_total` from `estadisticas_jugador_partida` */;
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

-- Dump completed on 2026-12-13 17:22:40
