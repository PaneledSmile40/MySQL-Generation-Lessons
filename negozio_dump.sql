-- MySQL dump 10.13  Distrib 8.0.32, for Win64 (x86_64)
--
-- Host: localhost    Database: negozio
-- ------------------------------------------------------
-- Server version	8.0.32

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
-- Table structure for table `prodotti`
--

DROP TABLE IF EXISTS `prodotti`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prodotti` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) DEFAULT NULL,
  `categoria` varchar(30) DEFAULT NULL,
  `prezzo` double DEFAULT NULL,
  `marca` varchar(30) DEFAULT NULL,
  `peso` double DEFAULT NULL,
  `sconto` double DEFAULT NULL,
  `disponibilita` tinyint(1) DEFAULT NULL,
  `data_produzione` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prodotti`
--

LOCK TABLES `prodotti` WRITE;
/*!40000 ALTER TABLE `prodotti` DISABLE KEYS */;
INSERT INTO `prodotti` VALUES (1,'Shirt','alimentari',76.85,'Michael Kors',1.06,0.16,1,'2001-06-06 00:00:00'),(2,'Soda','alimentari',38.01,'Timberland',1.64,0.53,1,'2004-07-31 00:00:00'),(3,'Skirt','alimentari',26.5,'Givenchy',1.01,0.25,0,'2014-08-23 00:00:00'),(4,'Tea','alimentari',64.5,'Salomon',1.78,0.76,1,'2015-06-04 00:00:00'),(5,'Pants','alimentari',32.2,'Converse',1.99,0.28,1,'1998-09-28 00:00:00'),(6,'Strawberries','abbigliamento',5.73,'Adidas',1.84,0.62,0,'2004-08-07 00:00:00'),(7,'Chips','alimentari',8.52,'Lacoste',1.4,0.4,1,'2020-01-23 00:00:00'),(8,'Rice','alimentari',37.62,'Lacoste',1.95,0.74,1,'2013-07-29 00:00:00'),(9,'Hat','abbigliamento',94.47,'Michael Kors',1.56,0.89,0,'2003-04-13 00:00:00'),(10,'Bananas','alimentari',93.06,'Michael Kors',1.69,0.26,0,'2005-11-15 00:00:00'),(11,'Candy','abbigliamento',75.96,'Chanel',1.34,0.31,1,'2009-08-31 00:00:00'),(12,'Milk','alimentari',25.33,'Timberland',1.75,0.75,0,'2003-08-14 00:00:00'),(13,'Onions','alimentari',90.21,'Louis Vuitton',1.05,0.09,0,'2010-12-26 00:00:00'),(14,'Onions','alimentari',9.61,'Gucci',1.99,0.69,0,'2015-09-24 00:00:00'),(15,'Potatoes','abbigliamento',71.46,'Calvin Klein',1.48,0.06,0,'2016-12-29 00:00:00'),(16,'Pork','alimentari',59.96,'Vans',1.65,0.43,1,'2011-06-20 00:00:00'),(17,'Butter','alimentari',91.93,'Skechers',1.16,0.45,1,'2004-11-30 00:00:00'),(18,'Juice','abbigliamento',72.2,'Givenchy',1.93,0.89,1,'1999-01-29 00:00:00'),(19,'Juice','alimentari',23.38,'New Balance',1.18,0.33,0,'2015-05-19 00:00:00'),(20,'Water','abbigliamento',74.66,'Vans',1.64,0.46,1,'2012-02-24 00:00:00'),(21,'Cookies','alimentari',49.59,'Louis Vuitton',1.43,0.93,0,'2011-02-24 00:00:00'),(22,'Candy','abbigliamento',25.66,'New Balance',1.88,0.33,0,'2013-04-06 00:00:00'),(23,'Coffee','abbigliamento',61.93,'Puma',1.31,0.85,0,'2010-12-03 00:00:00'),(24,'Potatoes','abbigliamento',50.36,'Versace',1.52,0.12,0,'2007-11-21 00:00:00'),(25,'Sweater','abbigliamento',69.57,'Prada',1.35,0.87,0,'2018-11-25 00:00:00'),(26,'Rice','alimentari',50.46,'Converse',1.7,0.21,0,'2018-05-24 00:00:00'),(27,'Tea','alimentari',42.31,'Skechers',1.06,0.67,0,'2017-06-26 00:00:00'),(28,'Milk','abbigliamento',55.38,'Louis Vuitton',1.49,0.55,0,'2001-08-31 00:00:00'),(29,'Bread','alimentari',43.26,'Dior',1.24,0.45,1,'2007-02-11 00:00:00'),(30,'Yogurt','abbigliamento',30.88,'Timberland',1.01,0.5,1,'2007-11-23 00:00:00'),(31,'Hat','abbigliamento',48.69,'Lacoste',1.97,0.1,1,'2013-03-16 00:00:00'),(32,'Hat','abbigliamento',3.05,'Gucci',1.22,0.07,0,'2009-09-04 00:00:00'),(33,'Pasta','alimentari',26.56,'Timberland',1.93,0.95,0,'2007-02-16 00:00:00'),(34,'Shirt','alimentari',88.12,'Balenciaga',1.17,0.81,0,'2005-06-24 00:00:00'),(35,'Chips','alimentari',85.4,'Vans',1.95,0.39,1,'2011-03-15 00:00:00'),(36,'T-shirt','abbigliamento',21.05,'Timberland',1.54,0.28,0,'2007-01-16 00:00:00'),(37,'Shirt','abbigliamento',71.32,'Nike',1.03,0.11,1,'2013-09-09 00:00:00'),(38,'Yogurt','alimentari',82.5,'Prada',1.35,0.97,0,'2014-10-06 00:00:00'),(39,'Dress','alimentari',81.55,'Converse',1.89,1,1,'2020-07-12 00:00:00'),(40,'Strawberries','abbigliamento',35.46,'Prada',1.47,0.48,0,'2011-06-20 00:00:00'),(41,'Beef','abbigliamento',50.05,'Calvin Klein',1.04,0.56,0,'2016-12-12 00:00:00'),(42,'Chips','alimentari',30.5,'Balenciaga',1.5,0.3,0,'2012-08-31 00:00:00'),(43,'Rice','abbigliamento',2.74,'Givenchy',1.04,0.14,1,'2016-07-11 00:00:00'),(44,'Cereal','alimentari',44,'Gucci',1.22,0.98,0,'2002-04-05 00:00:00'),(45,'Tea','abbigliamento',86.74,'Vans',1.79,0.11,0,'2001-11-20 00:00:00'),(46,'Sneakers','abbigliamento',10.25,'Givenchy',1.69,0.76,1,'2010-11-09 00:00:00'),(47,'Dress','abbigliamento',67.95,'Tommy Hilfiger',1.92,0.37,1,'2014-08-09 00:00:00'),(48,'Apples','alimentari',43.63,'Versace',1.02,0.42,1,'2010-12-16 00:00:00'),(49,'Chicken','abbigliamento',34.98,'Lacoste',1.85,0.11,1,'2020-09-21 00:00:00'),(50,'T-shirt','alimentari',11.12,'Converse',1.08,0.74,1,'2011-12-11 00:00:00'),(51,'T-shirt','alimentari',11.12,'Converse',1.08,0.74,1,'2024-02-20 12:45:01');
/*!40000 ALTER TABLE `prodotti` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-26 12:51:04
