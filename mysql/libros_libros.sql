-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: libros
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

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
-- Table structure for table `libros`
--

DROP TABLE IF EXISTS `libros`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `libros` (
  `titulo` varchar(40) NOT NULL,
  `paginas` int(11) NOT NULL,
  `fechaPub` smallint(6) DEFAULT NULL,
  `editorial` varchar(40) DEFAULT NULL,
  `id_libro` int(11) NOT NULL AUTO_INCREMENT,
  `id_autor` int(11) NOT NULL,
  PRIMARY KEY (`id_libro`),
  KEY `id_autor` (`id_autor`),
  CONSTRAINT `libros_ibfk_1` FOREIGN KEY (`id_autor`) REFERENCES `autores` (`id_autor`)
) ENGINE=InnoDB AUTO_INCREMENT=78 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `libros`
--

LOCK TABLES `libros` WRITE;
/*!40000 ALTER TABLE `libros` DISABLE KEYS */;
INSERT INTO `libros` VALUES ('Don Quijote de la Mancha ',1400,1605,'Juan de la Cuesta',37,1),('Pedro Páramo',296,1955,'HarperLibros',38,2),('Rayuela',343,1963,'Sudamericana',39,3),('La casa de los espíritus',455,1982,'Editorial Sudamericana',40,4),('La sombra del viento',444,2001,'Planeta',41,5),('La tregua',234,1936,'Sudamericana',42,6),('El Aleph',506,1945,NULL,43,7),('Cuentos de la selva',788,1918,'Cooperativa editorial',44,8),('La ciudad y los perros',1900,1963,'Seix Barral',45,9),('Pantaleón y las visitadoras',722,1973,'Seix Barral',46,9),('Conversación en La Catedral',1009,1969,'Seix Barral',47,9),('El túnel',809,1948,NULL,48,10),('Aura',541,1962,NULL,49,11),('Los detectives salvajes',556,1998,'Editorial Anagrama',50,12),('2666',332,2004,'Editorial Anagrama',51,12),('Platero y yo',987,1914,NULL,52,13),('El coronel no tiene quien le escriba',200,1961,NULL,53,14),('El amor en los tiempos del cólera',1099,1985,NULL,54,14),('Historia de un náufrago',444,1955,NULL,55,14),('La Reina del Sur',566,2002,'Auguirre Ed',56,15),('La piel del tambor',872,1995,'Auguirre Ed',57,15),('El maestro de esgrima',245,1988,'Auguirre Ed',58,15),('La catedral del mar',444,2006,NULL,59,16),('Requiem por un campesino español',232,1953,NULL,60,17),('El corazón helado',299,2007,NULL,61,18),('Las enseñanzas de Don Juan',150,1968,'University of California Press',62,19),('Una realidad aparte',250,1968,'University of California Press',63,19),('Viaje a Ixtlán',288,1972,'University of California Press',64,19),('Relatos de poder',300,1974,'University of California Press',65,19),('El segundo anillo de poder',177,1977,'University of California Press',66,19),('El don del águila',199,1981,'University of California Press',67,19),('El fuego interno',367,1984,'University of California Press',68,19),('El conocimiento silencioso',421,1968,'University of California Press',69,19),('El arte de ensoñar',278,1993,'University of California Press',70,19),('Pases mágicos',434,1997,'University of California Press',71,19),('La rueda del tiempo',208,2008,'University of California Press',72,19),('El lado activo del infinito',300,1998,'University of California Press',73,19),('La experiencia interna',138,1987,'Trillas',74,20),('La construcción de la realidad',232,1987,'Trillas',75,20),('El despertar de la conciencia',392,1978,'Trillas',76,20);
/*!40000 ALTER TABLE `libros` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-08  6:50:55
