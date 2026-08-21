-- MySQL dump 10.13  Distrib 5.5.25a, for Win32 (x86)
--
-- Host: localhost    Database: numerixfw_dev
-- ------------------------------------------------------
-- Server version	5.5.25a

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
-- Table structure for table `abono`
--

DROP TABLE IF EXISTS `abono`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `abono` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Abono` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha` date DEFAULT NULL,
  `Numero` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Usuario` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Monto` double(15,2) DEFAULT NULL,
  `Factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Abierto` bit(1) DEFAULT NULL,
  `N_Caja` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Hora` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `moneda` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT 'Bs',
  PRIMARY KEY (`id`),
  KEY `Abono` (`Abono`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `alcaldia`
--

DROP TABLE IF EXISTS `alcaldia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `alcaldia` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codigo` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descripcion` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `porcentaje` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `apartado`
--

DROP TABLE IF EXISTS `apartado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `apartado` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Numero` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `Ced_Cliente` varchar(17) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_cliente` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Retirado` bit(1) DEFAULT NULL,
  `fecha_c` date DEFAULT NULL,
  `Factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total` double(15,2) DEFAULT NULL,
  `Cod_vendedor` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Hora` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Caja` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Abierto` bit(1) DEFAULT NULL,
  `deposito` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `moneda` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT 'Bs',
  `anulado` bit(1) DEFAULT b'0',
  `dolar` double(15,2) DEFAULT '0.00',
  `inicial` double(15,2) DEFAULT '0.00',
  `inicialdolar` double(15,2) DEFAULT '0.00',
  `totaldolar` double(15,2) DEFAULT '0.00',
  `tdebito` double(15,2) DEFAULT '0.00',
  `tcredito` double(15,2) DEFAULT '0.00',
  `transferencia` double(15,2) DEFAULT '0.00',
  `biopago` double(15,2) DEFAULT '0.00',
  `efectivo` double(15,2) DEFAULT '0.00',
  `efcdolar` double(15,2) DEFAULT '0.00',
  `zelle` double(15,2) DEFAULT '0.00',
  `peypal` double(15,2) DEFAULT '0.00',
  `exento` double(15,2) DEFAULT '0.00',
  `baseG` double(15,2) DEFAULT '0.00',
  `baseR` double(15,2) DEFAULT '0.00',
  `baseL` double(15,2) DEFAULT '0.00',
  `ivaG` double(15,2) DEFAULT '0.00',
  `ivaR` double(15,2) DEFAULT '0.00',
  `ivaL` double(15,2) DEFAULT '0.00',
  `iva_g` double(15,2) DEFAULT '0.00',
  `iva_r` double(15,2) DEFAULT '0.00',
  `iva_l` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `Numero` (`Numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `apertura`
--

