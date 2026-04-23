-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
-- Host: localhost    Database: sistema
-- ------------------------------------------------------
-- Server version	9.5.0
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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;
-- GTID state at the beginning of the backup 
SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '71dcfddc-2945-11f1-b6dd-088fc3813003:1-95';
-- Table structure for table `carrito`
DROP TABLE IF EXISTS `carrito`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carrito` (
  `idCar` int NOT NULL AUTO_INCREMENT,
  `idUsuarioCar` int DEFAULT NULL,
  `fechaCreacionCar` date DEFAULT NULL,
  `estadoCar` tinyint(1) DEFAULT NULL,
  `precioCar` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`idCar`),
  KEY `idUsuarioCar` (`idUsuarioCar`),
  CONSTRAINT `carrito_ibfk_1` FOREIGN KEY (`idUsuarioCar`) REFERENCES `usuarios` (`idUsu`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
-- Dumping data for table `carrito`
LOCK TABLES `carrito` WRITE;
/*!40000 ALTER TABLE `carrito` DISABLE KEYS */;
/*!40000 ALTER TABLE `carrito` ENABLE KEYS */;
UNLOCK TABLES;
-- Table structure for table `carritoitems`
DROP TABLE IF EXISTS `carritoitems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carritoitems` (
  `idCai` int NOT NULL AUTO_INCREMENT,
  `idCarritoCai` int DEFAULT NULL,
  `idProductoCai` int DEFAULT NULL,
  `cantidadCai` int DEFAULT NULL,
  `precioUnitarioCai` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`idCai`),
  KEY `idCarritoCai` (`idCarritoCai`),
  KEY `idProductoCai` (`idProductoCai`),
  CONSTRAINT `carritoitems_ibfk_1` FOREIGN KEY (`idCarritoCai`) REFERENCES `carrito` (`idCar`),
  CONSTRAINT `carritoitems_ibfk_2` FOREIGN KEY (`idProductoCai`) REFERENCES `productos` (`idPro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
