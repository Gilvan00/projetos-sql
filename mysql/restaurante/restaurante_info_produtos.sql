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
-- Table structure for table `info_produtos`
--

DROP TABLE IF EXISTS `info_produtos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `info_produtos` (
  `id_info` int NOT NULL AUTO_INCREMENT,
  `id_produto` int DEFAULT NULL,
  `ingredientes` text,
  `fornecedor` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_info`),
  KEY `id_produto` (`id_produto`),
  CONSTRAINT `info_produtos_ibfk_1` FOREIGN KEY (`id_produto`) REFERENCES `produtos` (`id_produto`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `info_produtos`
--

LOCK TABLES `info_produtos` WRITE;
/*!40000 ALTER TABLE `info_produtos` DISABLE KEYS */;
INSERT INTO `info_produtos` VALUES (1,1,'Feijão preto, carne seca, costelinha, linguiça, arroz, farinha, couve, laranja','Distribuidora Central'),(2,2,'Picanha, alho, arroz, farofa, vinagrete','Carnes Boi Nobre'),(3,3,'Peixe, camarão, leite de coco, azeite de dendê, arroz, farinha','Mar & Terra Distribuidora'),(4,4,'Camarão, mandioca, leite de coco, azeite de dendê, arroz','Mar & Terra Distribuidora'),(5,5,'Bacalhau, batata, ovo, cebola, azeite','Importadora Lisboa'),(6,6,'Frango, batata, massa de trigo','Avícola São José'),(7,7,'Carne moída, massa de trigo','Carnes Boi Nobre'),(8,8,'Queijo, massa de trigo','Laticínios Vale do Sereno'),(9,9,'Palmito, massa de trigo, creme de leite','Conservas Sabor da Terra'),(10,10,'Camarão, arroz arbóreo, limão siciliano, alho-poró','Mar & Terra Distribuidora'),(11,11,'Carne seca, mandioca, queijo coalho','Carnes Boi Nobre e Laticínios Vale do Sereno'),(12,12,'Tomate, muçarela de búfala, manjericão','Queijaria Bela Vista e Horta Santa Luzia'),(13,13,'Linguiça, polenta, molho de tomate','Carnes Boi Nobre e Moinho Dourado'),(14,14,'Frango, queijo, molho de tomate, arroz, batata','Avícola São José e Laticínios Vale do Sereno'),(15,15,'Salmão, legumes, alcaparras','Pescados do Norte e Hortifruti Natural da Terra'),(16,16,'Cachaça, limão, açúcar','Destilaria Nacional'),(17,17,'Maracujá','Hortifruti Natural da Terra'),(18,18,'Malte, lúpulo','Cervejaria do Vale'),(19,19,'Maracujá, creme de leite, açúcar','Hortifruti Natural da Terra e Laticínios Vale do Sereno'),(20,20,'Leite condensado, ovos, açúcar','Laticínios Vale do Sereno'),(21,1,'Feijão preto, carne seca, costelinha, linguiça, arroz, farinha, couve, laranja','Distribuidora Central'),(22,2,'Picanha, alho, arroz, farofa, vinagrete','Carnes Boi Nobre'),(23,3,'Peixe, camarão, leite de coco, azeite de dendê, arroz, farinha','Mar & Terra Distribuidora'),(24,4,'Camarão, mandioca, leite de coco, azeite de dendê, arroz','Mar & Terra Distribuidora'),(25,5,'Bacalhau, batata, ovo, cebola, azeite','Importadora Lisboa'),(26,6,'Frango, batata, massa de trigo','Avícola São José'),(27,7,'Carne moída, massa de trigo','Carnes Boi Nobre'),(28,8,'Queijo, massa de trigo','Laticínios Vale do Sereno'),(29,9,'Palmito, massa de trigo, creme de leite','Conservas Sabor da Terra'),(30,10,'Camarão, arroz arbóreo, limão siciliano, alho-poró','Mar & Terra Distribuidora'),(31,11,'Carne seca, mandioca, queijo coalho','Carnes Boi Nobre e Laticínios Vale do Sereno'),(32,12,'Tomate, muçarela de búfala, manjericão','Queijaria Bela Vista e Horta Santa Luzia'),(33,13,'Linguiça, polenta, molho de tomate','Carnes Boi Nobre e Moinho Dourado'),(34,14,'Frango, queijo, molho de tomate, arroz, batata','Avícola São José e Laticínios Vale do Sereno'),(35,15,'Salmão, legumes, alcaparras','Pescados do Norte e Hortifruti Natural da Terra'),(36,16,'Cachaça, limão, açúcar','Destilaria Nacional'),(37,17,'Maracujá','Hortifruti Natural da Terra'),(38,18,'Malte, lúpulo','Cervejaria do Vale'),(39,19,'Maracujá, creme de leite, açúcar','Hortifruti Natural da Terra e Laticínios Vale do Sereno'),(40,20,'Leite condensado, ovos, açúcar','Laticínios Vale do Sereno');
/*!40000 ALTER TABLE `info_produtos` ENABLE KEYS */;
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
