CREATE DATABASE  IF NOT EXISTS `db_bibliotec` /*!40100 DEFAULT CHARACTER SET utf8 */;
USE `db_bibliotec`;
-- MySQL dump 10.13  Distrib 5.7.17, for Win64 (x86_64)
--
-- Host: localhost    Database: db_bibliotec
-- ------------------------------------------------------
-- Server version	5.7.19-log

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `tb_dvd`
--

DROP TABLE IF EXISTS `tb_dvd`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tb_dvd` (
  `cd_dvd` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nm_dvd` varchar(45) NOT NULL DEFAULT '',
  `ds_dvd` varchar(45) NOT NULL DEFAULT '',
  PRIMARY KEY (`cd_dvd`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_dvd`
--

LOCK TABLES `tb_dvd` WRITE;
/*!40000 ALTER TABLE `tb_dvd` DISABLE KEYS */;
/*!40000 ALTER TABLE `tb_dvd` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_livro`
--

DROP TABLE IF EXISTS `tb_livro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tb_livro` (
  `cd_livro` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `cd_isbn` varchar(15) NOT NULL DEFAULT '0',
  `nm_livro` varchar(45) NOT NULL DEFAULT '',
  `nm_autor` varchar(45) NOT NULL DEFAULT '',
  `ds_livro` varchar(500) NOT NULL DEFAULT '',
  PRIMARY KEY (`cd_livro`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_livro`
--

LOCK TABLES `tb_livro` WRITE;
/*!40000 ALTER TABLE `tb_livro` DISABLE KEYS */;
INSERT INTO `tb_livro` VALUES (1,'9788575226117','DESENVOLVENDO APLICAÇOES COM XAMARIM','ALVES, WILLIAM PEREIRA','Com uma abordagem bastante didática, este livro oferece ao leitor o conhecimento necessário para o desenvolvimento de aplicações móveis para Android, iOS e Windows Mobile utilizando o Xamarin e o Visual Studio 2017.'),(2,'9788563687920','PROGRAMAÇAO ORIENTADA A OBJETOS ','REBELO, FRANCISCO WELLINGTON DOURADO','Apresenta uma introdução aos princípios da orientação a objetos, utilizando a linguagem de programação Java para exemplificação e atividades práticas.'),(3,'9788555192852','PRIMEIROS PASSOS COM NODE.JS','RUBENS, JOAO','Nos arredores das comunidades de desenvolvimento de sistemas, principalmente aquelas relacionadas ao desenvolvimento web e mobile, muito se tem falado sobre aplicações escaláveis, serviços real-time, microsserviços, componentização e segurança nos últimos anos.');
/*!40000 ALTER TABLE `tb_livro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'db_bibliotec'
--

--
-- Dumping routines for database 'db_bibliotec'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2017-10-27 14:16:41
