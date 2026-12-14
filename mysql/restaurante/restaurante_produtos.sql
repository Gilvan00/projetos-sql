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
-- Table structure for table `produtos`
--

DROP TABLE IF EXISTS `produtos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produtos` (
  `id_produto` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) DEFAULT NULL,
  `descricao` text,
  `preco` decimal(10,2) DEFAULT NULL,
  `categoria` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_produto`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produtos`
--

LOCK TABLES `produtos` WRITE;
/*!40000 ALTER TABLE `produtos` DISABLE KEYS */;
INSERT INTO `produtos` VALUES (1,'Feijoada','Feijoada completa com arroz, farofa, couve e laranja.',29.90,'Prato Principal'),(2,'Picanha na Chapa','Picanha fatiada servida com alho, arroz, farofa e vinagrete.',42.00,'Prato Principal'),(3,'Moqueca Baiana','Moqueca de peixe e camarão, acompanhada de arroz branco e pirão.',37.50,'Prato Principal'),(4,'Bobó de Camarão','Camarão cozido em creme de mandioca e azeite de dendê, servido com arroz.',45.00,'Prato Principal'),(5,'Bacalhau à Brás','Bacalhau desfiado, preparado com batata palha, ovos e cebola.',38.00,'Prato Principal'),(6,'Coxinha de Frango','Massa de batata com recheio cremoso de frango, servida frita.',6.50,'Aperitivo'),(7,'Pastel de Carne','Pastel frito com recheio de carne moída temperada.',5.00,'Aperitivo'),(8,'Pastel de Queijo','Pastel frito com recheio de queijo derretido.',5.00,'Aperitivo'),(9,'Empada de Palmito','Empada de massa podre recheada com creme de palmito.',6.00,'Aperitivo'),(10,'Risoto de Camarão','Risoto de camarão com toque de limão siciliano e alho-poró.',36.00,'Prato Principal'),(11,'Escondidinho de Carne Seca','Purê de mandioca com recheio de carne seca e queijo coalho.',32.00,'Prato Principal'),(12,'Salada Caprese','Tomate, muçarela de búfala e manjericão, com azeite e vinagre balsâmico.',22.00,'Entrada'),(13,'Polenta Mole com Ragú de Linguiça','Polenta cremosa servida com ragú de linguiça e molho de tomate.',28.00,'Prato Principal'),(14,'Frango à Parmegiana','Peito de frango empanado coberto com queijo e molho de tomate, servido com arroz e fritas.',35.00,'Prato Principal'),(15,'Salmão Grelhado','Salmão grelhado servido com legumes no vapor e molho de alcaparras.',42.00,'Prato Principal'),(16,'Caipirinha de Limão','Tradicional caipirinha brasileira feita com cachaça, limão e açúcar.',15.00,'Bebida'),(17,'Suco de Maracujá','Suco natural de maracujá.',8.00,'Bebida'),(18,'Chopp Gelado','Chopp claro, servido bem gelado.',7.50,'Bebida'),(19,'Mousse de Maracujá','Sobremesa leve e refrescante à base de maracujá.',12.00,'Sobremesa'),(20,'Pudim de Leite','Pudim de leite condensado com calda de caramelo.',10.00,'Sobremesa'),(21,'Feijoada','Feijoada completa com arroz, farofa, couve e laranja.',29.90,'Prato Principal'),(22,'Picanha na Chapa','Picanha fatiada servida com alho, arroz, farofa e vinagrete.',42.00,'Prato Principal'),(23,'Moqueca Baiana','Moqueca de peixe e camarão, acompanhada de arroz branco e pirão.',37.50,'Prato Principal'),(24,'Bobó de Camarão','Camarão cozido em creme de mandioca e azeite de dendê, servido com arroz.',45.00,'Prato Principal'),(25,'Bacalhau à Brás','Bacalhau desfiado, preparado com batata palha, ovos e cebola.',38.00,'Prato Principal'),(26,'Coxinha de Frango','Massa de batata com recheio cremoso de frango, servida frita.',6.50,'Aperitivo'),(27,'Pastel de Carne','Pastel frito com recheio de carne moída temperada.',5.00,'Aperitivo'),(28,'Pastel de Queijo','Pastel frito com recheio de queijo derretido.',5.00,'Aperitivo'),(29,'Empada de Palmito','Empada de massa podre recheada com creme de palmito.',6.00,'Aperitivo'),(30,'Risoto de Camarão','Risoto de camarão com toque de limão siciliano e alho-poró.',36.00,'Prato Principal'),(31,'Escondidinho de Carne Seca','Purê de mandioca com recheio de carne seca e queijo coalho.',32.00,'Prato Principal'),(32,'Salada Caprese','Tomate, muçarela de búfala e manjericão, com azeite e vinagre balsâmico.',22.00,'Entrada'),(33,'Polenta Mole com Ragú de Linguiça','Polenta cremosa servida com ragú de linguiça e molho de tomate.',28.00,'Prato Principal'),(34,'Frango à Parmegiana','Peito de frango empanado coberto com queijo e molho de tomate, servido com arroz e fritas.',35.00,'Prato Principal'),(35,'Salmão Grelhado','Salmão grelhado servido com legumes no vapor e molho de alcaparras.',42.00,'Prato Principal'),(36,'Caipirinha de Limão','Tradicional caipirinha brasileira feita com cachaça, limão e açúcar.',15.00,'Bebida'),(37,'Suco de Maracujá','Suco natural de maracujá.',8.00,'Bebida'),(38,'Chopp Gelado','Chopp claro, servido bem gelado.',7.50,'Bebida'),(39,'Mousse de Maracujá','Sobremesa leve e refrescante à base de maracujá.',12.00,'Sobremesa'),(40,'Pudim de Leite','Pudim de leite condensado com calda de caramelo.',10.00,'Sobremesa');
/*!40000 ALTER TABLE `produtos` ENABLE KEYS */;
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
