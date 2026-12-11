-- MySQL dump 10.13  Distrib 8.4.13, for Linux (x86_64)
--
-- Host: localhost    Database: oursour_usuarios
-- ------------------------------------------------------
-- Server version	8.4.13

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
-- Current Database: `oursour_usuarios`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `oursour_usuarios` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `oursour_usuarios`;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id_usuario` bigint NOT NULL AUTO_INCREMENT,
  `activo` bit(1) NOT NULL,
  `apellido` varchar(100) DEFAULT NULL,
  `email` varchar(150) NOT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `tipo_usuario` varchar(20) NOT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `UKkfsp0s1tflm1cwlj8idhqsad0` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,_binary '','Prueba','prueba.oursour@example.com','2026-11-12 10:42:53.983857','Usuario Actualizado','$2a$10$nmWmn86wCLveM3rWff4HYekaTFOyE8o2LTn9msMiiHqLjS2k49iLy','CLIENTE'),(2,_binary '','Prueba','admin.oursour@example.com','2026-11-18 17:34:42.489793','Administrador','$2a$10$SINV9p1tXlpmeztEBQpc5e7ILvTzSMyCBzSw7VrR3OMcwfexC05AW','ADMIN'),(3,_binary '\0','Temporal','temporal.oursour@example.com','2026-11-18 17:40:49.761077','Cuenta','$2a$10$Kju/QGnqHxbd9OpL8Bgiu.gSMJC7tc8GzKu5Ajyj5mie10iAXN8am','CLIENTE'),(4,_binary '','JWT','prueba.jwt@ejemplo.cl','2026-11-23 17:51:26.547342','Prueba','$2a$10$gJYEy6Imzv5Q7t2ru2B.2OVUhmSJo91QGQ/HAwMkX0m/y9F1vzfNu','CLIENTE'),(5,_binary '','Android','prueba.android@ejemplo.cl','2026-11-26 09:18:50.289472','Prueba  Actualizada','$2a$10$KgC7h8UKe9tmYV7OiQLMqOAEUOVKonsWCFFfuFoy0sJPH0lPxUTjC','CLIENTE');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Current Database: `oursour_recetas`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `oursour_recetas` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `oursour_recetas`;

--
-- Table structure for table `categorias_receta`
--

DROP TABLE IF EXISTS `categorias_receta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorias_receta` (
  `id_categoria` bigint NOT NULL AUTO_INCREMENT,
  `descripcion` text,
  `nombre` varchar(100) NOT NULL,
  PRIMARY KEY (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorias_receta`
--

