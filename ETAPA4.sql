-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: sistema_gestao
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `caixa`
--

DROP TABLE IF EXISTS `caixa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `caixa` (
  `id` int NOT NULL AUTO_INCREMENT,
  `venda_id` int DEFAULT NULL,
  `despesa_id` int DEFAULT NULL,
  `preco_venda` decimal(10,2) DEFAULT NULL,
  `custo` decimal(10,2) DEFAULT NULL,
  `saldo` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `venda_id` (`venda_id`),
  KEY `despesa_id` (`despesa_id`),
  CONSTRAINT `caixa_ibfk_1` FOREIGN KEY (`venda_id`) REFERENCES `venda` (`id`),
  CONSTRAINT `caixa_ibfk_2` FOREIGN KEY (`despesa_id`) REFERENCES `despesa` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `caixa`
--

LOCK TABLES `caixa` WRITE;
/*!40000 ALTER TABLE `caixa` DISABLE KEYS */;
INSERT INTO `caixa` VALUES (1,1,3,7000.00,2800.00,3800.00),(2,2,4,449.50,600.00,-150.50),(3,3,5,370.00,360.00,10.00),(4,4,1,150.00,129.50,20.50),(6,1,3,7000.00,2800.00,4200.00),(7,2,4,449.50,600.00,-150.50),(8,3,5,370.00,360.00,10.00),(9,4,1,150.00,129.50,20.50),(10,5,2,1000.00,900.00,100.00),(11,1,3,7000.00,2800.00,4200.00),(12,2,4,449.50,600.00,-150.50),(13,3,5,370.00,360.00,10.00),(14,4,1,150.00,129.50,20.50),(15,5,2,1000.00,900.00,100.00);
/*!40000 ALTER TABLE `caixa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria`
--

DROP TABLE IF EXISTS `categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria`
--

LOCK TABLES `categoria` WRITE;
/*!40000 ALTER TABLE `categoria` DISABLE KEYS */;
INSERT INTO `categoria` VALUES (1,'Eletrônicos e TI'),(2,'Alimentos'),(3,'Vestuário'),(4,'Móveis'),(5,'Higiene'),(6,'Eletrônicos'),(7,'Alimentos'),(8,'Vestuário'),(9,'Móveis'),(10,'Higiene'),(11,'Eletrônicos'),(12,'Alimentos'),(13,'Vestuário'),(14,'Móveis'),(15,'Higiene');
/*!40000 ALTER TABLE `categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `despesa`
--

DROP TABLE IF EXISTS `despesa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `despesa` (
  `id` int NOT NULL AUTO_INCREMENT,
  `produto_id` int NOT NULL,
  `usuario_id` int NOT NULL,
  `quantidade` int NOT NULL,
  `custo` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `produto_id` (`produto_id`),
  KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `despesa_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produto` (`id`),
  CONSTRAINT `despesa_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `despesa`
--