-- Dumping data for table `carritoitems`
LOCK TABLES `carritoitems` WRITE;
/*!40000 ALTER TABLE `carritoitems` DISABLE KEYS */;
/*!40000 ALTER TABLE `carritoitems` ENABLE KEYS */;
UNLOCK TABLES;
-- Table structure for table `catalogo`
DROP TABLE IF EXISTS `catalogo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `catalogo` (
  `idCat` int NOT NULL AUTO_INCREMENT,
  `nombreCat` varchar(100) DEFAULT NULL,
  `descripcionCat` varchar(200) DEFAULT NULL,
  `estadoCat` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`idCat`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
-- Dumping data for table `catalogo`
LOCK TABLES `catalogo` WRITE;
/*!40000 ALTER TABLE `catalogo` DISABLE KEYS */;
/*!40000 ALTER TABLE `catalogo` ENABLE KEYS */;
UNLOCK TABLES;
-- Table structure for table `citas`
DROP TABLE IF EXISTS `citas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `citas` (
  `idCit` int NOT NULL AUTO_INCREMENT,
  `idUsuarioCit` int DEFAULT NULL,
  `idProfesionalCit` int DEFAULT NULL,
  `fechaCit` date DEFAULT NULL,
  `horaCit` time DEFAULT NULL,
  `estadoCit` varchar(50) DEFAULT NULL,
  `motivoCit` varchar(200) DEFAULT NULL,
  `notificadoCit` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`idCit`),
  KEY `idUsuarioCit` (`idUsuarioCit`),
  KEY `idProfesionalCit` (`idProfesionalCit`),
  CONSTRAINT `citas_ibfk_1` FOREIGN KEY (`idUsuarioCit`) REFERENCES `usuarios` (`idUsu`),
  CONSTRAINT `citas_ibfk_2` FOREIGN KEY (`idProfesionalCit`) REFERENCES `profesionales` (`idProfe`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
-- Dumping data for table `citas`
LOCK TABLES `citas` WRITE;
/*!40000 ALTER TABLE `citas` DISABLE KEYS */;
/*!40000 ALTER TABLE `citas` ENABLE KEYS */;
UNLOCK TABLES;
-- Table structure for table `credenciales`
DROP TABLE IF EXISTS `credenciales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `credenciales` (
  `idCred` int NOT NULL AUTO_INCREMENT,
  `idUsuarioCred` int DEFAULT NULL,
  `tipoCred` varchar(50) DEFAULT NULL,
  `valorCred` varchar(200) DEFAULT NULL,
  `fechaCreacionCred` datetime DEFAULT NULL,
  `fechaExpiracionCred` datetime DEFAULT NULL,
  `activoCred` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`idCred`),
  KEY `idUsuarioCred` (`idUsuarioCred`),
  CONSTRAINT `credenciales_ibfk_1` FOREIGN KEY (`idUsuarioCred`) REFERENCES `usuarios` (`idUsu`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
-- Dumping data for table `credenciales`
LOCK TABLES `credenciales` WRITE;
/*!40000 ALTER TABLE `credenciales` DISABLE KEYS */;
/*!40000 ALTER TABLE `credenciales` ENABLE KEYS */;
UNLOCK TABLES;
-- Table structure for table `detalles_factura`
DROP TABLE IF EXISTS `detalles_factura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalles_factura` (
  `idDet` int NOT NULL AUTO_INCREMENT,
  `idFacturaDet` int DEFAULT NULL,
  `idProductoDet` int DEFAULT NULL,
  `cantidadDet` int DEFAULT NULL,
  `precioUnitarioDet` decimal(10,2) DEFAULT NULL,
  `subtotalDet` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`idDet`),
  KEY `idFacturaDet` (`idFacturaDet`),
  KEY `idProductoDet` (`idProductoDet`),
  CONSTRAINT `detalles_factura_ibfk_1` FOREIGN KEY (`idFacturaDet`) REFERENCES `facturas` (`idFac`),
  CONSTRAINT `detalles_factura_ibfk_2` FOREIGN KEY (`idProductoDet`) REFERENCES `productos` (`idPro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
-- Dumping data for table `detalles_factura`
LOCK TABLES `detalles_factura` WRITE;
/*!40000 ALTER TABLE `detalles_factura` DISABLE KEYS */;
/*!40000 ALTER TABLE `detalles_factura` ENABLE KEYS */;
UNLOCK TABLES;
-- Table structure for table `facturas`
DROP TABLE IF EXISTS `facturas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `facturas` (
  `idFac` int NOT NULL AUTO_INCREMENT,
  `idUsuarioFac` int DEFAULT NULL,
  `idPedidoFac` int DEFAULT NULL,
  `fechaEmisionFac` datetime DEFAULT NULL,
  `totalFac` decimal(10,2) DEFAULT NULL,
  `estadoFac` varchar(50) DEFAULT NULL,
  `metodoPagoFac` varchar(100) DEFAULT NULL,
  `datosEnvioFac` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`idFac`),
  KEY `idUsuarioFac` (`idUsuarioFac`),
  KEY `idPedidoFac` (`idPedidoFac`),
  CONSTRAINT `facturas_ibfk_1` FOREIGN KEY (`idUsuarioFac`) REFERENCES `usuarios` (`idUsu`),
  CONSTRAINT `facturas_ibfk_2` FOREIGN KEY (`idPedidoFac`) REFERENCES `pedidos` (`idPed`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
-- Dumping data for table `facturas`
LOCK TABLES `facturas` WRITE;
/*!40000 ALTER TABLE `facturas` DISABLE KEYS */;
/*!40000 ALTER TABLE `facturas` ENABLE KEYS */;
UNLOCK TABLES;
-- Table structure for table `formasenvio`
DROP TABLE IF EXISTS `formasenvio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `formasenvio` (
  `idEnv` int NOT NULL AUTO_INCREMENT,
  `nombreEnv` varchar(100) DEFAULT NULL,
  `descripcionEnv` varchar(200) DEFAULT NULL,
  `costoEnv` decimal(10,2) DEFAULT NULL,
  `activaEnv` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`idEnv`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
-- Dumping data for table `formasenvio`
LOCK TABLES `formasenvio` WRITE;
/*!40000 ALTER TABLE `formasenvio` DISABLE KEYS */;
/*!40000 ALTER TABLE `formasenvio` ENABLE KEYS */;
UNLOCK TABLES;
-- Table structure for table `formaspago`
DROP TABLE IF EXISTS `formaspago`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `formaspago` (
  `idPag` int NOT NULL AUTO_INCREMENT,
  `nombrePag` varchar(100) DEFAULT NULL,
  `descripcionPag` varchar(200) DEFAULT NULL,
  `activaPag` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`idPag`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
-- Dumping data for table `formaspago`
LOCK TABLES `formaspago` WRITE;
/*!40000 ALTER TABLE `formaspago` DISABLE KEYS */;
/*!40000 ALTER TABLE `formaspago` ENABLE KEYS */;
UNLOCK TABLES;
-- Table structure for table `historial`
DROP TABLE IF EXISTS `historial`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `historial` (
  `idHis` int NOT NULL AUTO_INCREMENT,
  `idCitaHis` int DEFAULT NULL,
  `diagnosticoHis` text,
  `tratamientoHis` text,
  `observacionesHis` text,
  PRIMARY KEY (`idHis`),
  KEY `idCitaHis` (`idCitaHis`),
  CONSTRAINT `historial_ibfk_1` FOREIGN KEY (`idCitaHis`) REFERENCES `citas` (`idCit`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
-- Dumping data for table `historial`
LOCK TABLES `historial` WRITE;
/*!40000 ALTER TABLE `historial` DISABLE KEYS */;
/*!40000 ALTER TABLE `historial` ENABLE KEYS */;
UNLOCK TABLES;
-- Table structure for table `horarios`
DROP TABLE IF EXISTS `horarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `horarios` (
  `idHor` int NOT NULL AUTO_INCREMENT,
  `idProfesionalHor` int DEFAULT NULL,
  `fechaHor` date DEFAULT NULL,
  `horaHor` time DEFAULT NULL,
  `disponibleHor` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`idHor`),
  KEY `idProfesionalHor` (`idProfesionalHor`),
  CONSTRAINT `horarios_ibfk_1` FOREIGN KEY (`idProfesionalHor`) REFERENCES `profesionales` (`idProfe`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
-- Dumping data for table `horarios`
LOCK TABLES `horarios` WRITE;
/*!40000 ALTER TABLE `horarios` DISABLE KEYS */;
/*!40000 ALTER TABLE `horarios` ENABLE KEYS */;
UNLOCK TABLES;
-- Table structure for table `movimientosinventario`
DROP TABLE IF EXISTS `movimientosinventario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movimientosinventario` (
  `idMov` int NOT NULL AUTO_INCREMENT,
  `idProductoMov` int DEFAULT NULL,
  `tipoMov` varchar(50) DEFAULT NULL,
  `cantidadMov` int DEFAULT NULL,
  `fechaMov` date DEFAULT NULL,
  `idUsuarioMov` int DEFAULT NULL,
  `motivoMov` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`idMov`),
  KEY `idProductoMov` (`idProductoMov`),
  KEY `idUsuarioMov` (`idUsuarioMov`),
  CONSTRAINT `movimientosinventario_ibfk_1` FOREIGN KEY (`idProductoMov`) REFERENCES `productos` (`idPro`),
  CONSTRAINT `movimientosinventario_ibfk_2` FOREIGN KEY (`idUsuarioMov`) REFERENCES `usuarios` (`idUsu`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
-- Dumping data for table `movimientosinventario`
LOCK TABLES `movimientosinventario` WRITE;
/*!40000 ALTER TABLE `movimientosinventario` DISABLE KEYS */;
/*!40000 ALTER TABLE `movimientosinventario` ENABLE KEYS */;
UNLOCK TABLES;
-- Table structure for table `notificaciones`
DROP TABLE IF EXISTS `notificaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notificaciones` (
  `idNot` int NOT NULL AUTO_INCREMENT,
  `idUsuarioNot` int DEFAULT NULL,
  `tipoNot` varchar(50) DEFAULT NULL,
  `mensajeNot` varchar(200) DEFAULT NULL,
  `fechaEnvioNot` date DEFAULT NULL,
  `leidaNot` tinyint(1) DEFAULT NULL,
  `referenciaIdNot` int DEFAULT NULL,
  PRIMARY KEY (`idNot`),
  KEY `idUsuarioNot` (`idUsuarioNot`),
  CONSTRAINT `notificaciones_ibfk_1` FOREIGN KEY (`idUsuarioNot`) REFERENCES `usuarios` (`idUsu`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
-- Dumping data for table `notificaciones`
LOCK TABLES `notificaciones` WRITE;
/*!40000 ALTER TABLE `notificaciones` DISABLE KEYS */;
/*!40000 ALTER TABLE `notificaciones` ENABLE KEYS */;
UNLOCK TABLES;
-- Table structure for table `pedidoitems`
DROP TABLE IF EXISTS `pedidoitems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidoitems` (
  `idPei` int NOT NULL AUTO_INCREMENT,
  `idPedidoPei` int DEFAULT NULL,
  `idProductoPei` int DEFAULT NULL,
  `cantidadPei` int DEFAULT NULL,
  `precioUnitarioPei` decimal(10,2) DEFAULT NULL,
  `subtotalPei` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`idPei`),
  KEY `idPedidoPei` (`idPedidoPei`),
  KEY `idProductoPei` (`idProductoPei`),
  CONSTRAINT `pedidoitems_ibfk_1` FOREIGN KEY (`idPedidoPei`) REFERENCES `pedidos` (`idPed`),
  CONSTRAINT `pedidoitems_ibfk_2` FOREIGN KEY (`idProductoPei`) REFERENCES `productos` (`idPro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
-- Dumping data for table `pedidoitems`
LOCK TABLES `pedidoitems` WRITE;
/*!40000 ALTER TABLE `pedidoitems` DISABLE KEYS */;
/*!40000 ALTER TABLE `pedidoitems` ENABLE KEYS */;
UNLOCK TABLES;
-- Table structure for table `pedidos`
DROP TABLE IF EXISTS `pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos` (
  `idPed` int NOT NULL AUTO_INCREMENT,
  `idUsuarioPed` int DEFAULT NULL,
  `fechaPed` date DEFAULT NULL,
  `estadoPed` varchar(50) DEFAULT NULL,
  `totalPed` decimal(10,2) DEFAULT NULL,
  `direccionEnvioPed` varchar(200) DEFAULT NULL,
  `idEnvPed` int DEFAULT NULL,
  `idPagoPed` int DEFAULT NULL,
  `notificadoPed` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`idPed`),
  KEY `idUsuarioPed` (`idUsuarioPed`),
  KEY `idEnvPed` (`idEnvPed`),
  KEY `idPagoPed` (`idPagoPed`),
  CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`idUsuarioPed`) REFERENCES `usuarios` (`idUsu`),
  CONSTRAINT `pedidos_ibfk_2` FOREIGN KEY (`idEnvPed`) REFERENCES `formasenvio` (`idEnv`),
  CONSTRAINT `pedidos_ibfk_3` FOREIGN KEY (`idPagoPed`) REFERENCES `formaspago` (`idPag`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
-- Dumping data for table `pedidos`
LOCK TABLES `pedidos` WRITE;
/*!40000 ALTER TABLE `pedidos` DISABLE KEYS */;
/*!40000 ALTER TABLE `pedidos` ENABLE KEYS */;
UNLOCK TABLES;
-- Table structure for table `productos`
DROP TABLE IF EXISTS `productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productos` (
  `idPro` int NOT NULL AUTO_INCREMENT,
  `nombrePro` varchar(100) DEFAULT NULL,
  `descripcionPro` text,
  `imagenesPro` varchar(255) DEFAULT NULL,
  `precioPro` decimal(10,2) DEFAULT NULL,
  `stockPro` int DEFAULT NULL,
  `stockMinimoPro` int DEFAULT NULL,
  `disponiblePro` tinyint(1) DEFAULT NULL,
  `idCategoriaPro` int DEFAULT NULL,
  `fechaCreacionPro` date DEFAULT NULL,
  `fechaActualizacionPro` date DEFAULT NULL,
  PRIMARY KEY (`idPro`),
  KEY `idCategoriaPro` (`idCategoriaPro`),
  CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`idCategoriaPro`) REFERENCES `catalogo` (`idCat`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
-- Dumping data for table `productos`
LOCK TABLES `productos` WRITE;
/*!40000 ALTER TABLE `productos` DISABLE KEYS */;
/*!40000 ALTER TABLE `productos` ENABLE KEYS */;
UNLOCK TABLES;
-- Table structure for table `profesionales`
DROP TABLE IF EXISTS `profesionales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `profesionales` (
  `idProfe` int NOT NULL AUTO_INCREMENT,
  `nombreProfe` varchar(100) DEFAULT NULL,
  `especialidadProfe` varchar(100) DEFAULT NULL,
  `telefonoProfe` varchar(50) DEFAULT NULL,
  `correoProfe` varchar(150) DEFAULT NULL,
  `activoProfe` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`idProfe`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
-- Dumping data for table `profesionales`
LOCK TABLES `profesionales` WRITE;
/*!40000 ALTER TABLE `profesionales` DISABLE KEYS */;
/*!40000 ALTER TABLE `profesionales` ENABLE KEYS */;
UNLOCK TABLES;
-- Table structure for table `reportes`
DROP TABLE IF EXISTS `reportes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reportes` (
  `idRep` int NOT NULL AUTO_INCREMENT,
  `tipoRep` varchar(50) DEFAULT NULL,
  `fechaGeneracionRep` date DEFAULT NULL,
  `parametrosRep` varchar(200) DEFAULT NULL,
  `idGeneradoPorRep` int DEFAULT NULL,
  `estadoUrlRep` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`idRep`),
  KEY `idGeneradoPorRep` (`idGeneradoPorRep`),
  CONSTRAINT `reportes_ibfk_1` FOREIGN KEY (`idGeneradoPorRep`) REFERENCES `usuarios` (`idUsu`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
-- Dumping data for table `reportes`
LOCK TABLES `reportes` WRITE;
/*!40000 ALTER TABLE `reportes` DISABLE KEYS */;
/*!40000 ALTER TABLE `reportes` ENABLE KEYS */;
UNLOCK TABLES;
-- Table structure for table `roles`
DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `idRol` int NOT NULL AUTO_INCREMENT,
  `nombreRol` varchar(100) NOT NULL,
  `descripcionRol` text,
  `fechaCreacionRol` datetime DEFAULT NULL,
  PRIMARY KEY (`idRol`),
  UNIQUE KEY `nombreRol` (`nombreRol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
-- Dumping data for table `roles`
LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;
-- Table structure for table `usuarios`
DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `idUsu` int NOT NULL AUTO_INCREMENT,
  `nombreUsu` varchar(100) DEFAULT NULL,
  `apellidoUsu` varchar(100) DEFAULT NULL,
  `emailUsu` varchar(150) DEFAULT NULL,
  `telefonoUsu` varchar(50) DEFAULT NULL,
  `direccionUsu` varchar(200) DEFAULT NULL,
  `fechaNacimientoUsu` date DEFAULT NULL,
  `activoUsu` tinyint(1) DEFAULT NULL,
  `registroUsu` datetime DEFAULT NULL,
  `idRol` int NOT NULL,
  PRIMARY KEY (`idUsu`),
  UNIQUE KEY `emailUsu` (`emailUsu`),
  KEY `idRol` (`idRol`),
  CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`idRol`) REFERENCES `roles` (`idRol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
-- Dumping data for table `usuarios`
LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;
-- Dumping routines for database 'sistema'
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
-- Dump completed on 2026-04-07 12:39:10