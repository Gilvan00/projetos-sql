-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: restaurante
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `pedidos`
--

DROP TABLE IF EXISTS `pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos` (
  `id_pedido` int NOT NULL AUTO_INCREMENT,
  `id_cliente` int DEFAULT NULL,
  `id_funcionario` int DEFAULT NULL,
  `id_produto` int DEFAULT NULL,
  `quantidade` int DEFAULT NULL,
  `preco` decimal(10,2) DEFAULT NULL,
  `data_pedido` date DEFAULT NULL,
  `status_pedido` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_pedido`),
  KEY `id_cliente` (`id_cliente`),
  KEY `id_funcionario` (`id_funcionario`),
  KEY `id_produto` (`id_produto`),
  CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id_cliente`),
  CONSTRAINT `pedidos_ibfk_2` FOREIGN KEY (`id_funcionario`) REFERENCES `funcionarios` (`id_funcionario`),
  CONSTRAINT `pedidos_ibfk_3` FOREIGN KEY (`id_produto`) REFERENCES `produtos` (`id_produto`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos`
--

LOCK TABLES `pedidos` WRITE;
/*!40000 ALTER TABLE `pedidos` DISABLE KEYS */;
INSERT INTO `pedidos` VALUES (1,1,4,1,2,NULL,'2024-07-01','Concluído'),(2,3,4,2,1,NULL,'2024-07-01','Concluído'),(3,6,7,3,1,NULL,'2024-07-01','Concluído'),(4,8,7,4,3,NULL,'2024-07-01','Concluído'),(5,10,8,5,2,NULL,'2024-07-02','Concluído'),(6,15,8,6,4,NULL,'2024-07-02',NULL),(7,22,4,7,3,NULL,'2024-07-02','Concluído'),(8,18,4,8,2,NULL,'2024-07-02','Concluído'),(9,4,7,9,5,NULL,'2024-07-02','Concluído'),(10,6,7,10,1,NULL,'2024-07-03','Concluído'),(11,9,8,11,3,NULL,'2024-07-03','Concluído'),(12,11,8,12,1,NULL,'2024-07-03','Concluído'),(13,24,4,13,2,NULL,'2024-07-03','Concluído'),(14,27,4,14,1,NULL,'2024-07-03','Concluído'),(15,17,7,15,2,NULL,'2024-07-03','Concluído'),(16,7,7,16,3,NULL,'2024-07-04','Concluído'),(17,13,8,17,2,NULL,'2024-07-04','Concluído'),(18,25,8,18,4,NULL,'2024-07-04','Concluído'),(19,22,4,19,1,NULL,'2024-07-04','Concluído'),(20,2,4,20,2,NULL,'2024-07-04','Concluído'),(21,8,7,2,1,NULL,'2024-07-04','Concluído'),(22,11,7,3,2,NULL,'2024-07-05','Concluído'),(23,18,8,4,3,NULL,'2024-07-05','Concluído'),(24,22,8,5,1,NULL,'2024-07-05','Concluído'),(25,19,4,6,4,NULL,'2024-07-05','Concluído'),(26,28,4,7,3,NULL,'2024-07-05','Concluído'),(27,1,7,8,2,NULL,'2024-07-05','Concluído'),(28,7,7,9,5,NULL,'2024-07-05','Concluído'),(29,19,8,10,1,NULL,'2024-07-05','Concluído'),(30,15,8,11,3,NULL,'2024-07-05','Concluído'),(31,24,4,12,1,NULL,'2024-07-05','Concluído'),(32,12,4,13,2,NULL,'2024-07-05','Concluído'),(33,4,7,14,1,NULL,'2024-07-05','Concluído'),(34,9,7,15,2,NULL,'2024-07-06','Concluído'),(35,18,8,16,3,NULL,'2024-07-06','Concluído'),(36,5,8,17,2,NULL,'2024-07-06','Pendente'),(37,22,4,18,4,NULL,'2024-07-06','Concluído'),(38,14,4,19,1,NULL,'2024-07-06','Pendente'),(39,19,7,20,2,NULL,'2024-07-06','Concluído'),(40,8,7,1,2,NULL,'2024-07-06','Pendente'),(41,7,8,2,1,NULL,'2024-07-06','Concluído'),(42,4,8,3,2,NULL,'2024-07-06','Pendente'),(43,21,4,4,3,NULL,'2024-07-06','Concluído'),(44,4,4,5,1,NULL,'2024-07-06','Pendente'),(45,13,7,6,4,NULL,'2024-07-06','Concluído'),(46,25,7,7,3,NULL,'2024-07-06','Pendente'),(47,7,8,8,2,NULL,'2024-07-06','Concluído'),(48,7,8,8,2,NULL,'2024-07-06','Concluído'),(49,12,4,10,1,NULL,'2024-07-06','Concluído'),(50,10,4,11,3,NULL,'2024-07-06','Pendente'),(51,1,4,1,2,NULL,'2024-07-01','Concluído'),(52,3,4,2,1,NULL,'2024-07-01','Concluído'),(53,6,7,3,1,NULL,'2024-07-01','Concluído'),(54,8,7,4,3,NULL,'2024-07-01','Concluído'),(55,10,8,5,2,NULL,'2024-07-02','Concluído'),(56,15,8,6,4,NULL,'2024-07-02','Concluído'),(57,22,4,7,3,NULL,'2024-07-02','Concluído'),(58,18,4,8,2,NULL,'2024-07-02','Concluído'),(59,4,7,9,5,NULL,'2024-07-02','Concluído'),(60,6,7,10,1,NULL,'2024-07-03','Concluído'),(61,9,8,11,3,NULL,'2024-07-03','Concluído'),(62,11,8,12,1,NULL,'2024-07-03','Concluído'),(63,24,4,13,2,NULL,'2024-07-03','Concluído'),(64,27,4,14,1,NULL,'2024-07-03','Concluído'),(65,17,7,15,2,NULL,'2024-07-03','Concluído'),(66,7,7,16,3,NULL,'2024-07-04','Concluído'),(67,13,8,17,2,NULL,'2024-07-04','Concluído'),(68,25,8,18,4,NULL,'2024-07-04','Concluído'),(69,22,4,19,1,NULL,'2024-07-04','Concluído'),(70,2,4,20,2,NULL,'2024-07-04','Concluído'),(71,8,7,2,1,NULL,'2024-07-04','Concluído'),(72,11,7,3,2,NULL,'2024-07-05','Concluído'),(73,18,8,4,3,NULL,'2024-07-05','Concluído'),(74,22,8,5,1,NULL,'2024-07-05','Concluído'),(75,19,4,6,4,NULL,'2024-07-05','Concluído'),(76,28,4,7,3,NULL,'2024-07-05','Concluído'),(77,1,7,8,2,NULL,'2024-07-05','Concluído'),(78,7,7,9,5,NULL,'2024-07-05','Concluído'),(79,19,8,10,1,NULL,'2024-07-05','Concluído'),(80,15,8,11,3,NULL,'2024-07-05','Concluído'),(81,24,4,12,1,NULL,'2024-07-05','Concluído'),(82,12,4,13,2,NULL,'2024-07-05','Concluído'),(83,4,7,14,1,NULL,'2024-07-05','Concluído'),(84,9,7,15,2,NULL,'2024-07-06','Concluído'),(85,18,8,16,3,NULL,'2024-07-06','Concluído'),(86,5,8,17,2,NULL,'2024-07-06','Pendente'),(87,22,4,18,4,NULL,'2024-07-06','Concluído'),(88,14,4,19,1,NULL,'2024-07-06','Pendente'),(89,19,7,20,2,NULL,'2024-07-06','Concluído'),(90,8,7,1,2,NULL,'2024-07-06','Pendente'),(91,7,8,2,1,NULL,'2024-07-06','Concluído'),(92,4,8,3,2,NULL,'2024-07-06','Pendente'),(93,21,4,4,3,NULL,'2024-07-06','Concluído'),(94,4,4,5,1,NULL,'2024-07-06','Pendente'),(95,13,7,6,4,NULL,'2024-07-06','Concluído'),(96,25,7,7,3,NULL,'2024-07-06','Pendente'),(97,7,8,8,2,NULL,'2024-07-06','Concluído'),(98,12,4,10,1,NULL,'2024-07-06','Concluído'),(99,10,4,11,3,NULL,'2024-07-06','Pendente');
/*!40000 ALTER TABLE `pedidos` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-14 16:21:51