LOCK TABLES `categorias_receta` WRITE;
/*!40000 ALTER TABLE `categorias_receta` DISABLE KEYS */;
INSERT INTO `categorias_receta` VALUES (1,'Cocteles con alcohol para preparar en casa','Cocteles');
/*!40000 ALTER TABLE `categorias_receta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_receta_ingrediente`
--

DROP TABLE IF EXISTS `detalle_receta_ingrediente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_receta_ingrediente` (
  `cantidad` varchar(50) DEFAULT NULL,
  `es_opcional` bit(1) NOT NULL,
  `id_ingrediente` bigint NOT NULL,
  `id_receta` bigint NOT NULL,
  PRIMARY KEY (`id_ingrediente`,`id_receta`),
  KEY `FKq6v2g9h6ujftq4ule5rf6mlnx` (`id_receta`),
  CONSTRAINT `FKq6v2g9h6ujftq4ule5rf6mlnx` FOREIGN KEY (`id_receta`) REFERENCES `recetas` (`id_receta`),
  CONSTRAINT `FKsloqfp5v2q5kvw5t52b7ea392` FOREIGN KEY (`id_ingrediente`) REFERENCES `ingredientes` (`id_ingrediente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_receta_ingrediente`
--

LOCK TABLES `detalle_receta_ingrediente` WRITE;
/*!40000 ALTER TABLE `detalle_receta_ingrediente` DISABLE KEYS */;
INSERT INTO `detalle_receta_ingrediente` VALUES ('45 ml',_binary '\0',1,1),('20 ml de jugo',_binary '\0',3,1);
/*!40000 ALTER TABLE `detalle_receta_ingrediente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ingredientes`
--

DROP TABLE IF EXISTS `ingredientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ingredientes` (
  `id_ingrediente` bigint NOT NULL AUTO_INCREMENT,
  `categoria` varchar(50) DEFAULT NULL,
  `nombre` varchar(100) NOT NULL,
  PRIMARY KEY (`id_ingrediente`),
  UNIQUE KEY `UKmswp95l2180nvkxkl3hoge6fy` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ingredientes`
--

LOCK TABLES `ingredientes` WRITE;
/*!40000 ALTER TABLE `ingredientes` DISABLE KEYS */;
INSERT INTO `ingredientes` VALUES (1,'Destilados de uva','Pisco'),(3,'Frutas','Limon');
/*!40000 ALTER TABLE `ingredientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ingredientes_usuario`
--

DROP TABLE IF EXISTS `ingredientes_usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ingredientes_usuario` (
  `id_usuario` bigint NOT NULL,
  `id_ingrediente` bigint NOT NULL,
  PRIMARY KEY (`id_ingrediente`,`id_usuario`),
  CONSTRAINT `FKfs7pu65o5xt50u31g6po0xli8` FOREIGN KEY (`id_ingrediente`) REFERENCES `ingredientes` (`id_ingrediente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ingredientes_usuario`
--

LOCK TABLES `ingredientes_usuario` WRITE;
/*!40000 ALTER TABLE `ingredientes_usuario` DISABLE KEYS */;
INSERT INTO `ingredientes_usuario` VALUES (1,1),(4,1),(5,1),(1,3),(4,3);
/*!40000 ALTER TABLE `ingredientes_usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `metricas_receta_vistas`
--

DROP TABLE IF EXISTS `metricas_receta_vistas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `metricas_receta_vistas` (
  `id_vista` bigint NOT NULL AUTO_INCREMENT,
  `fecha_hora` datetime(6) NOT NULL,
  `id_usuario` bigint DEFAULT NULL,
  `id_receta` bigint NOT NULL,
  PRIMARY KEY (`id_vista`),
  KEY `FKmwh6hbgtxfh5sgem1aj086xt8` (`id_receta`),
  CONSTRAINT `FKmwh6hbgtxfh5sgem1aj086xt8` FOREIGN KEY (`id_receta`) REFERENCES `recetas` (`id_receta`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `metricas_receta_vistas`
--

LOCK TABLES `metricas_receta_vistas` WRITE;
/*!40000 ALTER TABLE `metricas_receta_vistas` DISABLE KEYS */;
INSERT INTO `metricas_receta_vistas` VALUES (1,'2026-11-24 22:26:30.180924',4,1);
/*!40000 ALTER TABLE `metricas_receta_vistas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recetas`
--

DROP TABLE IF EXISTS `recetas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recetas` (
  `id_receta` bigint NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(150) DEFAULT NULL,
  `dificultad` varchar(20) NOT NULL,
  `imagen_url` varchar(255) DEFAULT NULL,
  `nombre` varchar(150) NOT NULL,
  `instrucciones_pasos` text NOT NULL,
  `temperatura_preparacion` varchar(50) DEFAULT NULL,
  `tipo` varchar(20) NOT NULL,
  `id_categoria` bigint NOT NULL,
  PRIMARY KEY (`id_receta`),
  KEY `FK6vbpvfyxywh3sshrru3bgnfjp` (`id_categoria`),
  CONSTRAINT `FK6vbpvfyxywh3sshrru3bgnfjp` FOREIGN KEY (`id_categoria`) REFERENCES `categorias_receta` (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recetas`
--

LOCK TABLES `recetas` WRITE;
/*!40000 ALTER TABLE `recetas` DISABLE KEYS */;
INSERT INTO `recetas` VALUES (1,'Receta actualizada para probar sus relaciones','FACIL',NULL,'Receta de prueba con pisco','Mezclar los ingredientes y servir.','Frio','COCTEL',1);
/*!40000 ALTER TABLE `recetas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Current Database: `oursour_comercial`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `oursour_comercial` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `oursour_comercial`;

--
-- Table structure for table `carritos`
--

DROP TABLE IF EXISTS `carritos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carritos` (
  `id_carrito` bigint NOT NULL AUTO_INCREMENT,
  `id_usuario` bigint NOT NULL,
  PRIMARY KEY (`id_carrito`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carritos`
--

LOCK TABLES `carritos` WRITE;
/*!40000 ALTER TABLE `carritos` DISABLE KEYS */;
INSERT INTO `carritos` VALUES (1,1),(2,1),(3,4),(4,4),(5,5);
/*!40000 ALTER TABLE `carritos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_carrito`
--

DROP TABLE IF EXISTS `detalle_carrito`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_carrito` (
  `id_detalle_carrito` bigint NOT NULL AUTO_INCREMENT,
  `cantidad` int NOT NULL,
  `id_carrito` bigint NOT NULL,
  `id_producto` bigint NOT NULL,
  PRIMARY KEY (`id_detalle_carrito`),
  KEY `FKi72co0v2corntnebmpkhfk4qm` (`id_carrito`),
  KEY `FKqbo8yx3bdwhml8qpv51qgn0i6` (`id_producto`),
  CONSTRAINT `FKi72co0v2corntnebmpkhfk4qm` FOREIGN KEY (`id_carrito`) REFERENCES `carritos` (`id_carrito`),
  CONSTRAINT `FKqbo8yx3bdwhml8qpv51qgn0i6` FOREIGN KEY (`id_producto`) REFERENCES `productos_oursour` (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_carrito`
--

LOCK TABLES `detalle_carrito` WRITE;
/*!40000 ALTER TABLE `detalle_carrito` DISABLE KEYS */;
/*!40000 ALTER TABLE `detalle_carrito` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_pedido`
--

DROP TABLE IF EXISTS `detalle_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_pedido` (
  `id_detalle_pedido` bigint NOT NULL AUTO_INCREMENT,
  `cantidad` int NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `id_pedido` bigint NOT NULL,
  `id_producto` bigint NOT NULL,
  PRIMARY KEY (`id_detalle_pedido`),
  KEY `FKh10qteor08f4cbxhsf97qtgyk` (`id_pedido`),
  KEY `FK1x29aniw3iq9f9w3auwxa24q0` (`id_producto`),
  CONSTRAINT `FK1x29aniw3iq9f9w3auwxa24q0` FOREIGN KEY (`id_producto`) REFERENCES `productos_oursour` (`id_producto`),
  CONSTRAINT `FKh10qteor08f4cbxhsf97qtgyk` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_pedido`
--

LOCK TABLES `detalle_pedido` WRITE;
/*!40000 ALTER TABLE `detalle_pedido` DISABLE KEYS */;
INSERT INTO `detalle_pedido` VALUES (1,5,3990.00,1,1),(2,3,3990.00,2,1),(3,2,3990.00,3,1),(4,1,3990.00,4,1);
/*!40000 ALTER TABLE `detalle_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedidos`
--

DROP TABLE IF EXISTS `pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos` (
  `id_pedido` bigint NOT NULL AUTO_INCREMENT,
  `estado` varchar(20) NOT NULL,
  `fecha_pedido` datetime(6) NOT NULL,
  `id_usuario` bigint NOT NULL,
  `monto_total` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_pedido`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos`
--

LOCK TABLES `pedidos` WRITE;
/*!40000 ALTER TABLE `pedidos` DISABLE KEYS */;
INSERT INTO `pedidos` VALUES (1,'CONFIRMADO','2026-11-23 13:51:25.393893',1,19950.00),(2,'CONFIRMADO','2026-11-23 16:41:52.063549',1,11970.00),(3,'CONFIRMADO','2026-11-24 21:16:43.228122',4,7980.00),(4,'CONFIRMADO','2026-11-26 21:32:30.108770',5,3990.00);
/*!40000 ALTER TABLE `pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productos_oursour`
--

DROP TABLE IF EXISTS `productos_oursour`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productos_oursour` (
  `id_producto` bigint NOT NULL AUTO_INCREMENT,
  `descripcion` text,
  `imagen_url` varchar(255) DEFAULT NULL,
  `nombre` varchar(150) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `stock` int NOT NULL,
  PRIMARY KEY (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos_oursour`
--

LOCK TABLES `productos_oursour` WRITE;
/*!40000 ALTER TABLE `productos_oursour` DISABLE KEYS */;
INSERT INTO `productos_oursour` VALUES (1,'Producto de prueba para el carrito',NULL,'Pisco Our Sour',3990.00,9);
/*!40000 ALTER TABLE `productos_oursour` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `receta_producto_oursour`
--

DROP TABLE IF EXISTS `receta_producto_oursour`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `receta_producto_oursour` (
  `id_receta` bigint NOT NULL,
  `id_producto` bigint NOT NULL,
  PRIMARY KEY (`id_producto`,`id_receta`),
  CONSTRAINT `FKkod4q7cey8ugnn9ybdw83qgx2` FOREIGN KEY (`id_producto`) REFERENCES `productos_oursour` (`id_producto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `receta_producto_oursour`
--

LOCK TABLES `receta_producto_oursour` WRITE;
/*!40000 ALTER TABLE `receta_producto_oursour` DISABLE KEYS */;
/*!40000 ALTER TABLE `receta_producto_oursour` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-29 16:57:56