LOCK TABLES `despesa` WRITE;
/*!40000 ALTER TABLE `despesa` DISABLE KEYS */;
INSERT INTO `despesa` VALUES (1,2,2,50,25.90),(2,4,4,10,450.00),(3,1,1,5,2600.00),(4,3,3,20,60.00),(5,5,5,30,12.00),(6,2,2,50,25.90),(7,4,4,10,450.00),(8,1,1,5,2800.00),(9,3,3,20,60.00),(10,5,5,30,12.00),(11,2,2,50,25.90),(12,4,4,10,450.00),(13,1,1,5,2800.00),(14,3,3,20,60.00),(15,5,5,30,12.00);
/*!40000 ALTER TABLE `despesa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movimentacao`
--

DROP TABLE IF EXISTS `movimentacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movimentacao` (
  `id` int NOT NULL AUTO_INCREMENT,
  `descricao` varchar(150) NOT NULL,
  `tipo` varchar(20) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `data_movimentacao` date NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movimentacao`
--

LOCK TABLES `movimentacao` WRITE;
/*!40000 ALTER TABLE `movimentacao` DISABLE KEYS */;
INSERT INTO `movimentacao` VALUES (1,'Salário teste','Receita',2500.00,'2026-11-26'),(2,'Salário mensal','Receita',3500.00,'2026-11-01'),(3,'Venda de produto','Receita',450.00,'2026-11-03'),(4,'Serviço freelancer','Receita',800.00,'2026-11-05'),(5,'Comissão de vendas','Receita',350.00,'2026-11-10'),(6,'Bônus mensal','Receita',500.00,'2026-11-15'),(7,'Pagamento de aluguel','Despesa',1200.00,'2026-11-02'),(8,'Conta de energia','Despesa',180.00,'2026-11-06'),(9,'Compra de materiais','Despesa',320.00,'2026-11-12'),(10,'Conta de internet','Despesa',100.00,'2026-11-18');
/*!40000 ALTER TABLE `movimentacao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido`
--

DROP TABLE IF EXISTS `pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tipo` varchar(10) NOT NULL,
  `produto_id` int NOT NULL,
  `usuario_id` int NOT NULL,
  `quantidade` int NOT NULL,
  `preco` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `produto_id` (`produto_id`),
  KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `pedido_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produto` (`id`),
  CONSTRAINT `pedido_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido`
--

LOCK TABLES `pedido` WRITE;
/*!40000 ALTER TABLE `pedido` DISABLE KEYS */;
INSERT INTO `pedido` VALUES (1,'venda',1,1,3,3500.00),(2,'compra',2,2,50,25.90),(3,'venda',3,3,5,89.90),(4,'compra',4,4,10,450.00),(5,'venda',5,5,20,18.50),(6,'venda',1,1,2,3500.00),(7,'compra',2,2,50,25.90),(8,'venda',3,3,5,89.90),(9,'compra',4,4,10,450.00),(10,'venda',5,5,20,18.50),(11,'venda',1,1,2,3500.00),(12,'compra',2,2,50,25.90),(13,'venda',3,3,5,89.90),(14,'compra',4,4,10,450.00),(15,'venda',5,5,20,18.50);
/*!40000 ALTER TABLE `pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produto`
--

DROP TABLE IF EXISTS `produto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produto` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(150) NOT NULL,
  `preco` decimal(10,2) NOT NULL,
  `quantidade` int NOT NULL,
  `data_entrega` date DEFAULT NULL,
  `categoria_id` int NOT NULL,
  `observacoes` text,
  PRIMARY KEY (`id`),
  KEY `categoria_id` (`categoria_id`),
  CONSTRAINT `produto_ibfk_1` FOREIGN KEY (`categoria_id`) REFERENCES `categoria` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produto`
--

LOCK TABLES `produto` WRITE;
/*!40000 ALTER TABLE `produto` DISABLE KEYS */;
INSERT INTO `produto` VALUES (1,'Notebook Dell',3200.00,10,'2025-02-10',1,'Modelo i5 8GB'),(2,'Arroz 5kg',25.90,100,'2025-01-20',2,'Tipo 1 longo fino'),(3,'Camiseta Polo',89.90,50,'2025-01-25',3,'Tamanhos P M G'),(4,'Cadeira Escritório',450.00,20,'2025-02-05',4,'Com apoio lombar'),(5,'Shampoo 400ml',18.50,80,'2025-01-30',5,'Para cabelos secos'),(6,'Notebook Dell',3500.00,10,'2025-02-10',1,'Modelo i5 8GB'),(7,'Arroz 5kg',25.90,100,'2025-01-20',2,'Tipo 1 longo fino'),(8,'Camiseta Polo',89.90,50,'2025-01-25',3,'Tamanhos P M G'),(9,'Cadeira Escritório',450.00,20,'2025-02-05',4,'Com apoio lombar'),(10,'Shampoo 400ml',18.50,80,'2025-01-30',5,'Para cabelos secos'),(11,'Notebook Dell',3500.00,10,'2025-02-10',1,'Modelo i5 8GB'),(12,'Arroz 5kg',25.90,100,'2025-01-20',2,'Tipo 1 longo fino'),(13,'Camiseta Polo',89.90,50,'2025-01-25',3,'Tamanhos P M G'),(14,'Cadeira Escritório',450.00,20,'2025-02-05',4,'Com apoio lombar'),(15,'Shampoo 400ml',18.50,80,'2025-01-30',5,'Para cabelos secos');
/*!40000 ALTER TABLE `produto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `receita`
--

DROP TABLE IF EXISTS `receita`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `receita` (
  `id` int NOT NULL AUTO_INCREMENT,
  `venda_id` int NOT NULL,
  `usuario_id` int NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `venda_id` (`venda_id`),
  KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `receita_ibfk_1` FOREIGN KEY (`venda_id`) REFERENCES `venda` (`id`),
  CONSTRAINT `receita_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `receita`
--

LOCK TABLES `receita` WRITE;
/*!40000 ALTER TABLE `receita` DISABLE KEYS */;
INSERT INTO `receita` VALUES (1,1,1,6400.00),(2,2,3,449.50),(3,3,5,370.00),(4,4,2,150.00),(6,1,1,7000.00),(7,2,3,449.50),(8,3,5,370.00),(9,4,2,150.00),(10,5,4,1000.00),(11,1,1,7000.00),(12,2,3,449.50),(13,3,5,370.00),(14,4,2,150.00),(15,5,4,1000.00);
/*!40000 ALTER TABLE `receita` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `nivel_acesso` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'Ana Silva','ana@empresa.com','senha123','admin'),(2,'Carlos Lima','carlos@empresa.com','senha123','gerente'),(3,'Mariana Souza','mariana@empresa.com','senha123','admin'),(4,'Pedro Costa','pedro@empresa.com','senha123','operador'),(5,'Julia Rocha','julia@empresa.com','senha123','gerente'),(6,'Ana Silva','ana@empresa.com','senha123','admin'),(7,'Carlos Lima','carlos@empresa.com','senha123','gerente'),(8,'Mariana Souza','mariana@empresa.com','senha123','operador'),(9,'Pedro Costa','pedro@empresa.com','senha123','operador'),(10,'Julia Rocha','julia@empresa.com','senha123','gerente'),(11,'Ana Silva','ana@empresa.com','senha123','admin'),(12,'Carlos Lima','carlos@empresa.com','senha123','gerente'),(13,'Mariana Souza','mariana@empresa.com','senha123','operador'),(14,'Pedro Costa','pedro@empresa.com','senha123','operador'),(15,'Julia Rocha','julia@empresa.com','senha123','gerente');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `venda`
--

DROP TABLE IF EXISTS `venda`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `venda` (
  `id` int NOT NULL AUTO_INCREMENT,
  `produto_id` int NOT NULL,
  `pedido_id` int DEFAULT NULL,
  `usuario_id` int NOT NULL,
  `preco_venda` decimal(10,2) NOT NULL,
  `data_venda` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `produto_id` (`produto_id`),
  KEY `pedido_id` (`pedido_id`),
  KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `venda_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produto` (`id`),
  CONSTRAINT `venda_ibfk_2` FOREIGN KEY (`pedido_id`) REFERENCES `pedido` (`id`),
  CONSTRAINT `venda_ibfk_3` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `venda`
--

LOCK TABLES `venda` WRITE;
/*!40000 ALTER TABLE `venda` DISABLE KEYS */;
INSERT INTO `venda` VALUES (1,1,1,1,3200.00,'2026-03-31 09:54:36'),(2,3,3,3,89.90,'2026-03-31 09:54:36'),(3,5,5,5,18.50,'2026-03-31 09:54:36'),(4,2,NULL,2,30.00,'2026-03-31 09:54:36'),(5,4,NULL,4,500.00,'2026-03-31 09:54:36'),(6,1,1,1,3500.00,'2026-07-17 18:26:23'),(7,3,3,3,89.90,'2026-07-17 18:26:23'),(8,5,5,5,18.50,'2026-07-17 18:26:23'),(9,2,NULL,2,30.00,'2026-07-17 18:26:23'),(10,4,NULL,4,500.00,'2026-07-17 18:26:23'),(11,1,1,1,3500.00,'2026-07-17 18:28:15'),(12,3,3,3,89.90,'2026-07-17 18:28:15'),(13,5,5,5,18.50,'2026-07-17 18:28:15'),(14,2,NULL,2,30.00,'2026-07-17 18:28:15'),(15,4,NULL,4,500.00,'2026-07-17 18:28:15');
/*!40000 ALTER TABLE `venda` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-26 19:10:03
