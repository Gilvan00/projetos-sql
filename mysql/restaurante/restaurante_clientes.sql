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
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) DEFAULT NULL,
  `cpf` varchar(14) DEFAULT NULL,
  `data_nascimento` date DEFAULT NULL,
  `endereco` varchar(255) DEFAULT NULL,
  `telefone` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `data_cadastro` date DEFAULT NULL,
  PRIMARY KEY (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES (1,'Lucas Silva','123.456.789-01','1990-01-15','Av. Brigadeiro Faria Lima, 1571, São Paulo','11987651234','lucas.silva@email.com','2023-01-12'),(2,'Ana Paula','234.567.890-12','1985-03-22','Rua Oscar Freire, 1290, São Paulo','11987652345','ana.paula@email.com','2023-01-12'),(3,'Rafael Costa','345.678.901-23','1992-07-18','Av. Paulista, 1844, São Paulo','11987653456','rafael.costa@email.com','2023-01-12'),(4,'Camila Rodrigues','456.789.012-34','1988-05-24','Rua Augusta, 2530, São Paulo','11987654567','camila.rodrigues@email.com','2023-01-12'),(5,'Eduardo Santos','567.890.123-45','1975-11-30','Alameda Santos, 980, São Paulo','11987655678','eduardo.santos@email.com','2023-01-12'),(6,'Fernanda Lima','678.901.234-56','1994-04-15','Rua da Consolação, 2000, São Paulo','11987656789','fernanda.lima@email.com','2023-01-12'),(7,'Gustavo Pereira','789.012.345-67','1982-02-28','Av. Rebouças, 3001, São Paulo','11987657890','gustavo.pereira@email.com','2023-01-12'),(8,'Juliana Machado','890.123.456-78','1996-09-14','Av. Brasil, 1620, São Paulo','11987658901','juliana.machado@email.com','2023-01-12'),(9,'Marcos Ribeiro','901.234.567-89','1991-12-12','Rua Bela Cintra, 1225, São Paulo','11987659012','marcos.ribeiro@email.com','2023-01-12'),(10,'Patricia Almeida','912.345.678-90','1987-06-19','Rua Haddock Lobo, 1327, São Paulo','11987660123','patricia.almeida@email.com','2023-01-12'),(11,'Roberto Nunes','923.456.789-01','1979-03-21','Av. Nove de Julho, 2045, São Paulo','11987661234','roberto.nunes@email.com','2023-01-12'),(12,'Sandra Gomes','934.567.890-12','1984-08-10','Rua Pamplona, 1453, São Paulo','11987662345','sandra.gomes@email.com','2023-01-12'),(13,'Tiago Souza','945.678.901-23','1989-01-15','Av. Europa, 784, São Paulo','11987663456','tiago.souza@email.com','2023-01-12'),(14,'Vanessa Moraes','956.789.012-34','1974-10-23','Rua Amauri, 350, São Paulo','11987664567','vanessa.moraes@email.com','2023-01-12'),(15,'Daniel Oliveira','967.890.123-45','1993-12-11','Rua dos Pinheiros, 900, São Paulo','11987665678','daniel.oliveira@email.com','2023-01-12'),(16,'Maria Clara','978.901.234-56','1998-03-05','Av. Ibirapuera, 3103, São Paulo','11987666789','maria.clara@email.com','2023-01-12'),(17,'João Pedro','989.012.345-67','1981-05-27','Rua Tabapuã, 1123, São Paulo','11987667890','joao.pedro@email.com','2023-01-12'),(18,'Larissa Fonseca','991.123.456-78','1986-11-09','Av. Cidade Jardim, 400, São Paulo','11987668901','larissa.fonseca@email.com','2023-01-12'),(19,'Henrique Silva','992.234.567-89','1990-02-14','Av. São Gabriel, 477, São Paulo','11987669012','henrique.silva@email.com','2023-01-12'),(20,'Isabela Freitas','993.345.678-90','1994-07-20','Rua Veneza, 1000, São Paulo','11987670123','isabela.freitas@email.com','2023-01-12'),(21,'Giovanna Rocha','994.456.789-01','1987-12-01','Rua Artur Azevedo, 1767, São Paulo','11987671234','giovanna.rocha@email.com','2023-01-12'),(22,'Leonardo Alves','995.567.890-12','1988-01-22','Rua Joaquim Antunes, 760, São Paulo','11987672345','leonardo.alves@email.com','2023-01-12'),(23,'Beatriz Santos','996.678.901-23','1976-06-16','Av. Santo Amaro, 1230, São Paulo','11987673456','beatriz.santos@email.com','2023-01-12'),(24,'Carlos Eduardo','997.789.012-34','1972-04-04','Rua Estados Unidos, 1457, São Paulo','11987674567','carlos.eduardo@email.com','2023-01-12'),(25,'Fábio Lopes','998.890.123-45','1989-08-12','Av. das Nações Unidas, 1889, São Paulo','11987675678','fabio.lopes@email.com','2023-01-12'),(26,'Tatiane Costa','999.901.234-56','1995-10-30','Rua Guarará, 532, São Paulo','11987676789','tatiane.costa@email.com','2023-01-12'),(27,'Ricardo Mendonça','991.012.345-67','1980-03-17','Rua Pedroso Alvarenga, 1100, São Paulo','11987677890','ricardo.mendonca@email.com','2023-01-12'),(28,'Elisa Carvalho','992.123.456-78','1997-05-25','Av. Roque Petroni Júnior, 1089, São Paulo','11987678901','elisa.carvalho@email.com','2023-01-12'),(29,'Flávio Barros','993.234.567-89','1985-09-19','Rua Gomes de Carvalho, 1356, São Paulo','11987679012','flavio.barros@email.com','2023-01-12'),(30,'Priscila Ribeiro','994.345.678-90','1983-07-28','Rua Bandeira Paulista, 982, São Paulo','11987680123','priscila.ribeiro@email.com','2023-01-12'),(31,'Lucas Silva','123.456.789-01','1990-01-15','Av. Brigadeiro Faria Lima, 1571, São Paulo','11987651234','lucas.silva@email.com','2023-01-12'),(32,'Ana Paula','234.567.890-12','1985-03-22','Rua Oscar Freire, 1290, São Paulo','11987652345','ana.paula@email.com','2023-01-12'),(33,'Rafael Costa','345.678.901-23','1992-07-18','Av. Paulista, 1844, São Paulo','11987653456','rafael.costa@email.com','2023-01-12'),(34,'Camila Rodrigues','456.789.012-34','1988-05-24','Rua Augusta, 2530, São Paulo','11987654567','camila.rodrigues@email.com','2023-01-12'),(35,'Eduardo Santos','567.890.123-45','1975-11-30','Alameda Santos, 980, São Paulo','11987655678','eduardo.santos@email.com','2023-01-12'),(36,'Fernanda Lima','678.901.234-56','1994-04-15','Rua da Consolação, 2000, São Paulo','11987656789','fernanda.lima@email.com','2023-01-12'),(37,'Gustavo Pereira','789.012.345-67','1982-02-28','Av. Rebouças, 3001, São Paulo','11987657890','gustavo.pereira@email.com','2023-01-12'),(38,'Juliana Machado','890.123.456-78','1996-09-14','Av. Brasil, 1620, São Paulo','11987658901','juliana.machado@email.com','2023-01-12'),(39,'Marcos Ribeiro','901.234.567-89','1991-12-12','Rua Bela Cintra, 1225, São Paulo','11987659012','marcos.ribeiro@email.com','2023-01-12'),(40,'Patricia Almeida','912.345.678-90','1987-06-19','Rua Haddock Lobo, 1327, São Paulo','11987660123','patricia.almeida@email.com','2023-01-12'),(41,'Roberto Nunes','923.456.789-01','1979-03-21','Av. Nove de Julho, 2045, São Paulo','11987661234','roberto.nunes@email.com','2023-01-12'),(42,'Sandra Gomes','934.567.890-12','1984-08-10','Rua Pamplona, 1453, São Paulo','11987662345','sandra.gomes@email.com','2023-01-12'),(43,'Tiago Souza','945.678.901-23','1989-01-15','Av. Europa, 784, São Paulo','11987663456','tiago.souza@email.com','2023-01-12'),(44,'Vanessa Moraes','956.789.012-34','1974-10-23','Rua Amauri, 350, São Paulo','11987664567','vanessa.moraes@email.com','2023-01-12'),(45,'Daniel Oliveira','967.890.123-45','1993-12-11','Rua dos Pinheiros, 900, São Paulo','11987665678','daniel.oliveira@email.com','2023-01-12'),(46,'Maria Clara','978.901.234-56','1998-03-05','Av. Ibirapuera, 3103, São Paulo','11987666789','maria.clara@email.com','2023-01-12'),(47,'João Pedro','989.012.345-67','1981-05-27','Rua Tabapuã, 1123, São Paulo','11987667890','joao.pedro@email.com','2023-01-12'),(48,'Larissa Fonseca','991.123.456-78','1986-11-09','Av. Cidade Jardim, 400, São Paulo','11987668901','larissa.fonseca@email.com','2023-01-12'),(49,'Henrique Silva','992.234.567-89','1990-02-14','Av. São Gabriel, 477, São Paulo','11987669012','henrique.silva@email.com','2023-01-12'),(50,'Isabela Freitas','993.345.678-90','1994-07-20','Rua Veneza, 1000, São Paulo','11987670123','isabela.freitas@email.com','2023-01-12'),(51,'Giovanna Rocha','994.456.789-01','1987-12-01','Rua Artur Azevedo, 1767, São Paulo','11987671234','giovanna.rocha@email.com','2023-01-12'),(52,'Leonardo Alves','995.567.890-12','1988-01-22','Rua Joaquim Antunes, 760, São Paulo','11987672345','leonardo.alves@email.com','2023-01-12'),(53,'Beatriz Santos','996.678.901-23','1976-06-16','Av. Santo Amaro, 1230, São Paulo','11987673456','beatriz.santos@email.com','2023-01-12'),(54,'Carlos Eduardo','997.789.012-34','1972-04-04','Rua Estados Unidos, 1457, São Paulo','11987674567','carlos.eduardo@email.com','2023-01-12'),(55,'Fábio Lopes','998.890.123-45','1989-08-12','Av. das Nações Unidas, 1889, São Paulo','11987675678','fabio.lopes@email.com','2023-01-12'),(56,'Tatiane Costa','999.901.234-56','1995-10-30','Rua Guarará, 532, São Paulo','11987676789','tatiane.costa@email.com','2023-01-12'),(57,'Ricardo Mendonça','991.012.345-67','1980-03-17','Rua Pedroso Alvarenga, 1100, São Paulo','11987677890','ricardo.mendonca@email.com','2023-01-12'),(58,'Elisa Carvalho','992.123.456-78','1997-05-25','Av. Roque Petroni Júnior, 1089, São Paulo','11987678901','elisa.carvalho@email.com','2023-01-12'),(59,'Flávio Barros','993.234.567-89','1985-09-19','Rua Gomes de Carvalho, 1356, São Paulo','11987679012','flavio.barros@email.com','2023-01-12'),(60,'Priscila Ribeiro','994.345.678-90','1983-07-28','Rua Bandeira Paulista, 982, São Paulo','11987680123','priscila.ribeiro@email.com','2023-01-12');
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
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