DROP TABLE IF EXISTS `apertura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `apertura` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Fecha` date DEFAULT NULL,
  `Caja` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cierre` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Usuario` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Abierto` bit(1) DEFAULT b'1',
  `Hora_I` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Hora_F` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cotiza_Dolar` double(15,2) DEFAULT '0.00',
  `Monto_A` double(15,2) DEFAULT '0.00',
  `Monto_USD` double(15,2) DEFAULT '0.00',
  `monto_V` double(15,2) DEFAULT '0.00',
  `monto_V_USD` double(15,2) DEFAULT '0.00',
  `Venta_C` double(15,2) DEFAULT '0.00',
  `Venta_C_USD` double(15,2) DEFAULT '0.00',
  `Monto_E` double(15,2) DEFAULT '0.00',
  `Monto_E_USD` double(15,2) DEFAULT '0.00',
  `Descuento` double(15,2) DEFAULT '0.00',
  `Descuento_USD` double(15,2) DEFAULT '0.00',
  `Nota_Credito` double(15,2) DEFAULT '0.00',
  `Nota_Credito_USD` double(15,2) DEFAULT '0.00',
  `Abono_Factura` double(15,2) DEFAULT '0.00',
  `Abono_Factura_USD` double(15,2) DEFAULT '0.00',
  `Abono_A` double(15,2) DEFAULT NULL,
  `Apartado_Cancelado` double(15,2) DEFAULT NULL,
  `E_Monto_M` double(15,2) DEFAULT '0.00',
  `E_Monto_I` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `Caja` (`Caja`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `apertura_detalle_pago`
--

DROP TABLE IF EXISTS `apertura_detalle_pago`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `apertura_detalle_pago` (
  `id_apertura_detalle` int(11) NOT NULL AUTO_INCREMENT,
  `id_metodo` int(11) DEFAULT NULL,
  `id_apertura` int(11) DEFAULT NULL,
  `forma_pago` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `es_divisa` tinyint(1) DEFAULT '0',
  `monto_sistema` double(15,2) DEFAULT '0.00',
  `monto_entregado` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id_apertura_detalle`),
  KEY `id_apertura` (`id_apertura`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `audicosto`
--

DROP TABLE IF EXISTS `audicosto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `audicosto` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `cod_producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `usuario` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `cantidad_anterior` double DEFAULT NULL,
  `cantidad_actual` double DEFAULT NULL,
  `costo` double DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `auditoria`
--

DROP TABLE IF EXISTS `auditoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `auditoria` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_Producto` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `usuario` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `Hora` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `accion` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modulo` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `detalle` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `axiom_login_challenges`
--

DROP TABLE IF EXISTS `axiom_login_challenges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `axiom_login_challenges` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `challenge_token` varchar(100) NOT NULL,
  `code_hash` varchar(255) NOT NULL,
  `expires_at` datetime NOT NULL,
  `attempts` int(11) NOT NULL DEFAULT '0',
  `used` tinyint(1) NOT NULL DEFAULT '0',
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_axiom_challenge_token` (`challenge_token`),
  KEY `idx_axiom_challenge_user` (`user_id`),
  KEY `idx_axiom_challenge_expiration` (`expires_at`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `axiom_login_history`
--

DROP TABLE IF EXISTS `axiom_login_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `axiom_login_history` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `success` tinyint(1) NOT NULL DEFAULT '0',
  `reason` varchar(100) DEFAULT NULL,
  `mfa_required` tinyint(1) NOT NULL DEFAULT '0',
  `mfa_success` tinyint(1) DEFAULT NULL,
  `trusted_device` tinyint(1) NOT NULL DEFAULT '0',
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_axiom_login_user` (`user_id`),
  KEY `idx_axiom_login_username` (`username`),
  KEY `idx_axiom_login_date` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `axiom_role_permissions`
--

DROP TABLE IF EXISTS `axiom_role_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `axiom_role_permissions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cod_grupo` varchar(10) NOT NULL,
  `permission_code` varchar(50) NOT NULL,
  `allowed` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_axiom_role_permission` (`cod_grupo`,`permission_code`),
  KEY `idx_axiom_role_group` (`cod_grupo`),
  KEY `idx_axiom_role_permission_code` (`permission_code`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `axiom_trusted_devices`
--

DROP TABLE IF EXISTS `axiom_trusted_devices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `axiom_trusted_devices` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `device_token_hash` varchar(255) NOT NULL,
  `device_name` varchar(150) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(500) DEFAULT NULL,
  `trusted_until` datetime NOT NULL,
  `last_used_at` datetime DEFAULT NULL,
  `revoked` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_axiom_device_token` (`device_token_hash`),
  KEY `idx_axiom_device_user` (`user_id`),
  KEY `idx_axiom_device_expiration` (`trusted_until`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `axiom_user_branches`
--

DROP TABLE IF EXISTS `axiom_user_branches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `axiom_user_branches` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_axiom_user_branch` (`user_id`,`branch_id`),
  KEY `idx_axiom_user_branch_user` (`user_id`),
  KEY `idx_axiom_user_branch_branch` (`branch_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `axiom_user_permissions`
--

DROP TABLE IF EXISTS `axiom_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `axiom_user_permissions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_code` varchar(50) NOT NULL,
  `allowed` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_axiom_user_permission` (`user_id`,`permission_code`),
  KEY `idx_axiom_user_permission_user` (`user_id`),
  KEY `idx_axiom_user_permission_code` (`permission_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `axiom_users`
--

DROP TABLE IF EXISTS `axiom_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `axiom_users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `legacy_user_id` int(11) DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `display_name` varchar(100) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `cod_grupo` varchar(10) DEFAULT NULL,
  `deposito` varchar(20) DEFAULT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT '1',
  `is_superuser` tinyint(1) NOT NULL DEFAULT '0',
  `mfa_enabled` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_axiom_users_username` (`username`),
  KEY `idx_axiom_users_legacy` (`legacy_user_id`),
  KEY `idx_axiom_users_grupo` (`cod_grupo`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cliente_credito`
--

DROP TABLE IF EXISTS `cliente_credito`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cliente_credito` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Ced_Cliente` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nom_Cliente` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Telefono_Cliente` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Celular` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Direccion_Cliente` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Pais` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Estado` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Ciudad` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Credito` bit(1) DEFAULT NULL,
  `Grupo` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Descuento` double(15,2) DEFAULT NULL,
  `limite` double(15,2) DEFAULT NULL,
  `Monto_Deuda` double(15,2) DEFAULT NULL,
  `Pago_Deuda` double(15,2) DEFAULT NULL,
  `Fecha_Pago` date DEFAULT NULL,
  `Dar_Des` bit(1) DEFAULT NULL,
  `Departamento` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nit` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Especial` bit(1) DEFAULT NULL,
  `Direccion1` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Email` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `exento` bit(1) DEFAULT NULL,
  `Precio` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DiasC` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cod_vendedor` varchar(5) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `zona` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Ced_Cliente` (`Ced_Cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cliente_vendedor`
--

DROP TABLE IF EXISTS `cliente_vendedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cliente_vendedor` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ced_cliente` varchar(17) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cod_vendedor` varchar(5) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `numero` (`cod_vendedor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `clientes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ced_cliente` varchar(17) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nom_Cliente` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Telefono_Cliente` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Direccion_Cliente` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Direccion1` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Email` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha_Nac` datetime DEFAULT NULL,
  `Suspender` bit(1) DEFAULT NULL,
  `Celular` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Estado` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Pais` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Ciudad` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ced_cliente` (`ced_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `comanda`
--

DROP TABLE IF EXISTS `comanda`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `comanda` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_producto` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `monto` double(15,2) DEFAULT NULL,
  `mesonero` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hora` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `mesa` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contorno1` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contorno2` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contorno3` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `termino` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observacion` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `numero` (`numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `compra_numeros`
--

DROP TABLE IF EXISTS `compra_numeros`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `compra_numeros` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `N_Documento` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cod_prov` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `codigo` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `numero` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `N_Documento` (`N_Documento`,`cod_prov`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `compras`
--

DROP TABLE IF EXISTS `compras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `compras` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `N_Documento` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Prov` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_prov` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rif_prov` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Control` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha_Documento` date DEFAULT NULL,
  `Tipo_Documento` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha_Vencimiento` date DEFAULT NULL,
  `Cancelada` bit(1) DEFAULT NULL,
  `Fecha_cancelacion` date DEFAULT NULL,
  `gasto` double(15,2) DEFAULT NULL,
  `descuento` double(15,2) DEFAULT NULL,
  `Usuario` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Observacion` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Documento` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Deposito` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total` double(15,2) DEFAULT NULL,
  `Base_ivaG` double(15,2) DEFAULT NULL,
  `Base_ivaR` double(15,2) DEFAULT NULL,
  `Base_L` double(15,2) DEFAULT NULL,
  `Iva_G` double(15,2) DEFAULT NULL,
  `Iva_R` double(15,2) DEFAULT NULL,
  `Iva_L` double(15,2) DEFAULT NULL,
  `Iva` double(15,2) DEFAULT NULL,
  `IvaR` double(15,2) DEFAULT NULL,
  `IvaL` double(15,2) DEFAULT NULL,
  `Exento` double(15,2) DEFAULT NULL,
  `Compra_Afecta` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Tipo` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Quincena` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Mes` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Anos` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Retencion` bit(1) DEFAULT NULL,
  `Rislr` bit(1) NOT NULL DEFAULT b'0',
  `mes_Rislr` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `anos_Rislr` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quincena_Rislr` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `monto_Rislr` double(15,2) DEFAULT NULL,
  `Monto_Riva` double(15,2) DEFAULT NULL,
  `NRislr` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `NRiva` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha_Islr` date DEFAULT NULL,
  `Fecha_Iva` date DEFAULT NULL,
  `Cotiza_Dolar` double(15,2) DEFAULT NULL,
  `libroMA` varchar(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `moneda` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT 'Bs',
  PRIMARY KEY (`id`),
  KEY `N_Documento` (`N_Documento`,`Cod_Prov`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `compuesto`
--

DROP TABLE IF EXISTS `compuesto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `compuesto` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `Cod_P1` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Cod_Producto` (`Cod_Producto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `contornos`
--

DROP TABLE IF EXISTS `contornos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `contornos` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `activa` bit(1) DEFAULT b'0',
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `costo`
--

DROP TABLE IF EXISTS `costo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `costo` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `existencia` double(15,3) DEFAULT NULL,
  `piezas` int(11) DEFAULT NULL,
  `costo` double(15,2) DEFAULT NULL,
  `Costo_Promedio` double(15,2) DEFAULT NULL,
  `Fecha_Ult_costo` date DEFAULT NULL,
  `Usuario` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_ul_compra` date DEFAULT NULL,
  `fecha_p_compra` date DEFAULT NULL,
  `costo_dolar` double(15,2) DEFAULT NULL,
  `promo` double(15,3) DEFAULT NULL,
  `Acumulado_Entrada` double(15,3) DEFAULT NULL,
  `Acumulado_Salida` double(15,3) DEFAULT NULL,
  `InvI` double(15,3) DEFAULT NULL,
  `Dep01` double(15,3) DEFAULT NULL,
  `dep01Piezas` int(11) DEFAULT NULL,
  `Dep02` double(15,3) DEFAULT NULL,
  `dep02Piezas` int(11) DEFAULT NULL,
  `Dep03` double(15,3) DEFAULT NULL,
  `dep03Piezas` int(11) DEFAULT NULL,
  `Dep04` double(15,3) DEFAULT NULL,
  `dep04Piezas` int(11) DEFAULT NULL,
  `Dep05` double(15,3) DEFAULT NULL,
  `dep05Piezas` int(11) DEFAULT NULL,
  `PrecioDep01` double(15,2) DEFAULT NULL,
  `PrecioDep02` double(15,2) DEFAULT NULL,
  `PrecioDep03` double(15,2) DEFAULT NULL,
  `PrecioDep04` double(15,2) DEFAULT NULL,
  `PrecioDep05` double(15,2) DEFAULT NULL,
  `existenciapt` double(15,3) DEFAULT '0.000',
  `dep01apt` double(15,3) DEFAULT '0.000',
  `dep02apt` double(15,3) DEFAULT '0.000',
  `dep03apt` double(15,3) DEFAULT '0.000',
  `dep04apt` double(15,3) DEFAULT '0.000',
  `dep05apt` double(15,3) DEFAULT '0.000',
  PRIMARY KEY (`id`),
  KEY `Cod_Producto` (`Cod_Producto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cuentasxcobrar`
--

DROP TABLE IF EXISTS `cuentasxcobrar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cuentasxcobrar` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `N_Recibo` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Monto_Abono` double(15,2) DEFAULT NULL,
  `Fecha_Abono` date DEFAULT NULL,
  `N_Caja` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Abierto` bit(1) DEFAULT NULL,
  `Usuario` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cedula` varchar(17) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_cliente` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `moneda` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT 'Bs',
  `monto_pago` double(15,2) DEFAULT NULL,
  `fecha_pago` date DEFAULT '2020-09-02',
  `dollar` double(15,2) DEFAULT NULL,
  `descripcion` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT 'No Aplica',
  `cobrador` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT 'No Aplica',
  `ref_td` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'No Aplica',
  `ref_pm` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'No Aplica',
  `ref_tr` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'No Aplica',
  `ref_trd` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'No Aplica',
  `ref_ze` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'No Aplica',
  `ref_pa` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'No Aplica',
  `banco_td` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'No Aplica',
  `banco_pm` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'No Aplica',
  `banco_tr` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'No Aplica',
  `banco_trd` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'No Aplica',
  `banco_ze` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'No Aplica',
  `banco_pa` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'No Aplica',
  `efectivobs` double(15,2) DEFAULT '0.00',
  `efectivodolar` double(15,2) DEFAULT '0.00',
  `tarjetadebito` double(15,2) DEFAULT '0.00',
  `biopago` double(15,2) DEFAULT '0.00',
  `transfebs` double(15,2) DEFAULT '0.00',
  `transfedolar` double(15,2) DEFAULT '0.00',
  `zelle` double(15,2) DEFAULT '0.00',
  `paypal` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `N_Recibo` (`N_Recibo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cuentasxpagar`
--

DROP TABLE IF EXISTS `cuentasxpagar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cuentasxpagar` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `N_Recibo` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha_Recibo` date DEFAULT NULL,
  `N_Documento` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `monto` double(15,2) DEFAULT NULL,
  `Cod_Prov` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_prov` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Banco` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Cheque` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Usuario` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Anulada` bit(1) DEFAULT b'0',
  `Fecha_Cheque` date DEFAULT NULL,
  `monto_r` double(15,2) DEFAULT NULL,
  `n_retencion` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Monto_islr` double(15,2) DEFAULT NULL,
  `n_islr` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `N_Recibo` (`N_Recibo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `d_apartado`
--

DROP TABLE IF EXISTS `d_apartado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `d_apartado` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Numero` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `monto` double(15,2) DEFAULT NULL,
  `d_iva` double(15,2) DEFAULT NULL,
  `Articulo` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `NumeroA` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Serial` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `costo` double(15,2) DEFAULT NULL,
  `montodolar` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `Numero` (`Numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`admin`@`localhost`*/ /*!50003 TRIGGER `numerixfw_dev`.`apartadoInc` BEFORE INSERT ON `numerixfw_dev`.`d_apartado` 
FOR EACH ROW 
BEGIN 
  DECLARE vServicio BIT; 
  DECLARE vDeposito VARCHAR(20); 
  SET vServicio = (SELECT Servicio FROM `numerixfw_dev`.`productos` WHERE cod_producto = NEW.cod_producto LIMIT 1); 
  IF vServicio = 0 THEN 
    SET vDeposito = (SELECT deposito FROM `numerixfw_dev`.`apartado` WHERE numero = NEW.numero LIMIT 1); 
    IF vDeposito = 'PRINCIPAL' THEN 
      UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA - NEW.cantidad, existenciapt = existenciapt + NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '1' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 - NEW.cantidad, Dep01apt = Dep01apt + NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '2' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 - NEW.cantidad, Dep02apt = Dep02apt + NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '3' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 - NEW.cantidad, Dep03apt = Dep03apt + NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '4' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 - NEW.cantidad, Dep04apt = Dep04apt + NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '5' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 - NEW.cantidad, Dep05apt = Dep05apt + NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    END IF; 
  END IF; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `d_compra`
--

DROP TABLE IF EXISTS `d_compra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `d_compra` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `N_Documento` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Costo_Producto` double(15,2) DEFAULT NULL,
  `Cantidad_Producto` double(15,3) DEFAULT NULL,
  `piezas` int(11) DEFAULT NULL,
  `Cod_Prov` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `D_Iva` double(15,2) DEFAULT NULL,
  `Margen1` double(15,2) DEFAULT NULL,
  `Margen2` double(15,2) DEFAULT NULL,
  `Margen3` double(15,2) DEFAULT NULL,
  `Margen4` double(15,2) DEFAULT NULL,
  `final` double(15,2) DEFAULT NULL,
  `PVP_Venta` double(15,2) DEFAULT NULL,
  `oferta` double(15,2) DEFAULT NULL,
  `precio3` double(15,2) DEFAULT NULL,
  `Articulo` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Rislr` bit(1) DEFAULT NULL,
  `MRIslr` double(15,2) DEFAULT NULL,
  `Porcentaje` double(15,2) DEFAULT NULL,
  `NRislr` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `numero` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `costoD` double(15,2) DEFAULT NULL,
  `pvpdolar` double(15,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `N_Documento` (`N_Documento`,`Cod_Prov`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`admin`@`localhost`*/ /*!50003 TRIGGER `numerixfw_dev`.`compraInc` BEFORE INSERT ON `numerixfw_dev`.`d_compra` 
FOR EACH ROW 
BEGIN 
  DECLARE vServicio BIT; 
  DECLARE vDeposito VARCHAR(20); 
  DECLARE vMoneda VARCHAR(2); 
  SET vServicio = (SELECT Servicio FROM `numerixfw_dev`.`productos` WHERE cod_producto = NEW.cod_producto LIMIT 1); 
  SELECT moneda, deposito INTO vMoneda, vDeposito FROM `numerixfw_dev`.`compras` 
  WHERE N_Documento = NEW.N_Documento AND Cod_Prov = NEW.Cod_Prov LIMIT 1; 
  IF vServicio = 0 THEN 
    IF vDeposito = 'PRINCIPAL' THEN 
      UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA + NEW.Cantidad_Producto, PIEZAS = PIEZAS + NEW.PIEZAS, Acumulado_Entrada = Acumulado_Entrada + NEW.Cantidad_Producto WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '1' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 + NEW.Cantidad_Producto, Dep01PIEZAS = Dep01PIEZAS + NEW.PIEZAS, Acumulado_Entrada = Acumulado_Entrada + NEW.Cantidad_Producto WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '2' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 + NEW.Cantidad_Producto, Dep02PIEZAS = Dep02PIEZAS + NEW.PIEZAS, Acumulado_Entrada = Acumulado_Entrada + NEW.Cantidad_Producto WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '3' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 + NEW.Cantidad_Producto, Dep03PIEZAS = Dep03PIEZAS + NEW.PIEZAS, Acumulado_Entrada = Acumulado_Entrada + NEW.Cantidad_Producto WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '4' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 + NEW.Cantidad_Producto, Dep04PIEZAS = Dep04PIEZAS + NEW.PIEZAS, Acumulado_Entrada = Acumulado_Entrada + NEW.Cantidad_Producto WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '5' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 + NEW.Cantidad_Producto, Dep05PIEZAS = Dep05PIEZAS + NEW.PIEZAS, Acumulado_Entrada = Acumulado_Entrada + NEW.Cantidad_Producto WHERE cod_producto = NEW.cod_producto; 
    END IF; 
  END IF; 
  IF vMoneda = '$' THEN 
    UPDATE `numerixfw_dev`.`costo` SET fecha_p_compra = fecha_ul_compra, fecha_ul_compra = NOW(), costo = NEW.costoD, costo_dolar = NEW.costo_Producto WHERE cod_producto = NEW.cod_producto; 
  ELSE 
    UPDATE `numerixfw_dev`.`costo` SET fecha_p_compra = fecha_ul_compra, fecha_ul_compra = NOW(), costo = NEW.costo_Producto, costo_dolar = NEW.costoD WHERE cod_producto = NEW.cod_producto; 
  END IF; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`admin`@`localhost`*/ /*!50003 TRIGGER `numerixfw_dev`.`compraEli` AFTER DELETE ON `numerixfw_dev`.`d_compra` 
FOR EACH ROW 
BEGIN 
  DECLARE vServicio BIT; 
  DECLARE vDeposito VARCHAR(20); 
  SET vServicio = (SELECT Servicio FROM `numerixfw_dev`.`productos` WHERE cod_producto = OLD.cod_producto LIMIT 1); 
  IF vServicio = 0 THEN 
    SET vDeposito = (SELECT deposito FROM `numerixfw_dev`.`compras` WHERE N_Documento = OLD.N_Documento AND Cod_Prov = OLD.Cod_Prov LIMIT 1); 
    IF vDeposito = 'PRINCIPAL' THEN 
      UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA - OLD.Cantidad_Producto, PIEZAS = PIEZAS - OLD.PIEZAS, Acumulado_Entrada = Acumulado_Entrada - OLD.Cantidad_Producto WHERE cod_producto = OLD.cod_producto; 
    ELSEIF vDeposito = '1' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 - OLD.Cantidad_Producto, Dep01PIEZAS = Dep01PIEZAS - OLD.PIEZAS, Acumulado_Entrada = Acumulado_Entrada - OLD.Cantidad_Producto WHERE cod_producto = OLD.cod_producto; 
    ELSEIF vDeposito = '2' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 - OLD.Cantidad_Producto, Dep02PIEZAS = Dep02PIEZAS - OLD.PIEZAS, Acumulado_Entrada = Acumulado_Entrada - OLD.Cantidad_Producto WHERE cod_producto = OLD.cod_producto; 
    ELSEIF vDeposito = '3' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 - OLD.Cantidad_Producto, Dep03PIEZAS = Dep03PIEZAS - OLD.PIEZAS, Acumulado_Entrada = Acumulado_Entrada - OLD.Cantidad_Producto WHERE cod_producto = OLD.cod_producto; 
    ELSEIF vDeposito = '4' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 - OLD.Cantidad_Producto, Dep04PIEZAS = Dep04PIEZAS - OLD.PIEZAS, Acumulado_Entrada = Acumulado_Entrada - OLD.Cantidad_Producto WHERE cod_producto = OLD.cod_producto; 
    ELSEIF vDeposito = '5' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 - OLD.Cantidad_Producto, Dep05PIEZAS = Dep05PIEZAS - OLD.PIEZAS, Acumulado_Entrada = Acumulado_Entrada - OLD.Cantidad_Producto WHERE cod_producto = OLD.cod_producto; 
    END IF; 
  END IF; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `d_descargo`
--

DROP TABLE IF EXISTS `d_descargo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `d_descargo` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Numero` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `articulo` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `piezas` int(11) DEFAULT NULL,
  `Serial` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Talla` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Numero` (`Numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`admin`@`localhost`*/ /*!50003 TRIGGER `numerixfw_dev`.`descargoInc` BEFORE INSERT ON `numerixfw_dev`.`d_descargo` 
FOR EACH ROW 
BEGIN 
  DECLARE vServicio BIT; 
  DECLARE vDeposito VARCHAR(20); 
  SET vServicio = (SELECT Servicio FROM `numerixfw_dev`.`productos` WHERE cod_producto = NEW.cod_producto LIMIT 1); 
  IF vServicio = 0 THEN 
    SET vDeposito = (SELECT deposito FROM `numerixfw_dev`.`descargo` WHERE numero = NEW.Numero LIMIT 1); 
    IF vDeposito = 'PRINCIPAL' THEN 
      UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA - NEW.cantidad, PIEZAS = PIEZAS - NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '1' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 - NEW.cantidad, Dep01PIEZAS = Dep01PIEZAS - NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '2' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 - NEW.cantidad, Dep02PIEZAS = Dep02PIEZAS - NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '3' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 - NEW.cantidad, Dep03PIEZAS = Dep03PIEZAS - NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '4' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 - NEW.cantidad, Dep04PIEZAS = Dep04PIEZAS - NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '5' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 - NEW.cantidad, Dep05PIEZAS = Dep05PIEZAS - NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    END IF; 
  END IF; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `d_despacho`
--

DROP TABLE IF EXISTS `d_despacho`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `d_despacho` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `N_Despacho` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `articulo` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `piezas` int(11) DEFAULT NULL,
  `Talla` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Precio_A` double(15,2) DEFAULT NULL,
  `ExitHasta` double(15,3) DEFAULT NULL,
  `ExitDesde` double(15,3) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `N_Despacho` (`N_Despacho`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`admin`@`localhost`*/ /*!50003 TRIGGER `numerixfw_dev`.`despachoInc` BEFORE INSERT ON `numerixfw_dev`.`d_despacho` 
FOR EACH ROW 
BEGIN 
  DECLARE vServicio BIT; 
  DECLARE vDepSalida VARCHAR(20); 
  DECLARE vDepEntrada VARCHAR(20); 
  SET vServicio = (SELECT Servicio FROM `numerixfw_dev`.`productos` WHERE cod_producto = NEW.cod_producto LIMIT 1); 
  IF vServicio = 0 THEN 
    SELECT Cod_Salida, Cod_Entrada INTO vDepSalida, vDepEntrada FROM `numerixfw_dev`.`despacho` WHERE N_Despacho = NEW.N_Despacho LIMIT 1; 
    IF vDepSalida = 'PRINCIPAL' THEN 
      UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA - NEW.cantidad, PIEZAS = PIEZAS - NEW.PIEZAS WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDepSalida = '1' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 - NEW.cantidad, Dep01PIEZAS = Dep01PIEZAS - NEW.PIEZAS WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDepSalida = '2' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 - NEW.cantidad, Dep02PIEZAS = Dep02PIEZAS - NEW.PIEZAS WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDepSalida = '3' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 - NEW.cantidad, Dep03PIEZAS = Dep03PIEZAS - NEW.PIEZAS WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDepSalida = '4' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 - NEW.cantidad, Dep04PIEZAS = Dep04PIEZAS - NEW.PIEZAS WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDepSalida = '5' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 - NEW.cantidad, Dep05PIEZAS = Dep05PIEZAS - NEW.PIEZAS WHERE cod_producto = NEW.cod_producto; 
    END IF; 
    IF vDepEntrada = 'PRINCIPAL' THEN 
      UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA + NEW.cantidad, PIEZAS = PIEZAS + NEW.PIEZAS WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDepEntrada = '1' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 + NEW.cantidad, Dep01PIEZAS = Dep01PIEZAS + NEW.PIEZAS WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDepEntrada = '2' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 + NEW.cantidad, Dep02PIEZAS = Dep02PIEZAS + NEW.PIEZAS WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDepEntrada = '3' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 + NEW.cantidad, Dep03PIEZAS = Dep03PIEZAS + NEW.PIEZAS WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDepEntrada = '4' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 + NEW.cantidad, Dep04PIEZAS = Dep04PIEZAS + NEW.PIEZAS WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDepEntrada = '5' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 + NEW.cantidad, Dep05PIEZAS = Dep05PIEZAS + NEW.PIEZAS WHERE cod_producto = NEW.cod_producto; 
    END IF; 
  END IF; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `d_devolucion`
--

DROP TABLE IF EXISTS `d_devolucion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `d_devolucion` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero_d` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `piezas` int(11) DEFAULT NULL,
  `monto` double(15,2) DEFAULT NULL,
  `d_iva` double(15,2) DEFAULT NULL,
  `numero` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `numero_d` (`numero_d`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `d_fact_p`
--

DROP TABLE IF EXISTS `d_fact_p`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `d_fact_p` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `N_Factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `monto` double(15,2) DEFAULT NULL,
  `d_iva` double(15,2) DEFAULT NULL,
  `Numero` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Seriales` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cod_venededor` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `piezas` double DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `N_Factura` (`N_Factura`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `d_fact_r`
--

DROP TABLE IF EXISTS `d_fact_r`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `d_fact_r` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `n_factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cod_producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `monto` double(15,2) DEFAULT NULL,
  `costo` double(15,2) DEFAULT NULL,
  `d_iva` double(15,2) DEFAULT NULL,
  `contorno1` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contorno2` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contorno3` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `termino` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cod_vendedor` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deposito` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observacion` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `d_factura`
--

DROP TABLE IF EXISTS `d_factura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `d_factura` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `N_Factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Articulo` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `piezas` int(11) DEFAULT NULL,
  `monto` double(15,2) DEFAULT NULL,
  `costo_producto` double(15,2) DEFAULT NULL,
  `d_iva` double(15,2) DEFAULT NULL,
  `Numero` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_vendedor` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Seriales` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contorno1` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contorno2` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contorno3` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `termino` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deposito` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observacion` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipoPrecio` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT '$1',
  PRIMARY KEY (`id`),
  KEY `N_Factura` (`N_Factura`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`admin`@`localhost`*/ /*!50003 TRIGGER `numerixfw_dev`.`facturaInc` BEFORE INSERT ON `numerixfw_dev`.`d_factura` 
FOR EACH ROW 
BEGIN 
  DECLARE vServicio BIT; 
  DECLARE vApartado BIT; 
  DECLARE vDeposito VARCHAR(20); 
  SET vServicio = (SELECT Servicio FROM `numerixfw_dev`.`productos` WHERE cod_producto = NEW.cod_producto LIMIT 1); 
  IF vServicio = 0 THEN 
    SET vApartado = (SELECT retiro_Apartado FROM `numerixfw_dev`.`factura` WHERE N_Factura = NEW.N_Factura LIMIT 1); 
    SET vDeposito = (SELECT deposito FROM `numerixfw_dev`.`factura` WHERE N_Factura = NEW.N_Factura LIMIT 1); 
    IF vApartado = 0 THEN 
      IF vDeposito = 'PRINCIPAL' THEN 
        UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA - NEW.cantidad, PIEZAS = PIEZAS - NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
      ELSEIF vDeposito = '1' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 - NEW.cantidad, Dep01PIEZAS = Dep01PIEZAS - NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
      ELSEIF vDeposito = '2' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 - NEW.cantidad, Dep02PIEZAS = Dep02PIEZAS - NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
      ELSEIF vDeposito = '3' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 - NEW.cantidad, Dep03PIEZAS = Dep03PIEZAS - NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
      ELSEIF vDeposito = '4' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 - NEW.cantidad, Dep04PIEZAS = Dep04PIEZAS - NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
      ELSEIF vDeposito = '5' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 - NEW.cantidad, Dep05PIEZAS = Dep05PIEZAS - NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
      END IF; 
    ELSE 
      IF vDeposito = 'PRINCIPAL' THEN 
        UPDATE `numerixfw_dev`.`costo` SET existenciapt = existenciapt - NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
      ELSEIF vDeposito = '1' THEN 
        UPDATE `numerixfw_dev`.`costo` SET dep01apt = dep01apt - NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
      ELSEIF vDeposito = '2' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep02apt = Dep02apt - NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
      ELSEIF vDeposito = '3' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep03apt = Dep03apt - NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
      ELSEIF vDeposito = '4' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep04apt = Dep04apt - NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
      ELSEIF vDeposito = '5' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep05apt = Dep05apt - NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
      END IF; 
    END IF; 
  END IF; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `d_nota_de_credito`
--

DROP TABLE IF EXISTS `d_nota_de_credito`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `d_nota_de_credito` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `N_nota` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cod_producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Articulo` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `monto` double(15,2) DEFAULT NULL,
  `d_iva` double(15,2) DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `piezas` int(11) DEFAULT NULL,
  `numero` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Serial` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `N_nota` (`N_nota`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`admin`@`localhost`*/ /*!50003 TRIGGER `numerixfw_dev`.`notaCreditoInc` BEFORE INSERT ON `numerixfw_dev`.`d_nota_de_credito` 
FOR EACH ROW 
BEGIN 
  DECLARE vServicio BIT; 
  DECLARE vApartado BIT; 
  DECLARE vDeposito VARCHAR(20); 
  SET vServicio = (SELECT Servicio FROM `numerixfw_dev`.`productos` WHERE cod_producto = NEW.cod_producto LIMIT 1); 
  IF vServicio = 0 THEN 
    SET vApartado = (SELECT retiro_Apartado FROM `numerixfw_dev`.`nota_de_credito` WHERE N_Nota = NEW.N_Nota LIMIT 1); 
    SET vDeposito = (SELECT deposito FROM `numerixfw_dev`.`nota_de_credito` WHERE N_Nota = NEW.N_Nota LIMIT 1); 
    IF vApartado = 0 THEN 
      IF vDeposito = 'PRINCIPAL' THEN 
        UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA + NEW.cantidad, PIEZAS = PIEZAS + NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida - NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
      ELSEIF vDeposito = '1' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 + NEW.cantidad, Dep01PIEZAS = Dep01PIEZAS + NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida - NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
      ELSEIF vDeposito = '2' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 + NEW.cantidad, Dep02PIEZAS = Dep02PIEZAS + NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida - NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
      ELSEIF vDeposito = '3' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 + NEW.cantidad, Dep03PIEZAS = Dep03PIEZAS + NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida - NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
      ELSEIF vDeposito = '4' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 + NEW.cantidad, Dep04PIEZAS = Dep04PIEZAS + NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida - NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
      ELSEIF vDeposito = '5' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 + NEW.cantidad, Dep05PIEZAS = Dep05PIEZAS + NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida - NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
      END IF; 
    END IF; 
  END IF; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `d_nota_devolucion`
--

DROP TABLE IF EXISTS `d_nota_devolucion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `d_nota_devolucion` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Numero_Documento` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Articulo` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `piezas` int(11) DEFAULT NULL,
  `costo` double(15,2) DEFAULT NULL,
  `d_iva` double(15,2) DEFAULT NULL,
  `Serial` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Talla` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Numero_Documento` (`Numero_Documento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`admin`@`localhost`*/ /*!50003 TRIGGER `numerixfw_dev`.`nota_devolucionInc` BEFORE INSERT ON `numerixfw_dev`.`d_nota_devolucion` 
FOR EACH ROW 
BEGIN 
  DECLARE vServicio BIT; 
  DECLARE vDep VARCHAR(20); 
  SET vServicio = (SELECT Servicio FROM `numerixfw_dev`.`productos` WHERE cod_producto = NEW.cod_producto LIMIT 1); 
  IF vServicio = 0 THEN 
    SET vDep = (SELECT deposito FROM `numerixfw_dev`.`nota_devolucion` WHERE Numero_Documento = NEW.Numero_Documento LIMIT 1); 
    IF vDep = 'PRINCIPAL' THEN 
      UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDep = '1' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDep = '2' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDep = '3' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDep = '4' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDep = '5' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    END IF; 
  END IF; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `d_notadespacho`
--

DROP TABLE IF EXISTS `d_notadespacho`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `d_notadespacho` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Nota` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `piezas` int(11) DEFAULT NULL,
  `monto` double(15,2) DEFAULT NULL,
  `iva` double(15,2) DEFAULT NULL,
  `serial` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cod_producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nom_Producto` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Nota` (`Nota`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `d_pago_vendedores`
--

DROP TABLE IF EXISTS `d_pago_vendedores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `d_pago_vendedores` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `fecha_cancelada` date DEFAULT NULL,
  `porcentaje` double(15,2) DEFAULT NULL,
  `comision` double(15,2) DEFAULT NULL,
  `nom_cliente` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ced_cliente` varchar(17) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `monto_factura` double(15,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `numero` (`numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `d_pedido`
--

DROP TABLE IF EXISTS `d_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `d_pedido` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `N_Documento` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Costo_Producto` double(15,2) DEFAULT NULL,
  `Cantidad_Producto` double(15,3) DEFAULT NULL,
  `piezas` int(11) DEFAULT NULL,
  `Cod_Prov` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `N_Documento` (`N_Documento`,`Cod_Prov`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `d_presupuesto`
--

DROP TABLE IF EXISTS `d_presupuesto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `d_presupuesto` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Presupuesto` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `piezas` int(11) DEFAULT NULL,
  `E_Iva` bit(1) DEFAULT NULL,
  `D_iva` double(15,2) DEFAULT NULL,
  `monto` double(15,2) DEFAULT NULL,
  `oferta` double(15,2) DEFAULT NULL,
  `Nom_Producto` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Presupuesto` (`Presupuesto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `d_procesar`
--

DROP TABLE IF EXISTS `d_procesar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `d_procesar` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cod_producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_producto` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `piezas` int(11) DEFAULT NULL,
  `costo` double(15,2) DEFAULT NULL,
  `iva` double(15,2) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `numero` (`numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`admin`@`localhost`*/ /*!50003 TRIGGER `numerixfw_dev`.`detalleProcesarInc` BEFORE INSERT ON `numerixfw_dev`.`d_procesar` 
FOR EACH ROW 
BEGIN 
  DECLARE vServicio BIT; 
  DECLARE vDep VARCHAR(20); 
  SET vServicio = (SELECT Servicio FROM `numerixfw_dev`.`productos` WHERE cod_producto = NEW.cod_producto LIMIT 1); 
  IF vServicio = 0 THEN 
    SET vDep = (SELECT deposito FROM `numerixfw_dev`.`procesar` WHERE Numero = NEW.Numero LIMIT 1); 
    IF vDep = 'PRINCIPAL' THEN 
      UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA + NEW.cantidad, Acumulado_Entrada = Acumulado_Entrada + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDep = '1' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 + NEW.cantidad, Acumulado_Entrada = Acumulado_Entrada + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDep = '2' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 + NEW.cantidad, Acumulado_Entrada = Acumulado_Entrada + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDep = '3' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 + NEW.cantidad, Acumulado_Entrada = Acumulado_Entrada + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDep = '4' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 + NEW.cantidad, Acumulado_Entrada = Acumulado_Entrada + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDep = '5' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 + NEW.cantidad, Acumulado_Entrada = Acumulado_Entrada + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    END IF; 
  END IF; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `d_produccion`
--

DROP TABLE IF EXISTS `d_produccion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `d_produccion` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Numero` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_producto` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `piezas` int(11) DEFAULT NULL,
  `costo` double(15,2) DEFAULT NULL,
  `iva` double(15,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Numero` (`Numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`admin`@`localhost`*/ /*!50003 TRIGGER `numerixfw_dev`.`detalleProduccionInc` BEFORE INSERT ON `numerixfw_dev`.`d_produccion` 
FOR EACH ROW 
BEGIN 
  DECLARE vServicio BIT; 
  DECLARE vDep VARCHAR(20); 
  SET vServicio = (SELECT Servicio FROM `numerixfw_dev`.`productos` WHERE cod_producto = NEW.cod_producto LIMIT 1); 
  IF vServicio = 0 THEN 
    SET vDep = (SELECT deposito FROM `numerixfw_dev`.`produccion` WHERE Numero = NEW.Numero LIMIT 1); 
    IF vDep = 'PRINCIPAL' THEN 
      UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDep = '1' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDep = '2' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDep = '3' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDep = '4' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDep = '5' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    END IF; 
  END IF; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `d_reclamos`
--

DROP TABLE IF EXISTS `d_reclamos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `d_reclamos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `N_Documento` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Prov` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cantidad_Producto` double(15,3) DEFAULT NULL,
  `piezas` int(11) DEFAULT NULL,
  `Costo_producto` double(15,2) DEFAULT NULL,
  `d_iva` double(15,2) DEFAULT NULL,
  `Talla` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `N_Documento` (`N_Documento`,`Cod_Prov`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `d_retenciones`
--

DROP TABLE IF EXISTS `d_retenciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `d_retenciones` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `N_Ret` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha_Factura` date DEFAULT NULL,
  `N_fac` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Control` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Nota_D` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Nota_C` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Tipo` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `F_Afectada` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Total_Compra` double(15,2) DEFAULT NULL,
  `Exento` double(15,2) DEFAULT NULL,
  `Base` double(15,2) DEFAULT NULL,
  `Alic` double(15,2) DEFAULT NULL,
  `iva` double(15,2) DEFAULT NULL,
  `Iva_Retenido` double(15,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `N_Ret` (`N_Ret`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `d_salida_f`
--

DROP TABLE IF EXISTS `d_salida_f`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `d_salida_f` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Presupuesto` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `E_Iva` bit(1) DEFAULT NULL,
  `D_iva` double(15,2) DEFAULT NULL,
  `monto` double(15,2) DEFAULT NULL,
  `oferta` double(15,2) DEFAULT NULL,
  `Numero` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `piezas` int(11) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `Presupuesto` (`Presupuesto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dcuentasxcobrar`
--

DROP TABLE IF EXISTS `dcuentasxcobrar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dcuentasxcobrar` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `n_recibo` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `n_factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `monto` double(15,2) DEFAULT '0.00',
  `descuento` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `n_recibo` (`n_recibo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `def_menu`
--

DROP TABLE IF EXISTS `def_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `def_menu` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codigo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Nombre` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `menu_form` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Padre` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Orden` int(10) DEFAULT '0',
  `m_principal` bit(1) DEFAULT NULL,
  `subMenu` bit(1) DEFAULT b'0',
  `tipo` bit(1) DEFAULT b'0',
  `complemento` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Codigo` (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=327 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `deposito`
--

DROP TABLE IF EXISTS `deposito`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `deposito` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Codigo` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nombre` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `descargo`
--

DROP TABLE IF EXISTS `descargo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `descargo` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `deposito` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `autorizado` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `responsable` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entrega` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Descarga` bit(1) DEFAULT NULL,
  `hora` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `anulado` bit(1) DEFAULT NULL,
  `Serial` bit(1) DEFAULT NULL,
  `usuario` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `numero` (`numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `despacho`
--

DROP TABLE IF EXISTS `despacho`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `despacho` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `N_Despacho` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha` date DEFAULT NULL,
  `Usuario` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Anulada` bit(1) DEFAULT NULL,
  `Cod_Salida` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Entrada` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entrega` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `autorizado` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `responsable` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `N_Despacho` (`N_Despacho`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`admin`@`localhost`*/ /*!50003 TRIGGER `numerixfw_dev`.`despachoAnularInc` AFTER UPDATE ON `numerixfw_dev`.`despacho` 
FOR EACH ROW 
BEGIN 
  DECLARE done INT DEFAULT FALSE; 
  DECLARE codP VARCHAR(20); 
  DECLARE cant DOUBLE(15,3); 
  DECLARE pieza INT(11); 
  DECLARE cursoT CURSOR FOR SELECT cod_producto, cantidad, piezas FROM `numerixfw_dev`.`d_despacho` WHERE N_Despacho = OLD.N_Despacho; 
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE; 
  IF NEW.anulada = 1 AND OLD.anulada = 0 THEN 
    OPEN cursoT; 
    read_loop: LOOP 
      FETCH cursoT INTO codP, cant, pieza; 
      IF done THEN LEAVE read_loop; END IF; 
      IF OLD.Cod_Salida = 'PRINCIPAL' THEN 
        UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA + cant, PIEZAS = PIEZAS + pieza WHERE cod_producto = codP; 
      ELSEIF OLD.Cod_Salida = '1' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 + cant, Dep01PIEZAS = Dep01PIEZAS + pieza WHERE cod_producto = codP; 
      ELSEIF OLD.Cod_Salida = '2' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 + cant, Dep02PIEZAS = Dep02PIEZAS + pieza WHERE cod_producto = codP; 
      ELSEIF OLD.Cod_Salida = '3' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 + cant, Dep03PIEZAS = Dep03PIEZAS + pieza WHERE cod_producto = codP; 
      ELSEIF OLD.Cod_Salida = '4' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 + cant, Dep04PIEZAS = Dep04PIEZAS + pieza WHERE cod_producto = codP; 
      ELSEIF OLD.Cod_Salida = '5' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 + cant, Dep05PIEZAS = Dep05PIEZAS + pieza WHERE cod_producto = codP; 
      END IF; 
      IF OLD.Cod_Entrada = 'PRINCIPAL' THEN 
        UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA - cant, PIEZAS = PIEZAS - pieza WHERE cod_producto = codP; 
      ELSEIF OLD.Cod_Entrada = '1' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 - cant, Dep01PIEZAS = Dep01PIEZAS - pieza WHERE cod_producto = codP; 
      ELSEIF OLD.Cod_Entrada = '2' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 - cant, Dep02PIEZAS = Dep02PIEZAS - pieza WHERE cod_producto = codP; 
      ELSEIF OLD.Cod_Entrada = '3' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 - cant, Dep03PIEZAS = Dep03PIEZAS - pieza WHERE cod_producto = codP; 
      ELSEIF OLD.Cod_Entrada = '4' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 - cant, Dep04PIEZAS = Dep04PIEZAS - pieza WHERE cod_producto = codP; 
      ELSEIF OLD.Cod_Entrada = '5' THEN 
        UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 - cant, Dep05PIEZAS = Dep05PIEZAS - pieza WHERE cod_producto = codP; 
      END IF; 
    END LOOP; 
    CLOSE cursoT; 
  END IF; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `det_ret_islr`
--

DROP TABLE IF EXISTS `det_ret_islr`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `det_ret_islr` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `recibo` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `a1` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_factura` date DEFAULT NULL,
  `numero_factura` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `numero_control` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `concepto` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `codigo` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `monto_factura` double(15,2) DEFAULT '0.00',
  `monto_base` double(15,2) DEFAULT '0.00',
  `monto_ret` double(15,2) DEFAULT '0.00',
  `porcentaje` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `recibo` (`recibo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `detalle_internos`
--

DROP TABLE IF EXISTS `detalle_internos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `detalle_internos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_producto` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `piezas` int(11) DEFAULT NULL,
  `costo` double(15,2) DEFAULT NULL,
  `iva` double(15,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `numero` (`numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `devolucion`
--

DROP TABLE IF EXISTS `devolucion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `devolucion` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero_d` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `usuario` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `caja` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `iva` double(15,2) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dservicio_t`
--

DROP TABLE IF EXISTS `dservicio_t`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dservicio_t` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Numero` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `monto` double(15,2) DEFAULT NULL,
  `iva` double(15,2) DEFAULT NULL,
  `Nom_Producto` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Numero` (`Numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `egresos`
--

DROP TABLE IF EXISTS `egresos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `egresos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `N_Egreso` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Prov` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `monto` double(15,2) DEFAULT NULL,
  `Concepto` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Observaciones` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha` date DEFAULT NULL,
  `Paguese_A` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Anulado` bit(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `N_Egreso` (`N_Egreso`,`Cod_Prov`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `empresa`
--

DROP TABLE IF EXISTS `empresa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `empresa` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Nombre` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Rif` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nit` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Direccion` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mes` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dia` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `serial` bit(1) DEFAULT NULL,
  `descripcion` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Serial_Sistema` longblob,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `entrada_a`
--

DROP TABLE IF EXISTS `entrada_a`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `entrada_a` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Numero_Documento` varchar(8) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha` date DEFAULT NULL,
  `iva` double(15,2) DEFAULT NULL,
  `Motivo` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Activa` bit(1) DEFAULT NULL,
  `Deposito` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total` double(15,2) DEFAULT NULL,
  `usuario` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Numero_Documento` (`Numero_Documento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `entrada_a_detalle`
--

DROP TABLE IF EXISTS `entrada_a_detalle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `entrada_a_detalle` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_producto` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `piezas` int(11) DEFAULT NULL,
  `costo` double(15,2) DEFAULT NULL,
  `Numero_Documento` varchar(8) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `d_iva` double(15,2) DEFAULT NULL,
  `exitAnterior` double(15,3) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Numero_Documento` (`Numero_Documento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`admin`@`localhost`*/ /*!50003 TRIGGER `numerixfw_dev`.`ajusteEntradaInc` BEFORE INSERT ON `numerixfw_dev`.`entrada_a_detalle` 
FOR EACH ROW 
BEGIN 
  DECLARE vServicio BIT; 
  DECLARE vDeposito VARCHAR(20); 
  SET vServicio = (SELECT Servicio FROM `numerixfw_dev`.`productos` WHERE cod_producto = NEW.cod_producto LIMIT 1); 
  IF vServicio = 0 THEN 
    SET vDeposito = (SELECT deposito FROM `numerixfw_dev`.`entrada_a` WHERE Numero_Documento = NEW.Numero_Documento LIMIT 1); 
    IF vDeposito = 'PRINCIPAL' THEN 
      UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA + NEW.cantidad, PIEZAS = PIEZAS + NEW.PIEZAS, Acumulado_Entrada = Acumulado_Entrada + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '1' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 + NEW.cantidad, Dep01PIEZAS = Dep01PIEZAS + NEW.PIEZAS, Acumulado_Entrada = Acumulado_Entrada + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '2' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 + NEW.cantidad, Dep02PIEZAS = Dep02PIEZAS + NEW.PIEZAS, Acumulado_Entrada = Acumulado_Entrada + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '3' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 + NEW.cantidad, Dep03PIEZAS = Dep03PIEZAS + NEW.PIEZAS, Acumulado_Entrada = Acumulado_Entrada + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '4' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 + NEW.cantidad, Dep04PIEZAS = Dep04PIEZAS + NEW.PIEZAS, Acumulado_Entrada = Acumulado_Entrada + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '5' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 + NEW.cantidad, Dep05PIEZAS = Dep05PIEZAS + NEW.PIEZAS, Acumulado_Entrada = Acumulado_Entrada + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    END IF; 
  END IF; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `estado_servidor`
--

DROP TABLE IF EXISTS `estado_servidor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `estado_servidor` (
  `id` int(11) NOT NULL,
  `token` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `factura`
--

DROP TABLE IF EXISTS `factura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `factura` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `N_Factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Tipo_Factura` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha_Factura` date DEFAULT NULL,
  `Fecha_Recibido` date DEFAULT NULL,
  `Fecha_Cancelacion` date DEFAULT NULL,
  `Fecha_vence` date DEFAULT NULL,
  `fecha_anulada` date DEFAULT NULL,
  `Anulada` bit(1) DEFAULT NULL,
  `Dias` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cancelada` bit(1) DEFAULT NULL,
  `descuento` double(15,2) DEFAULT NULL,
  `N_Caja` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cod_vendedor` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pagada_vendedor` bit(1) DEFAULT NULL,
  `Ced_Cliente` varchar(17) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_cliente` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Abierto` bit(1) DEFAULT NULL,
  `Orden_C` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Usuario` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `usuario_anulada` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Hora` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Control` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nota_despacho` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total` double(15,2) DEFAULT NULL,
  `Exento` double(15,2) DEFAULT NULL,
  `Base_ivaG` double(15,2) DEFAULT NULL,
  `Base_ivaR` double(15,2) DEFAULT NULL,
  `Base_L` double(15,2) DEFAULT NULL,
  `Iva_G` double(15,2) DEFAULT NULL,
  `Iva_R` double(15,2) DEFAULT NULL,
  `Iva_L` double(15,2) DEFAULT NULL,
  `Iva` double(15,2) DEFAULT NULL,
  `IvaR` double(15,2) DEFAULT NULL,
  `IvaL` double(15,2) DEFAULT NULL,
  `Nota_Credito` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cotiza_Dolar` double(15,2) DEFAULT NULL,
  `Deposito` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `aumento` double(15,2) DEFAULT NULL,
  `moneda` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `libroMA` varchar(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `retencionMonto` double(15,2) DEFAULT NULL,
  `porcentajeRet` double(15,2) DEFAULT NULL,
  `numeroRet` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pagada_supervisor` bit(1) DEFAULT b'0',
  `Ipmaquina` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Prioridad` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mesa` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `retiro_Apartado` bit(1) DEFAULT b'0',
  `igtf` double(15,2) DEFAULT '0.00',
  `porcentaje_igtf` double(15,2) DEFAULT '3.00',
  `nivelPrecio` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `N_Factura` (`N_Factura`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`admin`@`localhost`*/ /*!50003 TRIGGER `numerixfw_dev`.`facturaAnularInc` AFTER UPDATE ON `numerixfw_dev`.`factura` 
FOR EACH ROW 
BEGIN 
  DECLARE vServicio BIT; 
  DECLARE done INT DEFAULT FALSE; 
  DECLARE codP VARCHAR(20); 
  DECLARE cant DOUBLE(15,3); 
  DECLARE pieza INT(11); 
  DECLARE cursoT CURSOR FOR SELECT cod_producto, cantidad, piezas FROM `numerixfw_dev`.`d_factura` WHERE n_factura = OLD.n_factura; 
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE; 
  IF NEW.anulada = 1 AND OLD.anulada = 0 THEN 
    OPEN cursoT; 
    read_loop: LOOP 
      FETCH cursoT INTO codP, cant, pieza; 
      IF done THEN LEAVE read_loop; END IF; 
      SET vServicio = (SELECT Servicio FROM `numerixfw_dev`.`productos` WHERE cod_producto = codP LIMIT 1); 
      IF vServicio = 0 THEN 
        IF OLD.deposito = 'PRINCIPAL' THEN 
          UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA + cant, piezas = piezas + pieza WHERE cod_producto = codP; 
        ELSEIF OLD.deposito = '1' THEN 
          UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 + cant, Dep01piezas = Dep01piezas + pieza WHERE cod_producto = codP; 
        ELSEIF OLD.deposito = '2' THEN 
          UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 + cant, Dep02piezas = Dep02piezas + pieza WHERE cod_producto = codP; 
        ELSEIF OLD.deposito = '3' THEN 
          UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 + cant, Dep03piezas = Dep03piezas + pieza WHERE cod_producto = codP; 
        ELSEIF OLD.deposito = '4' THEN 
          UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 + cant, Dep04piezas = Dep04piezas + pieza WHERE cod_producto = codP; 
        ELSEIF OLD.deposito = '5' THEN 
          UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 + cant, Dep05piezas = Dep05piezas + pieza WHERE cod_producto = codP; 
        END IF; 
      END IF; 
    END LOOP; 
    CLOSE cursoT; 
  END IF; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `factura_p`
--

DROP TABLE IF EXISTS `factura_p`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `factura_p` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `N_Factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Hora` time DEFAULT NULL,
  `Ced_Cliente` varchar(17) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nom_Cliente` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Direccion` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Telefono` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha_Factura` date DEFAULT NULL,
  `N_Caja` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Vendedor` varchar(5) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nota_despacho` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total` double(15,2) DEFAULT NULL,
  `Tipo_Factura` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Orden_Compra` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nota_entrega` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `N_Factura` (`N_Factura`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `factura_pagos`
--

DROP TABLE IF EXISTS `factura_pagos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `factura_pagos` (
  `id_pago` int(11) NOT NULL AUTO_INCREMENT,
  `num_documento` varchar(20) NOT NULL,
  `procedencia` varchar(20) NOT NULL,
  `forma_pago` varchar(50) NOT NULL,
  `monto` decimal(12,2) NOT NULL DEFAULT '0.00',
  `monto_origen` decimal(12,2) NOT NULL DEFAULT '0.00',
  `monto_igtf` decimal(12,2) NOT NULL DEFAULT '0.00',
  `es_divisa` tinyint(1) DEFAULT '0',
  `referencia` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_pago`),
  KEY `idx_documento_origen` (`num_documento`,`procedencia`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `factura_r`
--

DROP TABLE IF EXISTS `factura_r`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `factura_r` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `n_factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_factura` date DEFAULT NULL,
  `cod_vendedor` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ced_cliente` varchar(17) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_cliente` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Caja` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fcompuesto`
--

DROP TABLE IF EXISTS `fcompuesto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fcompuesto` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `n_factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cod_producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cod_p1` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT '0.000',
  `costo` double(15,2) DEFAULT '0.00',
  `costoD` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `n_factura` (`n_factura`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `grupo_utilidad`
--

DROP TABLE IF EXISTS `grupo_utilidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `grupo_utilidad` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Cod_Grupo` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nombre_Grupo` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nivel_Acceso` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `Cod_Grupo` (`Cod_Grupo`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `grupos`
--

DROP TABLE IF EXISTS `grupos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `grupos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Cod_Grupo` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nom_Grupo` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Descuento` double(15,2) DEFAULT NULL,
  `Descuento1` double(15,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Cod_Grupo` (`Cod_Grupo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `historico_d`
--

DROP TABLE IF EXISTS `historico_d`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `historico_d` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Fecha` date DEFAULT NULL,
  `dolar` double(15,2) DEFAULT NULL,
  `usuario` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fecha` (`Fecha`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `iniciar_caja`
--

DROP TABLE IF EXISTS `iniciar_caja`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `iniciar_caja` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `N_Caja` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Letra_Caja` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Recibo` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Abono_Apartado` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Abono_Factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Habilitado` bit(1) DEFAULT NULL,
  `Cod_Almacen` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Apartado` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Devoluc_Art` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nota_de_Credito` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `abierto` bit(1) DEFAULT NULL,
  `N_Control` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Tam_Factura` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Factura_Prov` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Tipo_Impresora` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `forma_factura` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Marca_Impresora` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `impresora_factura` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ImpF_Com` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Visor` bit(1) DEFAULT NULL,
  `Vis_Com` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `precio` bit(1) DEFAULT NULL,
  `serial_1` bit(1) DEFAULT NULL,
  `usa_letra` bit(1) DEFAULT NULL,
  `OrdenSalida` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notae` bit(1) DEFAULT NULL,
  `OrdenC` bit(1) DEFAULT NULL,
  `descuento` bit(1) DEFAULT NULL,
  `Cantidad` bit(1) DEFAULT NULL,
  `serial_Fiscal` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Codigo_Imp` bit(1) DEFAULT NULL,
  `Devolucion` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha_A` date DEFAULT NULL,
  `ArchivoF` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ArchivoND` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `BusquedaCli` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Item` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Ayuda_Producto` bit(1) DEFAULT NULL,
  `Existecia` bit(1) DEFAULT NULL,
  `Vendedor` bit(1) DEFAULT NULL,
  `zeta` bit(1) DEFAULT NULL,
  `cheque` double(15,2) DEFAULT NULL,
  `Serial` bit(1) DEFAULT NULL,
  `Limpiar_1` bit(1) DEFAULT NULL,
  `Cierre` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Guardar_F` bit(1) DEFAULT NULL,
  `balanza` bit(1) DEFAULT NULL,
  `balaCom` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `imp_cocina` bit(1) DEFAULT NULL,
  `deposito` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `version` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo_f` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `moneda` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `imprimirEn` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Imp_comanda` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo_comanda` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `control_comanda` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `comanda` bit(1) DEFAULT NULL,
  `Perso` bit(1) DEFAULT NULL,
  `Suma_Total` double(15,2) DEFAULT NULL,
  `M_Exit` bit(1) DEFAULT NULL,
  `Entero` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Rev_Imp` bit(1) DEFAULT NULL,
  `Decimales` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cod_balanza` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `digito_balanza` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `posicion_balanza` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `output_balanza` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `factura_rest` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT '1',
  `ArchivoNC` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Precio_V` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `Mayor` int(11) DEFAULT '0',
  `impBar` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contable` bit(1) DEFAULT b'0',
  `AplicaIgtf` bit(1) DEFAULT b'0',
  PRIMARY KEY (`id`),
  KEY `N_Caja` (`N_Caja`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `internos`
--

DROP TABLE IF EXISTS `internos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `internos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `hora` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `usuario` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `anulado` bit(1) DEFAULT NULL,
  `deposito` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uso` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `autorizado` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `recibido` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ced_cliente` varchar(17) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_cliente` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `numero` (`numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `invent_p`
--

DROP TABLE IF EXISTS `invent_p`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `invent_p` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Fecha` date DEFAULT NULL,
  `Existencia` double(15,3) DEFAULT NULL,
  `ajuste` double(15,3) DEFAULT NULL,
  `piezas` int(11) DEFAULT NULL,
  `Diferencia` double(15,3) DEFAULT NULL,
  `costo` double(15,2) DEFAULT NULL,
  `Numero` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_producto` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deposito` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ajustePiezas` int(11) DEFAULT '0',
  `diferenciaPiezas` int(11) DEFAULT '0',
  `Usuario` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT 'ADMIN',
  PRIMARY KEY (`id`),
  KEY `Numero` (`Numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`admin`@`localhost`*/ /*!50003 TRIGGER `numerixfw_dev`.`inventInc` BEFORE INSERT ON `numerixfw_dev`.`invent_p` 
FOR EACH ROW 
BEGIN 
  DECLARE vServicio BIT; 
  DECLARE vDeposito VARCHAR(20); 
  SET vServicio = (SELECT Servicio FROM `numerixfw_dev`.`productos` WHERE cod_producto = NEW.cod_producto LIMIT 1); 
  IF vServicio = 0 THEN 
    SET vDeposito = NEW.deposito; 
    IF vDeposito = 'PRINCIPAL' THEN 
      UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = NEW.ajuste, PIEZAS = NEW.ajustePIEZAS, Acumulado_Entrada = NEW.ajuste WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '1' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep01 = NEW.ajuste, Dep01PIEZAS = NEW.ajustePIEZAS, Acumulado_Entrada = NEW.ajuste WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '2' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep02 = NEW.ajuste, Dep02PIEZAS = NEW.ajustePIEZAS, Acumulado_Entrada = NEW.ajuste WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '3' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep03 = NEW.ajuste, Dep03PIEZAS = NEW.ajustePIEZAS, Acumulado_Entrada = NEW.ajuste WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '4' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep04 = NEW.ajuste, Dep04PIEZAS = NEW.ajustePIEZAS, Acumulado_Entrada = NEW.ajuste WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '5' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep05 = NEW.ajuste, Dep05PIEZAS = NEW.ajustePIEZAS, Acumulado_Entrada = NEW.ajuste WHERE cod_producto = NEW.cod_producto; 
    END IF; 
  END IF; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `islr`
--

DROP TABLE IF EXISTS `islr`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `islr` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codigo` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descripcion` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `base` double(15,2) DEFAULT NULL,
  `porcentaje` double(15,2) DEFAULT NULL,
  `literal` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sustraendo` bit(1) DEFAULT b'0',
  PRIMARY KEY (`id`),
  KEY `codigo` (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `libro_dev`
--

DROP TABLE IF EXISTS `libro_dev`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `libro_dev` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Cod_Prov` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nom_Prov` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha` date DEFAULT NULL,
  `Factura` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Control` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Total_Compra` double(15,2) DEFAULT NULL,
  `Exento` double(15,2) DEFAULT NULL,
  `Gravados` double(15,2) DEFAULT NULL,
  `Imponibles1` double(15,2) DEFAULT NULL,
  `Imponibles2` double(15,2) DEFAULT NULL,
  `Imponibles3` double(15,2) DEFAULT NULL,
  `Imponibles4` double(15,2) DEFAULT NULL,
  `Iva1` double(15,2) DEFAULT NULL,
  `Iva2` double(15,2) DEFAULT NULL,
  `Iva3` double(15,2) DEFAULT NULL,
  `Iva4` double(15,2) DEFAULT NULL,
  `Imp1` double(15,2) DEFAULT NULL,
  `Imp2` double(15,2) DEFAULT NULL,
  `Imp3` double(15,2) DEFAULT NULL,
  `Imp4` double(15,2) DEFAULT NULL,
  `Anos` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Mes` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `F_Afectada` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Retencion` bit(1) DEFAULT NULL,
  `Quincena` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Retenido_Iva` double(15,2) DEFAULT NULL,
  `N_retencion` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha_Iva` date DEFAULT NULL,
  `pagada` bit(1) NOT NULL DEFAULT b'0',
  `activa` bit(1) NOT NULL DEFAULT b'0',
  `fecha_pago` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `libro_nd`
--

DROP TABLE IF EXISTS `libro_nd`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `libro_nd` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Cod_Prov` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nom_Prov` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Factura` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `control` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `Total_Compra` double(15,2) DEFAULT '0.00',
  `Exento` double(15,2) DEFAULT '0.00',
  `Gravados` double(15,2) DEFAULT '0.00',
  `Imponibles1` double(15,2) DEFAULT '0.00',
  `Imponibles2` double(15,2) DEFAULT '0.00',
  `Imponibles3` double(15,2) DEFAULT '0.00',
  `Imponibles4` double(15,2) DEFAULT '0.00',
  `Iva1` double(15,2) DEFAULT '0.00',
  `Iva2` double(15,2) DEFAULT '0.00',
  `Iva3` double(15,2) DEFAULT '0.00',
  `Iva4` double(15,2) DEFAULT '0.00',
  `Imp1` double(15,2) DEFAULT '0.00',
  `Imp2` double(15,2) DEFAULT '0.00',
  `Imp3` double(15,2) DEFAULT '0.00',
  `Imp4` double(15,2) DEFAULT '0.00',
  `Anos` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Mes` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `F_Afectada` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Retencion` bit(1) DEFAULT b'0',
  `Quincena` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Retenido_Iva` double(15,2) DEFAULT '0.00',
  `N_retencion` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha_Iva` date DEFAULT NULL,
  `fecha_pago` date DEFAULT NULL,
  `pagada` bit(1) DEFAULT b'0',
  `activa` bit(1) DEFAULT b'0',
  PRIMARY KEY (`id`),
  KEY `Factura` (`Factura`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mantenimiento`
--

DROP TABLE IF EXISTS `mantenimiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mantenimiento` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Iva` double(15,2) DEFAULT NULL,
  `Iva_Reducido` double(15,2) DEFAULT NULL,
  `Iva_Lujo` double(15,2) DEFAULT NULL,
  `dollar` double(15,2) DEFAULT NULL,
  `Entrada` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Salida` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Devolucion` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CuentXPagar` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Despacho` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Nota_Serv` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CuentXcobrar` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Envio` varchar(8) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha_Promo1` date DEFAULT NULL,
  `Fecha_Promo2` date DEFAULT NULL,
  `N_Egreso` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Clave_Sup1` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Clave_Sup2` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Promocion_T` smallint(5) DEFAULT NULL,
  `Presupuesto` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Descuento` double(15,2) DEFAULT NULL,
  `Descuento1` double(15,2) DEFAULT NULL,
  `Desc_Venta` double(15,2) DEFAULT NULL,
  `Desc_Venta1` double(15,2) DEFAULT NULL,
  `Tener_A` bit(1) DEFAULT NULL,
  `Salida_F` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Ensamblaje` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ide1` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Pedido` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_FP` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Descargo` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Reclamos` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Imp_Descargo` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Imp_Traslado` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Imp_Ajuste` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Imp_Reclamos` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Precio_V` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notadespacho` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ServicioT` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Cliente` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Deposito` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Tipo_P` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Internet` bit(1) DEFAULT NULL,
  `Retener_Iva` bit(1) DEFAULT NULL,
  `Numero_Iva` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Numero_Islr` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Unidad_Tibutaria` double(15,2) DEFAULT NULL,
  `Iva_E` bit(1) DEFAULT NULL,
  `Buscar_x_Caja` bit(1) DEFAULT NULL,
  `Usa_99` bit(1) DEFAULT NULL,
  `monto_maximo` double(15,2) DEFAULT NULL,
  `iva_A` double(15,2) DEFAULT NULL,
  `Aplicar_ivae` bit(1) DEFAULT NULL,
  `control_Comanda` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `interno` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ConversionCo` bit(1) DEFAULT NULL,
  `ConversionC` bit(1) DEFAULT NULL,
  `ConversionB` bit(1) DEFAULT NULL,
  `ConversionA` bit(1) DEFAULT NULL,
  `Accesorio_s` varchar(5) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cambio_Iva` bit(1) DEFAULT NULL,
  `procesar` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `produccion` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `comisiones` bit(1) DEFAULT NULL,
  `n_comision` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pvpiva` bit(1) DEFAULT b'0',
  `compuesto` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `igtf` double(15,2) DEFAULT '0.00',
  `aplicarIgtf` bit(1) DEFAULT b'0',
  `conversionM` bit(1) DEFAULT b'0',
  `colores` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT '&HE0E0E0',
  `dolarPrivado` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `marca`
--

DROP TABLE IF EXISTS `marca`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `marca` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Codigo_Marca` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nombre_Marca` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Descuento_Marca` double(15,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Codigo_Marca` (`Codigo_Marca`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `menu_p`
--

DROP TABLE IF EXISTS `menu_p`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu_p` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Login` longblob NOT NULL,
  `codigo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Abierto` bit(1) DEFAULT b'0',
  PRIMARY KEY (`id`),
  KEY `Codigo` (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=327 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `metodos_pago`
--

DROP TABLE IF EXISTS `metodos_pago`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `metodos_pago` (
  `id_metodo` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `es_divisa` tinyint(1) DEFAULT '0',
  `requiere_referencia` tinyint(1) DEFAULT '0',
  `activo` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_metodo`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `nc_compuesto_detalles`
--

DROP TABLE IF EXISTS `nc_compuesto_detalles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nc_compuesto_detalles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `n_factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cod_producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_producto` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT '0.000',
  `monto` double(15,2) DEFAULT '0.00',
  `costo` double(15,2) DEFAULT '0.00',
  `iva` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `numero` (`numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`admin`@`localhost`*/ /*!50003 TRIGGER `numerixfw_dev`.`compuestoNcInc` BEFORE INSERT ON `numerixfw_dev`.`nc_compuesto_detalles` 
FOR EACH ROW 
BEGIN 
  DECLARE vServicio BIT; 
  DECLARE vDeposito VARCHAR(20); 
  SET vServicio = (SELECT Servicio FROM `numerixfw_dev`.`productos` WHERE cod_producto = NEW.cod_producto LIMIT 1); 
  IF vServicio = 0 THEN 
    SET vDeposito = (SELECT deposito FROM `numerixfw_dev`.`nc_compuestos` WHERE N_Factura = NEW.N_Factura LIMIT 1); 
    IF vDeposito = 'PRINCIPAL' THEN 
      UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA + NEW.cantidad, Acumulado_Salida = Acumulado_Salida - NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '1' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 + NEW.cantidad, Acumulado_Salida = Acumulado_Salida - NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '2' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 + NEW.cantidad, Acumulado_Salida = Acumulado_Salida - NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '3' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 + NEW.cantidad, Acumulado_Salida = Acumulado_Salida - NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '4' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 + NEW.cantidad, Acumulado_Salida = Acumulado_Salida - NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '5' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 + NEW.cantidad, Acumulado_Salida = Acumulado_Salida - NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    END IF; 
  END IF; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `nc_compuestos`
--

DROP TABLE IF EXISTS `nc_compuestos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nc_compuestos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `n_factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cod_producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_producto` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT '0.000',
  `monto` double(15,2) DEFAULT '0.00',
  `costo` double(15,2) DEFAULT '0.00',
  `iva` double(15,2) DEFAULT '0.00',
  `moneda` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deposito` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cotiza_Dolar` double(15,2) DEFAULT '0.00',
  `anulada` bit(1) DEFAULT b'0',
  PRIMARY KEY (`id`),
  KEY `numero` (`numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`admin`@`localhost`*/ /*!50003 TRIGGER `numerixfw_dev`.`compuestoNcAnularInc` AFTER UPDATE ON `numerixfw_dev`.`nc_compuestos` 
FOR EACH ROW 
BEGIN 
  DECLARE vServicio BIT; 
  DECLARE done INT DEFAULT FALSE; 
  DECLARE codP VARCHAR(20); 
  DECLARE cant DOUBLE(15,3); 
  DECLARE cursoT CURSOR FOR SELECT cod_producto, cantidad FROM `numerixfw_dev`.`nc_compuesto_detalles` WHERE numero = OLD.numero; 
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE; 
  IF NEW.anulada = 1 AND OLD.anulada = 0 THEN 
    OPEN cursoT; 
    read_loop: LOOP 
      FETCH cursoT INTO codP, cant; 
      IF done THEN LEAVE read_loop; END IF; 
      SET vServicio = (SELECT Servicio FROM `numerixfw_dev`.`productos` WHERE cod_producto = codP LIMIT 1); 
      IF vServicio = 0 THEN 
        IF OLD.deposito = 'PRINCIPAL' THEN 
          UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA - cant, Acumulado_Salida = Acumulado_Salida + cant WHERE cod_producto = codP; 
        ELSEIF OLD.deposito = '1' THEN 
          UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 - cant, Acumulado_Salida = Acumulado_Salida + cant WHERE cod_producto = codP; 
        ELSEIF OLD.deposito = '2' THEN 
          UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 - cant, Acumulado_Salida = Acumulado_Salida + cant WHERE cod_producto = codP; 
        ELSEIF OLD.deposito = '3' THEN 
          UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 - cant, Acumulado_Salida = Acumulado_Salida + cant WHERE cod_producto = codP; 
        ELSEIF OLD.deposito = '4' THEN 
          UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 - cant, Acumulado_Salida = Acumulado_Salida + cant WHERE cod_producto = codP; 
        ELSEIF OLD.deposito = '5' THEN 
          UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 - cant, Acumulado_Salida = Acumulado_Salida + cant WHERE cod_producto = codP; 
        END IF; 
      END IF; 
    END LOOP; 
    CLOSE cursoT; 
  END IF; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `nom_traslado`
--

DROP TABLE IF EXISTS `nom_traslado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nom_traslado` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Codigo` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nombre` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Numero` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Numero` (`Numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `nota_de_credito`
--

DROP TABLE IF EXISTS `nota_de_credito`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nota_de_credito` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `N_Nota` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ced_cliente` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_cliente` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha` date DEFAULT NULL,
  `Caja` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `anulada` bit(1) DEFAULT NULL,
  `estado` tinyint(4) NOT NULL DEFAULT '0',
  `autorizado_por` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descuento` double(15,2) DEFAULT NULL,
  `Iva` double(15,2) DEFAULT NULL,
  `Cod_Vendedor` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pagada_vendedor` bit(1) DEFAULT NULL,
  `abierto` bit(1) DEFAULT NULL,
  `Usuario` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Hora` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Control` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total` double(15,2) DEFAULT NULL,
  `Base_ivaG` double(15,2) DEFAULT NULL,
  `Base_ivaR` double(15,2) DEFAULT NULL,
  `Base_L` double(15,2) DEFAULT NULL,
  `Iva_G` double(15,2) DEFAULT NULL,
  `Iva_R` double(15,2) DEFAULT NULL,
  `Iva_L` double(15,2) DEFAULT NULL,
  `IvaR` double(15,2) DEFAULT NULL,
  `IvaL` double(15,2) DEFAULT NULL,
  `Exento` double(15,2) DEFAULT NULL,
  `Deposito` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `serial_impresora` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `moneda` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `libroMA` varchar(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `retencionMonto` double(15,2) DEFAULT NULL,
  `porcentajeRet` double(15,2) DEFAULT NULL,
  `numeroRet` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pagada_supervisor` bit(1) DEFAULT b'0',
  `N_Nota_Fiscal` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `retiro_Apartado` bit(1) DEFAULT b'0',
  `igtf` double(15,2) DEFAULT '0.00',
  `porcentaje_igtf` double(15,2) DEFAULT '3.00',
  PRIMARY KEY (`id`),
  KEY `N_Nota` (`N_Nota`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`admin`@`localhost`*/ /*!50003 TRIGGER `numerixfw_dev`.`notaCreditoAnularInc` AFTER UPDATE ON `numerixfw_dev`.`nota_de_credito` 
FOR EACH ROW 
BEGIN 
  DECLARE vServicio BIT; 
  DECLARE done INT DEFAULT FALSE; 
  DECLARE codP VARCHAR(20); 
  DECLARE cant DOUBLE(15,3); 
  DECLARE pieza INT(11); 
  DECLARE cursoT CURSOR FOR SELECT cod_producto, cantidad, piezas FROM `numerixfw_dev`.`d_nota_de_credito` WHERE N_nota = OLD.N_nota; 
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE; 
  IF NEW.anulada = 1 AND OLD.anulada = 0 THEN 
    OPEN cursoT; 
    read_loop: LOOP 
      FETCH cursoT INTO codP, cant, pieza; 
      IF done THEN LEAVE read_loop; END IF; 
      SET vServicio = (SELECT Servicio FROM `numerixfw_dev`.`productos` WHERE cod_producto = codP LIMIT 1); 
      IF vServicio = 0 THEN 
        IF OLD.deposito = 'PRINCIPAL' THEN 
          UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA - cant, piezas = piezas - pieza, Acumulado_Salida = Acumulado_Salida + cant WHERE cod_producto = codP; 
        ELSEIF OLD.deposito = '1' THEN 
          UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 - cant, Dep01piezas = Dep01piezas - pieza, Acumulado_Salida = Acumulado_Salida + cant WHERE cod_producto = codP; 
        ELSEIF OLD.deposito = '2' THEN 
          UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 - cant, Dep02piezas = Dep02piezas - pieza, Acumulado_Salida = Acumulado_Salida + cant WHERE cod_producto = codP; 
        ELSEIF OLD.deposito = '3' THEN 
          UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 - cant, Dep03piezas = Dep03piezas - pieza, Acumulado_Salida = Acumulado_Salida + cant WHERE cod_producto = codP; 
        ELSEIF OLD.deposito = '4' THEN 
          UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 - cant, Dep04piezas = Dep04piezas - pieza, Acumulado_Salida = Acumulado_Salida + cant WHERE cod_producto = codP; 
        ELSEIF OLD.deposito = '5' THEN 
          UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 - cant, Dep05piezas = Dep05piezas - pieza, Acumulado_Salida = Acumulado_Salida + cant WHERE cod_producto = codP; 
        END IF; 
      END IF; 
    END LOOP; 
    CLOSE cursoT; 
  END IF; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `nota_devolucion`
--

DROP TABLE IF EXISTS `nota_devolucion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nota_devolucion` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Numero_Documento` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha` date DEFAULT NULL,
  `Cod_Prov` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nom_Prov` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Activa` bit(1) DEFAULT NULL,
  `total` double(15,2) DEFAULT NULL,
  `Base_G` double(15,2) DEFAULT NULL,
  `Base_R` double(15,2) DEFAULT NULL,
  `Base_L` double(15,2) DEFAULT NULL,
  `Iva_G` double(15,2) DEFAULT NULL,
  `Iva_R` double(15,2) DEFAULT NULL,
  `Iva_L` double(15,2) DEFAULT NULL,
  `IvaG` double(15,2) DEFAULT NULL,
  `IvaR` double(15,2) DEFAULT NULL,
  `IvaL` double(15,2) DEFAULT NULL,
  `Exento` double(15,2) DEFAULT NULL,
  `Fecha_Pago` date DEFAULT NULL,
  `Pagada` bit(1) DEFAULT NULL,
  `usuario` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deposito` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Numero_Documento` (`Numero_Documento`,`Cod_Prov`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `notadespacho`
--

DROP TABLE IF EXISTS `notadespacho`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `notadespacho` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Nota` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha` date DEFAULT NULL,
  `hora` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `anulado` bit(1) DEFAULT NULL,
  `facturada` bit(1) DEFAULT NULL,
  `Ced_Cliente` varchar(17) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nom_Cliente` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Usuario` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `autorizado` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Responsable` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `iva` double(15,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Nota` (`Nota`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `numero`
--

DROP TABLE IF EXISTS `numero`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `numero` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codigo` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Numero` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `codigototal` varchar(24) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deposito` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'PRINCIPAL',
  `apartado` double(15,3) DEFAULT '0.000',
  PRIMARY KEY (`id`),
  KEY `codigo` (`codigo`,`Numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pago_vendedores`
--

DROP TABLE IF EXISTS `pago_vendedores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pago_vendedores` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `cod_vendedor` varchar(5) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_vendedor` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CI_Vendedor` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_comision` double(15,2) DEFAULT NULL,
  `usuario` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `numero` (`numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pedido`
--

DROP TABLE IF EXISTS `pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pedido` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `N_Documento` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Prov` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha_Documento` date DEFAULT NULL,
  `Tipo_Documento` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha_Llegada` date DEFAULT NULL,
  `Cancelada` bit(1) DEFAULT NULL,
  `Fecha_cancelacion` date DEFAULT NULL,
  `iva` double(15,2) DEFAULT NULL,
  `Usuario` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Realizado` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Observaciones` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Procesado` bit(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `N_Documento` (`N_Documento`,`Cod_Prov`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `presupuesto`
--

DROP TABLE IF EXISTS `presupuesto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `presupuesto` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Presupuesto` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha` date DEFAULT NULL,
  `Observacion` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Realizado` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cliente` varchar(17) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Tipo` bit(1) DEFAULT NULL,
  `nom_cliente` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono_cliente` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `precio` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ivag` double(15,2) DEFAULT '0.00',
  `ivar` double(15,2) DEFAULT '0.00',
  `ival` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `Presupuesto` (`Presupuesto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `procesar`
--

DROP TABLE IF EXISTS `procesar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `procesar` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `hora` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `usuario` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deposito` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cod_producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_producto` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `piezas` int(11) DEFAULT NULL,
  `costo` double(15,2) DEFAULT NULL,
  `merma` double(15,2) DEFAULT NULL,
  `iva` double(15,2) DEFAULT NULL,
  `anulado` bit(1) DEFAULT b'0',
  PRIMARY KEY (`Id`),
  KEY `numero` (`numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`admin`@`localhost`*/ /*!50003 TRIGGER `numerixfw_dev`.`procesarInc` BEFORE INSERT ON `numerixfw_dev`.`procesar` 
FOR EACH ROW 
BEGIN 
  DECLARE vServicio BIT; 
  SET vServicio = (SELECT Servicio FROM `numerixfw_dev`.`productos` WHERE cod_producto = NEW.cod_producto LIMIT 1); 
  IF vServicio = 0 THEN 
    IF NEW.deposito = 'PRINCIPAL' THEN 
      UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF NEW.deposito = '1' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF NEW.deposito = '2' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF NEW.deposito = '3' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF NEW.deposito = '4' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF NEW.deposito = '5' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    END IF; 
  END IF; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `produccion`
--

DROP TABLE IF EXISTS `produccion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `produccion` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Numero` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha` date DEFAULT NULL,
  `hora` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Realizado` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cod_producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_producto` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `piezas` int(11) DEFAULT NULL,
  `costo` double(15,2) DEFAULT NULL,
  `iva` double(15,2) DEFAULT NULL,
  `merma` double(15,2) DEFAULT NULL,
  `anulado` bit(1) DEFAULT b'0',
  `deposito` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Numero` (`Numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`admin`@`localhost`*/ /*!50003 TRIGGER `numerixfw_dev`.`produccionInc` BEFORE INSERT ON `numerixfw_dev`.`produccion` 
FOR EACH ROW 
BEGIN 
  DECLARE vServicio BIT; 
  SET vServicio = (SELECT Servicio FROM `numerixfw_dev`.`productos` WHERE cod_producto = NEW.cod_producto LIMIT 1); 
  IF vServicio = 0 THEN 
    IF NEW.deposito = 'PRINCIPAL' THEN 
      UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA + NEW.cantidad, Acumulado_Entrada = Acumulado_Entrada + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF NEW.deposito = '1' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 + NEW.cantidad, Acumulado_Entrada = Acumulado_Entrada + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF NEW.deposito = '2' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 + NEW.cantidad, Acumulado_Entrada = Acumulado_Entrada + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF NEW.deposito = '3' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 + NEW.cantidad, Acumulado_Entrada = Acumulado_Entrada + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF NEW.deposito = '4' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 + NEW.cantidad, Acumulado_Entrada = Acumulado_Entrada + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF NEW.deposito = '5' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 + NEW.cantidad, Acumulado_Entrada = Acumulado_Entrada + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    END IF; 
  END IF; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `productos`
--

DROP TABLE IF EXISTS `productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `productos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nom_Producto` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Modelo` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Referencia` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Unidad` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Precio_A` double(15,2) DEFAULT NULL,
  `Precio_B` double(15,2) DEFAULT NULL,
  `Precio_C` double(15,2) DEFAULT NULL,
  `Precio_Oferta` double(15,2) DEFAULT NULL,
  `P_Dollar` double(15,2) DEFAULT NULL,
  `Dolar` bit(1) DEFAULT NULL,
  `Fecha_Precio` date DEFAULT NULL,
  `Maximo` int(10) DEFAULT NULL,
  `Minimo` int(10) DEFAULT NULL,
  `Impuesto1` bit(1) DEFAULT NULL,
  `Impuesto2` bit(1) DEFAULT NULL,
  `Impuesto3` bit(1) DEFAULT NULL,
  `Garantia` smallint(5) DEFAULT NULL,
  `Promocion` smallint(5) DEFAULT NULL,
  `C_Al_Dolar` bit(1) DEFAULT NULL,
  `Fecha_PNul_Venta` date DEFAULT NULL,
  `Fecha_Ult_Venta` date DEFAULT NULL,
  `N_Fac_Ult_Venta` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Fac_PNul_Venta` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha_PromoF` date DEFAULT NULL,
  `Fecha_PromoI` date DEFAULT NULL,
  `Dar_Des` bit(1) DEFAULT b'0',
  `Serial` bit(1) DEFAULT b'0',
  `Dir_Garantia` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Compuesto` bit(1) DEFAULT b'0',
  `Ver` bit(1) DEFAULT b'0',
  `Peso` bit(1) DEFAULT b'0',
  `Nivel_P` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nivel` bit(1) DEFAULT b'0',
  `Grupo_Venta` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Extra` bit(1) NOT NULL DEFAULT b'0',
  `Marca` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Grupo` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Numero` bit(1) NOT NULL DEFAULT b'0',
  `Servicio` bit(1) NOT NULL DEFAULT b'0',
  `Apartado` double(15,3) DEFAULT NULL,
  `cantidads` bit(1) NOT NULL DEFAULT b'0',
  `precios` bit(1) NOT NULL DEFAULT b'0',
  `cod_Retencio` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Retencion` double(15,2) DEFAULT NULL,
  `Islr` bit(1) NOT NULL DEFAULT b'0',
  `imagen` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ivas` int(11) DEFAULT '0',
  `termino` bit(1) DEFAULT NULL,
  `contorno` bit(1) DEFAULT NULL,
  `balanza` bit(1) DEFAULT b'0',
  `usuario` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `porcentajeVend` double(15,2) DEFAULT NULL,
  `porcentajeSupv` double(15,2) DEFAULT NULL,
  `dolar2` double(15,2) DEFAULT '0.00',
  `usa_balanza` bit(1) DEFAULT b'0',
  `impCocina` bit(1) DEFAULT b'0',
  `impBar` bit(1) DEFAULT b'0',
  `cocina` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `P_dollar2` double(15,2) DEFAULT '0.00',
  `P_dollar3` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `Cod_Producto` (`Cod_Producto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `proveedor`
--

DROP TABLE IF EXISTS `proveedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `proveedor` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Cod_Prov` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nom_Prov` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `direccion_prov` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Rif_Prov` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nit_Prov` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Telefono_Prov` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Ciudad_Prov` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Estado_Prov` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Pais_Prov` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Contacto_Prov` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Celular_Prov` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Banco` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Cuenta` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `baseRIva` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Cod_Prov` (`Cod_Prov`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `recetas`
--

DROP TABLE IF EXISTS `recetas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `recetas` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `cod_producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `codigo_materia_prima` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `reclamos`
--

DROP TABLE IF EXISTS `reclamos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `reclamos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `N_Documento` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Prov` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_prov` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha_Documento` date DEFAULT NULL,
  `Realizado` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Observaciones` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `iva` double(15,2) DEFAULT NULL,
  `N_compra` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Usuario` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `N_Documento` (`N_Documento`,`Cod_Prov`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ret_islr`
--

DROP TABLE IF EXISTS `ret_islr`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ret_islr` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `recibo` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `a1` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `cod_prov` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_prov` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rif` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `usuario` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_compra` double(15,2) DEFAULT '0.00',
  `total_base` double(15,2) DEFAULT '0.00',
  `total_retenido` double(15,2) DEFAULT '0.00',
  `anulado` bit(1) DEFAULT b'0',
  `numero_control` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `concepto` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `codigo` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `monto_factura` double(15,2) DEFAULT '0.00',
  `monto_base` double(15,2) DEFAULT '0.00',
  `monto_ret` double(15,2) DEFAULT '0.00',
  `porcentaje` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `recibo` (`recibo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `retencion_cliente`
--

DROP TABLE IF EXISTS `retencion_cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `retencion_cliente` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ced_cliente` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_cliente` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `montoR` double(15,2) DEFAULT NULL,
  `factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `porcentaje` double(15,2) DEFAULT NULL,
  `monto_Iva` double(15,2) DEFAULT NULL,
  `caja` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `numero` (`numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `retenciones`
--

DROP TABLE IF EXISTS `retenciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `retenciones` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `N_Ret` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha` date DEFAULT NULL,
  `Periodo_AÃ±o` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Periodo_Mes` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Rif` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Anulado` bit(1) DEFAULT NULL,
  `Cod_Prov` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nom_Prov` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Periodo_Q` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Comprobante` varchar(18) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `porcentaje` double(15,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `N_Ret` (`N_Ret`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `rrislr`
--

DROP TABLE IF EXISTS `rrislr`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rrislr` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Nrislr` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Documento` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Control` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Prov` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nom_Prov` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha_Compra` date DEFAULT NULL,
  `Fecha_Ret` date DEFAULT NULL,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Articulo` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `base` double(15,2) DEFAULT NULL,
  `Mrislr` double(15,2) DEFAULT NULL,
  `porcentaje` double(15,2) DEFAULT NULL,
  `periodo` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Anulado` bit(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `salida_a`
--

DROP TABLE IF EXISTS `salida_a`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `salida_a` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Numero_Documento` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha` date DEFAULT NULL,
  `iva` double(15,2) DEFAULT NULL,
  `Motivo` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Activa` bit(1) DEFAULT NULL,
  `Deposito` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total` double(15,2) DEFAULT NULL,
  `usuario` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Numero_Documento` (`Numero_Documento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `salida_a_detalle`
--

DROP TABLE IF EXISTS `salida_a_detalle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `salida_a_detalle` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Numero_Documento` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_producto` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `piezas` int(11) DEFAULT NULL,
  `costo` double(15,2) DEFAULT NULL,
  `d_iva` double(15,2) DEFAULT NULL,
  `exitAnterior` double(15,3) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Numero_Documento` (`Numero_Documento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`admin`@`localhost`*/ /*!50003 TRIGGER `numerixfw_dev`.`ajusteSalidaInc` BEFORE INSERT ON `numerixfw_dev`.`salida_a_detalle` 
FOR EACH ROW 
BEGIN 
  DECLARE vServicio BIT; 
  DECLARE vDeposito VARCHAR(20); 
  SET vServicio = (SELECT Servicio FROM `numerixfw_dev`.`productos` WHERE cod_producto = NEW.cod_producto LIMIT 1); 
  IF vServicio = 0 THEN 
    SET vDeposito = (SELECT deposito FROM `numerixfw_dev`.`salida_a` WHERE Numero_Documento = NEW.Numero_Documento LIMIT 1); 
    IF vDeposito = 'PRINCIPAL' THEN 
      UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA - NEW.cantidad, PIEZAS = PIEZAS - NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '1' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 - NEW.cantidad, Dep01PIEZAS = Dep01PIEZAS - NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '2' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 - NEW.cantidad, Dep02PIEZAS = Dep02PIEZAS - NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '3' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 - NEW.cantidad, Dep03PIEZAS = Dep03PIEZAS - NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '4' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 - NEW.cantidad, Dep04PIEZAS = Dep04PIEZAS - NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '5' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 - NEW.cantidad, Dep05PIEZAS = Dep05PIEZAS - NEW.PIEZAS, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    END IF; 
  END IF; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `salida_f`
--

DROP TABLE IF EXISTS `salida_f`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `salida_f` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Presupuesto` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha` date DEFAULT NULL,
  `Observacion` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Realizado` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cliente` varchar(17) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_cliente` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Presupuesto` (`Presupuesto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `seriales`
--

DROP TABLE IF EXISTS `seriales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `seriales` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Serial` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Factura_Venta` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Utilizado` bit(1) DEFAULT NULL,
  `Fecha_compra` date DEFAULT NULL,
  `Fecha_Venta` date DEFAULT NULL,
  `Cod_Prov` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `N_Factura_Compra` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observacion` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Serial` (`Serial`),
  KEY `Cod_Producto` (`Cod_Producto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `servicio_t`
--

DROP TABLE IF EXISTS `servicio_t`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `servicio_t` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Numero` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ced_cliente` varchar(17) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_cliente` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reparado` bit(1) DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `fecha_Reparada` date DEFAULT NULL,
  `cable` bit(1) DEFAULT NULL,
  `manual` bit(1) DEFAULT NULL,
  `caja` bit(1) DEFAULT NULL,
  `transformador` bit(1) DEFAULT NULL,
  `serial` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `falla_cliente` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `falla_tecnico` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cd` bit(1) DEFAULT NULL,
  `monto` double(15,2) DEFAULT NULL,
  `abono` double(15,2) DEFAULT NULL,
  `producto` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cod_marca` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entregado` bit(1) DEFAULT NULL,
  `Descripcion` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Repuestos` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Forro` bit(1) DEFAULT NULL,
  `Facturado` bit(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Numero` (`Numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `subgrupo`
--

DROP TABLE IF EXISTS `subgrupo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `subgrupo` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codigo` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descripcion` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descuento` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `codigo` (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `t_factura`
--

DROP TABLE IF EXISTS `t_factura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `t_factura` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `N_Factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Articulo` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seriales` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Numero` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `monto` double(15,2) DEFAULT NULL,
  `d_iva` double(15,2) DEFAULT NULL,
  `Garantia` double(15,3) DEFAULT NULL,
  `Descuento` double(15,3) DEFAULT NULL,
  `linea` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `piezas` double DEFAULT '0',
  `deposito` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `N_Factura` (`N_Factura`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `t_oferta`
--

DROP TABLE IF EXISTS `t_oferta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `t_oferta` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cod_producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `o_cantidad1` double(15,3) DEFAULT '0.000',
  `o_cantidad2` double(15,3) DEFAULT '0.000',
  `o_precio` double(15,2) DEFAULT '0.00',
  `o_precioD` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `cod_producto` (`cod_producto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tbl_botones`
--

DROP TABLE IF EXISTS `tbl_botones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tbl_botones` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `titulo` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `menu` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `submenu` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cod_producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `indice` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `esmenu` bit(1) NOT NULL,
  `essubmenu` bit(1) NOT NULL,
  `picture` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `colortext` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `departamento` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cod_producto` (`cod_producto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `temporal`
--

DROP TABLE IF EXISTS `temporal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `temporal` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `N_Documento` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Prov` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Costo_Producto` double(15,2) DEFAULT NULL,
  `Cantidad_Producto` double(15,3) DEFAULT NULL,
  `piezas` int(11) DEFAULT NULL,
  `D_Iva` double(15,2) DEFAULT NULL,
  `Margen1` double(15,2) DEFAULT NULL,
  `Margen2` double(15,2) DEFAULT NULL,
  `Margen3` double(15,2) DEFAULT NULL,
  `Margen4` double(15,2) DEFAULT NULL,
  `PVP_Venta` double(15,2) DEFAULT NULL,
  `Numero` double DEFAULT NULL,
  `final` double(15,2) DEFAULT NULL,
  `oferta` double(15,2) DEFAULT NULL,
  `precio3` double(15,2) DEFAULT NULL,
  `Nom_Producto` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `costoD` double(15,2) DEFAULT NULL,
  `pvpdolar` double(15,2) DEFAULT NULL,
  `fecha` date DEFAULT '2020-11-18',
  `n_control` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cotiza_dolar` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `N_Documento` (`N_Documento`),
  KEY `N_Documento_2` (`N_Documento`,`Cod_Prov`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `temporal_numero`
--

DROP TABLE IF EXISTS `temporal_numero`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `temporal_numero` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Documento` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Prov` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Numero` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `Motivo` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Documento` (`Documento`,`Cod_Prov`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `temporal_serial`
--

DROP TABLE IF EXISTS `temporal_serial`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `temporal_serial` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Documento` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Prov` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cod_Producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Serial` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Motivo` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Documento` (`Documento`,`Cod_Prov`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `traspaso`
--

DROP TABLE IF EXISTS `traspaso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `traspaso` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Traspaso` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha` date DEFAULT NULL,
  `Codigo` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Numero` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT NULL,
  `precio_A` double(15,2) DEFAULT NULL,
  `Enviado` bit(1) DEFAULT NULL,
  `Codigo_emp` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Empresa` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Traspaso` (`Traspaso`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `utilidad`
--

DROP TABLE IF EXISTS `utilidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `utilidad` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Clave` longblob,
  `Cod_Grupo` varchar(5) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Habilitado` bit(1) DEFAULT b'0',
  `Login` longblob,
  `Usuario` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `campo1` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `permitir` longblob,
  `deposito` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `vales`
--

DROP TABLE IF EXISTS `vales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `vales` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cedula` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nombre` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_vale` date DEFAULT NULL,
  `factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `monto` double(15,2) DEFAULT '0.00',
  `serial` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `codigo` longtext COLLATE utf8mb4_unicode_ci,
  `fecha_salida` date DEFAULT NULL,
  `factura_salida` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pagada` bit(1) DEFAULT b'0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `vendedores`
--

DROP TABLE IF EXISTS `vendedores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `vendedores` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Cod_Vendedor` varchar(5) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CI_Vendedor` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Nom_Vendedor` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cargo` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Fecha_Ingreso` date DEFAULT NULL,
  `Comi30` double(15,2) DEFAULT NULL,
  `Comi60` double(15,2) DEFAULT NULL,
  `Comi90` double(15,2) DEFAULT NULL,
  `clave` longblob,
  `diac1` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `diac2` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `diac3` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supervisor` bit(1) DEFAULT b'0',
  `comision` bit(1) DEFAULT b'0',
  PRIMARY KEY (`id`),
  KEY `Cod_Vendedor` (`Cod_Vendedor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `venta_compuesto_detalles`
--

DROP TABLE IF EXISTS `venta_compuesto_detalles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `venta_compuesto_detalles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `n_factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cod_producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_producto` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT '0.000',
  `monto` double(15,2) DEFAULT '0.00',
  `costo` double(15,2) DEFAULT '0.00',
  `iva` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `numero` (`numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`admin`@`localhost`*/ /*!50003 TRIGGER `numerixfw_dev`.`compuestoInc` BEFORE INSERT ON `numerixfw_dev`.`venta_compuesto_detalles` 
FOR EACH ROW 
BEGIN 
  DECLARE vServicio BIT; 
  DECLARE vDeposito VARCHAR(20); 
  SET vServicio = (SELECT Servicio FROM `numerixfw_dev`.`productos` WHERE cod_producto = NEW.cod_producto LIMIT 1); 
  IF vServicio = 0 THEN 
    SET vDeposito = (SELECT deposito FROM `numerixfw_dev`.`venta_compuestos` WHERE N_Factura = NEW.N_Factura LIMIT 1); 
    IF vDeposito = 'PRINCIPAL' THEN 
      UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '1' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '2' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '3' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '4' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    ELSEIF vDeposito = '5' THEN 
      UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 - NEW.cantidad, Acumulado_Salida = Acumulado_Salida + NEW.cantidad WHERE cod_producto = NEW.cod_producto; 
    END IF; 
  END IF; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `venta_compuestos`
--

DROP TABLE IF EXISTS `venta_compuestos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `venta_compuestos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `n_factura` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cod_producto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_producto` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `cantidad` double(15,3) DEFAULT '0.000',
  `monto` double(15,2) DEFAULT '0.00',
  `costo` double(15,2) DEFAULT '0.00',
  `iva` double(15,2) DEFAULT '0.00',
  `moneda` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deposito` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Cotiza_Dolar` double(15,2) DEFAULT '0.00',
  `anulada` bit(1) DEFAULT b'0',
  PRIMARY KEY (`id`),
  KEY `numero` (`numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`admin`@`localhost`*/ /*!50003 TRIGGER `numerixfw_dev`.`compuestoAnularInc` AFTER UPDATE ON `numerixfw_dev`.`venta_compuestos` 
FOR EACH ROW 
BEGIN 
  DECLARE vServicio BIT; 
  DECLARE done INT DEFAULT FALSE; 
  DECLARE codP VARCHAR(20); 
  DECLARE cant DOUBLE(15,3); 
  DECLARE cursoT CURSOR FOR SELECT cod_producto, cantidad FROM `numerixfw_dev`.`venta_compuesto_detalles` WHERE numero = OLD.numero; 
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE; 
  IF NEW.anulada = 1 AND OLD.anulada = 0 THEN 
    OPEN cursoT; 
    read_loop: LOOP 
      FETCH cursoT INTO codP, cant; 
      IF done THEN LEAVE read_loop; END IF; 
      SET vServicio = (SELECT Servicio FROM `numerixfw_dev`.`productos` WHERE cod_producto = codP LIMIT 1); 
      IF vServicio = 0 THEN 
        IF OLD.deposito = 'PRINCIPAL' THEN 
          UPDATE `numerixfw_dev`.`costo` SET EXISTENCIA = EXISTENCIA + cant, Acumulado_Salida = Acumulado_Salida - cant WHERE cod_producto = codP; 
        ELSEIF OLD.deposito = '1' THEN 
          UPDATE `numerixfw_dev`.`costo` SET Dep01 = Dep01 + cant, Acumulado_Salida = Acumulado_Salida - cant WHERE cod_producto = codP; 
        ELSEIF OLD.deposito = '2' THEN 
          UPDATE `numerixfw_dev`.`costo` SET Dep02 = Dep02 + cant, Acumulado_Salida = Acumulado_Salida - cant WHERE cod_producto = codP; 
        ELSEIF OLD.deposito = '3' THEN 
          UPDATE `numerixfw_dev`.`costo` SET Dep03 = Dep03 + cant, Acumulado_Salida = Acumulado_Salida - cant WHERE cod_producto = codP; 
        ELSEIF OLD.deposito = '4' THEN 
          UPDATE `numerixfw_dev`.`costo` SET Dep04 = Dep04 + cant, Acumulado_Salida = Acumulado_Salida - cant WHERE cod_producto = codP; 
        ELSEIF OLD.deposito = '5' THEN 
          UPDATE `numerixfw_dev`.`costo` SET Dep05 = Dep05 + cant, Acumulado_Salida = Acumulado_Salida - cant WHERE cod_producto = codP; 
        END IF; 
      END IF; 
    END LOOP; 
    CLOSE cursoT; 
  END IF; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `zinformes`
--

DROP TABLE IF EXISTS `zinformes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `zinformes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Numero_z` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `caja` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Usuario` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_venta` double(15,2) DEFAULT NULL,
  `baseg` double(15,2) DEFAULT NULL,
  `ivag` double(15,2) DEFAULT NULL,
  `baser` double(15,2) DEFAULT NULL,
  `ivar` double(15,2) DEFAULT NULL,
  `exento` double(15,2) DEFAULT NULL,
  `bncg` double(15,2) DEFAULT NULL,
  `incg` double(15,2) DEFAULT NULL,
  `bncr` double(15,2) DEFAULT NULL,
  `incr` double(15,2) DEFAULT NULL,
  `ncexento` double(15,2) DEFAULT NULL,
  `pfactura` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ufactura` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pnotac` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unotac` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `iva_g` double(15,2) DEFAULT NULL,
  `iva_r` double(15,2) DEFAULT NULL,
  `iva_l` double(15,2) DEFAULT NULL,
  `basel` double(15,2) DEFAULT NULL,
  `ival` double(15,2) DEFAULT NULL,
  `bncl` double(15,2) DEFAULT NULL,
  `incl` double(15,2) DEFAULT NULL,
  `iva_a` double(15,2) DEFAULT NULL,
  `basea` double(15,2) DEFAULT NULL,
  `ivaa` double(15,2) DEFAULT NULL,
  `bnca` double(15,2) DEFAULT NULL,
  `inca` double(15,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `Numero_z` (`Numero_z`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping routines for database 'numerixfw_dev'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-08-21 17:44:52
