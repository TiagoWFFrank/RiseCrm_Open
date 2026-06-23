-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: rise_crm
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `rise_activity_logs`
--

DROP TABLE IF EXISTS `rise_activity_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_activity_logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `created_at` datetime NOT NULL,
  `created_by` int(11) NOT NULL,
  `action` enum('created','updated','deleted','bitbucket_notification_received','github_notification_received') NOT NULL,
  `log_type` varchar(30) NOT NULL,
  `log_type_title` mediumtext NOT NULL,
  `log_type_id` int(11) NOT NULL DEFAULT 0,
  `changes` mediumtext DEFAULT NULL,
  `log_for` varchar(30) NOT NULL DEFAULT '0',
  `log_for_id` int(11) NOT NULL DEFAULT 0,
  `log_for2` varchar(30) DEFAULT NULL,
  `log_for_id2` int(11) DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `log_for` (`log_for`,`log_for_id`),
  KEY `log_for2` (`log_for2`,`log_for_id2`),
  KEY `log_type` (`log_type`,`log_type_id`),
  KEY `created_by` (`created_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_activity_logs`
--

LOCK TABLES `rise_activity_logs` WRITE;
/*!40000 ALTER TABLE `rise_activity_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_activity_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_announcements`
--

DROP TABLE IF EXISTS `rise_announcements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_announcements` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `description` mediumtext NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `created_by` int(11) NOT NULL,
  `share_with` mediumtext DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `files` text NOT NULL,
  `read_by` mediumtext DEFAULT NULL,
  `deleted` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `created_by` (`created_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_announcements`
--

LOCK TABLES `rise_announcements` WRITE;
/*!40000 ALTER TABLE `rise_announcements` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_announcements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_article_helpful_status`
--

DROP TABLE IF EXISTS `rise_article_helpful_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_article_helpful_status` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `article_id` int(11) NOT NULL,
  `status` enum('yes','no') NOT NULL,
  `created_by` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_article_helpful_status`
--

LOCK TABLES `rise_article_helpful_status` WRITE;
/*!40000 ALTER TABLE `rise_article_helpful_status` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_article_helpful_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_attendance`
--

DROP TABLE IF EXISTS `rise_attendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_attendance` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `status` enum('incomplete','pending','approved','rejected','deleted') NOT NULL DEFAULT 'incomplete',
  `user_id` int(11) NOT NULL,
  `in_time` datetime NOT NULL,
  `out_time` datetime DEFAULT NULL,
  `checked_by` int(11) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `checked_at` datetime DEFAULT NULL,
  `reject_reason` text DEFAULT NULL,
  `deleted` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `checked_by` (`checked_by`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_attendance`
--

LOCK TABLES `rise_attendance` WRITE;
/*!40000 ALTER TABLE `rise_attendance` DISABLE KEYS */;
INSERT INTO `rise_attendance` VALUES (1,'pending',2,'2026-06-11 13:43:28','2026-06-11 13:43:41',NULL,'Pausa para almoço',NULL,NULL,0);
/*!40000 ALTER TABLE `rise_attendance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_automation_settings`
--

DROP TABLE IF EXISTS `rise_automation_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_automation_settings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `matching_type` enum('match_any','match_all') NOT NULL,
  `event_name` text NOT NULL,
  `conditions` text NOT NULL,
  `actions` text NOT NULL,
  `related_to` varchar(255) NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_automation_settings`
--

LOCK TABLES `rise_automation_settings` WRITE;
/*!40000 ALTER TABLE `rise_automation_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_automation_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_checklist_groups`
--

DROP TABLE IF EXISTS `rise_checklist_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_checklist_groups` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `checklists` mediumtext NOT NULL,
  `deleted` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_checklist_groups`
--

LOCK TABLES `rise_checklist_groups` WRITE;
/*!40000 ALTER TABLE `rise_checklist_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_checklist_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_checklist_items`
--

DROP TABLE IF EXISTS `rise_checklist_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_checklist_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `is_checked` int(11) NOT NULL DEFAULT 0,
  `task_id` int(11) NOT NULL DEFAULT 0,
  `sort` double NOT NULL DEFAULT 1,
  `deleted` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_checklist_items`
--

LOCK TABLES `rise_checklist_items` WRITE;
/*!40000 ALTER TABLE `rise_checklist_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_checklist_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_checklist_template`
--

DROP TABLE IF EXISTS `rise_checklist_template`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_checklist_template` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_checklist_template`
--

LOCK TABLES `rise_checklist_template` WRITE;
/*!40000 ALTER TABLE `rise_checklist_template` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_checklist_template` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_ci_sessions`
--

DROP TABLE IF EXISTS `rise_ci_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_ci_sessions` (
  `id` varchar(128) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `data` blob NOT NULL,
  KEY `ci_sessions_timestamp` (`timestamp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_ci_sessions`
--

LOCK TABLES `rise_ci_sessions` WRITE;
/*!40000 ALTER TABLE `rise_ci_sessions` DISABLE KEYS */;
INSERT INTO `rise_ci_sessions` VALUES ('ci_session:5f0a6ecb3c7302333b612af65f22a792','::1','2026-06-19 18:37:55','__ci_last_regenerate|i:1781894275;_ci_previous_url|s:51:\"http://localhost/rise/index.php/grupo_donato/people\";user_id|s:1:\"1\";'),('ci_session:a9b66c65f7ee778d92467e72eb8561d9','::1','2026-06-19 19:04:55','__ci_last_regenerate|i:1781895895;_ci_previous_url|s:50:\"http://localhost/rise/index.php/grupo_donato/audit\";user_id|s:1:\"1\";'),('ci_session:e79d92d0c3cfdd2aa05152a5874b50b9','::1','2026-06-19 18:37:55','__ci_last_regenerate|i:1781894275;'),('ci_session:4935bc1e222b8ef7d7221e639c62f5b8','::1','2026-06-19 18:37:57','__ci_last_regenerate|i:1781894277;'),('ci_session:744601a9fd0ce3d1fb50f68e6af37550','::1','2026-06-19 18:37:58','__ci_last_regenerate|i:1781894278;'),('ci_session:5f6d9d23bb86f3a137f24d7744a9174a','::1','2026-06-19 18:37:59','__ci_last_regenerate|i:1781894279;'),('ci_session:55432291ee0df2e2fdf465ddfe8dd69b','::1','2026-06-19 18:38:01','__ci_last_regenerate|i:1781894281;'),('ci_session:92be762ce45ec635f13aff49cf68b64b','::1','2026-06-19 18:38:03','__ci_last_regenerate|i:1781894283;'),('ci_session:e5b5a8832f8471e7e8cd336f017186da','::1','2026-06-19 18:38:04','__ci_last_regenerate|i:1781894284;'),('ci_session:ca1e0d1b8d5e3c2a8078c8f84f205b3a','::1','2026-06-19 18:38:05','__ci_last_regenerate|i:1781894285;'),('ci_session:f029a679ca99b19520bf8367bca5c7c7','::1','2026-06-19 18:38:07','__ci_last_regenerate|i:1781894287;'),('ci_session:53c603bf3cc5e7a0b3fda9243703864c','::1','2026-06-19 20:25:47','__ci_last_regenerate|i:1781895895;_ci_previous_url|s:61:\"http://localhost/rise/index.php/grupo_donato/settings/general\";user_id|s:1:\"1\";'),('ci_session:4fd9ea348d49588602024500f60f8f70','::1','2026-06-19 19:04:55','__ci_last_regenerate|i:1781895895;');
/*!40000 ALTER TABLE `rise_ci_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_client_groups`
--

DROP TABLE IF EXISTS `rise_client_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_client_groups` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_client_groups`
--

LOCK TABLES `rise_client_groups` WRITE;
/*!40000 ALTER TABLE `rise_client_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_client_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_client_wallet`
--

DROP TABLE IF EXISTS `rise_client_wallet`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_client_wallet` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `amount` double NOT NULL,
  `payment_date` date NOT NULL,
  `note` text DEFAULT NULL,
  `client_id` int(11) NOT NULL,
  `created_by` int(11) DEFAULT 1,
  `created_at` datetime DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_client_wallet`
--

LOCK TABLES `rise_client_wallet` WRITE;
/*!40000 ALTER TABLE `rise_client_wallet` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_client_wallet` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_clients`
--

DROP TABLE IF EXISTS `rise_clients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_clients` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `company_name` varchar(150) NOT NULL,
  `type` enum('organization','person') NOT NULL DEFAULT 'organization',
  `address` text DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `state` varchar(50) DEFAULT NULL,
  `zip` varchar(50) DEFAULT NULL,
  `country` varchar(50) DEFAULT NULL,
  `created_date` datetime DEFAULT NULL,
  `website` text DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `currency_symbol` varchar(20) DEFAULT NULL,
  `starred_by` mediumtext NOT NULL,
  `group_ids` text NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `is_lead` tinyint(1) NOT NULL DEFAULT 0,
  `lead_status_id` int(11) NOT NULL,
  `owner_id` int(11) NOT NULL,
  `created_by` int(11) NOT NULL,
  `sort` int(11) NOT NULL DEFAULT 0,
  `lead_source_id` int(11) NOT NULL,
  `last_lead_status` text NOT NULL,
  `client_migration_date` date DEFAULT NULL,
  `vat_number` text DEFAULT NULL,
  `gst_number` text DEFAULT NULL,
  `stripe_customer_id` text NOT NULL,
  `stripe_card_ending_digit` int(11) NOT NULL,
  `currency` varchar(3) DEFAULT NULL,
  `disable_online_payment` tinyint(1) NOT NULL DEFAULT 0,
  `labels` text DEFAULT NULL,
  `managers` text NOT NULL,
  PRIMARY KEY (`id`),
  KEY `owner_id` (`owner_id`),
  KEY `created_by` (`created_by`),
  KEY `lead_source_id` (`lead_source_id`),
  KEY `is_lead` (`is_lead`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_clients`
--

LOCK TABLES `rise_clients` WRITE;
/*!40000 ALTER TABLE `rise_clients` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_clients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_company`
--

DROP TABLE IF EXISTS `rise_company`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_company` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` text NOT NULL,
  `address` text NOT NULL,
  `phone` text NOT NULL,
  `email` text NOT NULL,
  `website` text NOT NULL,
  `vat_number` text NOT NULL,
  `gst_number` text NOT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `logo` mediumtext NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_company`
--

LOCK TABLES `rise_company` WRITE;
/*!40000 ALTER TABLE `rise_company` DISABLE KEYS */;
INSERT INTO `rise_company` VALUES (1,'Company Name','','','','','','',1,'',0);
/*!40000 ALTER TABLE `rise_company` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_contract_items`
--

DROP TABLE IF EXISTS `rise_contract_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_contract_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `description` text DEFAULT NULL,
  `quantity` double NOT NULL,
  `unit_type` varchar(20) NOT NULL DEFAULT '',
  `rate` double NOT NULL,
  `total` double NOT NULL,
  `sort` int(11) NOT NULL DEFAULT 0,
  `contract_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_contract_items`
--

LOCK TABLES `rise_contract_items` WRITE;
/*!40000 ALTER TABLE `rise_contract_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_contract_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_contract_templates`
--

DROP TABLE IF EXISTS `rise_contract_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_contract_templates` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(50) NOT NULL,
  `template` mediumtext DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_contract_templates`
--

LOCK TABLES `rise_contract_templates` WRITE;
/*!40000 ALTER TABLE `rise_contract_templates` DISABLE KEYS */;
INSERT INTO `rise_contract_templates` VALUES (1,'Template 3.7','<p>&nbsp;</p>\r\n<table class=\"table\" style=\"background-color: #3d3d3d; color: #ffffff; width: 100%;\">\r\n<tbody>\r\n<tr>\r\n<td style=\"text-align: center; width: 100%;\">\r\n<p>&nbsp;</p>\r\n<p>&nbsp;</p>\r\n<p>&nbsp;</p>\r\n<p>&nbsp;</p>\r\n<p>&nbsp;</p>\r\n<p>&nbsp;</p>\r\n<div><span style=\"font-size: 40px;\"><strong>{CONTRACT_TITLE}</strong></span></div>\r\n<p>&nbsp;</p>\r\n<p>&nbsp;</p>\r\n<p>&nbsp;</p>\r\n<p>&nbsp;</p>\r\n<p>&nbsp;</p>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<p style=\"text-align: justify;\">&nbsp;</p>\r\n<p style=\"text-align: justify;\">This contract states the terms and conditions that shall govern the contractual agreement between {COMPANY_NAME} (the Service Provider) and {CONTRACT_TO_COMPANY_NAME} (the Client) who agrees to be bound by the terms of the contract.</p>\r\n<table style=\"margin-top: 0px; margin-bottom: 10px; width: 100%;\">\r\n<tbody>\r\n<tr>\r\n<td style=\"padding: 0px; width: 100%;\">\r\n<div style=\"margin-top: 20px;\">\r\n<div style=\"text-align: center;\">\r\n<div style=\"font-size: 30px;\">{CONTRACT_ID}</div>\r\n<table style=\"margin-top: 10px; width: 100%;\">\r\n<tbody>\r\n<tr>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">\r\n<div style=\"border-bottom: 5px solid #ff9800;\">&nbsp;</div>\r\n</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</div>\r\n</div>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<div>Contract Date: {CONTRACT_DATE}<br>Expiry Date: {CONTRACT_EXPIRY_DATE}</div>\r\n<table style=\"width: 100%; padding-top: 30px; margin-top: 0px;\">\r\n<tbody>\r\n<tr>\r\n<td style=\"width: 50%; padding-left: 0; padding-right: 10px;\">\r\n<p>Client</p>\r\n{CONTRACT_TO_INFO}</td>\r\n<td style=\"width: 50%; padding-left: 10px;\">\r\n<p>Service Provider</p>\r\n{COMPANY_INFO}</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<p>&nbsp;</p>\r\n<table style=\"margin-top: 0px; margin-bottom: 10px; width: 100%;\">\r\n<tbody>\r\n<tr>\r\n<td style=\"padding: 0px; width: 100%;\">\r\n<div style=\"margin-top: 20px;\">\r\n<div style=\"text-align: center;\">\r\n<div style=\"font-size: 30px;\">Service Details</div>\r\n<table style=\"margin-top: 10px; width: 100%;\">\r\n<tbody>\r\n<tr>\r\n<td style=\"width: 14.4239%;\">&nbsp;</td>\r\n<td style=\"width: 14.4239%;\">&nbsp;</td>\r\n<td style=\"width: 14.4239%;\">&nbsp;</td>\r\n<td style=\"width: 14.4239%;\">\r\n<div style=\"border-bottom: 5px solid #ff9800;\">&nbsp;</div>\r\n</td>\r\n<td style=\"width: 14.4239%;\">&nbsp;</td>\r\n<td style=\"width: 14.4239%;\">&nbsp;</td>\r\n<td style=\"width: 12.8504%;\">&nbsp;</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</div>\r\n</div>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<p style=\"text-align: justify;\">The specific scope, timeline, and any additional requirements related to the services shall be detailed in a separate document or statement of work, which shall form an integral part of this contract.</p>\r\n<p>&nbsp;</p>\r\n<p>{CONTRACT_ITEMS}</p>\r\n<p>&nbsp;</p>\r\n<p>&nbsp;</p>\r\n<p>&nbsp;</p>\r\n<p>&nbsp;</p>\r\n<p>&nbsp;</p>\r\n<table style=\"margin-top: 0px; margin-bottom: 10px; width: 100%;\">\r\n<tbody>\r\n<tr>\r\n<td style=\"padding: 0px; width: 100%;\">\r\n<div style=\"margin-top: 20px;\">\r\n<div style=\"text-align: center;\">\r\n<div style=\"font-size: 30px;\">1. Service Policy</div>\r\n<table style=\"margin-top: 10px; width: 100%;\">\r\n<tbody>\r\n<tr>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">\r\n<div style=\"border-bottom: 5px solid #ff9800;\">&nbsp;</div>\r\n</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</div>\r\n</div>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<p style=\"text-align: justify;\">The Service Policy outlines the terms and conditions governing the provision of services by Service Provider to the Client. It encompasses guidelines regarding service delivery, quality standards, support mechanisms, and dispute resolution procedures. The Service Provider is committed to upholding the highest level of professionalism, responsiveness, and customer satisfaction in delivering the agreed upon services.</p>\r\n<p style=\"text-align: justify;\">&nbsp;</p>\r\n<p style=\"text-align: justify;\">Any deviations from the Service Policy shall be communicated promptly and resolved in a timely manner to ensure seamless collaboration and adherence to the mutual objectives outlined in the contract.</p>\r\n<p style=\"text-align: justify;\">&nbsp;</p>\r\n<p>&nbsp;</p>\r\n<table style=\"margin-top: 0px; margin-bottom: 10px; width: 100%;\">\r\n<tbody>\r\n<tr>\r\n<td style=\"padding: 0px; width: 100%;\">\r\n<div style=\"margin-top: 20px;\">\r\n<div style=\"text-align: center;\">\r\n<div style=\"font-size: 30px;\">2. Delivery</div>\r\n<table style=\"margin-top: 10px; width: 100%;\">\r\n<tbody>\r\n<tr>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">\r\n<div style=\"border-bottom: 5px solid #ff9800;\">&nbsp;</div>\r\n</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</div>\r\n</div>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<p style=\"text-align: justify;\">The Service Provider will commence delivery of services upon receipt of a signed contract and any necessary initial payments as specified. Delivery timelines and milestones will be outlined in the project schedule or statement of work provided to the Client. The Service Provider will make reasonable efforts to meet agreed-upon deadlines and milestones, keeping the Client informed of any delays or changes to the delivery schedule. Delivery methods may vary depending on the nature of the services and may include in-person meetings, electronic communication, or physical shipment of goods.</p>\r\n<p style=\"text-align: justify;\">&nbsp;</p>\r\n<p style=\"text-align: justify;\">Upon completion of the services, the Client will be provided with deliverables as outlined in the project scope or statement of work, with any necessary documentation or training materials included as specified.</p>\r\n<p style=\"text-align: justify;\">&nbsp;</p>\r\n<p>&nbsp;</p>\r\n<table style=\"margin-top: 0px; margin-bottom: 10px; width: 100%;\">\r\n<tbody>\r\n<tr>\r\n<td style=\"padding: 0px; width: 100%;\">\r\n<div style=\"margin-top: 20px;\">\r\n<div style=\"text-align: center;\">\r\n<div style=\"font-size: 30px;\">3. Intellectual property rights</div>\r\n<table style=\"margin-top: 10px; width: 100%;\">\r\n<tbody>\r\n<tr>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">\r\n<div style=\"border-bottom: 5px solid #ff9800;\">&nbsp;</div>\r\n</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</div>\r\n</div>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<p style=\"text-align: justify;\">All intellectual property rights, including but not limited to copyrights, patents, trademarks, and trade secrets, associated with the services provided under this contract shall remain the exclusive property of the originating party unless otherwise agreed upon in writing. The Service Provider retains ownership of any proprietary methodologies, technologies, or materials utilized in delivering the services, and the Client agrees not to reproduce, distribute, or disclose such intellectual property without prior written consent.</p>\r\n<p style=\"text-align: justify;\">&nbsp;</p>\r\n<p style=\"text-align: justify;\">Any intellectual property created or developed during the course of providing the services shall be jointly owned by both parties unless otherwise specified in a separate agreement. Any use or exploitation of intellectual property rights beyond the scope of this contract requires the express written consent of the owning party.</p>\r\n<p style=\"text-align: justify;\">&nbsp;</p>\r\n<p>&nbsp;</p>\r\n<table style=\"margin-top: 0px; margin-bottom: 10px; width: 100%;\">\r\n<tbody>\r\n<tr>\r\n<td style=\"padding: 0px; width: 100%;\">\r\n<div style=\"margin-top: 20px;\">\r\n<div style=\"text-align: center;\">\r\n<div style=\"font-size: 30px;\">4. Confidentiality</div>\r\n<table style=\"margin-top: 10px; width: 100%;\">\r\n<tbody>\r\n<tr>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">\r\n<div style=\"border-bottom: 5px solid #ff9800;\">&nbsp;</div>\r\n</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</div>\r\n</div>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<p style=\"text-align: justify;\">Both parties agree to maintain strict confidentiality regarding any proprietary or sensitive information disclosed during the course of this contract. This includes but is not limited to trade secrets, business strategies, financial information, and client data. The Service Provider shall take all necessary precautions to prevent unauthorized access or disclosure of confidential information and shall only share such information with authorized personnel directly involved in fulfilling the obligations of this contract.</p>\r\n<p style=\"text-align: justify;\">&nbsp;</p>\r\n<p style=\"text-align: justify;\">The Client agrees not to disclose any confidential information obtained from the Service Provider to any third parties without prior written consent. This confidentiality obligation shall survive the termination of this contract and continue indefinitely thereafter.</p>\r\n<p style=\"text-align: justify;\">&nbsp;</p>\r\n<p>&nbsp;</p>\r\n<table style=\"margin-top: 0px; margin-bottom: 10px; width: 100%;\">\r\n<tbody>\r\n<tr>\r\n<td style=\"padding: 0px; width: 100%;\">\r\n<div style=\"margin-top: 20px;\">\r\n<div style=\"text-align: center;\">\r\n<div style=\"font-size: 30px;\">5. Support</div>\r\n<table style=\"margin-top: 10px; width: 100%;\">\r\n<tbody>\r\n<tr>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">\r\n<div style=\"border-bottom: 5px solid #ff9800;\">&nbsp;</div>\r\n</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n<td style=\"width: 14.5125%;\">&nbsp;</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</div>\r\n</div>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<p style=\"text-align: justify;\">The Service Provider agrees to provide reasonable support and assistance to the Client during the term of this contract. Support may include but is not limited to troubleshooting, technical assistance, and guidance related to the services provided. The Service Provider will make commercially reasonable efforts to respond promptly to inquiries and requests for support from the Client, within the parameters specified in the service level agreement (SLA) or support agreement. Support will be provided during normal business hours unless otherwise agreed upon. Any additional support beyond the scope outlined in this contract may be subject to additional fees or terms as mutually agreed upon by both parties.</p>\r\n<p style=\"text-align: justify;\">&nbsp;</p>\r\n<p style=\"text-align: justify;\">{CONTRACT_NOTE}</p>',0);
/*!40000 ALTER TABLE `rise_contract_templates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_contracts`
--

DROP TABLE IF EXISTS `rise_contracts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_contracts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `client_id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `contract_date` date NOT NULL,
  `valid_until` date NOT NULL,
  `note` mediumtext DEFAULT NULL,
  `last_email_sent_date` date DEFAULT NULL,
  `status` enum('draft','sent','accepted','declined') NOT NULL DEFAULT 'draft',
  `tax_id` int(11) NOT NULL DEFAULT 0,
  `tax_id2` int(11) NOT NULL DEFAULT 0,
  `discount_type` enum('before_tax','after_tax') NOT NULL,
  `discount_amount` double NOT NULL,
  `discount_amount_type` enum('percentage','fixed_amount') NOT NULL,
  `content` mediumtext NOT NULL,
  `public_key` varchar(10) NOT NULL,
  `accepted_by` int(11) NOT NULL DEFAULT 0,
  `staff_signed_by` int(11) NOT NULL DEFAULT 0,
  `meta_data` text NOT NULL,
  `files` mediumtext NOT NULL,
  `company_id` int(11) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_contracts`
--

LOCK TABLES `rise_contracts` WRITE;
/*!40000 ALTER TABLE `rise_contracts` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_contracts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_custom_field_values`
--

DROP TABLE IF EXISTS `rise_custom_field_values`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_custom_field_values` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `related_to_type` varchar(50) NOT NULL,
  `related_to_id` int(11) NOT NULL,
  `custom_field_id` int(11) NOT NULL,
  `value` longtext NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `related_to_type` (`related_to_type`),
  KEY `related_to_id` (`related_to_id`),
  KEY `custom_field_id` (`custom_field_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_custom_field_values`
--

LOCK TABLES `rise_custom_field_values` WRITE;
/*!40000 ALTER TABLE `rise_custom_field_values` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_custom_field_values` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_custom_fields`
--

DROP TABLE IF EXISTS `rise_custom_fields`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_custom_fields` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `title_language_key` text NOT NULL,
  `placeholder_language_key` text NOT NULL,
  `show_in_embedded_form` tinyint(4) NOT NULL DEFAULT 0,
  `placeholder` text NOT NULL,
  `template_variable_name` text DEFAULT NULL,
  `options` mediumtext NOT NULL,
  `field_type` varchar(50) NOT NULL,
  `related_to` varchar(50) NOT NULL,
  `sort` int(11) NOT NULL,
  `required` tinyint(1) NOT NULL DEFAULT 0,
  `add_filter` tinyint(1) NOT NULL DEFAULT 0,
  `show_in_table` tinyint(1) NOT NULL DEFAULT 0,
  `show_in_invoice` tinyint(1) NOT NULL DEFAULT 0,
  `show_in_estimate` tinyint(1) NOT NULL DEFAULT 0,
  `show_in_contract` tinyint(1) NOT NULL DEFAULT 0,
  `show_in_order` tinyint(1) NOT NULL DEFAULT 0,
  `show_in_proposal` tinyint(1) NOT NULL DEFAULT 0,
  `visible_to_admins_only` tinyint(1) NOT NULL DEFAULT 0,
  `hide_from_clients` tinyint(1) NOT NULL DEFAULT 0,
  `disable_editing_by_clients` tinyint(1) NOT NULL DEFAULT 0,
  `show_on_kanban_card` tinyint(1) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `show_in_subscription` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `related_to` (`related_to`),
  KEY `field_type` (`field_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_custom_fields`
--

LOCK TABLES `rise_custom_fields` WRITE;
/*!40000 ALTER TABLE `rise_custom_fields` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_custom_fields` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_custom_widgets`
--

DROP TABLE IF EXISTS `rise_custom_widgets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_custom_widgets` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `title` text DEFAULT NULL,
  `content` mediumtext DEFAULT NULL,
  `show_title` tinyint(1) NOT NULL DEFAULT 0,
  `show_border` tinyint(1) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_custom_widgets`
--

LOCK TABLES `rise_custom_widgets` WRITE;
/*!40000 ALTER TABLE `rise_custom_widgets` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_custom_widgets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_dashboards`
--

DROP TABLE IF EXISTS `rise_dashboards`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_dashboards` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `title` text DEFAULT NULL,
  `data` text DEFAULT NULL,
  `color` varchar(15) NOT NULL,
  `sort` int(11) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_dashboards`
--

LOCK TABLES `rise_dashboards` WRITE;
/*!40000 ALTER TABLE `rise_dashboards` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_dashboards` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_e_invoice_templates`
--

DROP TABLE IF EXISTS `rise_e_invoice_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_e_invoice_templates` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` tinytext NOT NULL,
  `template` mediumtext DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_e_invoice_templates`
--

LOCK TABLES `rise_e_invoice_templates` WRITE;
/*!40000 ALTER TABLE `rise_e_invoice_templates` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_e_invoice_templates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_email_templates`
--

DROP TABLE IF EXISTS `rise_email_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_email_templates` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `template_name` varchar(50) NOT NULL,
  `email_subject` text NOT NULL,
  `default_message` mediumtext NOT NULL,
  `custom_message` mediumtext DEFAULT NULL,
  `template_type` enum('default','custom') NOT NULL DEFAULT 'default',
  `language` varchar(50) NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_email_templates`
--

LOCK TABLES `rise_email_templates` WRITE;
/*!40000 ALTER TABLE `rise_email_templates` DISABLE KEYS */;
INSERT INTO `rise_email_templates` VALUES (1,'login_info','Login details','<div style=\"background-color: #eeeeef; padding: 50px 0; \"><div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\">  <h1>Login Details</h1></div><div style=\"padding: 20px; background-color: rgb(255, 255, 255);\">            <p style=\"color: rgb(85, 85, 85); font-size: 14px;\"> Hello {USER_FIRST_NAME} {USER_LAST_NAME},<br><br>An account has been created for you.</p>            <p style=\"color: rgb(85, 85, 85); font-size: 14px;\"> Please use the following info to login your dashboard:</p>            <hr>            <p style=\"color: rgb(85, 85, 85); font-size: 14px;\">Dashboard URL:&nbsp;<a href=\"{DASHBOARD_URL}\" target=\"_blank\">{DASHBOARD_URL}</a></p>            <p style=\"color: rgb(85, 85, 85); font-size: 14px;\"></p>            <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\">Email: {USER_LOGIN_EMAIL}</span><br></p>            <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\">Password:&nbsp;{USER_LOGIN_PASSWORD}</span></p>            <p style=\"color: rgb(85, 85, 85);\"><br></p>            <p style=\"color: rgb(85, 85, 85); font-size: 14px;\">{SIGNATURE}</p>        </div>    </div></div>','','default','',0),(2,'reset_password','Reset password','<div style=\"background-color: #eeeeef; padding: 50px 0; \"><div style=\"max-width:640px; margin:0 auto; \"><div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>Reset Password</h1>\n </div>\n <div style=\"padding: 20px; background-color: rgb(255, 255, 255); color:#555;\">                    <p style=\"font-size: 14px;\"> Hello {ACCOUNT_HOLDER_NAME},<br><br>A password reset request has been created for your account.&nbsp;</p>\n                    <p style=\"font-size: 14px;\"> To initiate the password reset process, please click on the following link:</p>\n                    <p style=\"font-size: 14px;\"><a href=\"{RESET_PASSWORD_URL}\" target=\"_blank\">Reset Password</a></p>\n                    <p style=\"font-size: 14px;\"></p>\n                    <p style=\"\"><span style=\"font-size: 14px; line-height: 20px;\"><br></span></p>\n<p style=\"\"><span style=\"font-size: 14px; line-height: 20px;\">If you\'ve received this mail in error, it\'s likely that another user entered your email address by mistake while trying to reset a password.</span><br></p>\n<p style=\"\"><span style=\"font-size: 14px; line-height: 20px;\">If you didn\'t initiate the request, you don\'t need to take any further action and can safely disregard this email.</span><br></p>\n<p style=\"font-size: 14px;\"><br></p>\n<p style=\"font-size: 14px;\">{SIGNATURE}</p>\n                </div>\n            </div>\n        </div>','','default','',0),(3,'team_member_invitation','You are invited','<div style=\"background-color: #eeeeef; padding: 50px 0; \"><div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>Account Invitation</h1>   </div>  <div style=\"padding: 20px; background-color: rgb(255, 255, 255);\">            <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\">Hello,</span><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><span style=\"font-weight: bold;\"><br></span></span></p>            <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><span style=\"font-weight: bold;\">{INVITATION_SENT_BY}</span> has sent you an invitation to join with a team.</span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><br></span></p>            <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{INVITATION_URL}\" target=\"_blank\">Accept this Invitation</a></span></p>            <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><br></span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\">If you don not want to accept this invitation, simply ignore this email.</span><br><br></p>            <p style=\"color: rgb(85, 85, 85); font-size: 14px;\">{SIGNATURE}</p>        </div>    </div></div>','','default','',0),(4,'send_invoice','New invoice','<div style=\"background-color: #eeeeef; padding: 50px 0;\">\n<div style=\"max-width: 640px; margin: 0 auto;\">\n<div style=\"color: #fff; text-align: center; background-color: #33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\">\n<h1>INVOICE</h1>\n<h3>&nbsp;{INVOICE_FULL_ID}</h3>\n</div>\n<div style=\"padding: 20px; background-color: #ffffff; font-size: 14px;\">\n<p>Hello {CONTACT_FIRST_NAME},</p>\n<p>Thank you for your business cooperation.</p>\n<p>Your invoice for the project {PROJECT_TITLE} has been generated and is attached here.</p>\n<p>&nbsp;</p>\n<p><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{INVOICE_URL}\" target=\"_blank\" rel=\"noopener\" aria-invalid=\"true\">Show Invoice</a></p>\n<p>&nbsp;</p>\n<p>Invoice balance due is {BALANCE_DUE}</p>\n<p>Please pay this invoice within {DUE_DATE}.&nbsp;</p>\n<p>&nbsp;</p>\n<p>{SIGNATURE}</p>\n</div>\n</div>\n</div>','','default','',0),(5,'signature','Signature','Powered By: <a href=\"https://fairsketch.com/\" target=\"_blank\">fairsketch </a>','','default','',0),(6,'client_contact_invitation','You are invited','<div style=\"background-color: #eeeeef; padding: 50px 0; \">    <div style=\"max-width:640px; margin:0 auto; \">  <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>Account Invitation</h1> </div> <div style=\"padding: 20px; background-color: rgb(255, 255, 255);\">            <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\">Hello,</span><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><span style=\"font-weight: bold;\"><br></span></span></p>            <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><span style=\"font-weight: bold;\">{INVITATION_SENT_BY}</span> has sent you an invitation to a client portal.</span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><br></span></p>            <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{INVITATION_URL}\" target=\"_blank\">Accept this Invitation</a></span></p>            <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><br></span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\">If you don not want to accept this invitation, simply ignore this email.</span><br><br></p>            <p style=\"color: rgb(85, 85, 85); font-size: 14px;\">{SIGNATURE}</p>        </div>    </div></div>','','default','',0),(7,'ticket_created','Ticket  #{TICKET_ID} - {TICKET_TITLE}','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>Ticket #{TICKET_ID} Opened</h1></div><div style=\"padding: 20px; background-color: rgb(255, 255, 255);\"><p style=\"\"><span style=\"line-height: 18.5714px; font-weight: bold;\">Title: {TICKET_TITLE}</span><span style=\"line-height: 18.5714px;\"><br></span></p><p style=\"\"><span style=\"line-height: 18.5714px;\">{TICKET_CONTENT}</span><br></p> <p style=\"\"><br></p> <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{TICKET_URL}\" target=\"_blank\">Show Ticket</a></span></p> <p style=\"\"><br></p><p style=\"\">Regards,</p><p style=\"\"><span style=\"line-height: 18.5714px;\">{USER_NAME}</span><br></p>   </div>  </div> </div>','','default','',0),(8,'ticket_commented','Ticket  #{TICKET_ID} - {TICKET_TITLE}','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>Ticket #{TICKET_ID} Replies</h1></div><div style=\"padding: 20px; background-color: rgb(255, 255, 255);\"><p style=\"\"><span style=\"line-height: 18.5714px; font-weight: bold;\">Title: {TICKET_TITLE}</span><span style=\"line-height: 18.5714px;\"><br></span></p><p style=\"\"><span style=\"line-height: 18.5714px;\">{TICKET_CONTENT}</span></p><p style=\"\"><span style=\"line-height: 18.5714px;\"><br></span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{TICKET_URL}\" target=\"_blank\">Show Ticket</a></span></p></div></div></div>','','default','',0),(9,'ticket_closed','Ticket  #{TICKET_ID} - {TICKET_TITLE}','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>Ticket #{TICKET_ID}</h1></div><div style=\"padding: 20px; background-color: rgb(255, 255, 255);\"><p style=\"\"><span style=\"line-height: 18.5714px;\">The Ticket #{TICKET_ID} has been closed by&nbsp;</span><span style=\"line-height: 18.5714px;\">{USER_NAME}</span></p> <p style=\"\"><br></p> <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{TICKET_URL}\" target=\"_blank\">Show Ticket</a></span></p>   </div>  </div> </div>','','default','',0),(10,'ticket_reopened','Ticket  #{TICKET_ID} - {TICKET_TITLE}','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>Ticket #{TICKET_ID}</h1></div><div style=\"padding: 20px; background-color: rgb(255, 255, 255);\"><p style=\"\"><span style=\"line-height: 18.5714px;\">The Ticket #{TICKET_ID} has been reopened by&nbsp;</span><span style=\"line-height: 18.5714px;\">{USER_NAME}</span></p><p style=\"\"><br></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{TICKET_URL}\" target=\"_blank\">Show Ticket</a></span></p>  </div> </div></div>','','default','',0),(11,'general_notification','{EVENT_TITLE}','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>{APP_TITLE}</h1></div><div style=\"padding: 20px; background-color: rgb(255, 255, 255);\"><p style=\"\"><span style=\"line-height: 18.5714px;\">{EVENT_TITLE}</span></p><p style=\"\"><span style=\"line-height: 18.5714px;\">{EVENT_DETAILS}</span></p><p style=\"\"><span style=\"line-height: 18.5714px;\"><br></span></p><p style=\"\"><span style=\"line-height: 18.5714px;\"></span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{NOTIFICATION_URL}\" target=\"_blank\">View Details</a></span></p>  </div> </div></div>','','default','',0),(12,'invoice_payment_confirmation','Payment received','<div style=\"background-color: #eeeeef; padding: 50px 0;\">\n<div style=\"max-width: 640px; margin: 0 auto;\">\n<div style=\"color: #fff; text-align: center; background-color: #33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\">\n<h1>Payment Confirmation</h1>\n</div>\n<div style=\"padding: 20px; background-color: #ffffff; font-size: 14px;\">\n<p>Hello,<br>We have received your payment of {PAYMENT_AMOUNT} for {INVOICE_FULL_ID} <br>Thank you for your business cooperation.</p>\n<p>&nbsp;</p>\n<p><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{INVOICE_URL}\" target=\"_blank\" rel=\"noopener\" aria-invalid=\"true\">View Invoice</a></p>\n<p>&nbsp;</p>\n<p>{SIGNATURE}</p>\n</div>\n</div>\n</div>','','default','',0),(13,'message_received','{SUBJECT}','<meta content=\"text/html; charset=utf-8\" http-equiv=\"Content-Type\"> <meta content=\"width=device-width, initial-scale=1.0\" name=\"viewport\"> <style type=\"text/css\"> #message-container p {margin: 10px 0;} #message-container h1, #message-container h2, #message-container h3, #message-container h4, #message-container h5, #message-container h6 { padding:10px; margin:0; } #message-container table td {border-collapse: collapse;} #message-container table { border-collapse:collapse; mso-table-lspace:0pt; mso-table-rspace:0pt; } #message-container a span{padding:10px 15px !important;} </style> <table id=\"message-container\" align=\"center\" border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#eee; margin:0; padding:0; width:100% !important; line-height: 100% !important; -webkit-text-size-adjust:100%; -ms-text-size-adjust:100%; margin:0; padding:0; font-family:Helvetica,Arial,sans-serif; color: #555;\"> <tbody> <tr> <td valign=\"top\"> <table align=\"center\" border=\"0\" cellpadding=\"0\" cellspacing=\"0\"> <tbody> <tr> <td height=\"50\" width=\"600\">&nbsp;</td> </tr> <tr> <td style=\"background-color:#33333e; padding:25px 15px 30px 15px; font-weight:bold; \" width=\"600\"><h2 style=\"color:#fff; text-align:center;\">{USER_NAME} sent you a message</h2></td> </tr> <tr> <td bgcolor=\"whitesmoke\" style=\"background:#fff; font-family:Helvetica,Arial,sans-serif\" valign=\"top\" width=\"600\"> <table align=\"center\" border=\"0\" cellpadding=\"0\" cellspacing=\"0\"> <tbody> <tr> <td height=\"10\" width=\"560\">&nbsp;</td> </tr> <tr> <td width=\"560\"><p><span style=\"background-color: transparent;\">{MESSAGE_CONTENT}</span></p> <p style=\"display:inline-block; padding: 10px 15px; background-color: #00b393;\"><a href=\"{MESSAGE_URL}\" style=\"text-decoration: none; color:#fff;\" target=\"_blank\">Reply Message</a></p> </td> </tr> <tr> <td height=\"10\" width=\"560\">&nbsp;</td> </tr> </tbody> </table> </td> </tr> <tr> <td height=\"60\" width=\"600\">&nbsp;</td> </tr> </tbody> </table> </td> </tr> </tbody> </table>','','default','',0),(14,'invoice_due_reminder_before_due_date','Invoice due reminder','<div style=\"background-color: #eeeeef; padding: 50px 0;\">\n<div style=\"max-width: 640px; margin: 0 auto;\">\n<div style=\"color: #fff; text-align: center; background-color: #33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\">\n<h1>Invoice Due Reminder</h1></div>\n<div style=\"padding: 20px; background-color: #ffffff; font-size: 14px;\">\n<p>Hello,<br>We would like to remind you that invoice {INVOICE_FULL_ID} is due on {DUE_DATE}. Please pay the invoice within due date.&nbsp;</p>\n<p><span>If you have already submitted the payment, please ignore this email.</span></p><p><span><br></span></p>\n<p><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{INVOICE_URL}\" target=\"_blank\" rel=\"noopener\" aria-invalid=\"true\">Show Invoice</a></p>\n<p>&nbsp;</p>\n<p>{SIGNATURE}</p>\n</div>\n</div>\n</div>','','default','',0),(15,'invoice_overdue_reminder','Invoice overdue reminder','<div style=\"background-color: #eeeeef; padding: 50px 0;\">\n<div style=\"max-width: 640px; margin: 0 auto;\">\n<div style=\"color: #fff; text-align: center; background-color: #33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\">\n<h1>Invoice Overdue Reminder</h1></div>\n<div style=\"padding: 20px; background-color: #ffffff; font-size: 14px;\">\n<p>Hello,<br>We would like to remind you that you have an unpaid invoice {INVOICE_FULL_ID}. We kindly request you to pay the invoice as soon as possible.&nbsp;</p>\n<p><span>If you have already submitted the payment, please ignore this email.</span></p><p><span><br></span></p>\n<p><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{INVOICE_URL}\" target=\"_blank\" rel=\"noopener\" aria-invalid=\"true\">Show Invoice</a></p>\n<p>&nbsp;</p>\n<p>{SIGNATURE}</p>\n</div>\n</div>\n</div>','','default','',0),(16,'recurring_invoice_creation_reminder','Recurring invoice creation reminder','<div style=\"background-color: #eeeeef; padding: 50px 0;\">\n<div style=\"max-width: 640px; margin: 0 auto;\">\n<div style=\"color: #fff; text-align: center; background-color: #33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\">\n<h1>Invoice Creation Reminder</h1></div>\n<div style=\"padding: 20px; background-color: #ffffff; font-size: 14px;\">\n<p>Hello,<br>We would like to remind you that a recurring invoice will be created on {NEXT_RECURRING_DATE}.&nbsp;</p>\n<p><span><br></span></p>\n<p><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{INVOICE_URL}\" target=\"_blank\" rel=\"noopener\" aria-invalid=\"true\">Show Invoice</a></p>\n<p>&nbsp;</p>\n<p>{SIGNATURE}</p>\n</div>\n</div>\n</div>','','default','',0),(17,'project_task_deadline_reminder','Project task deadline reminder','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>{APP_TITLE}</h1></div> <div style=\"padding: 20px; background-color: rgb(255, 255, 255);\">  <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\">Hello,</span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\">This is to remind you that there are some tasks which deadline is {DEADLINE}.</span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\">{TASKS_LIST}</span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><br></span></p><p style=\"color: rgb(85, 85, 85); font-size: 14px;\">{SIGNATURE}</p>  </div> </div></div>','','default','',0),(18,'estimate_sent','New estimate','<table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;background-color: #EEEEEE;border-top: 0;border-bottom: 0;\"> <tbody><tr> <td align=\"center\" valign=\"top\" style=\"padding-top: 30px;padding-right: 10px;padding-bottom: 30px;padding-left: 10px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"600\" style=\"border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody><tr> <td align=\"center\" valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;background-color: #FFFFFF;\"> <tbody><tr> <td valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody> <tr> <td valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table align=\"left\" border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"background-color: #33333e; max-width: 100%;min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\" width=\"100%\"> <tbody><tr> <td valign=\"top\" style=\"padding: 40px 18px; text-size-adjust: 100%; word-break: break-word; line-height: 150%; text-align: left;\"> <h2 style=\"display: block; margin: 0px; padding: 0px; line-height: 100%; text-align: center;\"><font color=\"#ffffff\" face=\"Arial\"><span style=\"letter-spacing: -1px;\"><b>ESTIMATE #{ESTIMATE_ID}</b></span></font><br></h2></td></tr></tbody></table></td></tr></tbody></table> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody> <tr> <td valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table align=\"left\" border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width: 100%;min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\" width=\"100%\"> <tbody><tr> <td valign=\"top\" style=\"padding-top: 20px;padding-right: 18px;padding-bottom: 0;padding-left: 18px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;word-break: break-word;color: #606060;font-family: Arial;font-size: 15px;line-height: 150%;text-align: left;\"><p> Hello {CONTACT_FIRST_NAME},<br></p><p>Here is the estimate. Please check the attachment.</p><p></p></td></tr><tr><td valign=\"top\" style=\"padding-top: 10px;padding-right: 18px;padding-bottom: 10px;padding-left: 18px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;word-break: break-word;color: #606060;font-family: Arial;font-size: 15px;line-height: 150%;text-align: left;\"><table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"min-width: 100%; text-size-adjust: 100%;\"><tbody><tr><td style=\"padding-top: 15px; padding-bottom: 15px; text-size-adjust: 100%;\"><table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"border-collapse: separate !important;border-radius: 2px;background-color: #00b393;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"><tbody><tr><td align=\"center\" valign=\"middle\" style=\"font-size: 16px; padding: 10px; text-size-adjust: 100%;\"><a href=\"{ESTIMATE_URL}\" target=\"_blank\" style=\"font-weight: bold; line-height: 100%; color: rgb(255, 255, 255); text-size-adjust: 100%; display: block;\">Show Estimate</a></td></tr></tbody></table></td></tr></tbody></table> <p></p></td> </tr> <tr> <td valign=\"top\" style=\"padding-top: 0px;padding-right: 18px;padding-bottom: 20px;padding-left: 18px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;word-break: break-word;color: #606060;font-family: Arial;font-size: 15px;line-height: 150%;text-align: left;\"> {SIGNATURE} </td> </tr> </tbody> </table> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table>','','default','',0),(19,'estimate_request_received','Estimate request received','<table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;background-color: #EEEEEE;border-top: 0;border-bottom: 0;\"> <tbody><tr> <td align=\"center\" valign=\"top\" style=\"padding-top: 30px;padding-right: 10px;padding-bottom: 30px;padding-left: 10px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"600\" style=\"border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody><tr> <td align=\"center\" valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;background-color: #FFFFFF;\"> <tbody><tr> <td valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody> <tr> <td valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table align=\"left\" border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"background-color: #33333e; max-width: 100%;min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\" width=\"100%\"> <tbody><tr> <td valign=\"top\" style=\"padding: 40px 18px; text-size-adjust: 100%; word-break: break-word; line-height: 150%; text-align: left;\"> <h2 style=\"display: block; margin: 0px; padding: 0px; line-height: 100%; text-align: center;\"><font color=\"#ffffff\" face=\"Arial\"><span style=\"letter-spacing: -1px;\"><b>ESTIMATE REQUEST #{ESTIMATE_REQUEST_ID}</b></span></font><br></h2></td></tr></tbody></table></td></tr></tbody></table> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody> <tr> <td valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table align=\"left\" border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width: 100%;min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\" width=\"100%\"> <tbody><tr> <td valign=\"top\" style=\"padding: 20px 18px 0px; text-size-adjust: 100%; word-break: break-word; line-height: 150%; text-align: left;\"><p style=\"color: rgb(96, 96, 96); font-family: Arial; font-size: 15px;\"><span style=\"background-color: transparent;\">A new estimate request has been received from {CONTACT_FIRST_NAME}.</span><br></p><p style=\"color: rgb(96, 96, 96); font-family: Arial; font-size: 15px;\"></p></td></tr><tr><td valign=\"top\" style=\"padding-top: 10px;padding-right: 18px;padding-bottom: 10px;padding-left: 18px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;word-break: break-word;color: #606060;font-family: Arial;font-size: 15px;line-height: 150%;text-align: left;\"><table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"min-width: 100%; text-size-adjust: 100%;\"><tbody><tr><td style=\"padding-top: 15px; padding-bottom: 15px; text-size-adjust: 100%;\"><table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"border-collapse: separate !important;border-radius: 2px;background-color: #00b393;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"><tbody><tr><td align=\"center\" valign=\"middle\" style=\"font-size: 16px; padding: 10px; text-size-adjust: 100%;\"><a href=\"{ESTIMATE_REQUEST_URL}\" target=\"_blank\" style=\"font-weight: bold; line-height: 100%; color: rgb(255, 255, 255); text-size-adjust: 100%; display: block;\">Show Estimate Request</a></td></tr></tbody></table></td></tr></tbody></table> <p></p></td> </tr> <tr> <td valign=\"top\" style=\"padding-top: 0px;padding-right: 18px;padding-bottom: 20px;padding-left: 18px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;word-break: break-word;color: #606060;font-family: Arial;font-size: 15px;line-height: 150%;text-align: left;\"> {SIGNATURE} </td> </tr> </tbody> </table> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table>','','default','',0),(20,'estimate_rejected','Estimate rejected','<table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;background-color: #EEEEEE;border-top: 0;border-bottom: 0;\"> <tbody><tr> <td align=\"center\" valign=\"top\" style=\"padding-top: 30px;padding-right: 10px;padding-bottom: 30px;padding-left: 10px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"600\" style=\"border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody><tr> <td align=\"center\" valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;background-color: #FFFFFF;\"> <tbody><tr> <td valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody> <tr> <td valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table align=\"left\" border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"background-color: #33333e; max-width: 100%;min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\" width=\"100%\"> <tbody><tr> <td valign=\"top\" style=\"padding: 40px 18px; text-size-adjust: 100%; word-break: break-word; line-height: 150%; text-align: left;\"> <h2 style=\"display: block; margin: 0px; padding: 0px; line-height: 100%; text-align: center;\"><font color=\"#ffffff\" face=\"Arial\"><span style=\"letter-spacing: -1px;\"><b>ESTIMATE #{ESTIMATE_ID}</b></span></font><br></h2></td></tr></tbody></table></td></tr></tbody></table> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody> <tr> <td valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table align=\"left\" border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width: 100%;min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\" width=\"100%\"> <tbody><tr> <td valign=\"top\" style=\"padding: 20px 18px 0px; text-size-adjust: 100%; word-break: break-word; line-height: 150%; text-align: left;\"><p style=\"\"><font color=\"#606060\" face=\"Arial\"><span style=\"font-size: 15px;\">The estimate #{ESTIMATE_ID} has been rejected.</span></font><br></p><p style=\"color: rgb(96, 96, 96); font-family: Arial; font-size: 15px;\"></p></td></tr><tr><td valign=\"top\" style=\"padding-top: 10px;padding-right: 18px;padding-bottom: 10px;padding-left: 18px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;word-break: break-word;color: #606060;font-family: Arial;font-size: 15px;line-height: 150%;text-align: left;\"><table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"min-width: 100%; text-size-adjust: 100%;\"><tbody><tr><td style=\"padding-top: 15px; padding-bottom: 15px; text-size-adjust: 100%;\"><table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"border-collapse: separate !important;border-radius: 2px;background-color: #00b393;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"><tbody><tr><td align=\"center\" valign=\"middle\" style=\"font-size: 16px; padding: 10px; text-size-adjust: 100%;\"><a href=\"{ESTIMATE_URL}\" target=\"_blank\" style=\"font-weight: bold; line-height: 100%; color: rgb(255, 255, 255); text-size-adjust: 100%; display: block;\">Show Estimate</a></td></tr></tbody></table></td></tr></tbody></table> <p></p></td> </tr> <tr> <td valign=\"top\" style=\"padding-top: 0px;padding-right: 18px;padding-bottom: 20px;padding-left: 18px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;word-break: break-word;color: #606060;font-family: Arial;font-size: 15px;line-height: 150%;text-align: left;\"> {SIGNATURE} </td> </tr> </tbody> </table> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table>','','default','',0),(21,'estimate_accepted','Estimate accepted','<table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;background-color: #EEEEEE;border-top: 0;border-bottom: 0;\"> <tbody><tr> <td align=\"center\" valign=\"top\" style=\"padding-top: 30px;padding-right: 10px;padding-bottom: 30px;padding-left: 10px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"600\" style=\"border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody><tr> <td align=\"center\" valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;background-color: #FFFFFF;\"> <tbody><tr> <td valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody> <tr> <td valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table align=\"left\" border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"background-color: #33333e; max-width: 100%;min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\" width=\"100%\"> <tbody><tr> <td valign=\"top\" style=\"padding: 40px 18px; text-size-adjust: 100%; word-break: break-word; line-height: 150%; text-align: left;\"> <h2 style=\"display: block; margin: 0px; padding: 0px; line-height: 100%; text-align: center;\"><font color=\"#ffffff\" face=\"Arial\"><span style=\"letter-spacing: -1px;\"><b>ESTIMATE #{ESTIMATE_ID}</b></span></font><br></h2></td></tr></tbody></table></td></tr></tbody></table> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody> <tr> <td valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table align=\"left\" border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width: 100%;min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\" width=\"100%\"> <tbody><tr> <td valign=\"top\" style=\"padding: 20px 18px 0px; text-size-adjust: 100%; word-break: break-word; line-height: 150%; text-align: left;\"><p style=\"\"><font color=\"#606060\" face=\"Arial\"><span style=\"font-size: 15px;\">The estimate #{ESTIMATE_ID} has been accepted.</span></font><br></p><p style=\"color: rgb(96, 96, 96); font-family: Arial; font-size: 15px;\"></p></td></tr><tr><td valign=\"top\" style=\"padding-top: 10px;padding-right: 18px;padding-bottom: 10px;padding-left: 18px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;word-break: break-word;color: #606060;font-family: Arial;font-size: 15px;line-height: 150%;text-align: left;\"><table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"min-width: 100%; text-size-adjust: 100%;\"><tbody><tr><td style=\"padding-top: 15px; padding-bottom: 15px; text-size-adjust: 100%;\"><table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"border-collapse: separate !important;border-radius: 2px;background-color: #00b393;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"><tbody><tr><td align=\"center\" valign=\"middle\" style=\"font-size: 16px; padding: 10px; text-size-adjust: 100%;\"><a href=\"{ESTIMATE_URL}\" target=\"_blank\" style=\"font-weight: bold; line-height: 100%; color: rgb(255, 255, 255); text-size-adjust: 100%; display: block;\">Show Estimate</a></td></tr></tbody></table></td></tr></tbody></table> <p></p></td> </tr> <tr> <td valign=\"top\" style=\"padding-top: 0px;padding-right: 18px;padding-bottom: 20px;padding-left: 18px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;word-break: break-word;color: #606060;font-family: Arial;font-size: 15px;line-height: 150%;text-align: left;\"> {SIGNATURE} </td> </tr> </tbody> </table> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table>','','default','',0),(22,'new_client_greetings','Welcome!','<div style=\"background-color: #eeeeef; padding: 50px 0; \">    <div style=\"max-width:640px; margin:0 auto; \">  <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>Welcome to {COMPANY_NAME}</h1> </div> <div style=\"padding: 20px; background-color: rgb(255, 255, 255);\">            <p><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\">Hello {CONTACT_FIRST_NAME},</span></p><p><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\">Thank you for creating your account. </span></p><p><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\">We are happy to see you here.<br></span></p><hr><p style=\"color: rgb(85, 85, 85); font-size: 14px;\">Dashboard URL:&nbsp;<a href=\"{DASHBOARD_URL}\" target=\"_blank\">{DASHBOARD_URL}</a></p><p style=\"color: rgb(85, 85, 85); font-size: 14px;\"></p><p><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\">Email: {CONTACT_LOGIN_EMAIL}</span><br></p><p><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\">Password:&nbsp;{CONTACT_LOGIN_PASSWORD}</span></p><p style=\"color: rgb(85, 85, 85);\"><br></p><p style=\"color: rgb(85, 85, 85); font-size: 14px;\">{SIGNATURE}</p>        </div>    </div></div>','','default','',0),(23,'verify_email','Please verify your email','<div style=\"background-color: #eeeeef; padding: 50px 0; \"><div style=\"max-width:640px; margin:0 auto; \"><div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>Account verification</h1></div><div style=\"padding: 20px; background-color: rgb(255, 255, 255); color:#555;\"><p style=\"font-size: 14px;\">To initiate the signup process, please click on the following link:<br></p><p style=\"font-size: 14px;\"><br></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{VERIFY_EMAIL_URL}\" target=\"_blank\">Verify Email</a></span></p>  <p style=\"font-size: 14px;\"><br></p><p style=\"\"><span style=\"font-size: 14px;\">If you did not initiate the request, you do not need to take any further action and can safely disregard this email.</span></p><p style=\"\"><span style=\"font-size: 14px;\"><br></span></p><p style=\"font-size: 14px;\">{SIGNATURE}</p></div></div></div>','','default','',0),(24,'new_order_received','New order received','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>ORDER #{ORDER_ID}</h1></div> <div style=\"padding: 20px; background-color: rgb(255, 255, 255);\">  <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px;\">A new order has been received from&nbsp;</span><span style=\"color: rgb(85, 85, 85); font-size: 14px;\">{CONTACT_FIRST_NAME} and is attached here.</span><br></p><p style=\"\"><br></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{ORDER_URL}\" target=\"_blank\">Show Order</a></span></p><p style=\"\"><br></p>  </div> </div></div>','','default','',0),(25,'order_status_updated','Order status updated','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>ORDER #{ORDER_ID}</h1></div> <div style=\"padding: 20px; background-color: rgb(255, 255, 255);\">  <p><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\">Hello {CONTACT_FIRST_NAME},</span><br></p><p><span style=\"font-size: 14px; line-height: 20px;\">Thank you for your business cooperation.</span><br></p><p><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\">Your order&nbsp;</span><font color=\"#555555\"><span style=\"font-size: 14px;\">has been updated&nbsp;</span></font><span style=\"color: rgb(85, 85, 85); font-size: 14px;\">and is attached here.</span></p><p style=\"\"><br></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{ORDER_URL}\" target=\"_blank\">Show Order</a></span></p><p style=\"\"><br></p>  </div> </div></div>','','default','',0),(26,'proposal_sent','Proposal sent','<table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;background-color: #EEEEEE;border-top: 0;border-bottom: 0;\"> <tbody><tr> <td align=\"center\" valign=\"top\" style=\"padding-top: 30px;padding-right: 10px;padding-bottom: 30px;padding-left: 10px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"600\" style=\"border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody><tr> <td align=\"center\" valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;background-color: #FFFFFF;\"> <tbody><tr> <td valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody> <tr> <td valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table align=\"left\" border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"background-color: #33333e; max-width: 100%;min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\" width=\"100%\"> <tbody><tr> <td valign=\"top\" style=\"padding: 40px 18px; text-size-adjust: 100%; word-break: break-word; line-height: 150%; text-align: left;\"> <h2 style=\"display: block; margin: 0px; padding: 0px; line-height: 100%; text-align: center;\"><font color=\"#ffffff\" face=\"Arial\"><span style=\"letter-spacing: -1px;\"><b>PROPOSAL #{PROPOSAL_ID}</b></span></font><br></h2></td></tr></tbody></table></td></tr></tbody></table> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody> <tr> <td valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table align=\"left\" border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width: 100%;min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\" width=\"100%\"> <tbody><tr> <td valign=\"top\" style=\"padding-top: 20px;padding-right: 18px;padding-bottom: 0;padding-left: 18px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;word-break: break-word;color: #606060;font-family: Arial;font-size: 15px;line-height: 150%;text-align: left;\"><p> Hello {CONTACT_FIRST_NAME},<br></p><p>Here is a proposal for you.</p><p></p></td></tr><tr><td valign=\"top\" style=\"padding-top: 10px;padding-right: 18px;padding-bottom: 10px;padding-left: 18px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;word-break: break-word;color: #606060;font-family: Arial;font-size: 15px;line-height: 150%;text-align: left;\"><table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"min-width: 100%; text-size-adjust: 100%;\"><tbody><tr><td style=\"padding-top: 15px; padding-bottom: 15px; text-size-adjust: 100%;\"><table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"border-collapse: separate !important;border-radius: 2px;background-color: #00b393;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"><tbody><tr><td align=\"center\" valign=\"middle\" style=\"font-size: 16px; padding: 10px; text-size-adjust: 100%;\"><a href=\"{PROPOSAL_URL}\" target=\"_blank\" style=\"font-weight: bold; line-height: 100%; color: rgb(255, 255, 255); text-size-adjust: 100%; display: block;\">Show Proposal</a></td></tr></tbody></table></td></tr></tbody></table> <p></p></td> </tr> <tr> <td valign=\"top\" style=\"padding-top: 0px;padding-right: 18px;padding-bottom: 20px;padding-left: 18px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;word-break: break-word;color: #606060;font-family: Arial;font-size: 15px;line-height: 150%;text-align: left;\"><p> </p><p>Public URL: {PUBLIC_PROPOSAL_URL}</p><p><br></p><p>{SIGNATURE} </p></td> </tr> </tbody> </table> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table>','','default','',0),(27,'project_completed','Project completed','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>Project #{PROJECT_ID}</h1></div><div style=\"padding: 20px; background-color: rgb(255, 255, 255);\"><p style=\"\"><span style=\"line-height: 18.5714px;\">The Project #{PROJECT_ID}&nbsp;has been closed by&nbsp;</span><span style=\"line-height: 18.5714px;\">{USER_NAME}</span></p><p style=\"\"><span style=\"line-height: 18.5714px;\">Title:&nbsp;</span>{PROJECT_TITLE}</p> <p style=\"\"><br></p> <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{PROJECT_URL}\" target=\"_blank\">Show Project</a></span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><br></span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><span style=\"color: rgb(78, 94, 106); font-size: 13.5px;\">{SIGNATURE}</span><br></span></p>   </div>  </div> </div>','','default','',0),(28,'proposal_accepted','Proposal accepted','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>PROPOSAL #{PROPOSAL_ID}</h1></div> <div style=\"padding: 20px; background-color: rgb(255, 255, 255);\">  <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px;\">The proposal #{PROPOSAL_ID} has been accepted.</span><br></p><p style=\"\"><br></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{PROPOSAL_URL}\" target=\"_blank\">Show Proposal</a></span></p><p style=\"\"><br></p>  </div> </div></div>','','default','',0),(29,'proposal_rejected','Proposal rejected','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>PROPOSAL #{PROPOSAL_ID}</h1></div> <div style=\"padding: 20px; background-color: rgb(255, 255, 255);\">  <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px;\">The proposal #{PROPOSAL_ID} has been rejected.</span><br></p><p style=\"\"><br></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{PROPOSAL_URL}\" target=\"_blank\">Show Proposal</a></span></p><p style=\"\"><br></p>  </div> </div></div>','','default','',0),(30,'estimate_commented','Estimate  #{ESTIMATE_ID}','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>Estimate #{ESTIMATE_ID} Replies</h1></div><div style=\"padding: 20px; background-color: rgb(255, 255, 255);\"><p style=\"\"><span style=\"line-height: 18.5714px;\">{COMMENT_CONTENT}</span></p><p style=\"\"><span style=\"line-height: 18.5714px;\"><br></span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{ESTIMATE_URL}\" target=\"_blank\">Show Estimate</a></span></p></div></div></div>','','default','',0),(31,'contract_sent','Contract sent','<table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;background-color: #EEEEEE;border-top: 0;border-bottom: 0;\"> <tbody><tr> <td align=\"center\" valign=\"top\" style=\"padding-top: 30px;padding-right: 10px;padding-bottom: 30px;padding-left: 10px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"600\" style=\"border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody><tr> <td align=\"center\" valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;background-color: #FFFFFF;\"> <tbody><tr> <td valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody> <tr> <td valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table align=\"left\" border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"background-color: #33333e; max-width: 100%;min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\" width=\"100%\"> <tbody><tr> <td valign=\"top\" style=\"padding: 40px 18px; text-size-adjust: 100%; word-break: break-word; line-height: 150%; text-align: left;\"> <h2 style=\"display: block; margin: 0px; padding: 0px; line-height: 100%; text-align: center;\"><font color=\"#ffffff\" face=\"Arial\"><span style=\"letter-spacing: -1px;\"><b>CONTRACT #{CONTRACT_ID}</b></span></font><br></h2></td></tr></tbody></table></td></tr></tbody></table> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody> <tr> <td valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table align=\"left\" border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width: 100%;min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\" width=\"100%\"> <tbody><tr> <td valign=\"top\" style=\"padding-top: 20px;padding-right: 18px;padding-bottom: 0;padding-left: 18px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;word-break: break-word;color: #606060;font-family: Arial;font-size: 15px;line-height: 150%;text-align: left;\"><p> Hello {CONTACT_FIRST_NAME},<br></p><p>Here is a contract for you.</p><p></p></td></tr><tr><td valign=\"top\" style=\"padding-top: 10px;padding-right: 18px;padding-bottom: 10px;padding-left: 18px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;word-break: break-word;color: #606060;font-family: Arial;font-size: 15px;line-height: 150%;text-align: left;\"><table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"min-width: 100%; text-size-adjust: 100%;\"><tbody><tr><td style=\"padding-top: 15px; padding-bottom: 15px; text-size-adjust: 100%;\"><table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"border-collapse: separate !important;border-radius: 2px;background-color: #00b393;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"><tbody><tr><td align=\"center\" valign=\"middle\" style=\"font-size: 16px; padding: 10px; text-size-adjust: 100%;\"><a href=\"{CONTRACT_URL}\" target=\"_blank\" style=\"font-weight: bold; line-height: 100%; color: rgb(255, 255, 255); text-size-adjust: 100%; display: block;\">Show Contract</a></td></tr></tbody></table></td></tr></tbody></table></td></tr><tr><td valign=\"top\" style=\"padding-top: 0px;padding-right: 18px;padding-bottom: 20px;padding-left: 18px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;word-break: break-word;color: #606060;font-family: Arial;font-size: 15px;line-height: 150%;text-align: left;\"><p>Public URL: {PUBLIC_CONTRACT_URL}<br></p><p><br></p><p>{SIGNATURE}<br></p></td> </tr> </tbody> </table> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table>','','default','',0),(32,'contract_accepted','Contract accepted','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>CONTRACT #{CONTRACT_ID}</h1></div> <div style=\"padding: 20px; background-color: rgb(255, 255, 255);\">  <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px;\">The contract #{CONTRACT_ID} has been accepted.</span><br></p><p style=\"\"><br></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{CONTRACT_URL}\" target=\"_blank\">Show Contract</a></span></p><p style=\"\"><br></p>  </div> </div></div>','','default','',0),(33,'contract_rejected','Contract rejected','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>CONTRACT #{CONTRACT_ID}</h1></div> <div style=\"padding: 20px; background-color: rgb(255, 255, 255);\">  <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px;\">The contract #{CONTRACT_ID} has been rejected.</span><br></p><p style=\"\"><br></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{CONTRACT_URL}\" target=\"_blank\">Show Contract</a></span></p><p style=\"\"><br></p>  </div> </div></div>','','default','',0),(34,'invoice_manual_payment_added','Manual payment added','<div style=\"background-color: #eeeeef; padding: 50px 0;\">\n<div style=\"max-width: 640px; margin: 0 auto;\">\n<div style=\"color: #fff; text-align: center; background-color: #33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\">\n<h1>Payment Added</h1></div>\n<div style=\"padding: 20px; background-color: #ffffff; font-size: 14px;\">\n<p>Hello,<br>A new payment has been added to {INVOICE_FULL_ID}.&nbsp;</p>\n<p>Payment amount: {PAYMENT_AMOUNT}&nbsp;</p>\n<p><span><br></span></p>\n<p><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{INVOICE_URL}\" target=\"_blank\" rel=\"noopener\" aria-invalid=\"true\">Show Invoice</a></p>\n<p>&nbsp;</p>\n<p>{SIGNATURE}</p>\n</div>\n</div>\n</div>','','default','',0),(35,'subscription_request_sent','New subscription request','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h2>{SUBSCRIPTION_TITLE}</h2></div> <div style=\"padding: 20px; background-color: rgb(255, 255, 255);\">  <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\">Hello {CONTACT_FIRST_NAME},</span><br></p><p style=\"\"><span style=\"font-size: 14px;\">You have a new subscription request. Please click here to see the subscription.</span></p><p style=\"\"><br></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{SUBSCRIPTION_URL}\" target=\"_blank\">Show Subscription</a></span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><br></span></p><p style=\"color: rgb(85, 85, 85); font-size: 14px;\">{SIGNATURE}</p>  </div> </div></div>','','default','',0),(36,'announcement_created','{ANNOUNCEMENT_TITLE}','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>Announcement: {ANNOUNCEMENT_TITLE}</h1></div><div style=\"padding: 20px; background-color: rgb(255, 255, 255);\"><p style=\"\"><span style=\"line-height: 18.5714px;\">A new announcement has been created by {USER_NAME}.</span></p><p style=\"\"><span style=\"line-height: 18.5714px;\"><br></span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{ANNOUNCEMENT_URL}\" target=\"_blank\">Show Announcement</a></span></p></div></div></div>','','default','',0),(37,'task_general','{TASK_TITLE} (Task #{TASK_ID})','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>{EVENT_TITLE}</h1></div><div style=\"padding: 20px; background-color: rgb(255, 255, 255);\"><p style=\"\"><span style=\"line-height: 18.5714px;\"><b>Task:</b> #</span><span style=\"font-weight: var(--bs-body-font-weight); text-align: var(--bs-body-text-align);\">{TASK_ID} -&nbsp;</span><span style=\"font-weight: var(--bs-body-font-weight); text-align: var(--bs-body-text-align);\">{TASK_TITLE}</span></p><p style=\"\"><span style=\"line-height: 18.5714px;\"><b>{CONTEXT_LABEL}:</b>&nbsp;</span>{CONTEXT_TITLE}</p> <p style=\"\"><br></p> <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{TASK_URL}\" target=\"_blank\">Show Task&nbsp;</a></span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><br></span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><span style=\"color: rgb(78, 94, 106); font-size: 13.5px;\">{SIGNATURE}</span><br></span></p>   </div>  </div> </div>','','default','',0),(38,'task_assigned','{TASK_TITLE} (Task #{TASK_ID})','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>Task assigned</h1></div><div style=\"padding: 20px; background-color: rgb(255, 255, 255);\"><p style=\"\"><span style=\"line-height: 18.5714px;\"><b>{USER_NAME}</b>  Assigned a task to <b>{ASSIGNED_TO_USER_NAME}</b></span></p><p style=\"\"><span style=\"line-height: 18.5714px;\"><b>Task:</b> #</span><span style=\"font-weight: var(--bs-body-font-weight); text-align: var(--bs-body-text-align);\">{TASK_ID} -&nbsp;</span><span style=\"font-weight: var(--bs-body-font-weight); text-align: var(--bs-body-text-align);\">{TASK_TITLE}</span></p><p style=\"\"><span style=\"line-height: 18.5714px;\"><b>{CONTEXT_LABEL}:</b>&nbsp;</span>{CONTEXT_TITLE}</p> <p style=\"\"><br></p> <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{TASK_URL}\" target=\"_blank\">Show Task&nbsp;</a></span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><br></span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><span style=\"color: rgb(78, 94, 106); font-size: 13.5px;\">{SIGNATURE}</span><br></span></p>   </div>  </div> </div>','','default','',0),(39,'task_commented','{TASK_TITLE} (Task #{TASK_ID})','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>Task commented</h1></div><div style=\"padding: 20px; background-color: rgb(255, 255, 255);\"><p style=\"\"><span style=\"line-height: 18.5714px;\"><b>{USER_NAME}</b>  Commented on a task.</span></p><p style=\"\"><span style=\"line-height: 18.5714px;\"><b>Task:</b> #</span><span style=\"font-weight: var(--bs-body-font-weight); text-align: var(--bs-body-text-align);\">{TASK_ID} -&nbsp;</span><span style=\"font-weight: var(--bs-body-font-weight); text-align: var(--bs-body-text-align);\">{TASK_TITLE}</span></p><p style=\"\"><span style=\"line-height: 18.5714px;\"><b>{CONTEXT_LABEL}:</b>&nbsp;</span>{CONTEXT_TITLE}</p> <p style=\"\"><br></p> <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{TASK_URL}\" target=\"_blank\">Show Task&nbsp;</a></span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><br></span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><span style=\"color: rgb(78, 94, 106); font-size: 13.5px;\">{SIGNATURE}</span><br></span></p>   </div>  </div> </div>','','default','',0),(40,'subscription_started','Started a subscription','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h2>{SUBSCRIPTION_TITLE}</h2></div> <div style=\"padding: 20px; background-color: rgb(255, 255, 255);\">  <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\">Hello {CONTACT_FIRST_NAME},</span><br></p><p style=\"\"><span style=\"font-size: 14px;\">A new subscription has been started.&nbsp;</span></p><p style=\"\"><br></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{SUBSCRIPTION_URL}\" target=\"_blank\">Show Subscription</a></span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><br></span></p><p style=\"color: rgb(85, 85, 85); font-size: 14px;\">{SIGNATURE}</p>  </div> </div></div>','','default','',0),(41,'subscription_invoice_created_via_cron_job','New invoice generated from subscription','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>INVOICE #{INVOICE_ID}</h1></div> <div style=\"padding: 20px; background-color: rgb(255, 255, 255);\">  <p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\">Hello {CONTACT_FIRST_NAME},</span><br></p><p style=\"\"><span style=\"font-size: 14px; line-height: 20px;\">Thank you for your business cooperation.</span><br></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\">Your invoice for the subscription {SUBSCRIPTION_TITLE} has been generated and is attached here.</span></p><p style=\"\"><br></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{INVOICE_URL}\" target=\"_blank\">Show Invoice</a></span></p><p style=\"\"><span style=\"font-size: 14px; line-height: 20px;\"><br></span></p><p style=\"\"><span style=\"font-size: 14px; line-height: 20px;\">Invoice balance due is {BALANCE_DUE}</span><br></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\">Please pay this invoice within {DUE_DATE}.&nbsp;</span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><br></span></p><p style=\"color: rgb(85, 85, 85); font-size: 14px;\">{SIGNATURE}</p>  </div> </div></div>','','default','',0),(42,'send_credit_note','New credit note','<div style=\"background-color: #eeeeef; padding: 50px 0;\">\n<div style=\"max-width: 640px; margin: 0 auto;\">\n<div style=\"color: #fff; text-align: center; background-color: #33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\">\n<h1>CREDIT NOTE #{CREDIT_NOTE_FULL_ID}</h1></div>\n<div style=\"padding: 20px; background-color: #ffffff; font-size: 14px;\">\n<p>Hello {CONTACT_FIRST_NAME},&nbsp;</p>\n<p>Your invoice {INVOICE_FULL_ID} has been credited.&nbsp;</p>\n<p>Here is the credit note.&nbsp;&nbsp;</p>\n<p><span><br></span></p>\n<p><span style=\"color: #555555; font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{CREDIT_NOTE_URL}\" target=\"_blank\" rel=\"noopener\" aria-invalid=\"true\">Show Credit Note</a></span></p>\n<p>&nbsp;</p>\n<p>{SIGNATURE}</p>\n</div>\n</div>\n</div>','','default','',0),(43,'subscription_cancelled','Subscription cancelled','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h2>{SUBSCRIPTION_TITLE}</h2></div> <div style=\"padding: 20px; background-color: rgb(255, 255, 255);\">  <p style=\"\"><font color=\"#606060\" face=\"Arial\"><span style=\"font-size: 15px;\">The subscription {SUBSCRIPTION_TITLE} has been cancelled by {CANCELLED_BY}.</span></font><br></p><p style=\"\"><br></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{SUBSCRIPTION_URL}\" target=\"_blank\">Show Subscription</a></span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><br></span></p><p style=\"color: rgb(85, 85, 85); font-size: 14px;\">{SIGNATURE}</p>  </div> </div></div>','','default','',0),(44,'proposal_commented','Proposal #{PROPOSAL_ID}','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>Proposal #{PROPOSAL_ID} Replies</h1></div><div style=\"padding: 20px; background-color: rgb(255, 255, 255);\"><p style=\"\"><span style=\"line-height: 18.5714px;\">{COMMENT_CONTENT}</span></p><p style=\"\"><span style=\"line-height: 18.5714px;\"><br></span></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{PROPOSAL_URL}\" target=\"_blank\">Show Proposal</a></span></p></div></div></div>','','default','',0),(45,'subscription_renewal_reminder','Subscription Renewal Reminder','<table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;background-color: #EEEEEE;border-top: 0;border-bottom: 0;\"> <tbody> <tr> <td align=\"center\" valign=\"top\" style=\"padding-top: 30px;padding-right: 10px;padding-bottom: 30px;padding-left: 10px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"600\" style=\"border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody> <tr> <td align=\"center\" valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;background-color: #FFFFFF;\"> <tbody> <tr> <td valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody> <tr> <td valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table align=\"left\" border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"background-color: #33333e; max-width: 100%;min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\" width=\"100%\"> <tbody> <tr> <td valign=\"top\" style=\"padding-top: 40px;padding-right: 18px;padding-bottom: 40px;padding-left: 18px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;word-break: break-word;color: #606060;font-family: Arial;font-size: 15px;line-height: 150%;text-align: left;\"> <h2 style=\"display: block;margin: 0;padding: 0;font-family: Arial;font-size: 30px;font-style: normal;font-weight: bold;line-height: 100%;letter-spacing: -1px;text-align: center;color: #ffffff !important;\">Subscription Renewal Reminder</h2> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody> <tr> <td valign=\"top\" style=\"mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table align=\"left\" border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width: 100%;min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\" width=\"100%\"> <tbody> <tr> <td valign=\"top\" style=\"padding: 20px 18px 0px; text-size-adjust: 100%; word-break: break-word; line-height: 150%; text-align: left;\"> <p style=\"\"><font color=\"#606060\" face=\"Arial\"><span style=\"font-size: 15px;\">This is a reminder that your subscription:&nbsp;<b>{SUBSCRIPTION_TITLE}</b></span></font><font color=\"#606060\" face=\"Arial\" style=\"font-weight: var(--bs-body-font-weight);\"><span style=\"font-size: 15px;\">&nbsp;</span></font><font color=\"#606060\" face=\"Arial\" style=\"font-weight: var(--bs-body-font-weight);\"><span style=\"font-size: 15px;\">will renew soon. Please ensure that your payment details are up to date to avoid any interruptions in your service.</span></font></p> <p style=\"\"><font color=\"#606060\" face=\"Arial\"><span style=\"font-size: 15px;\"><br></span></font></p> <p style=\"\"><font color=\"#606060\" face=\"Arial\"><span style=\"font-size: 15px;\">If you have already renewed your subscription, please ignore this email. </span></font></p> <p style=\"\"><font color=\"#606060\" face=\"Arial\"><span style=\"font-size: 15px;\">Thank you for your continued support.</span></font><br></p> </td> </tr> <tr> <td valign=\"top\" style=\"padding-top: 10px;padding-right: 18px;padding-bottom: 10px;padding-left: 18px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;word-break: break-word;color: #606060;font-family: Arial;font-size: 15px;line-height: 150%;text-align: left;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" width=\"100%\" style=\"min-width: 100%;border-collapse: collapse;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody> <tr> <td style=\"padding-top: 15px;padding-right: 0x;padding-bottom: 15px;padding-left: 0px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"border-collapse: separate !important;border-radius: 2px;background-color: #00b393;mso-table-lspace: 0pt;mso-table-rspace: 0pt;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <tbody> <tr> <td align=\"center\" valign=\"middle\" style=\"font-family: Arial;font-size: 16px;padding: 10px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;\"> <a href=\"{SUBSCRIPTION_URL}\" target=\"_blank\" style=\"font-weight: bold;letter-spacing: normal;line-height: 100%;text-align: center;text-decoration: none;color: #FFFFFF;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;display: block;\">View Subscription</a> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table> <p></p> </td> </tr> <tr> <td valign=\"top\" style=\"padding-top: 0px;padding-right: 18px;padding-bottom: 20px;padding-left: 18px;mso-line-height-rule: exactly;-ms-text-size-adjust: 100%;-webkit-text-size-adjust: 100%;word-break: break-word;color: #606060;font-family: Arial;font-size: 15px;line-height: 150%;text-align: left;\"> {SIGNATURE} </td> </tr> </tbody> </table> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table> </td> </tr> </tbody> </table>','','default','',0),(46,'upcoming_event','Upcoming Event','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>Upcoming Event</h1></div><div style=\"padding: 20px; background-color: rgb(255, 255, 255);\"><p style=\"\"><span style=\"line-height: 18.5714px;\">Hello, </span></p><p style=\"\"><span style=\"line-height: 18.5714px;\">There is an&nbsp;</span>upcoming event. Please check the details below:</p><p style=\"\"><span style=\"line-height: 18.5714px; font-weight: bold;\"><br></span></p><p style=\"\"><span style=\"line-height: 18.5714px; font-weight: bold;\">Title: </span><span style=\"line-height: 18.5714px;\">{EVENT_TITLE}</span></p><p style=\"\"><span style=\"line-height: 18.5714px;\"><b>Event time:&nbsp;</b></span>{EVENT_DATE_TIME}</p><p style=\"\"><span style=\"line-height: 18.5714px;\">{EVENT_DESCRIPTION}</span></p><p style=\"\"><br></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{EVENT_URL}\" target=\"_blank\">Show Event</a></span></p><p style=\"\"><br></p><p style=\"\">{SIGNATURE}</p></div></div></div>','','default','',0),(47,'upcoming_reminder','Upcoming Reminder','<div style=\"background-color: #eeeeef; padding: 50px 0; \"> <div style=\"max-width:640px; margin:0 auto; \"> <div style=\"color: #fff; text-align: center; background-color:#33333e; padding: 30px; border-top-left-radius: 3px; border-top-right-radius: 3px; margin: 0;\"><h1>Upcoming Reminder</h1></div><div style=\"padding: 20px; background-color: rgb(255, 255, 255);\"><p style=\"\"><span style=\"line-height: 18.5714px;\">Hello, </span></p><p style=\"\"><span style=\"line-height: 18.5714px;\">There is an&nbsp;</span>upcoming reminder. Please check the details below:</p><p style=\"\"><span style=\"line-height: 18.5714px; font-weight: bold;\"><br></span></p><p style=\"\"><span style=\"line-height: 18.5714px; font-weight: bold;\">Title: </span><span style=\"line-height: 18.5714px;\">{REMINDER_TITLE}</span></p><p style=\"\"><span style=\"line-height: 18.5714px;\"><b>Reminder time:&nbsp;</b></span>{REMINDER_DATE_TIME}</p><p style=\"\"><br></p><p style=\"\"><span style=\"color: rgb(85, 85, 85); font-size: 14px; line-height: 20px;\"><a style=\"background-color: #00b393; padding: 10px 15px; color: #ffffff;\" href=\"{REMINDER_URL}\" target=\"_blank\">Show Reminder</a></span></p><p style=\"\"><br></p><p style=\"\">{SIGNATURE}</p></div></div></div>','','default','',0);
/*!40000 ALTER TABLE `rise_email_templates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_estimate_comments`
--

DROP TABLE IF EXISTS `rise_estimate_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_estimate_comments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `created_by` int(11) NOT NULL,
  `created_at` datetime NOT NULL,
  `description` mediumtext NOT NULL,
  `estimate_id` int(11) NOT NULL DEFAULT 0,
  `files` longtext DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_estimate_comments`
--

LOCK TABLES `rise_estimate_comments` WRITE;
/*!40000 ALTER TABLE `rise_estimate_comments` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_estimate_comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_estimate_forms`
--

DROP TABLE IF EXISTS `rise_estimate_forms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_estimate_forms` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `description` longtext NOT NULL,
  `status` enum('active','inactive') NOT NULL,
  `assigned_to` int(11) NOT NULL,
  `public` tinyint(1) NOT NULL DEFAULT 0,
  `enable_attachment` tinyint(4) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_estimate_forms`
--

LOCK TABLES `rise_estimate_forms` WRITE;
/*!40000 ALTER TABLE `rise_estimate_forms` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_estimate_forms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_estimate_items`
--

DROP TABLE IF EXISTS `rise_estimate_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_estimate_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `description` text DEFAULT NULL,
  `quantity` double NOT NULL,
  `unit_type` varchar(20) NOT NULL DEFAULT '',
  `rate` double NOT NULL,
  `total` double NOT NULL,
  `sort` int(11) NOT NULL DEFAULT 0,
  `estimate_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_estimate_items`
--

LOCK TABLES `rise_estimate_items` WRITE;
/*!40000 ALTER TABLE `rise_estimate_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_estimate_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_estimate_requests`
--

DROP TABLE IF EXISTS `rise_estimate_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_estimate_requests` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `estimate_form_id` int(11) NOT NULL,
  `created_by` int(11) NOT NULL,
  `created_at` datetime NOT NULL,
  `client_id` int(11) NOT NULL,
  `lead_id` int(11) NOT NULL,
  `assigned_to` int(11) NOT NULL,
  `status` enum('new','processing','hold','canceled','estimated') NOT NULL DEFAULT 'new',
  `files` mediumtext NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_estimate_requests`
--

LOCK TABLES `rise_estimate_requests` WRITE;
/*!40000 ALTER TABLE `rise_estimate_requests` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_estimate_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_estimates`
--

DROP TABLE IF EXISTS `rise_estimates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_estimates` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `estimate_request_id` int(11) NOT NULL DEFAULT 0,
  `estimate_date` date NOT NULL,
  `valid_until` date NOT NULL,
  `note` mediumtext DEFAULT NULL,
  `last_email_sent_date` date DEFAULT NULL,
  `status` enum('draft','sent','accepted','declined') NOT NULL DEFAULT 'draft',
  `tax_id` int(11) NOT NULL DEFAULT 0,
  `tax_id2` int(11) NOT NULL DEFAULT 0,
  `discount_type` enum('before_tax','after_tax') NOT NULL,
  `discount_amount` double NOT NULL,
  `discount_amount_type` enum('percentage','fixed_amount') NOT NULL,
  `project_id` int(11) NOT NULL DEFAULT 0,
  `accepted_by` int(11) NOT NULL DEFAULT 0,
  `meta_data` text NOT NULL,
  `created_by` int(11) NOT NULL,
  `signature` text NOT NULL,
  `public_key` text NOT NULL,
  `company_id` int(11) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_estimates`
--

LOCK TABLES `rise_estimates` WRITE;
/*!40000 ALTER TABLE `rise_estimates` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_estimates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_event_tracker`
--

DROP TABLE IF EXISTS `rise_event_tracker`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_event_tracker` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `event_type` varchar(255) NOT NULL,
  `context` varchar(255) NOT NULL,
  `context_id` int(11) NOT NULL,
  `read_count` int(11) DEFAULT NULL,
  `status` enum('new','read') DEFAULT 'new',
  `last_read_time` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `logs` text DEFAULT NULL,
  `random_id` varchar(10) NOT NULL,
  `deleted` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_event_tracker`
--

LOCK TABLES `rise_event_tracker` WRITE;
/*!40000 ALTER TABLE `rise_event_tracker` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_event_tracker` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_events`
--

DROP TABLE IF EXISTS `rise_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_events` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `description` mediumtext NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `created_by` int(11) NOT NULL,
  `location` mediumtext DEFAULT NULL,
  `client_id` int(11) NOT NULL DEFAULT 0,
  `labels` text NOT NULL,
  `share_with` mediumtext DEFAULT NULL,
  `editable_google_event` tinyint(1) NOT NULL DEFAULT 0,
  `google_event_id` text NOT NULL,
  `deleted` int(11) NOT NULL DEFAULT 0,
  `lead_id` int(11) NOT NULL DEFAULT 0,
  `ticket_id` int(11) NOT NULL DEFAULT 0,
  `project_id` int(11) NOT NULL DEFAULT 0,
  `task_id` int(11) NOT NULL DEFAULT 0,
  `proposal_id` int(11) NOT NULL DEFAULT 0,
  `contract_id` int(11) NOT NULL DEFAULT 0,
  `subscription_id` int(11) NOT NULL DEFAULT 0,
  `invoice_id` int(11) NOT NULL DEFAULT 0,
  `order_id` int(11) NOT NULL DEFAULT 0,
  `estimate_id` int(11) NOT NULL DEFAULT 0,
  `related_user_id` int(11) NOT NULL DEFAULT 0,
  `next_recurring_time` datetime DEFAULT NULL,
  `no_of_cycles_completed` int(11) NOT NULL DEFAULT 0,
  `snoozing_time` datetime DEFAULT NULL,
  `reminder_status` enum('new','shown','done') NOT NULL DEFAULT 'new',
  `type` enum('event','reminder') NOT NULL DEFAULT 'event',
  `color` varchar(15) NOT NULL,
  `recurring` int(11) NOT NULL DEFAULT 0,
  `repeat_every` int(11) NOT NULL DEFAULT 0,
  `repeat_type` enum('days','weeks','months','years') DEFAULT NULL,
  `no_of_cycles` int(11) NOT NULL DEFAULT 0,
  `last_start_date` date DEFAULT NULL,
  `recurring_dates` longtext NOT NULL,
  `confirmed_by` text NOT NULL,
  `rejected_by` text NOT NULL,
  `files` text NOT NULL,
  `event_id` int(11) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `created_by` (`created_by`),
  KEY `project_id` (`project_id`),
  KEY `task_id` (`task_id`),
  KEY `recurring` (`recurring`),
  KEY `start_date` (`start_date`),
  KEY `end_date` (`end_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_events`
--

LOCK TABLES `rise_events` WRITE;
/*!40000 ALTER TABLE `rise_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_expense_categories`
--

DROP TABLE IF EXISTS `rise_expense_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_expense_categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_expense_categories`
--

LOCK TABLES `rise_expense_categories` WRITE;
/*!40000 ALTER TABLE `rise_expense_categories` DISABLE KEYS */;
INSERT INTO `rise_expense_categories` VALUES (1,'Miscellaneous expense',0);
/*!40000 ALTER TABLE `rise_expense_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_expenses`
--

DROP TABLE IF EXISTS `rise_expenses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_expenses` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `expense_date` date NOT NULL,
  `category_id` int(11) NOT NULL,
  `description` mediumtext DEFAULT NULL,
  `amount` double NOT NULL,
  `files` mediumtext NOT NULL,
  `title` text NOT NULL,
  `project_id` int(11) NOT NULL DEFAULT 0,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `tax_id` int(11) NOT NULL DEFAULT 0,
  `tax_id2` int(11) NOT NULL DEFAULT 0,
  `client_id` int(11) NOT NULL DEFAULT 0,
  `recurring` tinyint(4) NOT NULL DEFAULT 0,
  `recurring_expense_id` tinyint(4) NOT NULL DEFAULT 0,
  `repeat_every` int(11) NOT NULL DEFAULT 0,
  `repeat_type` enum('days','weeks','months','years') DEFAULT NULL,
  `no_of_cycles` int(11) NOT NULL DEFAULT 0,
  `next_recurring_date` date DEFAULT NULL,
  `no_of_cycles_completed` int(11) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `created_by` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `category_id` (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_expenses`
--

LOCK TABLES `rise_expenses` WRITE;
/*!40000 ALTER TABLE `rise_expenses` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_expenses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_file_category`
--

DROP TABLE IF EXISTS `rise_file_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_file_category` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` text DEFAULT NULL,
  `type` enum('project') NOT NULL DEFAULT 'project',
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_file_category`
--

LOCK TABLES `rise_file_category` WRITE;
/*!40000 ALTER TABLE `rise_file_category` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_file_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_folders`
--

DROP TABLE IF EXISTS `rise_folders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_folders` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `folder_id` varchar(255) NOT NULL,
  `parent_id` int(11) NOT NULL,
  `level` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `permissions` text DEFAULT NULL,
  `context` varchar(255) NOT NULL,
  `context_id` int(11) NOT NULL,
  `starred_by` mediumtext NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_folders`
--

LOCK TABLES `rise_folders` WRITE;
/*!40000 ALTER TABLE `rise_folders` DISABLE KEYS */;
INSERT INTO `rise_folders` VALUES (1,'Contratos','862eda6-764da-849b-81845-DFziuvxNRiI',0,'',1,'2026-06-11 13:44:21','','file_manager',0,'',0);
/*!40000 ALTER TABLE `rise_folders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_account_people`
--

DROP TABLE IF EXISTS `rise_gd_account_people`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_account_people` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `account_id` bigint(20) unsigned NOT NULL,
  `person_id` bigint(20) unsigned NOT NULL,
  `role` varchar(40) NOT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `is_financial_responsible` tinyint(1) NOT NULL DEFAULT 0,
  `receives_notifications` tinyint(1) NOT NULL DEFAULT 0,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `active_relation_key` varchar(190) GENERATED ALWAYS AS (if(`deleted` = 0 and `status` = 'active',concat(`account_id`,':',`person_id`,':',`role`),NULL)) STORED,
  `primary_account_id` bigint(20) unsigned GENERATED ALWAYS AS (if(`deleted` = 0 and `status` = 'active' and `is_primary` = 1,`account_id`,NULL)) STORED,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_active_relation` (`active_relation_key`),
  UNIQUE KEY `uniq_primary_account` (`primary_account_id`),
  KEY `idx_unit` (`unit_id`),
  KEY `idx_account` (`account_id`),
  KEY `idx_person` (`person_id`),
  KEY `idx_role` (`role`),
  KEY `idx_status` (`status`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=234 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_account_people`
--

LOCK TABLES `rise_gd_account_people` WRITE;
/*!40000 ALTER TABLE `rise_gd_account_people` DISABLE KEYS */;
INSERT INTO `rise_gd_account_people` VALUES (12,1,20,14,'owner',0,1,1,'ended','2026-06-18','2026-06-18',NULL,NULL,NULL,'2026-06-18 19:00:03','2026-06-18 19:00:06',1,1,0);
/*!40000 ALTER TABLE `rise_gd_account_people` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_addresses`
--

DROP TABLE IF EXISTS `rise_gd_addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_addresses` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `account_id` bigint(20) unsigned NOT NULL,
  `address_type` varchar(20) NOT NULL,
  `postal_code` varchar(20) DEFAULT NULL,
  `postal_code_normalized` varchar(20) DEFAULT NULL,
  `street` varchar(190) DEFAULT NULL,
  `number` varchar(30) DEFAULT NULL,
  `complement` varchar(120) DEFAULT NULL,
  `district` varchar(120) DEFAULT NULL,
  `city` varchar(120) DEFAULT NULL,
  `state` varchar(80) DEFAULT NULL,
  `country` varchar(80) DEFAULT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `primary_account_id` bigint(20) unsigned GENERATED ALWAYS AS (if(`deleted` = 0 and `status` = 'active' and `is_primary` = 1,`account_id`,NULL)) STORED,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_primary_address` (`primary_account_id`),
  KEY `idx_unit` (`unit_id`),
  KEY `idx_account` (`account_id`),
  KEY `idx_type` (`address_type`),
  KEY `idx_postal` (`postal_code_normalized`),
  KEY `idx_status` (`status`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=159 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_addresses`
--

LOCK TABLES `rise_gd_addresses` WRITE;
/*!40000 ALTER TABLE `rise_gd_addresses` DISABLE KEYS */;
INSERT INTO `rise_gd_addresses` VALUES (7,1,20,'main','01001-000','01001000','__smoke_street_one__','1',NULL,NULL,'São Paulo',NULL,'Brasil',0,'active',NULL,'2026-06-18 19:00:03','2026-06-18 19:00:03',1,1,1),(8,1,20,'billing','02002-000','02002000','__smoke_street_two__','2',NULL,NULL,'São Paulo',NULL,'Brasil',1,'active',NULL,'2026-06-18 19:00:03','2026-06-18 19:00:03',1,1,1);
/*!40000 ALTER TABLE `rise_gd_addresses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_attendance_records`
--

DROP TABLE IF EXISTS `rise_gd_attendance_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_attendance_records` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `attendance_session_id` bigint(20) unsigned NOT NULL,
  `class_id` bigint(20) unsigned NOT NULL,
  `school_profile_id` bigint(20) unsigned NOT NULL,
  `attendance_status` varchar(20) NOT NULL DEFAULT 'unmarked',
  `notes` varchar(500) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_attendance_student` (`attendance_session_id`,`school_profile_id`),
  KEY `idx_attendance_student_history` (`unit_id`,`school_profile_id`,`attendance_status`,`id`),
  KEY `idx_attendance_class` (`unit_id`,`class_id`,`attendance_session_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_attendance_records`
--

LOCK TABLES `rise_gd_attendance_records` WRITE;
/*!40000 ALTER TABLE `rise_gd_attendance_records` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_attendance_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_attendance_sessions`
--

DROP TABLE IF EXISTS `rise_gd_attendance_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_attendance_sessions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `class_id` bigint(20) unsigned NOT NULL,
  `attendance_date` date NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'open',
  `notes` text DEFAULT NULL,
  `lock_version` int(10) unsigned NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_attendance_session` (`unit_id`,`class_id`,`attendance_date`,`deleted`),
  KEY `idx_attendance_date` (`unit_id`,`attendance_date`,`status`,`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_attendance_sessions`
--

LOCK TABLES `rise_gd_attendance_sessions` WRITE;
/*!40000 ALTER TABLE `rise_gd_attendance_sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_attendance_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_audit_logs`
--

DROP TABLE IF EXISTS `rise_gd_audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_audit_logs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned DEFAULT NULL,
  `actor_type` varchar(20) DEFAULT NULL,
  `actor_id` bigint(20) unsigned DEFAULT NULL,
  `action` varchar(40) NOT NULL,
  `entity_type` varchar(60) DEFAULT NULL,
  `entity_id` bigint(20) unsigned DEFAULT NULL,
  `before_data` mediumtext DEFAULT NULL,
  `after_data` mediumtext DEFAULT NULL,
  `metadata` mediumtext DEFAULT NULL,
  `request_id` varchar(40) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_entity` (`entity_type`,`entity_id`),
  KEY `idx_actor` (`actor_id`),
  KEY `idx_created` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=8041 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_audit_logs`
--

LOCK TABLES `rise_gd_audit_logs` WRITE;
/*!40000 ALTER TABLE `rise_gd_audit_logs` DISABLE KEYS */;
INSERT INTO `rise_gd_audit_logs` VALUES (1,NULL,'system',NULL,'selftest','selftest',1,'{\"password\":\"***\",\"api_key\":\"***\",\"name\":\"ok\"}','{\"token\":\"***\",\"value\":42}',NULL,'85c98d2d303adc35','127.0.0.1','','2026-06-18 17:40:07'),(2,NULL,'system',NULL,'selftest','selftest',1,'{\"password\":\"***\",\"api_key\":\"***\",\"name\":\"ok\"}','{\"token\":\"***\",\"value\":42}',NULL,'f292d4058db7ef2a','127.0.0.1','','2026-06-18 17:56:25'),(3,NULL,'system',NULL,'selftest','selftest',1,'{\"password\":\"***\",\"api_key\":\"***\",\"name\":\"ok\"}','{\"token\":\"***\",\"value\":42}',NULL,'c7ccb4cae73f6a54','127.0.0.1','','2026-06-18 18:05:15'),(4,NULL,'system',NULL,'selftest','selftest',1,'{\"password\":\"***\",\"api_key\":\"***\",\"name\":\"ok\"}','{\"token\":\"***\",\"headers\":{\"Authorization\":\"***\",\"Cookie\":\"***\"},\"value\":42}',NULL,'1340f09c88acfb9c','127.0.0.1','','2026-06-18 18:06:46'),(5,NULL,'system',NULL,'selftest','selftest',1,'{\"password\":\"***\",\"api_key\":\"***\",\"name\":\"ok\"}','{\"token\":\"***\",\"headers\":{\"Authorization\":\"***\",\"Cookie\":\"***\"},\"value\":42}',NULL,'0c17340005a7d89f','127.0.0.1','','2026-06-18 18:07:24'),(6,NULL,'system',NULL,'selftest','selftest',1,'{\"password\":\"***\",\"api_key\":\"***\",\"name\":\"ok\"}','{\"token\":\"***\",\"headers\":{\"Authorization\":\"***\",\"Cookie\":\"***\"},\"value\":42}',NULL,'2830ab708849ee26','127.0.0.1','','2026-06-18 18:07:33'),(7,NULL,'staff',1,'create','unit',11,NULL,'{\"id\":\"11\",\"name\":\"__phase1_http_unit__\",\"legal_name\":null,\"document\":null,\"timezone\":\"UTC\",\"status\":\"active\",\"is_default\":\"0\",\"rise_client_id\":null,\"deleted\":\"0\",\"created_at\":\"2026-06-18 18:10:00\",\"updated_at\":\"2026-06-18 18:10:00\",\"created_by\":\"1\",\"updated_by\":\"1\"}',NULL,'cb6b8116b0fad598','::1','curl/8.19.0','2026-06-18 18:10:00'),(8,NULL,'staff',1,'create','unit',12,NULL,'{\"id\":\"12\",\"name\":\"__phase1_http_unit__\",\"legal_name\":null,\"document\":null,\"timezone\":\"UTC\",\"status\":\"active\",\"is_default\":\"0\",\"rise_client_id\":null,\"deleted\":\"0\",\"created_at\":\"2026-06-18 18:10:32\",\"updated_at\":\"2026-06-18 18:10:32\",\"created_by\":\"1\",\"updated_by\":\"1\"}',NULL,'cb0f5d35910c4db4','::1','curl/8.19.0','2026-06-18 18:10:32'),(9,NULL,'staff',1,'update','unit',12,'{\"id\":\"12\",\"name\":\"__phase1_http_unit__\",\"legal_name\":null,\"document\":null,\"timezone\":\"UTC\",\"status\":\"active\",\"is_default\":\"0\",\"rise_client_id\":null,\"deleted\":\"0\",\"created_at\":\"2026-06-18 18:10:32\",\"updated_at\":\"2026-06-18 18:10:32\",\"created_by\":\"1\",\"updated_by\":\"1\"}','{\"id\":\"12\",\"name\":\"__phase1_http_unit__\",\"legal_name\":\"Smoke edit\",\"document\":null,\"timezone\":\"UTC\",\"status\":\"active\",\"is_default\":\"0\",\"rise_client_id\":null,\"deleted\":\"0\",\"created_at\":\"2026-06-18 18:10:32\",\"updated_at\":\"2026-06-18 18:10:33\",\"created_by\":\"1\",\"updated_by\":\"1\"}',NULL,'e1ad9eb310c09f00','::1','curl/8.19.0','2026-06-18 18:10:33'),(10,NULL,'staff',1,'create','business_area',8,NULL,'{\"id\":\"8\",\"unit_id\":null,\"code\":\"__phase1_http_area__\",\"name\":\"Phase 1 HTTP Area\",\"status\":\"active\",\"deleted\":\"0\",\"created_at\":\"2026-06-18 18:10:33\",\"updated_at\":\"2026-06-18 18:10:33\",\"created_by\":\"1\",\"updated_by\":\"1\"}',NULL,'faa94eecd54d8fbb','::1','curl/8.19.0','2026-06-18 18:10:33'),(11,NULL,'staff',1,'update','business_area',8,'{\"id\":\"8\",\"unit_id\":null,\"code\":\"__phase1_http_area__\",\"name\":\"Phase 1 HTTP Area\",\"status\":\"active\",\"deleted\":\"0\",\"created_at\":\"2026-06-18 18:10:33\",\"updated_at\":\"2026-06-18 18:10:33\",\"created_by\":\"1\",\"updated_by\":\"1\"}','{\"id\":\"8\",\"unit_id\":null,\"code\":\"__phase1_http_area__\",\"name\":\"Phase 1 HTTP Area edited\",\"status\":\"active\",\"deleted\":\"0\",\"created_at\":\"2026-06-18 18:10:33\",\"updated_at\":\"2026-06-18 18:10:34\",\"created_by\":\"1\",\"updated_by\":\"1\"}',NULL,'f39a1d16ae550b02','::1','curl/8.19.0','2026-06-18 18:10:34'),(12,1,'staff',1,'create','cost_center',1,NULL,'{\"id\":\"1\",\"unit_id\":\"1\",\"business_area_id\":\"8\",\"parent_id\":null,\"code\":\"__phase1_http_cc__\",\"name\":\"Phase 1 HTTP CC\",\"type\":\"mixed\",\"status\":\"active\",\"deleted\":\"0\",\"created_at\":\"2026-06-18 18:10:34\",\"updated_at\":\"2026-06-18 18:10:34\",\"created_by\":\"1\",\"updated_by\":\"1\"}',NULL,'539e4f61b3e54b04','::1','curl/8.19.0','2026-06-18 18:10:34'),(13,1,'staff',1,'update','cost_center',1,'{\"id\":\"1\",\"unit_id\":\"1\",\"business_area_id\":\"8\",\"parent_id\":null,\"code\":\"__phase1_http_cc__\",\"name\":\"Phase 1 HTTP CC\",\"type\":\"mixed\",\"status\":\"active\",\"deleted\":\"0\",\"created_at\":\"2026-06-18 18:10:34\",\"updated_at\":\"2026-06-18 18:10:34\",\"created_by\":\"1\",\"updated_by\":\"1\"}','{\"id\":\"1\",\"unit_id\":\"1\",\"business_area_id\":\"8\",\"parent_id\":null,\"code\":\"__phase1_http_cc__\",\"name\":\"Phase 1 HTTP CC edited\",\"type\":\"cost\",\"status\":\"active\",\"deleted\":\"0\",\"created_at\":\"2026-06-18 18:10:34\",\"updated_at\":\"2026-06-18 18:10:35\",\"created_by\":\"1\",\"updated_by\":\"1\"}',NULL,'c0f31b618f2d219d','::1','curl/8.19.0','2026-06-18 18:10:35'),(14,1,'staff',1,'delete','cost_center',1,'{\"id\":\"1\",\"unit_id\":\"1\",\"business_area_id\":\"8\",\"parent_id\":null,\"code\":\"__phase1_http_cc__\",\"name\":\"Phase 1 HTTP CC edited\",\"type\":\"cost\",\"status\":\"active\",\"deleted\":\"0\",\"created_at\":\"2026-06-18 18:10:34\",\"updated_at\":\"2026-06-18 18:10:35\",\"created_by\":\"1\",\"updated_by\":\"1\"}',NULL,NULL,'cf40b78281f0b08f','::1','curl/8.19.0','2026-06-18 18:10:35'),(15,NULL,'staff',1,'delete','business_area',8,'{\"id\":\"8\",\"unit_id\":null,\"code\":\"__phase1_http_area__\",\"name\":\"Phase 1 HTTP Area edited\",\"status\":\"active\",\"deleted\":\"0\",\"created_at\":\"2026-06-18 18:10:33\",\"updated_at\":\"2026-06-18 18:10:34\",\"created_by\":\"1\",\"updated_by\":\"1\"}',NULL,NULL,'a58288879431dd7c','::1','curl/8.19.0','2026-06-18 18:10:35'),(16,NULL,'staff',1,'delete','unit',12,'{\"id\":\"12\",\"name\":\"__phase1_http_unit__\",\"legal_name\":\"Smoke edit\",\"document\":null,\"timezone\":\"UTC\",\"status\":\"active\",\"is_default\":\"0\",\"rise_client_id\":null,\"deleted\":\"0\",\"created_at\":\"2026-06-18 18:10:32\",\"updated_at\":\"2026-06-18 18:10:33\",\"created_by\":\"1\",\"updated_by\":\"1\"}',NULL,NULL,'a2a452e730915944','::1','curl/8.19.0','2026-06-18 18:10:36'),(17,NULL,'staff',1,'install','plugin',NULL,NULL,'{\"plugin_version\":\"0.1.0\",\"schema_applied\":[]}',NULL,'d3ff82dbc3401bc7','::1','curl/8.19.0','2026-06-18 18:12:22'),(18,NULL,'system',NULL,'uninstall','plugin',NULL,NULL,'{\"note\":\"Dados preservados; nenhuma tabela removida.\"}',NULL,'56d91ea2f5b8d434','127.0.0.1','','2026-06-18 18:12:22'),(19,NULL,'system',NULL,'selftest','selftest',1,'{\"password\":\"***\",\"api_key\":\"***\",\"name\":\"ok\"}','{\"token\":\"***\",\"headers\":{\"Authorization\":\"***\",\"Cookie\":\"***\"},\"value\":42}',NULL,'7f4d148fa578402d','127.0.0.1','','2026-06-18 18:18:35'),(20,NULL,'system',NULL,'uninstall','plugin',NULL,NULL,'{\"note\":\"Dados preservados; nenhuma tabela removida.\"}',NULL,'dece5f02e1d43fbb','127.0.0.1','','2026-06-18 18:18:36'),(21,NULL,'system',NULL,'selftest','selftest',1,'{\"password\":\"***\",\"api_key\":\"***\",\"name\":\"ok\"}','{\"token\":\"***\",\"headers\":{\"Authorization\":\"***\",\"Cookie\":\"***\"},\"value\":42}',NULL,'55a70d60ba3f5aec','127.0.0.1','','2026-06-18 18:19:31'),(22,NULL,'system',NULL,'selftest','selftest',1,'{\"password\":\"***\",\"api_key\":\"***\",\"name\":\"ok\"}','{\"token\":\"***\",\"headers\":{\"Authorization\":\"***\",\"Cookie\":\"***\"},\"value\":42}',NULL,'a117fa46af7e25cd','127.0.0.1','','2026-06-18 18:28:27'),(23,NULL,'system',NULL,'selftest','selftest',1,'{\"password\":\"***\",\"api_key\":\"***\",\"name\":\"ok\"}','{\"token\":\"***\",\"headers\":{\"Authorization\":\"***\",\"Cookie\":\"***\"},\"value\":42}',NULL,'4e189139c19abc53','127.0.0.1','','2026-06-18 18:52:03'),(125,1,'staff',1,'create','customer_account',20,NULL,'{\"id\":\"20\",\"unit_id\":\"1\",\"account_type\":\"family\",\"display_name\":\"__phase2a_http_account_1781809201\",\"normalized_name\":\"phase2a http account 1781809201\",\"legal_name\":null,\"trade_name\":null,\"document_type\":\"other\",\"document_number\":\"******9201\",\"document_number_normalized\":\"******9201\",\"email\":\"s***@example.test\",\"email_normalized\":\"s***@example.test\",\"phone\":\"*******5678\",\"phone_normalized\":\"*******5678\",\"whatsapp\":\"\",\"whatsapp_normalized\":\"\",\"status\":\"active\",\"rise_client_id\":null,\"notes\":\"***\",\"created_at\":\"2026-06-18 19:00:02\",\"updated_at\":\"2026-06-18 19:00:02\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,'b820cc3897c61e39','::1','Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.8655','2026-06-18 19:00:02'),(126,1,'staff',1,'status_change','customer_account',20,'{\"id\":\"20\",\"unit_id\":\"1\",\"account_type\":\"family\",\"display_name\":\"__phase2a_http_account_1781809201\",\"normalized_name\":\"phase2a http account 1781809201\",\"legal_name\":null,\"trade_name\":null,\"document_type\":\"other\",\"document_number\":\"******9201\",\"document_number_normalized\":\"******9201\",\"email\":\"s***@example.test\",\"email_normalized\":\"s***@example.test\",\"phone\":\"*******5678\",\"phone_normalized\":\"*******5678\",\"whatsapp\":\"\",\"whatsapp_normalized\":\"\",\"status\":\"active\",\"rise_client_id\":null,\"notes\":\"***\",\"created_at\":\"2026-06-18 19:00:02\",\"updated_at\":\"2026-06-18 19:00:02\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}','{\"id\":\"20\",\"unit_id\":\"1\",\"account_type\":\"family\",\"display_name\":\"__phase2a_http_account_1781809201_edited\",\"normalized_name\":\"phase2a http account 1781809201 edited\",\"legal_name\":null,\"trade_name\":null,\"document_type\":\"other\",\"document_number\":\"******9201\",\"document_number_normalized\":\"******9201\",\"email\":\"s***@example.test\",\"email_normalized\":\"s***@example.test\",\"phone\":\"*******5678\",\"phone_normalized\":\"*******5678\",\"whatsapp\":\"\",\"whatsapp_normalized\":\"\",\"status\":\"inactive\",\"rise_client_id\":null,\"notes\":null,\"created_at\":\"2026-06-18 19:00:02\",\"updated_at\":\"2026-06-18 19:00:02\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,'83def85bbc65e6ae','::1','Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.8655','2026-06-18 19:00:02'),(127,1,'staff',1,'create','person',14,NULL,'{\"id\":\"14\",\"unit_id\":\"1\",\"first_name\":null,\"last_name\":null,\"full_name\":\"__phase2a_http_person_1781809201\",\"normalized_name\":\"phase2a http person 1781809201\",\"preferred_name\":\"Smoke\",\"birth_date\":\"1995-04-03\",\"status\":\"active\",\"rise_user_id\":null,\"rise_contact_id\":null,\"notes\":\"***\",\"created_at\":\"2026-06-18 19:00:02\",\"updated_at\":\"2026-06-18 19:00:02\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,'259e51006efc5a4b','::1','Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.8655','2026-06-18 19:00:02'),(128,1,'staff',1,'status_change','person',14,'{\"id\":\"14\",\"unit_id\":\"1\",\"first_name\":null,\"last_name\":null,\"full_name\":\"__phase2a_http_person_1781809201\",\"normalized_name\":\"phase2a http person 1781809201\",\"preferred_name\":\"Smoke\",\"birth_date\":\"1995-04-03\",\"status\":\"active\",\"rise_user_id\":null,\"rise_contact_id\":null,\"notes\":\"***\",\"created_at\":\"2026-06-18 19:00:02\",\"updated_at\":\"2026-06-18 19:00:02\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}','{\"id\":\"14\",\"unit_id\":\"1\",\"first_name\":null,\"last_name\":null,\"full_name\":\"__phase2a_http_person_1781809201_edited\",\"normalized_name\":\"phase2a http person 1781809201 edited\",\"preferred_name\":\"Smoke\",\"birth_date\":\"1995-04-03\",\"status\":\"inactive\",\"rise_user_id\":null,\"rise_contact_id\":null,\"notes\":null,\"created_at\":\"2026-06-18 19:00:02\",\"updated_at\":\"2026-06-18 19:00:02\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,'37d22120cf73bdea','::1','Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.8655','2026-06-18 19:00:02'),(129,1,'staff',1,'create','account_person',12,NULL,'{\"id\":\"12\",\"unit_id\":\"1\",\"account_id\":\"20\",\"person_id\":\"14\",\"role\":\"owner\",\"is_primary\":\"1\",\"is_financial_responsible\":\"1\",\"receives_notifications\":\"1\",\"status\":\"active\",\"start_date\":\"2026-06-18\",\"end_date\":null,\"notes\":null,\"active_relation_key\":\"20:14:owner\",\"primary_account_id\":\"20\",\"created_at\":\"2026-06-18 19:00:03\",\"updated_at\":\"2026-06-18 19:00:03\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,'502db2480467cbd1','::1','Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.8655','2026-06-18 19:00:03'),(130,1,'staff',1,'create','contact_method',13,NULL,'{\"id\":\"13\",\"unit_id\":\"1\",\"person_id\":\"14\",\"contact_type\":\"phone\",\"label\":\"Smoke\",\"value\":\"*******4321\",\"normalized_value\":\"*******4321\",\"is_primary\":\"1\",\"receives_notifications\":\"0\",\"is_verified\":\"0\",\"status\":\"active\",\"primary_contact_key\":\"14:phone\",\"created_at\":\"2026-06-18 19:00:03\",\"updated_at\":\"2026-06-18 19:00:03\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,'4145de5e5693431d','::1','Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.8655','2026-06-18 19:00:03'),(131,1,'staff',1,'create','address',7,NULL,'{\"id\":\"7\",\"unit_id\":\"1\",\"account_id\":\"20\",\"address_type\":\"main\",\"postal_code\":\"***\",\"postal_code_normalized\":\"***\",\"street\":\"***\",\"number\":\"***\",\"complement\":null,\"district\":null,\"city\":\"São Paulo\",\"state\":null,\"country\":\"Brasil\",\"is_primary\":\"1\",\"status\":\"active\",\"primary_account_id\":\"20\",\"created_at\":\"2026-06-18 19:00:03\",\"updated_at\":\"2026-06-18 19:00:03\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,'d97c34da7723ed40','::1','Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.8655','2026-06-18 19:00:03'),(132,1,'staff',1,'create','address',8,NULL,'{\"id\":\"8\",\"unit_id\":\"1\",\"account_id\":\"20\",\"address_type\":\"billing\",\"postal_code\":\"***\",\"postal_code_normalized\":\"***\",\"street\":\"***\",\"number\":\"***\",\"complement\":null,\"district\":null,\"city\":\"São Paulo\",\"state\":null,\"country\":\"Brasil\",\"is_primary\":\"1\",\"status\":\"active\",\"primary_account_id\":\"20\",\"created_at\":\"2026-06-18 19:00:03\",\"updated_at\":\"2026-06-18 19:00:03\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,'dbaffe569c10d2e8','::1','Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.8655','2026-06-18 19:00:03'),(133,1,'staff',1,'primary_change','address',8,NULL,NULL,'{\"previous_address_id\":7}','dbaffe569c10d2e8','::1','Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.8655','2026-06-18 19:00:03'),(134,1,'staff',1,'create','customer_account',21,NULL,'{\"id\":\"21\",\"unit_id\":\"1\",\"account_type\":\"family\",\"display_name\":\"__phase2a_http_duplicate_1781809201\",\"normalized_name\":\"phase2a http duplicate 1781809201\",\"legal_name\":null,\"trade_name\":null,\"document_type\":\"other\",\"document_number\":\"******9201\",\"document_number_normalized\":\"******9201\",\"email\":\"\",\"email_normalized\":\"\",\"phone\":\"\",\"phone_normalized\":\"\",\"whatsapp\":\"\",\"whatsapp_normalized\":\"\",\"status\":\"active\",\"rise_client_id\":null,\"notes\":null,\"created_at\":\"2026-06-18 19:00:04\",\"updated_at\":\"2026-06-18 19:00:04\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,'ae210debca51342f','::1','Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.8655','2026-06-18 19:00:04'),(135,1,'staff',1,'duplicate_override','customer_account',21,NULL,NULL,'{\"matches\":[20]}','ae210debca51342f','::1','Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.8655','2026-06-18 19:00:04'),(136,1,'staff',1,'delete','customer_account',21,'{\"id\":\"21\",\"unit_id\":\"1\",\"account_type\":\"family\",\"display_name\":\"__phase2a_http_duplicate_1781809201\",\"normalized_name\":\"phase2a http duplicate 1781809201\",\"legal_name\":null,\"trade_name\":null,\"document_type\":\"other\",\"document_number\":\"******9201\",\"document_number_normalized\":\"******9201\",\"email\":\"\",\"email_normalized\":\"\",\"phone\":\"\",\"phone_normalized\":\"\",\"whatsapp\":\"\",\"whatsapp_normalized\":\"\",\"status\":\"active\",\"rise_client_id\":null,\"notes\":null,\"created_at\":\"2026-06-18 19:00:04\",\"updated_at\":\"2026-06-18 19:00:04\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,'{\"reason\":\"limpeza lógica do smoke\"}','3933f29f0711f776','::1','Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.8655','2026-06-18 19:00:05'),(137,1,'staff',1,'delete','address',7,'{\"id\":\"7\",\"unit_id\":\"1\",\"account_id\":\"20\",\"address_type\":\"main\",\"postal_code\":\"***\",\"postal_code_normalized\":\"***\",\"street\":\"***\",\"number\":\"***\",\"complement\":null,\"district\":null,\"city\":\"São Paulo\",\"state\":null,\"country\":\"Brasil\",\"is_primary\":\"0\",\"status\":\"active\",\"primary_account_id\":null,\"created_at\":\"2026-06-18 19:00:03\",\"updated_at\":\"2026-06-18 19:00:03\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,'{\"reason\":\"limpeza lógica do smoke\"}','33a99988bc7f3fde','::1','Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.8655','2026-06-18 19:00:05'),(138,1,'staff',1,'delete','address',8,'{\"id\":\"8\",\"unit_id\":\"1\",\"account_id\":\"20\",\"address_type\":\"billing\",\"postal_code\":\"***\",\"postal_code_normalized\":\"***\",\"street\":\"***\",\"number\":\"***\",\"complement\":null,\"district\":null,\"city\":\"São Paulo\",\"state\":null,\"country\":\"Brasil\",\"is_primary\":\"1\",\"status\":\"active\",\"primary_account_id\":\"20\",\"created_at\":\"2026-06-18 19:00:03\",\"updated_at\":\"2026-06-18 19:00:03\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,'{\"reason\":\"limpeza lógica do smoke\"}','6205555e47f7b246','::1','Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.8655','2026-06-18 19:00:05'),(139,1,'staff',1,'delete','contact_method',13,'{\"id\":\"13\",\"unit_id\":\"1\",\"person_id\":\"14\",\"contact_type\":\"phone\",\"label\":\"Smoke\",\"value\":\"*******4321\",\"normalized_value\":\"*******4321\",\"is_primary\":\"1\",\"receives_notifications\":\"0\",\"is_verified\":\"0\",\"status\":\"active\",\"primary_contact_key\":\"14:phone\",\"created_at\":\"2026-06-18 19:00:03\",\"updated_at\":\"2026-06-18 19:00:03\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,'{\"reason\":\"limpeza lógica do smoke\"}','1258b15666ab68a5','::1','Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.8655','2026-06-18 19:00:05'),(140,1,'staff',1,'end','account_person',12,'{\"id\":\"12\",\"unit_id\":\"1\",\"account_id\":\"20\",\"person_id\":\"14\",\"role\":\"owner\",\"is_primary\":\"1\",\"is_financial_responsible\":\"1\",\"receives_notifications\":\"1\",\"status\":\"active\",\"start_date\":\"2026-06-18\",\"end_date\":null,\"notes\":null,\"active_relation_key\":\"20:14:owner\",\"primary_account_id\":\"20\",\"created_at\":\"2026-06-18 19:00:03\",\"updated_at\":\"2026-06-18 19:00:03\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}','{\"id\":\"12\",\"unit_id\":\"1\",\"account_id\":\"20\",\"person_id\":\"14\",\"role\":\"owner\",\"is_primary\":\"0\",\"is_financial_responsible\":\"1\",\"receives_notifications\":\"1\",\"status\":\"ended\",\"start_date\":\"2026-06-18\",\"end_date\":\"2026-06-18\",\"notes\":null,\"active_relation_key\":null,\"primary_account_id\":null,\"created_at\":\"2026-06-18 19:00:03\",\"updated_at\":\"2026-06-18 19:00:06\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}','{\"reason\":\"limpeza lógica do smoke\"}','47a3126fbc0e4968','::1','Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.8655','2026-06-18 19:00:06'),(141,1,'staff',1,'delete','person',14,'{\"id\":\"14\",\"unit_id\":\"1\",\"first_name\":null,\"last_name\":null,\"full_name\":\"__phase2a_http_person_1781809201_edited\",\"normalized_name\":\"phase2a http person 1781809201 edited\",\"preferred_name\":\"Smoke\",\"birth_date\":\"1995-04-03\",\"status\":\"inactive\",\"rise_user_id\":null,\"rise_contact_id\":null,\"notes\":null,\"created_at\":\"2026-06-18 19:00:02\",\"updated_at\":\"2026-06-18 19:00:02\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,'{\"reason\":\"limpeza lógica do smoke\"}','3c45964b8281a92f','::1','Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.8655','2026-06-18 19:00:06'),(142,1,'staff',1,'delete','customer_account',20,'{\"id\":\"20\",\"unit_id\":\"1\",\"account_type\":\"family\",\"display_name\":\"__phase2a_http_account_1781809201_edited\",\"normalized_name\":\"phase2a http account 1781809201 edited\",\"legal_name\":null,\"trade_name\":null,\"document_type\":\"other\",\"document_number\":\"******9201\",\"document_number_normalized\":\"******9201\",\"email\":\"s***@example.test\",\"email_normalized\":\"s***@example.test\",\"phone\":\"*******5678\",\"phone_normalized\":\"*******5678\",\"whatsapp\":\"\",\"whatsapp_normalized\":\"\",\"status\":\"inactive\",\"rise_client_id\":null,\"notes\":null,\"created_at\":\"2026-06-18 19:00:02\",\"updated_at\":\"2026-06-18 19:00:02\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,'{\"reason\":\"limpeza lógica do smoke\"}','afefa5160358ca0e','::1','Mozilla/5.0 (Windows NT; Windows NT 10.0; pt-BR) WindowsPowerShell/5.1.26100.8655','2026-06-18 19:00:06'),(143,NULL,'system',NULL,'uninstall','plugin',NULL,NULL,'{\"note\":\"Dados preservados; nenhuma tabela removida.\"}',NULL,'24e961ef5c62bd2d','127.0.0.1','','2026-06-18 19:01:14'),(224,NULL,'system',NULL,'uninstall','plugin',NULL,NULL,'{\"note\":\"Dados preservados; nenhuma tabela removida.\"}',NULL,'3498e62a13dd1bbd','127.0.0.1','','2026-06-18 21:45:13'),(545,NULL,'system',NULL,'uninstall','plugin',NULL,NULL,'{\"note\":\"Dados preservados; nenhuma tabela removida.\"}',NULL,'76dcc6cd785264fc','127.0.0.1','','2026-06-18 22:32:31'),(810,NULL,'system',NULL,'uninstall','plugin',NULL,NULL,'{\"note\":\"Dados preservados; nenhuma tabela removida.\"}',NULL,'5a608d14ab6cc649','127.0.0.1','','2026-06-18 23:23:12'),(1037,NULL,'system',NULL,'uninstall','plugin',NULL,NULL,'{\"note\":\"Dados preservados; nenhuma tabela removida.\"}',NULL,'8c754fe69aec4663','127.0.0.1','','2026-06-18 23:37:01'),(1384,1,'system',NULL,'create','resource',34,NULL,'{\"id\":\"34\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDRACEnc178183668834546500\",\"name\":\"GD temporal race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDRACEnc178183668834546500\",\"created_at\":\"2026-06-19 02:38:08\",\"updated_at\":\"2026-06-19 02:38:08\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'319db5c348975f76','127.0.0.1','','2026-06-19 02:38:08'),(1385,1,'system',NULL,'create','resource_block',7,NULL,'{\"id\":\"7\",\"unit_id\":\"1\",\"resource_id\":\"34\",\"block_type\":\"maintenance\",\"starts_at_utc\":\"2099-01-01 12:00:00\",\"ends_at_utc\":\"2099-01-01 13:00:00\",\"title\":\"Race\",\"reason\":\"Concurrency test\",\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"34:maintenance:2099-01-01 12:00:00:2099-01-01 13:00:00\",\"created_at\":\"2026-06-19 02:38:09\",\"updated_at\":\"2026-06-19 02:38:09\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'6652889fe702a7f3','127.0.0.1','','2026-06-19 02:38:09'),(1386,1,'system',NULL,'create','resource',35,NULL,'{\"id\":\"35\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDRACEmanual\",\"name\":\"GD temporal race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDRACEmanual\",\"created_at\":\"2026-06-19 02:38:14\",\"updated_at\":\"2026-06-19 02:38:14\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'490ad723fcabf93f','127.0.0.1','','2026-06-19 02:38:14'),(1387,1,'system',NULL,'create','resource_block',8,NULL,'{\"id\":\"8\",\"unit_id\":\"1\",\"resource_id\":\"35\",\"block_type\":\"maintenance\",\"starts_at_utc\":\"2099-01-01 12:00:00\",\"ends_at_utc\":\"2099-01-01 13:00:00\",\"title\":\"Race\",\"reason\":\"Concurrency test\",\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"35:maintenance:2099-01-01 12:00:00:2099-01-01 13:00:00\",\"created_at\":\"2026-06-19 02:38:15\",\"updated_at\":\"2026-06-19 02:38:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'b4067c2313678939','127.0.0.1','','2026-06-19 02:38:15'),(1388,1,'system',NULL,'create','resource',36,NULL,'{\"id\":\"36\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDRACEnc178183670392246664\",\"name\":\"GD temporal race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDRACEnc178183670392246664\",\"created_at\":\"2026-06-19 02:38:24\",\"updated_at\":\"2026-06-19 02:38:24\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'e85620dfe1c73dd5','127.0.0.1','','2026-06-19 02:38:24'),(1389,1,'system',NULL,'create','resource_block',9,NULL,'{\"id\":\"9\",\"unit_id\":\"1\",\"resource_id\":\"36\",\"block_type\":\"maintenance\",\"starts_at_utc\":\"2099-01-01 12:00:00\",\"ends_at_utc\":\"2099-01-01 13:00:00\",\"title\":\"Race\",\"reason\":\"Concurrency test\",\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"36:maintenance:2099-01-01 12:00:00:2099-01-01 13:00:00\",\"created_at\":\"2026-06-19 02:38:24\",\"updated_at\":\"2026-06-19 02:38:24\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'cf44d337c9bb9e8a','127.0.0.1','','2026-06-19 02:38:24'),(1390,1,'system',NULL,'create','resource',37,NULL,'{\"id\":\"37\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDRACEdebug\",\"name\":\"GD temporal race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDRACEdebug\",\"created_at\":\"2026-06-19 02:38:34\",\"updated_at\":\"2026-06-19 02:38:34\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'291ea4bef362acd3','127.0.0.1','','2026-06-19 02:38:34'),(1391,1,'system',NULL,'create','resource_block',10,NULL,'{\"id\":\"10\",\"unit_id\":\"1\",\"resource_id\":\"37\",\"block_type\":\"maintenance\",\"starts_at_utc\":\"2099-01-01 12:00:00\",\"ends_at_utc\":\"2099-01-01 13:00:00\",\"title\":\"Race\",\"reason\":\"Concurrency test\",\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"37:maintenance:2099-01-01 12:00:00:2099-01-01 13:00:00\",\"created_at\":\"2026-06-19 02:38:34\",\"updated_at\":\"2026-06-19 02:38:34\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'47a0c88c374e4bde','127.0.0.1','','2026-06-19 02:38:34'),(1392,1,'system',NULL,'create','resource',38,NULL,'{\"id\":\"38\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDRACEnc178183672654046304\",\"name\":\"GD temporal race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDRACEnc178183672654046304\",\"created_at\":\"2026-06-19 02:38:47\",\"updated_at\":\"2026-06-19 02:38:47\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'1e896ec9c3acb1ae','127.0.0.1','','2026-06-19 02:38:47'),(1393,1,'system',NULL,'create','resource_block',11,NULL,'{\"id\":\"11\",\"unit_id\":\"1\",\"resource_id\":\"38\",\"block_type\":\"maintenance\",\"starts_at_utc\":\"2099-01-01 12:00:00\",\"ends_at_utc\":\"2099-01-01 13:00:00\",\"title\":\"Race\",\"reason\":\"Concurrency test\",\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"38:maintenance:2099-01-01 12:00:00:2099-01-01 13:00:00\",\"created_at\":\"2026-06-19 02:38:48\",\"updated_at\":\"2026-06-19 02:38:48\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'e3d57faa7067346a','127.0.0.1','','2026-06-19 02:38:48'),(1487,1,'system',NULL,'create','resource',41,NULL,'{\"id\":\"41\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDRACEnc178183710063434408\",\"name\":\"GD temporal race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDRACEnc178183710063434408\",\"created_at\":\"2026-06-19 02:45:01\",\"updated_at\":\"2026-06-19 02:45:01\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'720646873c359d8b','127.0.0.1','','2026-06-19 02:45:01'),(1488,1,'system',NULL,'create','resource_block',15,NULL,'{\"id\":\"15\",\"unit_id\":\"1\",\"resource_id\":\"41\",\"block_type\":\"maintenance\",\"starts_at_utc\":\"2099-01-01 12:00:00\",\"ends_at_utc\":\"2099-01-01 13:00:00\",\"title\":\"Race\",\"reason\":\"Concurrency test\",\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"41:maintenance:2099-01-01 12:00:00:2099-01-01 13:00:00\",\"created_at\":\"2026-06-19 02:45:01\",\"updated_at\":\"2026-06-19 02:45:01\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'c24bac55095e9bae','127.0.0.1','','2026-06-19 02:45:01'),(1489,1,'system',NULL,'create','resource',42,NULL,'{\"id\":\"42\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDRACEhttphomolog\",\"name\":\"GD temporal race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDRACEhttphomolog\",\"created_at\":\"2026-06-19 02:49:18\",\"updated_at\":\"2026-06-19 02:49:18\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'930ce091992b5340','127.0.0.1','','2026-06-19 02:49:18'),(1490,1,'staff',1,'create','resource_availability_rule',10,NULL,'{\"id\":\"10\",\"unit_id\":\"1\",\"resource_id\":\"42\",\"weekday\":\"1\",\"start_time\":\"09:00:00\",\"end_time\":\"10:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"42:1:09:00:00:10:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 02:49:18\",\"updated_at\":\"2026-06-19 02:49:18\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,'9f93240f3c1683b8','::1','curl/8.19.0','2026-06-19 02:49:18'),(1491,1,'staff',1,'create','resource_availability_exception',10,NULL,'{\"id\":\"10\",\"unit_id\":\"1\",\"resource_id\":\"42\",\"exception_type\":\"open\",\"starts_at_utc\":\"2098-01-06 13:00:00\",\"ends_at_utc\":\"2098-01-06 14:00:00\",\"title\":\"HTTP open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"42:open:2098-01-06 13:00:00:2098-01-06 14:00:00\",\"created_at\":\"2026-06-19 02:49:18\",\"updated_at\":\"2026-06-19 02:49:18\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,'e871cca200941e9b','::1','curl/8.19.0','2026-06-19 02:49:18'),(1492,1,'staff',1,'create','resource_block',16,NULL,'{\"id\":\"16\",\"unit_id\":\"1\",\"resource_id\":\"42\",\"block_type\":\"maintenance\",\"starts_at_utc\":\"2098-01-07 13:00:00\",\"ends_at_utc\":\"2098-01-07 14:00:00\",\"title\":\"HTTP block\",\"reason\":\"HTTP test\",\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"42:maintenance:2098-01-07 13:00:00:2098-01-07 14:00:00\",\"created_at\":\"2026-06-19 02:49:18\",\"updated_at\":\"2026-06-19 02:49:18\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,'917ccdaf666d5dd7','::1','curl/8.19.0','2026-06-19 02:49:18'),(1493,1,'system',NULL,'create','resource',43,NULL,'{\"id\":\"43\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDRACEhttphomolog2\",\"name\":\"GD temporal race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDRACEhttphomolog2\",\"created_at\":\"2026-06-19 02:49:43\",\"updated_at\":\"2026-06-19 02:49:43\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'924400178080237a','127.0.0.1','','2026-06-19 02:49:43'),(1494,1,'staff',1,'create','resource_availability_rule',11,NULL,'{\"id\":\"11\",\"unit_id\":\"1\",\"resource_id\":\"43\",\"weekday\":\"1\",\"start_time\":\"09:00:00\",\"end_time\":\"10:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"43:1:09:00:00:10:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 02:49:43\",\"updated_at\":\"2026-06-19 02:49:43\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,'0eb2752e818db12a','::1','curl/8.19.0','2026-06-19 02:49:43'),(1495,1,'staff',1,'create','resource_availability_exception',11,NULL,'{\"id\":\"11\",\"unit_id\":\"1\",\"resource_id\":\"43\",\"exception_type\":\"open\",\"starts_at_utc\":\"2098-01-06 13:00:00\",\"ends_at_utc\":\"2098-01-06 14:00:00\",\"title\":\"HTTP open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"43:open:2098-01-06 13:00:00:2098-01-06 14:00:00\",\"created_at\":\"2026-06-19 02:49:43\",\"updated_at\":\"2026-06-19 02:49:43\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,'76516bf9f3b7772c','::1','curl/8.19.0','2026-06-19 02:49:43'),(1496,1,'staff',1,'create','resource_block',17,NULL,'{\"id\":\"17\",\"unit_id\":\"1\",\"resource_id\":\"43\",\"block_type\":\"maintenance\",\"starts_at_utc\":\"2098-01-07 13:00:00\",\"ends_at_utc\":\"2098-01-07 14:00:00\",\"title\":\"HTTP block\",\"reason\":\"HTTP test\",\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"43:maintenance:2098-01-07 13:00:00:2098-01-07 14:00:00\",\"created_at\":\"2026-06-19 02:49:43\",\"updated_at\":\"2026-06-19 02:49:43\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,'1b44eb31fd52a66d','::1','curl/8.19.0','2026-06-19 02:49:43'),(1497,1,'staff',1,'delete','resource_availability_rule',11,'{\"id\":\"11\",\"unit_id\":\"1\",\"resource_id\":\"43\",\"weekday\":\"1\",\"start_time\":\"09:00:00\",\"end_time\":\"10:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"43:1:09:00:00:10:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 02:49:43\",\"updated_at\":\"2026-06-19 02:49:43\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,NULL,'8c6ef2a9da7fd994','::1','curl/8.19.0','2026-06-19 02:49:44'),(1498,1,'staff',1,'delete','resource_availability_exception',11,'{\"id\":\"11\",\"unit_id\":\"1\",\"resource_id\":\"43\",\"exception_type\":\"open\",\"starts_at_utc\":\"2098-01-06 13:00:00\",\"ends_at_utc\":\"2098-01-06 14:00:00\",\"title\":\"HTTP open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"43:open:2098-01-06 13:00:00:2098-01-06 14:00:00\",\"created_at\":\"2026-06-19 02:49:43\",\"updated_at\":\"2026-06-19 02:49:43\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,NULL,'309d6db6bcf3a0fa','::1','curl/8.19.0','2026-06-19 02:49:44'),(1499,1,'staff',1,'delete','resource_block',17,'{\"id\":\"17\",\"unit_id\":\"1\",\"resource_id\":\"43\",\"block_type\":\"maintenance\",\"starts_at_utc\":\"2098-01-07 13:00:00\",\"ends_at_utc\":\"2098-01-07 14:00:00\",\"title\":\"HTTP block\",\"reason\":\"HTTP test\",\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"43:maintenance:2098-01-07 13:00:00:2098-01-07 14:00:00\",\"created_at\":\"2026-06-19 02:49:43\",\"updated_at\":\"2026-06-19 02:49:43\",\"created_by\":\"1\",\"updated_by\":\"1\",\"deleted\":\"0\"}',NULL,NULL,'3eb474372cc7968f','::1','curl/8.19.0','2026-06-19 02:49:45'),(1500,NULL,'system',NULL,'uninstall','plugin',NULL,NULL,'{\"note\":\"Dados preservados; nenhuma tabela removida.\"}',NULL,'b08cd4ac65e78278','127.0.0.1','','2026-06-19 02:49:49'),(1594,1,'system',NULL,'create','resource',46,NULL,'{\"id\":\"46\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDRACEnc178183752330945820\",\"name\":\"GD temporal race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDRACEnc178183752330945820\",\"created_at\":\"2026-06-19 02:52:03\",\"updated_at\":\"2026-06-19 02:52:03\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'58deb00bf6d644fd','127.0.0.1','','2026-06-19 02:52:03'),(1595,1,'system',NULL,'create','resource_block',21,NULL,'{\"id\":\"21\",\"unit_id\":\"1\",\"resource_id\":\"46\",\"block_type\":\"maintenance\",\"starts_at_utc\":\"2099-01-01 12:00:00\",\"ends_at_utc\":\"2099-01-01 13:00:00\",\"title\":\"Race\",\"reason\":\"Concurrency test\",\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"46:maintenance:2099-01-01 12:00:00:2099-01-01 13:00:00\",\"created_at\":\"2026-06-19 02:52:04\",\"updated_at\":\"2026-06-19 02:52:04\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'b5099c06c1e46e57','127.0.0.1','','2026-06-19 02:52:04'),(1596,NULL,'system',NULL,'uninstall','plugin',NULL,NULL,'{\"note\":\"Dados preservados; nenhuma tabela removida.\"}',NULL,'08941e21253b74fc','127.0.0.1','','2026-06-19 02:52:04'),(1690,1,'system',NULL,'create','resource',49,NULL,'{\"id\":\"49\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDRACEnc178187850312226568\",\"name\":\"GD temporal race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDRACEnc178187850312226568\",\"created_at\":\"2026-06-19 14:15:03\",\"updated_at\":\"2026-06-19 14:15:03\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'156b7430dad52db2','127.0.0.1','','2026-06-19 14:15:03'),(1691,1,'system',NULL,'create','resource_block',25,NULL,'{\"id\":\"25\",\"unit_id\":\"1\",\"resource_id\":\"49\",\"block_type\":\"maintenance\",\"starts_at_utc\":\"2099-01-01 12:00:00\",\"ends_at_utc\":\"2099-01-01 13:00:00\",\"title\":\"Race\",\"reason\":\"Concurrency test\",\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"49:maintenance:2099-01-01 12:00:00:2099-01-01 13:00:00\",\"created_at\":\"2026-06-19 14:15:03\",\"updated_at\":\"2026-06-19 14:15:03\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'bbbd767d57bb10a3','127.0.0.1','','2026-06-19 14:15:03'),(1984,1,'system',NULL,'create','resource',62,NULL,'{\"id\":\"62\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17818795659631\",\"name\":\"GD booking race 1\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17818795659631\",\"created_at\":\"2026-06-19 14:32:46\",\"updated_at\":\"2026-06-19 14:32:46\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'3282663cf1133118','127.0.0.1','','2026-06-19 14:32:46'),(1989,1,'system',NULL,'create','resource_availability_exception',30,NULL,'{\"id\":\"30\",\"unit_id\":\"1\",\"resource_id\":\"62\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"62:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 14:32:46\",\"updated_at\":\"2026-06-19 14:32:46\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'3282663cf1133118','127.0.0.1','','2026-06-19 14:32:46'),(2060,1,'system',NULL,'booking_created','booking',31,NULL,'{\"booking_number\":\"RES-2026-000001\",\"customer_account_id\":null,\"contact_person_id\":null,\"booking_type\":\"internal\",\"title\":\"Concurrency booking\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-07-20 15:00:00\",\"ends_at_utc\":\"2099-07-20 16:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":62,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"}],\"timezone\":\"America/Sao_Paulo\"}','bc66dd010c4e8618','127.0.0.1','','2026-06-19 14:32:46'),(2061,1,'system',NULL,'booking_conflict_rejected','booking',0,NULL,NULL,'{\"booking_number\":\"RES-2026-000002\",\"reason\":\"gd_booking_duplicate\"}','0e1853900df4636c','127.0.0.1','','2026-06-19 14:32:46'),(2062,1,'system',NULL,'create','resource',66,NULL,'{\"id\":\"66\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17818795667201\",\"name\":\"GD booking race 1\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17818795667201\",\"created_at\":\"2026-06-19 14:32:46\",\"updated_at\":\"2026-06-19 14:32:46\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'71fb2ef8162ad566','127.0.0.1','','2026-06-19 14:32:46'),(2063,1,'system',NULL,'create','resource_availability_exception',37,NULL,'{\"id\":\"37\",\"unit_id\":\"1\",\"resource_id\":\"66\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"66:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 14:32:46\",\"updated_at\":\"2026-06-19 14:32:46\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'71fb2ef8162ad566','127.0.0.1','','2026-06-19 14:32:46'),(2064,1,'system',NULL,'create','resource',67,NULL,'{\"id\":\"67\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17818795667202\",\"name\":\"GD booking race 2\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17818795667202\",\"created_at\":\"2026-06-19 14:32:46\",\"updated_at\":\"2026-06-19 14:32:46\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'71fb2ef8162ad566','127.0.0.1','','2026-06-19 14:32:46'),(2065,1,'system',NULL,'create','resource_availability_exception',38,NULL,'{\"id\":\"38\",\"unit_id\":\"1\",\"resource_id\":\"67\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"67:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 14:32:46\",\"updated_at\":\"2026-06-19 14:32:46\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'71fb2ef8162ad566','127.0.0.1','','2026-06-19 14:32:46'),(2066,1,'system',NULL,'booking_created','booking',32,NULL,'{\"booking_number\":\"RES-2026-000003\",\"customer_account_id\":null,\"contact_person_id\":null,\"booking_type\":\"internal\",\"title\":\"Concurrency booking\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-07-20 15:00:00\",\"ends_at_utc\":\"2099-07-20 16:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":66,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"},{\"resource_id\":67,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"}],\"timezone\":\"America/Sao_Paulo\"}','e87bbe835129fee6','127.0.0.1','','2026-06-19 14:32:47'),(2067,1,'system',NULL,'booking_conflict_rejected','booking',0,NULL,NULL,'{\"booking_number\":\"RES-2026-000004\",\"reason\":\"gd_booking_duplicate\"}','261529864551e06f','127.0.0.1','','2026-06-19 14:32:47'),(2190,1,'system',NULL,'create','resource',73,NULL,'{\"id\":\"73\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDRACEnc178187985052824552\",\"name\":\"GD temporal race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDRACEnc178187985052824552\",\"created_at\":\"2026-06-19 14:37:30\",\"updated_at\":\"2026-06-19 14:37:30\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'38b45dc6083657cd','127.0.0.1','','2026-06-19 14:37:30'),(2191,1,'system',NULL,'create','resource_block',38,NULL,'{\"id\":\"38\",\"unit_id\":\"1\",\"resource_id\":\"73\",\"block_type\":\"maintenance\",\"starts_at_utc\":\"2099-01-01 12:00:00\",\"ends_at_utc\":\"2099-01-01 13:00:00\",\"title\":\"Race\",\"reason\":\"Concurrency test\",\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"73:maintenance:2099-01-01 12:00:00:2099-01-01 13:00:00\",\"created_at\":\"2026-06-19 14:37:31\",\"updated_at\":\"2026-06-19 14:37:31\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'a5710285beebf3c0','127.0.0.1','','2026-06-19 14:37:31'),(2192,1,'system',NULL,'create','resource',74,NULL,'{\"id\":\"74\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17818798515951\",\"name\":\"GD booking race 1\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17818798515951\",\"created_at\":\"2026-06-19 14:37:31\",\"updated_at\":\"2026-06-19 14:37:31\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'e13315f0ead11ac0','127.0.0.1','','2026-06-19 14:37:31'),(2193,1,'system',NULL,'create','resource_availability_exception',45,NULL,'{\"id\":\"45\",\"unit_id\":\"1\",\"resource_id\":\"74\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"74:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 14:37:31\",\"updated_at\":\"2026-06-19 14:37:31\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'e13315f0ead11ac0','127.0.0.1','','2026-06-19 14:37:31'),(2194,1,'system',NULL,'booking_created','booking',43,NULL,'{\"booking_number\":\"RES-2026-000005\",\"customer_account_id\":null,\"contact_person_id\":null,\"booking_type\":\"internal\",\"title\":\"Concurrency booking\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-07-20 15:00:00\",\"ends_at_utc\":\"2099-07-20 16:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":74,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"}],\"timezone\":\"America/Sao_Paulo\"}','9ac42681ca33d5be','127.0.0.1','','2026-06-19 14:37:31'),(2195,1,'system',NULL,'booking_conflict_rejected','booking',0,NULL,NULL,'{\"booking_number\":\"RES-2026-000006\",\"reason\":\"gd_booking_duplicate\"}','2c8ac2dc4959bd30','127.0.0.1','','2026-06-19 14:37:31'),(2196,1,'system',NULL,'create','resource',75,NULL,'{\"id\":\"75\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17818798521381\",\"name\":\"GD booking race 1\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17818798521381\",\"created_at\":\"2026-06-19 14:37:32\",\"updated_at\":\"2026-06-19 14:37:32\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'e0fa1d8dc9f3f433','127.0.0.1','','2026-06-19 14:37:32'),(2197,1,'system',NULL,'create','resource_availability_exception',46,NULL,'{\"id\":\"46\",\"unit_id\":\"1\",\"resource_id\":\"75\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"75:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 14:37:32\",\"updated_at\":\"2026-06-19 14:37:32\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'e0fa1d8dc9f3f433','127.0.0.1','','2026-06-19 14:37:32'),(2198,1,'system',NULL,'create','resource',76,NULL,'{\"id\":\"76\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17818798521382\",\"name\":\"GD booking race 2\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17818798521382\",\"created_at\":\"2026-06-19 14:37:32\",\"updated_at\":\"2026-06-19 14:37:32\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'e0fa1d8dc9f3f433','127.0.0.1','','2026-06-19 14:37:32'),(2199,1,'system',NULL,'create','resource_availability_exception',47,NULL,'{\"id\":\"47\",\"unit_id\":\"1\",\"resource_id\":\"76\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"76:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 14:37:32\",\"updated_at\":\"2026-06-19 14:37:32\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'e0fa1d8dc9f3f433','127.0.0.1','','2026-06-19 14:37:32'),(2200,1,'system',NULL,'booking_created','booking',44,NULL,'{\"booking_number\":\"RES-2026-000007\",\"customer_account_id\":null,\"contact_person_id\":null,\"booking_type\":\"internal\",\"title\":\"Concurrency booking\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-07-20 15:00:00\",\"ends_at_utc\":\"2099-07-20 16:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":75,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"},{\"resource_id\":76,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"}],\"timezone\":\"America/Sao_Paulo\"}','9c6f524ee1a487ac','127.0.0.1','','2026-06-19 14:37:32'),(2201,1,'system',NULL,'booking_conflict_rejected','booking',0,NULL,NULL,'{\"booking_number\":\"RES-2026-000008\",\"reason\":\"gd_booking_duplicate\"}','4966be964f5d3cd6','127.0.0.1','','2026-06-19 14:37:32'),(2202,NULL,'system',NULL,'uninstall','plugin',NULL,NULL,'{\"note\":\"Dados preservados; nenhuma tabela removida.\"}',NULL,'d28612da72e070d7','127.0.0.1','','2026-06-19 14:37:32'),(2325,NULL,'system',NULL,'uninstall','plugin',NULL,NULL,'{\"note\":\"Dados preservados; nenhuma tabela removida.\"}',NULL,'ff27a5493f5aa75a','127.0.0.1','','2026-06-19 14:39:21'),(2990,1,'system',NULL,'create','resource',102,NULL,'{\"id\":\"102\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDSRdebug123\",\"name\":\"GD series race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDSRdebug123\",\"created_at\":\"2026-06-19 15:27:02\",\"updated_at\":\"2026-06-19 15:27:02\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'ad2a74d74cf80ff2','127.0.0.1','','2026-06-19 15:27:02'),(2991,1,'system',NULL,'create','resource_availability_rule',87,NULL,'{\"id\":\"87\",\"unit_id\":\"1\",\"resource_id\":\"102\",\"weekday\":\"0\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"102:0:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:27:02\",\"updated_at\":\"2026-06-19 15:27:02\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'ad2a74d74cf80ff2','127.0.0.1','','2026-06-19 15:27:02'),(2992,1,'system',NULL,'create','resource_availability_rule',88,NULL,'{\"id\":\"88\",\"unit_id\":\"1\",\"resource_id\":\"102\",\"weekday\":\"1\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"102:1:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:27:02\",\"updated_at\":\"2026-06-19 15:27:02\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'ad2a74d74cf80ff2','127.0.0.1','','2026-06-19 15:27:02'),(2993,1,'system',NULL,'create','resource_availability_rule',89,NULL,'{\"id\":\"89\",\"unit_id\":\"1\",\"resource_id\":\"102\",\"weekday\":\"2\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"102:2:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:27:02\",\"updated_at\":\"2026-06-19 15:27:02\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'ad2a74d74cf80ff2','127.0.0.1','','2026-06-19 15:27:02'),(2994,1,'system',NULL,'create','resource_availability_rule',90,NULL,'{\"id\":\"90\",\"unit_id\":\"1\",\"resource_id\":\"102\",\"weekday\":\"3\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"102:3:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:27:02\",\"updated_at\":\"2026-06-19 15:27:02\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'ad2a74d74cf80ff2','127.0.0.1','','2026-06-19 15:27:02'),(2995,1,'system',NULL,'create','resource_availability_rule',91,NULL,'{\"id\":\"91\",\"unit_id\":\"1\",\"resource_id\":\"102\",\"weekday\":\"4\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"102:4:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:27:02\",\"updated_at\":\"2026-06-19 15:27:02\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'ad2a74d74cf80ff2','127.0.0.1','','2026-06-19 15:27:02'),(2996,1,'system',NULL,'create','resource_availability_rule',92,NULL,'{\"id\":\"92\",\"unit_id\":\"1\",\"resource_id\":\"102\",\"weekday\":\"5\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"102:5:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:27:02\",\"updated_at\":\"2026-06-19 15:27:02\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'ad2a74d74cf80ff2','127.0.0.1','','2026-06-19 15:27:02'),(2997,1,'system',NULL,'create','resource_availability_rule',93,NULL,'{\"id\":\"93\",\"unit_id\":\"1\",\"resource_id\":\"102\",\"weekday\":\"6\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"102:6:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:27:02\",\"updated_at\":\"2026-06-19 15:27:02\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'ad2a74d74cf80ff2','127.0.0.1','','2026-06-19 15:27:02'),(3003,1,'system',NULL,'create','resource',103,NULL,'{\"id\":\"103\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDSRdebugrace124\",\"name\":\"GD series race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDSRdebugrace124\",\"created_at\":\"2026-06-19 15:27:15\",\"updated_at\":\"2026-06-19 15:27:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'5995dea35d817d3d','127.0.0.1','','2026-06-19 15:27:15'),(3004,1,'system',NULL,'create','resource_availability_rule',94,NULL,'{\"id\":\"94\",\"unit_id\":\"1\",\"resource_id\":\"103\",\"weekday\":\"0\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"103:0:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:27:15\",\"updated_at\":\"2026-06-19 15:27:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'5995dea35d817d3d','127.0.0.1','','2026-06-19 15:27:15'),(3005,1,'system',NULL,'create','resource_availability_rule',95,NULL,'{\"id\":\"95\",\"unit_id\":\"1\",\"resource_id\":\"103\",\"weekday\":\"1\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"103:1:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:27:15\",\"updated_at\":\"2026-06-19 15:27:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'5995dea35d817d3d','127.0.0.1','','2026-06-19 15:27:15'),(3006,1,'system',NULL,'create','resource_availability_rule',96,NULL,'{\"id\":\"96\",\"unit_id\":\"1\",\"resource_id\":\"103\",\"weekday\":\"2\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"103:2:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:27:15\",\"updated_at\":\"2026-06-19 15:27:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'5995dea35d817d3d','127.0.0.1','','2026-06-19 15:27:15'),(3007,1,'system',NULL,'create','resource_availability_rule',97,NULL,'{\"id\":\"97\",\"unit_id\":\"1\",\"resource_id\":\"103\",\"weekday\":\"3\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"103:3:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:27:15\",\"updated_at\":\"2026-06-19 15:27:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'5995dea35d817d3d','127.0.0.1','','2026-06-19 15:27:15'),(3008,1,'system',NULL,'create','resource_availability_rule',98,NULL,'{\"id\":\"98\",\"unit_id\":\"1\",\"resource_id\":\"103\",\"weekday\":\"4\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"103:4:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:27:15\",\"updated_at\":\"2026-06-19 15:27:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'5995dea35d817d3d','127.0.0.1','','2026-06-19 15:27:15'),(3009,1,'system',NULL,'create','resource_availability_rule',99,NULL,'{\"id\":\"99\",\"unit_id\":\"1\",\"resource_id\":\"103\",\"weekday\":\"5\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"103:5:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:27:15\",\"updated_at\":\"2026-06-19 15:27:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'5995dea35d817d3d','127.0.0.1','','2026-06-19 15:27:15'),(3010,1,'system',NULL,'create','resource_availability_rule',100,NULL,'{\"id\":\"100\",\"unit_id\":\"1\",\"resource_id\":\"103\",\"weekday\":\"6\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"103:6:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:27:15\",\"updated_at\":\"2026-06-19 15:27:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'5995dea35d817d3d','127.0.0.1','','2026-06-19 15:27:15'),(3016,1,'system',NULL,'create','resource',104,NULL,'{\"id\":\"104\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDSR1781882848026890800\",\"name\":\"GD series race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDSR1781882848026890800\",\"created_at\":\"2026-06-19 15:27:28\",\"updated_at\":\"2026-06-19 15:27:28\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'2b06db324d442c92','127.0.0.1','','2026-06-19 15:27:28'),(3017,1,'system',NULL,'create','resource_availability_rule',101,NULL,'{\"id\":\"101\",\"unit_id\":\"1\",\"resource_id\":\"104\",\"weekday\":\"0\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"104:0:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:27:28\",\"updated_at\":\"2026-06-19 15:27:28\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'2b06db324d442c92','127.0.0.1','','2026-06-19 15:27:28'),(3018,1,'system',NULL,'create','resource_availability_rule',102,NULL,'{\"id\":\"102\",\"unit_id\":\"1\",\"resource_id\":\"104\",\"weekday\":\"1\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"104:1:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:27:28\",\"updated_at\":\"2026-06-19 15:27:28\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'2b06db324d442c92','127.0.0.1','','2026-06-19 15:27:28'),(3019,1,'system',NULL,'create','resource_availability_rule',103,NULL,'{\"id\":\"103\",\"unit_id\":\"1\",\"resource_id\":\"104\",\"weekday\":\"2\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"104:2:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:27:28\",\"updated_at\":\"2026-06-19 15:27:28\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'2b06db324d442c92','127.0.0.1','','2026-06-19 15:27:28'),(3020,1,'system',NULL,'create','resource_availability_rule',104,NULL,'{\"id\":\"104\",\"unit_id\":\"1\",\"resource_id\":\"104\",\"weekday\":\"3\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"104:3:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:27:28\",\"updated_at\":\"2026-06-19 15:27:28\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'2b06db324d442c92','127.0.0.1','','2026-06-19 15:27:28'),(3021,1,'system',NULL,'create','resource_availability_rule',105,NULL,'{\"id\":\"105\",\"unit_id\":\"1\",\"resource_id\":\"104\",\"weekday\":\"4\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"104:4:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:27:28\",\"updated_at\":\"2026-06-19 15:27:28\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'2b06db324d442c92','127.0.0.1','','2026-06-19 15:27:28'),(3022,1,'system',NULL,'create','resource_availability_rule',106,NULL,'{\"id\":\"106\",\"unit_id\":\"1\",\"resource_id\":\"104\",\"weekday\":\"5\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"104:5:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:27:28\",\"updated_at\":\"2026-06-19 15:27:28\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'2b06db324d442c92','127.0.0.1','','2026-06-19 15:27:28'),(3023,1,'system',NULL,'create','resource_availability_rule',107,NULL,'{\"id\":\"107\",\"unit_id\":\"1\",\"resource_id\":\"104\",\"weekday\":\"6\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"104:6:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:27:28\",\"updated_at\":\"2026-06-19 15:27:28\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'2b06db324d442c92','127.0.0.1','','2026-06-19 15:27:28'),(3029,1,'system',NULL,'create','resource',105,NULL,'{\"id\":\"105\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDSRjobdebug\",\"name\":\"GD series race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDSRjobdebug\",\"created_at\":\"2026-06-19 15:28:57\",\"updated_at\":\"2026-06-19 15:28:57\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'104c8f576fbf9267','127.0.0.1','','2026-06-19 15:28:57'),(3030,1,'system',NULL,'create','resource_availability_rule',108,NULL,'{\"id\":\"108\",\"unit_id\":\"1\",\"resource_id\":\"105\",\"weekday\":\"0\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"105:0:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:28:57\",\"updated_at\":\"2026-06-19 15:28:57\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'104c8f576fbf9267','127.0.0.1','','2026-06-19 15:28:57'),(3031,1,'system',NULL,'create','resource_availability_rule',109,NULL,'{\"id\":\"109\",\"unit_id\":\"1\",\"resource_id\":\"105\",\"weekday\":\"1\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"105:1:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:28:57\",\"updated_at\":\"2026-06-19 15:28:57\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'104c8f576fbf9267','127.0.0.1','','2026-06-19 15:28:57'),(3032,1,'system',NULL,'create','resource_availability_rule',110,NULL,'{\"id\":\"110\",\"unit_id\":\"1\",\"resource_id\":\"105\",\"weekday\":\"2\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"105:2:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:28:57\",\"updated_at\":\"2026-06-19 15:28:57\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'104c8f576fbf9267','127.0.0.1','','2026-06-19 15:28:57'),(3033,1,'system',NULL,'create','resource_availability_rule',111,NULL,'{\"id\":\"111\",\"unit_id\":\"1\",\"resource_id\":\"105\",\"weekday\":\"3\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"105:3:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:28:57\",\"updated_at\":\"2026-06-19 15:28:57\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'104c8f576fbf9267','127.0.0.1','','2026-06-19 15:28:57'),(3034,1,'system',NULL,'create','resource_availability_rule',112,NULL,'{\"id\":\"112\",\"unit_id\":\"1\",\"resource_id\":\"105\",\"weekday\":\"4\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"105:4:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:28:57\",\"updated_at\":\"2026-06-19 15:28:57\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'104c8f576fbf9267','127.0.0.1','','2026-06-19 15:28:57'),(3035,1,'system',NULL,'create','resource_availability_rule',113,NULL,'{\"id\":\"113\",\"unit_id\":\"1\",\"resource_id\":\"105\",\"weekday\":\"5\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"105:5:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:28:57\",\"updated_at\":\"2026-06-19 15:28:57\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'104c8f576fbf9267','127.0.0.1','','2026-06-19 15:28:57'),(3036,1,'system',NULL,'create','resource_availability_rule',114,NULL,'{\"id\":\"114\",\"unit_id\":\"1\",\"resource_id\":\"105\",\"weekday\":\"6\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"105:6:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:28:57\",\"updated_at\":\"2026-06-19 15:28:57\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'104c8f576fbf9267','127.0.0.1','','2026-06-19 15:28:57'),(3042,1,'system',NULL,'create','resource',106,NULL,'{\"id\":\"106\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDSR1781883008200\",\"name\":\"GD series race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDSR1781883008200\",\"created_at\":\"2026-06-19 15:30:08\",\"updated_at\":\"2026-06-19 15:30:08\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'b074e55a551ea005','127.0.0.1','','2026-06-19 15:30:08'),(3043,1,'system',NULL,'create','resource_availability_rule',115,NULL,'{\"id\":\"115\",\"unit_id\":\"1\",\"resource_id\":\"106\",\"weekday\":\"0\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"106:0:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:30:08\",\"updated_at\":\"2026-06-19 15:30:08\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'b074e55a551ea005','127.0.0.1','','2026-06-19 15:30:08'),(3044,1,'system',NULL,'create','resource_availability_rule',116,NULL,'{\"id\":\"116\",\"unit_id\":\"1\",\"resource_id\":\"106\",\"weekday\":\"1\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"106:1:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:30:08\",\"updated_at\":\"2026-06-19 15:30:08\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'b074e55a551ea005','127.0.0.1','','2026-06-19 15:30:08'),(3045,1,'system',NULL,'create','resource_availability_rule',117,NULL,'{\"id\":\"117\",\"unit_id\":\"1\",\"resource_id\":\"106\",\"weekday\":\"2\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"106:2:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:30:08\",\"updated_at\":\"2026-06-19 15:30:08\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'b074e55a551ea005','127.0.0.1','','2026-06-19 15:30:08'),(3046,1,'system',NULL,'create','resource_availability_rule',118,NULL,'{\"id\":\"118\",\"unit_id\":\"1\",\"resource_id\":\"106\",\"weekday\":\"3\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"106:3:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:30:08\",\"updated_at\":\"2026-06-19 15:30:08\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'b074e55a551ea005','127.0.0.1','','2026-06-19 15:30:08'),(3047,1,'system',NULL,'create','resource_availability_rule',119,NULL,'{\"id\":\"119\",\"unit_id\":\"1\",\"resource_id\":\"106\",\"weekday\":\"4\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"106:4:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:30:08\",\"updated_at\":\"2026-06-19 15:30:08\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'b074e55a551ea005','127.0.0.1','','2026-06-19 15:30:08'),(3048,1,'system',NULL,'create','resource_availability_rule',120,NULL,'{\"id\":\"120\",\"unit_id\":\"1\",\"resource_id\":\"106\",\"weekday\":\"5\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"106:5:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:30:08\",\"updated_at\":\"2026-06-19 15:30:08\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'b074e55a551ea005','127.0.0.1','','2026-06-19 15:30:08'),(3049,1,'system',NULL,'create','resource_availability_rule',121,NULL,'{\"id\":\"121\",\"unit_id\":\"1\",\"resource_id\":\"106\",\"weekday\":\"6\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"106:6:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:30:08\",\"updated_at\":\"2026-06-19 15:30:08\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'b074e55a551ea005','127.0.0.1','','2026-06-19 15:30:08'),(3265,1,'system',NULL,'create','resource',112,NULL,'{\"id\":\"112\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDRACEnc178188309434518452\",\"name\":\"GD temporal race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDRACEnc178188309434518452\",\"created_at\":\"2026-06-19 15:31:34\",\"updated_at\":\"2026-06-19 15:31:34\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'66acbe86a0112a00','127.0.0.1','','2026-06-19 15:31:34'),(3266,1,'system',NULL,'create','resource_block',57,NULL,'{\"id\":\"57\",\"unit_id\":\"1\",\"resource_id\":\"112\",\"block_type\":\"maintenance\",\"starts_at_utc\":\"2099-01-01 12:00:00\",\"ends_at_utc\":\"2099-01-01 13:00:00\",\"title\":\"Race\",\"reason\":\"Concurrency test\",\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"112:maintenance:2099-01-01 12:00:00:2099-01-01 13:00:00\",\"created_at\":\"2026-06-19 15:31:34\",\"updated_at\":\"2026-06-19 15:31:34\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'87b0410ffae91583','127.0.0.1','','2026-06-19 15:31:34'),(3267,1,'system',NULL,'create','resource',113,NULL,'{\"id\":\"113\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17818830952171\",\"name\":\"GD booking race 1\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17818830952171\",\"created_at\":\"2026-06-19 15:31:35\",\"updated_at\":\"2026-06-19 15:31:35\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'b034d1ff61b81566','127.0.0.1','','2026-06-19 15:31:35'),(3268,1,'system',NULL,'create','resource_availability_exception',84,NULL,'{\"id\":\"84\",\"unit_id\":\"1\",\"resource_id\":\"113\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"113:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 15:31:35\",\"updated_at\":\"2026-06-19 15:31:35\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'b034d1ff61b81566','127.0.0.1','','2026-06-19 15:31:35'),(3269,1,'system',NULL,'booking_created','booking',201,NULL,'{\"booking_number\":\"RES-2026-000024\",\"customer_account_id\":null,\"contact_person_id\":null,\"booking_type\":\"internal\",\"title\":\"Concurrency booking\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-07-20 15:00:00\",\"ends_at_utc\":\"2099-07-20 16:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":113,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"}],\"timezone\":\"America/Sao_Paulo\"}','8aef57700ec427bf','127.0.0.1','','2026-06-19 15:31:35'),(3270,1,'system',NULL,'booking_conflict_rejected','booking',0,NULL,NULL,'{\"booking_number\":\"RES-2026-000025\",\"reason\":\"gd_booking_duplicate\"}','7246bcde3fcdf4c0','127.0.0.1','','2026-06-19 15:31:35'),(3271,1,'system',NULL,'create','resource',114,NULL,'{\"id\":\"114\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17818830956941\",\"name\":\"GD booking race 1\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17818830956941\",\"created_at\":\"2026-06-19 15:31:35\",\"updated_at\":\"2026-06-19 15:31:35\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'0efdbf772b069269','127.0.0.1','','2026-06-19 15:31:35'),(3272,1,'system',NULL,'create','resource_availability_exception',85,NULL,'{\"id\":\"85\",\"unit_id\":\"1\",\"resource_id\":\"114\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"114:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 15:31:35\",\"updated_at\":\"2026-06-19 15:31:35\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'0efdbf772b069269','127.0.0.1','','2026-06-19 15:31:35'),(3273,1,'system',NULL,'create','resource',115,NULL,'{\"id\":\"115\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17818830956942\",\"name\":\"GD booking race 2\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17818830956942\",\"created_at\":\"2026-06-19 15:31:35\",\"updated_at\":\"2026-06-19 15:31:35\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'0efdbf772b069269','127.0.0.1','','2026-06-19 15:31:35'),(3274,1,'system',NULL,'create','resource_availability_exception',86,NULL,'{\"id\":\"86\",\"unit_id\":\"1\",\"resource_id\":\"115\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"115:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 15:31:35\",\"updated_at\":\"2026-06-19 15:31:35\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'0efdbf772b069269','127.0.0.1','','2026-06-19 15:31:35'),(3275,1,'system',NULL,'booking_created','booking',202,NULL,'{\"booking_number\":\"RES-2026-000026\",\"customer_account_id\":null,\"contact_person_id\":null,\"booking_type\":\"internal\",\"title\":\"Concurrency booking\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-07-20 15:00:00\",\"ends_at_utc\":\"2099-07-20 16:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":114,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"},{\"resource_id\":115,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"}],\"timezone\":\"America/Sao_Paulo\"}','b2ab0a7ee228923b','127.0.0.1','','2026-06-19 15:31:36'),(3276,1,'system',NULL,'booking_conflict_rejected','booking',0,NULL,NULL,'{\"booking_number\":\"RES-2026-000027\",\"reason\":\"gd_booking_duplicate\"}','1ce3cc064f4e0a5d','127.0.0.1','','2026-06-19 15:31:36'),(3277,1,'system',NULL,'create','resource',116,NULL,'{\"id\":\"116\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDSR1781883096184\",\"name\":\"GD series race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDSR1781883096184\",\"created_at\":\"2026-06-19 15:31:36\",\"updated_at\":\"2026-06-19 15:31:36\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'4dc9d143770310a2','127.0.0.1','','2026-06-19 15:31:36'),(3278,1,'system',NULL,'create','resource_availability_rule',146,NULL,'{\"id\":\"146\",\"unit_id\":\"1\",\"resource_id\":\"116\",\"weekday\":\"0\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"116:0:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:31:36\",\"updated_at\":\"2026-06-19 15:31:36\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'4dc9d143770310a2','127.0.0.1','','2026-06-19 15:31:36'),(3279,1,'system',NULL,'create','resource_availability_rule',147,NULL,'{\"id\":\"147\",\"unit_id\":\"1\",\"resource_id\":\"116\",\"weekday\":\"1\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"116:1:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:31:36\",\"updated_at\":\"2026-06-19 15:31:36\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'4dc9d143770310a2','127.0.0.1','','2026-06-19 15:31:36'),(3280,1,'system',NULL,'create','resource_availability_rule',148,NULL,'{\"id\":\"148\",\"unit_id\":\"1\",\"resource_id\":\"116\",\"weekday\":\"2\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"116:2:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:31:36\",\"updated_at\":\"2026-06-19 15:31:36\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'4dc9d143770310a2','127.0.0.1','','2026-06-19 15:31:36'),(3281,1,'system',NULL,'create','resource_availability_rule',149,NULL,'{\"id\":\"149\",\"unit_id\":\"1\",\"resource_id\":\"116\",\"weekday\":\"3\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"116:3:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:31:36\",\"updated_at\":\"2026-06-19 15:31:36\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'4dc9d143770310a2','127.0.0.1','','2026-06-19 15:31:36'),(3282,1,'system',NULL,'create','resource_availability_rule',150,NULL,'{\"id\":\"150\",\"unit_id\":\"1\",\"resource_id\":\"116\",\"weekday\":\"4\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"116:4:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:31:36\",\"updated_at\":\"2026-06-19 15:31:36\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'4dc9d143770310a2','127.0.0.1','','2026-06-19 15:31:36'),(3283,1,'system',NULL,'create','resource_availability_rule',151,NULL,'{\"id\":\"151\",\"unit_id\":\"1\",\"resource_id\":\"116\",\"weekday\":\"5\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"116:5:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:31:36\",\"updated_at\":\"2026-06-19 15:31:36\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'4dc9d143770310a2','127.0.0.1','','2026-06-19 15:31:36'),(3284,1,'system',NULL,'create','resource_availability_rule',152,NULL,'{\"id\":\"152\",\"unit_id\":\"1\",\"resource_id\":\"116\",\"weekday\":\"6\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"116:6:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:31:36\",\"updated_at\":\"2026-06-19 15:31:36\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'4dc9d143770310a2','127.0.0.1','','2026-06-19 15:31:36'),(3290,NULL,'system',NULL,'uninstall','plugin',NULL,NULL,'{\"note\":\"Dados preservados; nenhuma tabela removida.\"}',NULL,'cd3cf7883dccd50c','127.0.0.1','','2026-06-19 15:31:37'),(3501,1,'system',NULL,'create','resource',122,NULL,'{\"id\":\"122\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDRACEnc178188349382228464\",\"name\":\"GD temporal race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDRACEnc178188349382228464\",\"created_at\":\"2026-06-19 15:38:14\",\"updated_at\":\"2026-06-19 15:38:14\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'c57c2f101f184771','127.0.0.1','','2026-06-19 15:38:14'),(3502,1,'system',NULL,'create','resource_block',61,NULL,'{\"id\":\"61\",\"unit_id\":\"1\",\"resource_id\":\"122\",\"block_type\":\"maintenance\",\"starts_at_utc\":\"2099-01-01 12:00:00\",\"ends_at_utc\":\"2099-01-01 13:00:00\",\"title\":\"Race\",\"reason\":\"Concurrency test\",\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"122:maintenance:2099-01-01 12:00:00:2099-01-01 13:00:00\",\"created_at\":\"2026-06-19 15:38:14\",\"updated_at\":\"2026-06-19 15:38:14\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'c4f275872d450215','127.0.0.1','','2026-06-19 15:38:14'),(3503,1,'system',NULL,'create','resource',123,NULL,'{\"id\":\"123\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17818834947111\",\"name\":\"GD booking race 1\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17818834947111\",\"created_at\":\"2026-06-19 15:38:14\",\"updated_at\":\"2026-06-19 15:38:14\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'f62588be75cc17e8','127.0.0.1','','2026-06-19 15:38:14'),(3504,1,'system',NULL,'create','resource_availability_exception',93,NULL,'{\"id\":\"93\",\"unit_id\":\"1\",\"resource_id\":\"123\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"123:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 15:38:14\",\"updated_at\":\"2026-06-19 15:38:14\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'f62588be75cc17e8','127.0.0.1','','2026-06-19 15:38:14'),(3505,1,'system',NULL,'booking_created','booking',243,NULL,'{\"booking_number\":\"RES-2026-000031\",\"customer_account_id\":null,\"contact_person_id\":null,\"booking_type\":\"internal\",\"title\":\"Concurrency booking\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-07-20 15:00:00\",\"ends_at_utc\":\"2099-07-20 16:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":123,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"}],\"timezone\":\"America/Sao_Paulo\"}','55cfa40d65b91661','127.0.0.1','','2026-06-19 15:38:15'),(3506,1,'system',NULL,'booking_conflict_rejected','booking',0,NULL,NULL,'{\"booking_number\":\"RES-2026-000032\",\"reason\":\"gd_booking_duplicate\"}','4b492e64ac2db1a8','127.0.0.1','','2026-06-19 15:38:15'),(3507,1,'system',NULL,'create','resource',124,NULL,'{\"id\":\"124\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17818834951961\",\"name\":\"GD booking race 1\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17818834951961\",\"created_at\":\"2026-06-19 15:38:15\",\"updated_at\":\"2026-06-19 15:38:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'59b4b583f28f327d','127.0.0.1','','2026-06-19 15:38:15'),(3508,1,'system',NULL,'create','resource_availability_exception',94,NULL,'{\"id\":\"94\",\"unit_id\":\"1\",\"resource_id\":\"124\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"124:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 15:38:15\",\"updated_at\":\"2026-06-19 15:38:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'59b4b583f28f327d','127.0.0.1','','2026-06-19 15:38:15'),(3509,1,'system',NULL,'create','resource',125,NULL,'{\"id\":\"125\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17818834951962\",\"name\":\"GD booking race 2\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17818834951962\",\"created_at\":\"2026-06-19 15:38:15\",\"updated_at\":\"2026-06-19 15:38:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'59b4b583f28f327d','127.0.0.1','','2026-06-19 15:38:15'),(3510,1,'system',NULL,'create','resource_availability_exception',95,NULL,'{\"id\":\"95\",\"unit_id\":\"1\",\"resource_id\":\"125\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"125:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 15:38:15\",\"updated_at\":\"2026-06-19 15:38:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'59b4b583f28f327d','127.0.0.1','','2026-06-19 15:38:15'),(3511,1,'system',NULL,'booking_created','booking',244,NULL,'{\"booking_number\":\"RES-2026-000033\",\"customer_account_id\":null,\"contact_person_id\":null,\"booking_type\":\"internal\",\"title\":\"Concurrency booking\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-07-20 15:00:00\",\"ends_at_utc\":\"2099-07-20 16:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":124,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"},{\"resource_id\":125,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"}],\"timezone\":\"America/Sao_Paulo\"}','47393d539021df5b','127.0.0.1','','2026-06-19 15:38:15'),(3512,1,'system',NULL,'booking_conflict_rejected','booking',0,NULL,NULL,'{\"booking_number\":\"RES-2026-000034\",\"reason\":\"gd_booking_duplicate\"}','1495d94e2fb2ad35','127.0.0.1','','2026-06-19 15:38:15'),(3513,1,'system',NULL,'create','resource',126,NULL,'{\"id\":\"126\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDSR1781883495684\",\"name\":\"GD series race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDSR1781883495684\",\"created_at\":\"2026-06-19 15:38:15\",\"updated_at\":\"2026-06-19 15:38:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'75d4130cf7491715','127.0.0.1','','2026-06-19 15:38:15'),(3514,1,'system',NULL,'create','resource_availability_rule',177,NULL,'{\"id\":\"177\",\"unit_id\":\"1\",\"resource_id\":\"126\",\"weekday\":\"0\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"126:0:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:38:15\",\"updated_at\":\"2026-06-19 15:38:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'75d4130cf7491715','127.0.0.1','','2026-06-19 15:38:15'),(3515,1,'system',NULL,'create','resource_availability_rule',178,NULL,'{\"id\":\"178\",\"unit_id\":\"1\",\"resource_id\":\"126\",\"weekday\":\"1\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"126:1:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:38:15\",\"updated_at\":\"2026-06-19 15:38:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'75d4130cf7491715','127.0.0.1','','2026-06-19 15:38:15'),(3516,1,'system',NULL,'create','resource_availability_rule',179,NULL,'{\"id\":\"179\",\"unit_id\":\"1\",\"resource_id\":\"126\",\"weekday\":\"2\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"126:2:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:38:15\",\"updated_at\":\"2026-06-19 15:38:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'75d4130cf7491715','127.0.0.1','','2026-06-19 15:38:15'),(3517,1,'system',NULL,'create','resource_availability_rule',180,NULL,'{\"id\":\"180\",\"unit_id\":\"1\",\"resource_id\":\"126\",\"weekday\":\"3\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"126:3:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:38:15\",\"updated_at\":\"2026-06-19 15:38:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'75d4130cf7491715','127.0.0.1','','2026-06-19 15:38:15'),(3518,1,'system',NULL,'create','resource_availability_rule',181,NULL,'{\"id\":\"181\",\"unit_id\":\"1\",\"resource_id\":\"126\",\"weekday\":\"4\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"126:4:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:38:15\",\"updated_at\":\"2026-06-19 15:38:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'75d4130cf7491715','127.0.0.1','','2026-06-19 15:38:15'),(3519,1,'system',NULL,'create','resource_availability_rule',182,NULL,'{\"id\":\"182\",\"unit_id\":\"1\",\"resource_id\":\"126\",\"weekday\":\"5\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"126:5:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:38:15\",\"updated_at\":\"2026-06-19 15:38:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'75d4130cf7491715','127.0.0.1','','2026-06-19 15:38:15'),(3520,1,'system',NULL,'create','resource_availability_rule',183,NULL,'{\"id\":\"183\",\"unit_id\":\"1\",\"resource_id\":\"126\",\"weekday\":\"6\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"126:6:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:38:15\",\"updated_at\":\"2026-06-19 15:38:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'75d4130cf7491715','127.0.0.1','','2026-06-19 15:38:15'),(3526,NULL,'system',NULL,'uninstall','plugin',NULL,NULL,'{\"note\":\"Dados preservados; nenhuma tabela removida.\"}',NULL,'e8c6a08ab039c879','127.0.0.1','','2026-06-19 15:38:16'),(3737,1,'system',NULL,'create','resource',132,NULL,'{\"id\":\"132\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDRACEnc178188365135324748\",\"name\":\"GD temporal race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDRACEnc178188365135324748\",\"created_at\":\"2026-06-19 15:40:51\",\"updated_at\":\"2026-06-19 15:40:51\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'e432b0fa00f9f1a8','127.0.0.1','','2026-06-19 15:40:51'),(3738,1,'system',NULL,'create','resource_block',65,NULL,'{\"id\":\"65\",\"unit_id\":\"1\",\"resource_id\":\"132\",\"block_type\":\"maintenance\",\"starts_at_utc\":\"2099-01-01 12:00:00\",\"ends_at_utc\":\"2099-01-01 13:00:00\",\"title\":\"Race\",\"reason\":\"Concurrency test\",\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"132:maintenance:2099-01-01 12:00:00:2099-01-01 13:00:00\",\"created_at\":\"2026-06-19 15:40:51\",\"updated_at\":\"2026-06-19 15:40:51\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'d26130e8efd23772','127.0.0.1','','2026-06-19 15:40:51'),(3739,1,'system',NULL,'create','resource',133,NULL,'{\"id\":\"133\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17818836522481\",\"name\":\"GD booking race 1\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17818836522481\",\"created_at\":\"2026-06-19 15:40:52\",\"updated_at\":\"2026-06-19 15:40:52\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'7ed3605dafb646e7','127.0.0.1','','2026-06-19 15:40:52'),(3740,1,'system',NULL,'create','resource_availability_exception',102,NULL,'{\"id\":\"102\",\"unit_id\":\"1\",\"resource_id\":\"133\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"133:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 15:40:52\",\"updated_at\":\"2026-06-19 15:40:52\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'7ed3605dafb646e7','127.0.0.1','','2026-06-19 15:40:52'),(3741,1,'system',NULL,'booking_created','booking',285,NULL,'{\"booking_number\":\"RES-2026-000038\",\"customer_account_id\":null,\"contact_person_id\":null,\"booking_type\":\"internal\",\"title\":\"Concurrency booking\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-07-20 15:00:00\",\"ends_at_utc\":\"2099-07-20 16:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":133,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"}],\"timezone\":\"America/Sao_Paulo\"}','dbd0b94c23dee5eb','127.0.0.1','','2026-06-19 15:40:52'),(3742,1,'system',NULL,'booking_conflict_rejected','booking',0,NULL,NULL,'{\"booking_number\":\"RES-2026-000039\",\"reason\":\"gd_booking_duplicate\"}','ce09bb823304324b','127.0.0.1','','2026-06-19 15:40:52'),(3743,1,'system',NULL,'create','resource',134,NULL,'{\"id\":\"134\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17818836527231\",\"name\":\"GD booking race 1\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17818836527231\",\"created_at\":\"2026-06-19 15:40:52\",\"updated_at\":\"2026-06-19 15:40:52\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'13c3340b54b3415b','127.0.0.1','','2026-06-19 15:40:52'),(3744,1,'system',NULL,'create','resource_availability_exception',103,NULL,'{\"id\":\"103\",\"unit_id\":\"1\",\"resource_id\":\"134\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"134:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 15:40:52\",\"updated_at\":\"2026-06-19 15:40:52\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'13c3340b54b3415b','127.0.0.1','','2026-06-19 15:40:52'),(3745,1,'system',NULL,'create','resource',135,NULL,'{\"id\":\"135\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17818836527232\",\"name\":\"GD booking race 2\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17818836527232\",\"created_at\":\"2026-06-19 15:40:52\",\"updated_at\":\"2026-06-19 15:40:52\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'13c3340b54b3415b','127.0.0.1','','2026-06-19 15:40:52'),(3746,1,'system',NULL,'create','resource_availability_exception',104,NULL,'{\"id\":\"104\",\"unit_id\":\"1\",\"resource_id\":\"135\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"135:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 15:40:52\",\"updated_at\":\"2026-06-19 15:40:52\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'13c3340b54b3415b','127.0.0.1','','2026-06-19 15:40:52'),(3747,1,'system',NULL,'booking_created','booking',286,NULL,'{\"booking_number\":\"RES-2026-000040\",\"customer_account_id\":null,\"contact_person_id\":null,\"booking_type\":\"internal\",\"title\":\"Concurrency booking\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-07-20 15:00:00\",\"ends_at_utc\":\"2099-07-20 16:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":134,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"},{\"resource_id\":135,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"}],\"timezone\":\"America/Sao_Paulo\"}','20599f8b0bba3d00','127.0.0.1','','2026-06-19 15:40:53'),(3748,1,'system',NULL,'booking_conflict_rejected','booking',0,NULL,NULL,'{\"booking_number\":\"RES-2026-000041\",\"reason\":\"gd_booking_duplicate\"}','8e425dd342b3f9d8','127.0.0.1','','2026-06-19 15:40:53'),(3749,1,'system',NULL,'create','resource',136,NULL,'{\"id\":\"136\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDSR1781883653198\",\"name\":\"GD series race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDSR1781883653198\",\"created_at\":\"2026-06-19 15:40:53\",\"updated_at\":\"2026-06-19 15:40:53\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'118ae3eba11fd93c','127.0.0.1','','2026-06-19 15:40:53'),(3750,1,'system',NULL,'create','resource_availability_rule',208,NULL,'{\"id\":\"208\",\"unit_id\":\"1\",\"resource_id\":\"136\",\"weekday\":\"0\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"136:0:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:40:53\",\"updated_at\":\"2026-06-19 15:40:53\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'118ae3eba11fd93c','127.0.0.1','','2026-06-19 15:40:53'),(3751,1,'system',NULL,'create','resource_availability_rule',209,NULL,'{\"id\":\"209\",\"unit_id\":\"1\",\"resource_id\":\"136\",\"weekday\":\"1\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"136:1:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:40:53\",\"updated_at\":\"2026-06-19 15:40:53\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'118ae3eba11fd93c','127.0.0.1','','2026-06-19 15:40:53'),(3752,1,'system',NULL,'create','resource_availability_rule',210,NULL,'{\"id\":\"210\",\"unit_id\":\"1\",\"resource_id\":\"136\",\"weekday\":\"2\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"136:2:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:40:53\",\"updated_at\":\"2026-06-19 15:40:53\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'118ae3eba11fd93c','127.0.0.1','','2026-06-19 15:40:53'),(3753,1,'system',NULL,'create','resource_availability_rule',211,NULL,'{\"id\":\"211\",\"unit_id\":\"1\",\"resource_id\":\"136\",\"weekday\":\"3\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"136:3:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:40:53\",\"updated_at\":\"2026-06-19 15:40:53\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'118ae3eba11fd93c','127.0.0.1','','2026-06-19 15:40:53'),(3754,1,'system',NULL,'create','resource_availability_rule',212,NULL,'{\"id\":\"212\",\"unit_id\":\"1\",\"resource_id\":\"136\",\"weekday\":\"4\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"136:4:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:40:53\",\"updated_at\":\"2026-06-19 15:40:53\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'118ae3eba11fd93c','127.0.0.1','','2026-06-19 15:40:53'),(3755,1,'system',NULL,'create','resource_availability_rule',213,NULL,'{\"id\":\"213\",\"unit_id\":\"1\",\"resource_id\":\"136\",\"weekday\":\"5\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"136:5:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:40:53\",\"updated_at\":\"2026-06-19 15:40:53\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'118ae3eba11fd93c','127.0.0.1','','2026-06-19 15:40:53'),(3756,1,'system',NULL,'create','resource_availability_rule',214,NULL,'{\"id\":\"214\",\"unit_id\":\"1\",\"resource_id\":\"136\",\"weekday\":\"6\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"136:6:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 15:40:53\",\"updated_at\":\"2026-06-19 15:40:53\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'118ae3eba11fd93c','127.0.0.1','','2026-06-19 15:40:53'),(3762,NULL,'system',NULL,'uninstall','plugin',NULL,NULL,'{\"note\":\"Dados preservados; nenhuma tabela removida.\"}',NULL,'3b2bf7616aaf74ac','127.0.0.1','','2026-06-19 15:40:54'),(5498,1,'system',NULL,'create','resource',172,NULL,'{\"id\":\"172\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDCR1781887619677\",\"name\":\"GD court rental race\",\"resource_type\":\"court\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDCR1781887619677\",\"created_at\":\"2026-06-19 16:46:59\",\"updated_at\":\"2026-06-19 16:46:59\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'626e4ee084a109d6','127.0.0.1','','2026-06-19 16:46:59'),(5499,1,'system',NULL,'create','resource_availability_rule',383,NULL,'{\"id\":\"383\",\"unit_id\":\"1\",\"resource_id\":\"172\",\"weekday\":\"0\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"172:0:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 16:46:59\",\"updated_at\":\"2026-06-19 16:46:59\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'626e4ee084a109d6','127.0.0.1','','2026-06-19 16:46:59'),(5500,1,'system',NULL,'create','resource_availability_rule',384,NULL,'{\"id\":\"384\",\"unit_id\":\"1\",\"resource_id\":\"172\",\"weekday\":\"1\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"172:1:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 16:46:59\",\"updated_at\":\"2026-06-19 16:46:59\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'626e4ee084a109d6','127.0.0.1','','2026-06-19 16:46:59'),(5501,1,'system',NULL,'create','resource_availability_rule',385,NULL,'{\"id\":\"385\",\"unit_id\":\"1\",\"resource_id\":\"172\",\"weekday\":\"2\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"172:2:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 16:46:59\",\"updated_at\":\"2026-06-19 16:46:59\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'626e4ee084a109d6','127.0.0.1','','2026-06-19 16:46:59'),(5502,1,'system',NULL,'create','resource_availability_rule',386,NULL,'{\"id\":\"386\",\"unit_id\":\"1\",\"resource_id\":\"172\",\"weekday\":\"3\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"172:3:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 16:46:59\",\"updated_at\":\"2026-06-19 16:46:59\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'626e4ee084a109d6','127.0.0.1','','2026-06-19 16:46:59'),(5503,1,'system',NULL,'create','resource_availability_rule',387,NULL,'{\"id\":\"387\",\"unit_id\":\"1\",\"resource_id\":\"172\",\"weekday\":\"4\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"172:4:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 16:46:59\",\"updated_at\":\"2026-06-19 16:46:59\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'626e4ee084a109d6','127.0.0.1','','2026-06-19 16:46:59'),(5504,1,'system',NULL,'create','resource_availability_rule',388,NULL,'{\"id\":\"388\",\"unit_id\":\"1\",\"resource_id\":\"172\",\"weekday\":\"5\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"172:5:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 16:46:59\",\"updated_at\":\"2026-06-19 16:46:59\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'626e4ee084a109d6','127.0.0.1','','2026-06-19 16:46:59'),(5505,1,'system',NULL,'create','resource_availability_rule',389,NULL,'{\"id\":\"389\",\"unit_id\":\"1\",\"resource_id\":\"172\",\"weekday\":\"6\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"172:6:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 16:46:59\",\"updated_at\":\"2026-06-19 16:46:59\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'626e4ee084a109d6','127.0.0.1','','2026-06-19 16:46:59'),(5507,1,'system',NULL,'booking_created','booking',605,NULL,'{\"booking_number\":\"RES-2026-000045\",\"customer_account_id\":309,\"contact_person_id\":null,\"booking_type\":\"customer_rental\",\"title\":\"Race activate\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-06-10 12:00:00\",\"ends_at_utc\":\"2099-06-10 13:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":172,\"buffer_before_minutes\":0,\"buffer_after_minutes\":0,\"occupancy_starts_at_utc\":\"2099-06-10 12:00:00\",\"occupancy_ends_at_utc\":\"2099-06-10 13:00:00\"}],\"timezone\":\"America/Sao_Paulo\"}','626e4ee084a109d6','127.0.0.1','','2026-06-19 16:46:59'),(5516,1,'system',NULL,'booking_created','booking',606,NULL,'{\"booking_number\":\"RES-2026-000046\",\"customer_account_id\":309,\"contact_person_id\":null,\"booking_type\":\"customer_rental\",\"title\":\"Race create\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-06-20 17:00:00\",\"ends_at_utc\":\"2099-06-20 18:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":172,\"buffer_before_minutes\":0,\"buffer_after_minutes\":0,\"occupancy_starts_at_utc\":\"2099-06-20 17:00:00\",\"occupancy_ends_at_utc\":\"2099-06-20 18:00:00\"}],\"timezone\":\"America/Sao_Paulo\"}','34bb36a4f135eea1','127.0.0.1','','2026-06-19 16:47:01'),(5767,1,'system',NULL,'create','resource',178,NULL,'{\"id\":\"178\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDRACEnc178188787240028572\",\"name\":\"GD temporal race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDRACEnc178188787240028572\",\"created_at\":\"2026-06-19 16:51:12\",\"updated_at\":\"2026-06-19 16:51:12\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'23ea7df952c95574','127.0.0.1','','2026-06-19 16:51:12'),(5768,1,'system',NULL,'create','resource_block',90,NULL,'{\"id\":\"90\",\"unit_id\":\"1\",\"resource_id\":\"178\",\"block_type\":\"maintenance\",\"starts_at_utc\":\"2099-01-01 12:00:00\",\"ends_at_utc\":\"2099-01-01 13:00:00\",\"title\":\"Race\",\"reason\":\"Concurrency test\",\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"178:maintenance:2099-01-01 12:00:00:2099-01-01 13:00:00\",\"created_at\":\"2026-06-19 16:51:12\",\"updated_at\":\"2026-06-19 16:51:12\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'3744ebe53fdd66fa','127.0.0.1','','2026-06-19 16:51:12'),(5769,1,'system',NULL,'create','resource',179,NULL,'{\"id\":\"179\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17818878732441\",\"name\":\"GD booking race 1\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17818878732441\",\"created_at\":\"2026-06-19 16:51:13\",\"updated_at\":\"2026-06-19 16:51:13\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'b4f1549c2c1cd247','127.0.0.1','','2026-06-19 16:51:13'),(5770,1,'system',NULL,'create','resource_availability_exception',153,NULL,'{\"id\":\"153\",\"unit_id\":\"1\",\"resource_id\":\"179\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"179:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 16:51:13\",\"updated_at\":\"2026-06-19 16:51:13\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'b4f1549c2c1cd247','127.0.0.1','','2026-06-19 16:51:13'),(5771,1,'system',NULL,'booking_created','booking',652,NULL,'{\"booking_number\":\"RES-2026-000047\",\"customer_account_id\":null,\"contact_person_id\":null,\"booking_type\":\"internal\",\"title\":\"Concurrency booking\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-07-20 15:00:00\",\"ends_at_utc\":\"2099-07-20 16:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":179,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"}],\"timezone\":\"America/Sao_Paulo\"}','bc28b8eb703a3230','127.0.0.1','','2026-06-19 16:51:13'),(5772,1,'system',NULL,'booking_conflict_rejected','booking',0,NULL,NULL,'{\"booking_number\":\"RES-2026-000048\",\"reason\":\"gd_booking_duplicate\"}','d281ae47eb4a930c','127.0.0.1','','2026-06-19 16:51:13'),(5773,1,'system',NULL,'create','resource',180,NULL,'{\"id\":\"180\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17818878737271\",\"name\":\"GD booking race 1\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17818878737271\",\"created_at\":\"2026-06-19 16:51:13\",\"updated_at\":\"2026-06-19 16:51:13\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'7ac67237ff067ac2','127.0.0.1','','2026-06-19 16:51:13'),(5774,1,'system',NULL,'create','resource_availability_exception',154,NULL,'{\"id\":\"154\",\"unit_id\":\"1\",\"resource_id\":\"180\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"180:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 16:51:13\",\"updated_at\":\"2026-06-19 16:51:13\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'7ac67237ff067ac2','127.0.0.1','','2026-06-19 16:51:13'),(5775,1,'system',NULL,'create','resource',181,NULL,'{\"id\":\"181\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17818878737272\",\"name\":\"GD booking race 2\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17818878737272\",\"created_at\":\"2026-06-19 16:51:13\",\"updated_at\":\"2026-06-19 16:51:13\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'7ac67237ff067ac2','127.0.0.1','','2026-06-19 16:51:13'),(5776,1,'system',NULL,'create','resource_availability_exception',155,NULL,'{\"id\":\"155\",\"unit_id\":\"1\",\"resource_id\":\"181\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"181:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 16:51:13\",\"updated_at\":\"2026-06-19 16:51:13\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'7ac67237ff067ac2','127.0.0.1','','2026-06-19 16:51:13'),(5777,1,'system',NULL,'booking_created','booking',653,NULL,'{\"booking_number\":\"RES-2026-000049\",\"customer_account_id\":null,\"contact_person_id\":null,\"booking_type\":\"internal\",\"title\":\"Concurrency booking\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-07-20 15:00:00\",\"ends_at_utc\":\"2099-07-20 16:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":180,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"},{\"resource_id\":181,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"}],\"timezone\":\"America/Sao_Paulo\"}','6c4758f9abb9ad14','127.0.0.1','','2026-06-19 16:51:14'),(5778,1,'system',NULL,'booking_conflict_rejected','booking',0,NULL,NULL,'{\"booking_number\":\"RES-2026-000050\",\"reason\":\"gd_booking_duplicate\"}','91129e27243d6d41','127.0.0.1','','2026-06-19 16:51:14'),(5779,1,'system',NULL,'create','resource',182,NULL,'{\"id\":\"182\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDSR1781887874192\",\"name\":\"GD series race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDSR1781887874192\",\"created_at\":\"2026-06-19 16:51:14\",\"updated_at\":\"2026-06-19 16:51:14\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'af54751503d6e5bd','127.0.0.1','','2026-06-19 16:51:14'),(5780,1,'system',NULL,'create','resource_availability_rule',414,NULL,'{\"id\":\"414\",\"unit_id\":\"1\",\"resource_id\":\"182\",\"weekday\":\"0\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"182:0:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 16:51:14\",\"updated_at\":\"2026-06-19 16:51:14\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'af54751503d6e5bd','127.0.0.1','','2026-06-19 16:51:14'),(5781,1,'system',NULL,'create','resource_availability_rule',415,NULL,'{\"id\":\"415\",\"unit_id\":\"1\",\"resource_id\":\"182\",\"weekday\":\"1\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"182:1:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 16:51:14\",\"updated_at\":\"2026-06-19 16:51:14\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'af54751503d6e5bd','127.0.0.1','','2026-06-19 16:51:14'),(5782,1,'system',NULL,'create','resource_availability_rule',416,NULL,'{\"id\":\"416\",\"unit_id\":\"1\",\"resource_id\":\"182\",\"weekday\":\"2\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"182:2:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 16:51:14\",\"updated_at\":\"2026-06-19 16:51:14\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'af54751503d6e5bd','127.0.0.1','','2026-06-19 16:51:14'),(5783,1,'system',NULL,'create','resource_availability_rule',417,NULL,'{\"id\":\"417\",\"unit_id\":\"1\",\"resource_id\":\"182\",\"weekday\":\"3\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"182:3:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 16:51:14\",\"updated_at\":\"2026-06-19 16:51:14\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'af54751503d6e5bd','127.0.0.1','','2026-06-19 16:51:14'),(5784,1,'system',NULL,'create','resource_availability_rule',418,NULL,'{\"id\":\"418\",\"unit_id\":\"1\",\"resource_id\":\"182\",\"weekday\":\"4\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"182:4:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 16:51:14\",\"updated_at\":\"2026-06-19 16:51:14\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'af54751503d6e5bd','127.0.0.1','','2026-06-19 16:51:14'),(5785,1,'system',NULL,'create','resource_availability_rule',419,NULL,'{\"id\":\"419\",\"unit_id\":\"1\",\"resource_id\":\"182\",\"weekday\":\"5\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"182:5:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 16:51:14\",\"updated_at\":\"2026-06-19 16:51:14\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'af54751503d6e5bd','127.0.0.1','','2026-06-19 16:51:14'),(5786,1,'system',NULL,'create','resource_availability_rule',420,NULL,'{\"id\":\"420\",\"unit_id\":\"1\",\"resource_id\":\"182\",\"weekday\":\"6\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"182:6:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 16:51:14\",\"updated_at\":\"2026-06-19 16:51:14\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'af54751503d6e5bd','127.0.0.1','','2026-06-19 16:51:14'),(5792,1,'system',NULL,'create','resource',183,NULL,'{\"id\":\"183\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDCR1781887875099\",\"name\":\"GD court rental race\",\"resource_type\":\"court\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDCR1781887875099\",\"created_at\":\"2026-06-19 16:51:15\",\"updated_at\":\"2026-06-19 16:51:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'a4ee9a5dfb2844eb','127.0.0.1','','2026-06-19 16:51:15'),(5793,1,'system',NULL,'create','resource_availability_rule',421,NULL,'{\"id\":\"421\",\"unit_id\":\"1\",\"resource_id\":\"183\",\"weekday\":\"0\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"183:0:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 16:51:15\",\"updated_at\":\"2026-06-19 16:51:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'a4ee9a5dfb2844eb','127.0.0.1','','2026-06-19 16:51:15'),(5794,1,'system',NULL,'create','resource_availability_rule',422,NULL,'{\"id\":\"422\",\"unit_id\":\"1\",\"resource_id\":\"183\",\"weekday\":\"1\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"183:1:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 16:51:15\",\"updated_at\":\"2026-06-19 16:51:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'a4ee9a5dfb2844eb','127.0.0.1','','2026-06-19 16:51:15'),(5795,1,'system',NULL,'create','resource_availability_rule',423,NULL,'{\"id\":\"423\",\"unit_id\":\"1\",\"resource_id\":\"183\",\"weekday\":\"2\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"183:2:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 16:51:15\",\"updated_at\":\"2026-06-19 16:51:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'a4ee9a5dfb2844eb','127.0.0.1','','2026-06-19 16:51:15'),(5796,1,'system',NULL,'create','resource_availability_rule',424,NULL,'{\"id\":\"424\",\"unit_id\":\"1\",\"resource_id\":\"183\",\"weekday\":\"3\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"183:3:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 16:51:15\",\"updated_at\":\"2026-06-19 16:51:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'a4ee9a5dfb2844eb','127.0.0.1','','2026-06-19 16:51:15'),(5797,1,'system',NULL,'create','resource_availability_rule',425,NULL,'{\"id\":\"425\",\"unit_id\":\"1\",\"resource_id\":\"183\",\"weekday\":\"4\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"183:4:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 16:51:15\",\"updated_at\":\"2026-06-19 16:51:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'a4ee9a5dfb2844eb','127.0.0.1','','2026-06-19 16:51:15'),(5798,1,'system',NULL,'create','resource_availability_rule',426,NULL,'{\"id\":\"426\",\"unit_id\":\"1\",\"resource_id\":\"183\",\"weekday\":\"5\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"183:5:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 16:51:15\",\"updated_at\":\"2026-06-19 16:51:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'a4ee9a5dfb2844eb','127.0.0.1','','2026-06-19 16:51:15'),(5799,1,'system',NULL,'create','resource_availability_rule',427,NULL,'{\"id\":\"427\",\"unit_id\":\"1\",\"resource_id\":\"183\",\"weekday\":\"6\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"183:6:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 16:51:15\",\"updated_at\":\"2026-06-19 16:51:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'a4ee9a5dfb2844eb','127.0.0.1','','2026-06-19 16:51:15'),(5801,1,'system',NULL,'booking_created','booking',657,NULL,'{\"booking_number\":\"RES-2026-000054\",\"customer_account_id\":317,\"contact_person_id\":null,\"booking_type\":\"customer_rental\",\"title\":\"Race activate\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-06-10 12:00:00\",\"ends_at_utc\":\"2099-06-10 13:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":183,\"buffer_before_minutes\":0,\"buffer_after_minutes\":0,\"occupancy_starts_at_utc\":\"2099-06-10 12:00:00\",\"occupancy_ends_at_utc\":\"2099-06-10 13:00:00\"}],\"timezone\":\"America/Sao_Paulo\"}','a4ee9a5dfb2844eb','127.0.0.1','','2026-06-19 16:51:15'),(5810,1,'system',NULL,'booking_created','booking',658,NULL,'{\"booking_number\":\"RES-2026-000055\",\"customer_account_id\":317,\"contact_person_id\":null,\"booking_type\":\"customer_rental\",\"title\":\"Race create\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-06-20 17:00:00\",\"ends_at_utc\":\"2099-06-20 18:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":183,\"buffer_before_minutes\":0,\"buffer_after_minutes\":0,\"occupancy_starts_at_utc\":\"2099-06-20 17:00:00\",\"occupancy_ends_at_utc\":\"2099-06-20 18:00:00\"}],\"timezone\":\"America/Sao_Paulo\"}','e5eb9b6ad1600aef','127.0.0.1','','2026-06-19 16:51:16'),(5813,NULL,'system',NULL,'uninstall','plugin',NULL,NULL,'{\"note\":\"Dados preservados; nenhuma tabela removida.\"}',NULL,'a9be895183cc66ba','127.0.0.1','','2026-06-19 16:51:17'),(6848,1,'system',NULL,'create','resource',204,NULL,'{\"id\":\"204\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDRACEnc178190020320634136\",\"name\":\"GD temporal race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDRACEnc178190020320634136\",\"created_at\":\"2026-06-19 20:16:43\",\"updated_at\":\"2026-06-19 20:16:43\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'8a3ebb897f33b8b1','127.0.0.1','','2026-06-19 20:16:43'),(6849,1,'system',NULL,'create','resource_block',103,NULL,'{\"id\":\"103\",\"unit_id\":\"1\",\"resource_id\":\"204\",\"block_type\":\"maintenance\",\"starts_at_utc\":\"2099-01-01 12:00:00\",\"ends_at_utc\":\"2099-01-01 13:00:00\",\"title\":\"Race\",\"reason\":\"Concurrency test\",\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"204:maintenance:2099-01-01 12:00:00:2099-01-01 13:00:00\",\"created_at\":\"2026-06-19 20:16:43\",\"updated_at\":\"2026-06-19 20:16:43\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'a124d0c8ba7eb991','127.0.0.1','','2026-06-19 20:16:43'),(6850,1,'system',NULL,'create','resource',205,NULL,'{\"id\":\"205\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17819002041141\",\"name\":\"GD booking race 1\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17819002041141\",\"created_at\":\"2026-06-19 20:16:44\",\"updated_at\":\"2026-06-19 20:16:44\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'55b0d34bba7ac845','127.0.0.1','','2026-06-19 20:16:44'),(6851,1,'system',NULL,'create','resource_availability_exception',180,NULL,'{\"id\":\"180\",\"unit_id\":\"1\",\"resource_id\":\"205\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"205:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 20:16:44\",\"updated_at\":\"2026-06-19 20:16:44\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'55b0d34bba7ac845','127.0.0.1','','2026-06-19 20:16:44'),(6852,1,'system',NULL,'booking_created','booking',839,NULL,'{\"booking_number\":\"RES-2026-000056\",\"customer_account_id\":null,\"contact_person_id\":null,\"booking_type\":\"internal\",\"title\":\"Concurrency booking\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-07-20 15:00:00\",\"ends_at_utc\":\"2099-07-20 16:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":205,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"}],\"timezone\":\"America/Sao_Paulo\"}','9be5585287bde03d','127.0.0.1','','2026-06-19 20:16:44'),(6853,1,'system',NULL,'booking_conflict_rejected','booking',0,NULL,NULL,'{\"booking_number\":\"RES-2026-000057\",\"reason\":\"gd_booking_duplicate\"}','c99bd889ec2f5b36','127.0.0.1','','2026-06-19 20:16:44'),(6854,1,'system',NULL,'create','resource',206,NULL,'{\"id\":\"206\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17819002046941\",\"name\":\"GD booking race 1\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17819002046941\",\"created_at\":\"2026-06-19 20:16:44\",\"updated_at\":\"2026-06-19 20:16:44\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'9bffa16252829257','127.0.0.1','','2026-06-19 20:16:44'),(6855,1,'system',NULL,'create','resource_availability_exception',181,NULL,'{\"id\":\"181\",\"unit_id\":\"1\",\"resource_id\":\"206\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"206:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 20:16:44\",\"updated_at\":\"2026-06-19 20:16:44\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'9bffa16252829257','127.0.0.1','','2026-06-19 20:16:44'),(6856,1,'system',NULL,'create','resource',207,NULL,'{\"id\":\"207\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17819002046942\",\"name\":\"GD booking race 2\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17819002046942\",\"created_at\":\"2026-06-19 20:16:44\",\"updated_at\":\"2026-06-19 20:16:44\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'9bffa16252829257','127.0.0.1','','2026-06-19 20:16:44'),(6857,1,'system',NULL,'create','resource_availability_exception',182,NULL,'{\"id\":\"182\",\"unit_id\":\"1\",\"resource_id\":\"207\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"207:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 20:16:44\",\"updated_at\":\"2026-06-19 20:16:44\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'9bffa16252829257','127.0.0.1','','2026-06-19 20:16:44'),(6858,1,'system',NULL,'booking_created','booking',840,NULL,'{\"booking_number\":\"RES-2026-000058\",\"customer_account_id\":null,\"contact_person_id\":null,\"booking_type\":\"internal\",\"title\":\"Concurrency booking\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-07-20 15:00:00\",\"ends_at_utc\":\"2099-07-20 16:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":206,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"},{\"resource_id\":207,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"}],\"timezone\":\"America/Sao_Paulo\"}','4ec194e82d7b0053','127.0.0.1','','2026-06-19 20:16:45'),(6859,1,'system',NULL,'booking_conflict_rejected','booking',0,NULL,NULL,'{\"booking_number\":\"RES-2026-000059\",\"reason\":\"gd_booking_duplicate\"}','f1f2208f14430cfd','127.0.0.1','','2026-06-19 20:16:45'),(6860,1,'system',NULL,'create','resource',208,NULL,'{\"id\":\"208\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDSR1781900205213\",\"name\":\"GD series race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDSR1781900205213\",\"created_at\":\"2026-06-19 20:16:45\",\"updated_at\":\"2026-06-19 20:16:45\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'018cb90eca1d4027','127.0.0.1','','2026-06-19 20:16:45'),(6861,1,'system',NULL,'create','resource_availability_rule',524,NULL,'{\"id\":\"524\",\"unit_id\":\"1\",\"resource_id\":\"208\",\"weekday\":\"0\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"208:0:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:16:45\",\"updated_at\":\"2026-06-19 20:16:45\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'018cb90eca1d4027','127.0.0.1','','2026-06-19 20:16:45'),(6862,1,'system',NULL,'create','resource_availability_rule',525,NULL,'{\"id\":\"525\",\"unit_id\":\"1\",\"resource_id\":\"208\",\"weekday\":\"1\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"208:1:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:16:45\",\"updated_at\":\"2026-06-19 20:16:45\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'018cb90eca1d4027','127.0.0.1','','2026-06-19 20:16:45'),(6863,1,'system',NULL,'create','resource_availability_rule',526,NULL,'{\"id\":\"526\",\"unit_id\":\"1\",\"resource_id\":\"208\",\"weekday\":\"2\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"208:2:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:16:45\",\"updated_at\":\"2026-06-19 20:16:45\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'018cb90eca1d4027','127.0.0.1','','2026-06-19 20:16:45'),(6864,1,'system',NULL,'create','resource_availability_rule',527,NULL,'{\"id\":\"527\",\"unit_id\":\"1\",\"resource_id\":\"208\",\"weekday\":\"3\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"208:3:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:16:45\",\"updated_at\":\"2026-06-19 20:16:45\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'018cb90eca1d4027','127.0.0.1','','2026-06-19 20:16:45'),(6865,1,'system',NULL,'create','resource_availability_rule',528,NULL,'{\"id\":\"528\",\"unit_id\":\"1\",\"resource_id\":\"208\",\"weekday\":\"4\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"208:4:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:16:45\",\"updated_at\":\"2026-06-19 20:16:45\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'018cb90eca1d4027','127.0.0.1','','2026-06-19 20:16:45'),(6866,1,'system',NULL,'create','resource_availability_rule',529,NULL,'{\"id\":\"529\",\"unit_id\":\"1\",\"resource_id\":\"208\",\"weekday\":\"5\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"208:5:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:16:45\",\"updated_at\":\"2026-06-19 20:16:45\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'018cb90eca1d4027','127.0.0.1','','2026-06-19 20:16:45'),(6867,1,'system',NULL,'create','resource_availability_rule',530,NULL,'{\"id\":\"530\",\"unit_id\":\"1\",\"resource_id\":\"208\",\"weekday\":\"6\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"208:6:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:16:45\",\"updated_at\":\"2026-06-19 20:16:45\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'018cb90eca1d4027','127.0.0.1','','2026-06-19 20:16:45'),(6873,1,'system',NULL,'create','resource',209,NULL,'{\"id\":\"209\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDCR1781900206269\",\"name\":\"GD court rental race\",\"resource_type\":\"court\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDCR1781900206269\",\"created_at\":\"2026-06-19 20:16:46\",\"updated_at\":\"2026-06-19 20:16:46\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'88ac18c09033b615','127.0.0.1','','2026-06-19 20:16:46'),(6874,1,'system',NULL,'create','resource_availability_rule',531,NULL,'{\"id\":\"531\",\"unit_id\":\"1\",\"resource_id\":\"209\",\"weekday\":\"0\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"209:0:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:16:46\",\"updated_at\":\"2026-06-19 20:16:46\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'88ac18c09033b615','127.0.0.1','','2026-06-19 20:16:46'),(6875,1,'system',NULL,'create','resource_availability_rule',532,NULL,'{\"id\":\"532\",\"unit_id\":\"1\",\"resource_id\":\"209\",\"weekday\":\"1\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"209:1:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:16:46\",\"updated_at\":\"2026-06-19 20:16:46\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'88ac18c09033b615','127.0.0.1','','2026-06-19 20:16:46'),(6876,1,'system',NULL,'create','resource_availability_rule',533,NULL,'{\"id\":\"533\",\"unit_id\":\"1\",\"resource_id\":\"209\",\"weekday\":\"2\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"209:2:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:16:46\",\"updated_at\":\"2026-06-19 20:16:46\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'88ac18c09033b615','127.0.0.1','','2026-06-19 20:16:46'),(6877,1,'system',NULL,'create','resource_availability_rule',534,NULL,'{\"id\":\"534\",\"unit_id\":\"1\",\"resource_id\":\"209\",\"weekday\":\"3\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"209:3:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:16:46\",\"updated_at\":\"2026-06-19 20:16:46\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'88ac18c09033b615','127.0.0.1','','2026-06-19 20:16:46'),(6878,1,'system',NULL,'create','resource_availability_rule',535,NULL,'{\"id\":\"535\",\"unit_id\":\"1\",\"resource_id\":\"209\",\"weekday\":\"4\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"209:4:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:16:46\",\"updated_at\":\"2026-06-19 20:16:46\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'88ac18c09033b615','127.0.0.1','','2026-06-19 20:16:46'),(6879,1,'system',NULL,'create','resource_availability_rule',536,NULL,'{\"id\":\"536\",\"unit_id\":\"1\",\"resource_id\":\"209\",\"weekday\":\"5\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"209:5:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:16:46\",\"updated_at\":\"2026-06-19 20:16:46\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'88ac18c09033b615','127.0.0.1','','2026-06-19 20:16:46'),(6880,1,'system',NULL,'create','resource_availability_rule',537,NULL,'{\"id\":\"537\",\"unit_id\":\"1\",\"resource_id\":\"209\",\"weekday\":\"6\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"209:6:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:16:46\",\"updated_at\":\"2026-06-19 20:16:46\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'88ac18c09033b615','127.0.0.1','','2026-06-19 20:16:46'),(6882,1,'system',NULL,'booking_created','booking',844,NULL,'{\"booking_number\":\"RES-2026-000063\",\"customer_account_id\":352,\"contact_person_id\":null,\"booking_type\":\"customer_rental\",\"title\":\"Race activate\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-06-10 12:00:00\",\"ends_at_utc\":\"2099-06-10 13:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":209,\"buffer_before_minutes\":0,\"buffer_after_minutes\":0,\"occupancy_starts_at_utc\":\"2099-06-10 12:00:00\",\"occupancy_ends_at_utc\":\"2099-06-10 13:00:00\"}],\"timezone\":\"America/Sao_Paulo\"}','88ac18c09033b615','127.0.0.1','','2026-06-19 20:16:46'),(6891,1,'system',NULL,'booking_created','booking',845,NULL,'{\"booking_number\":\"RES-2026-000064\",\"customer_account_id\":352,\"contact_person_id\":null,\"booking_type\":\"customer_rental\",\"title\":\"Race create\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-06-20 17:00:00\",\"ends_at_utc\":\"2099-06-20 18:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":209,\"buffer_before_minutes\":0,\"buffer_after_minutes\":0,\"occupancy_starts_at_utc\":\"2099-06-20 17:00:00\",\"occupancy_ends_at_utc\":\"2099-06-20 18:00:00\"}],\"timezone\":\"America/Sao_Paulo\"}','e208f0b4332ba9a1','127.0.0.1','','2026-06-19 20:16:48'),(6894,NULL,'system',NULL,'uninstall','plugin',NULL,NULL,'{\"note\":\"Dados preservados; nenhuma tabela removida.\"}',NULL,'bff515ae91b626c5','127.0.0.1','','2026-06-19 20:16:48'),(7421,1,'system',NULL,'create','resource',220,NULL,'{\"id\":\"220\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDRACEnc178190041312127288\",\"name\":\"GD temporal race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDRACEnc178190041312127288\",\"created_at\":\"2026-06-19 20:20:13\",\"updated_at\":\"2026-06-19 20:20:13\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'7594ced7d37a1c9c','127.0.0.1','','2026-06-19 20:20:13'),(7422,1,'system',NULL,'create','resource_block',110,NULL,'{\"id\":\"110\",\"unit_id\":\"1\",\"resource_id\":\"220\",\"block_type\":\"maintenance\",\"starts_at_utc\":\"2099-01-01 12:00:00\",\"ends_at_utc\":\"2099-01-01 13:00:00\",\"title\":\"Race\",\"reason\":\"Concurrency test\",\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"220:maintenance:2099-01-01 12:00:00:2099-01-01 13:00:00\",\"created_at\":\"2026-06-19 20:20:13\",\"updated_at\":\"2026-06-19 20:20:13\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'43cbe98d9e782dbb','127.0.0.1','','2026-06-19 20:20:13'),(7423,1,'system',NULL,'create','resource',221,NULL,'{\"id\":\"221\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17819004140131\",\"name\":\"GD booking race 1\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17819004140131\",\"created_at\":\"2026-06-19 20:20:14\",\"updated_at\":\"2026-06-19 20:20:14\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'940031039d1f2c8b','127.0.0.1','','2026-06-19 20:20:14'),(7424,1,'system',NULL,'create','resource_availability_exception',195,NULL,'{\"id\":\"195\",\"unit_id\":\"1\",\"resource_id\":\"221\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"221:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 20:20:14\",\"updated_at\":\"2026-06-19 20:20:14\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'940031039d1f2c8b','127.0.0.1','','2026-06-19 20:20:14'),(7425,1,'system',NULL,'booking_created','booking',936,NULL,'{\"booking_number\":\"RES-2026-000065\",\"customer_account_id\":null,\"contact_person_id\":null,\"booking_type\":\"internal\",\"title\":\"Concurrency booking\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-07-20 15:00:00\",\"ends_at_utc\":\"2099-07-20 16:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":221,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"}],\"timezone\":\"America/Sao_Paulo\"}','207725993abf3b4d','127.0.0.1','','2026-06-19 20:20:14'),(7426,1,'system',NULL,'booking_conflict_rejected','booking',0,NULL,NULL,'{\"booking_number\":\"RES-2026-000066\",\"reason\":\"gd_booking_duplicate\"}','4316c6f30fbbf162','127.0.0.1','','2026-06-19 20:20:14'),(7427,1,'system',NULL,'create','resource',222,NULL,'{\"id\":\"222\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17819004145041\",\"name\":\"GD booking race 1\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17819004145041\",\"created_at\":\"2026-06-19 20:20:14\",\"updated_at\":\"2026-06-19 20:20:14\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'719e6099ec3ddb0c','127.0.0.1','','2026-06-19 20:20:14'),(7428,1,'system',NULL,'create','resource_availability_exception',196,NULL,'{\"id\":\"196\",\"unit_id\":\"1\",\"resource_id\":\"222\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"222:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 20:20:14\",\"updated_at\":\"2026-06-19 20:20:14\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'719e6099ec3ddb0c','127.0.0.1','','2026-06-19 20:20:14'),(7429,1,'system',NULL,'create','resource',223,NULL,'{\"id\":\"223\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17819004145042\",\"name\":\"GD booking race 2\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17819004145042\",\"created_at\":\"2026-06-19 20:20:14\",\"updated_at\":\"2026-06-19 20:20:14\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'719e6099ec3ddb0c','127.0.0.1','','2026-06-19 20:20:14'),(7430,1,'system',NULL,'create','resource_availability_exception',197,NULL,'{\"id\":\"197\",\"unit_id\":\"1\",\"resource_id\":\"223\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"223:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 20:20:14\",\"updated_at\":\"2026-06-19 20:20:14\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'719e6099ec3ddb0c','127.0.0.1','','2026-06-19 20:20:14'),(7431,1,'system',NULL,'booking_created','booking',937,NULL,'{\"booking_number\":\"RES-2026-000067\",\"customer_account_id\":null,\"contact_person_id\":null,\"booking_type\":\"internal\",\"title\":\"Concurrency booking\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-07-20 15:00:00\",\"ends_at_utc\":\"2099-07-20 16:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":222,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"},{\"resource_id\":223,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"}],\"timezone\":\"America/Sao_Paulo\"}','615f313a19531b84','127.0.0.1','','2026-06-19 20:20:14'),(7432,1,'system',NULL,'booking_conflict_rejected','booking',0,NULL,NULL,'{\"booking_number\":\"RES-2026-000068\",\"reason\":\"gd_booking_duplicate\"}','0967865c9e8276e9','127.0.0.1','','2026-06-19 20:20:14'),(7433,1,'system',NULL,'create','resource',224,NULL,'{\"id\":\"224\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDSR1781900414976\",\"name\":\"GD series race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDSR1781900414976\",\"created_at\":\"2026-06-19 20:20:15\",\"updated_at\":\"2026-06-19 20:20:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'75c848e4f559d004','127.0.0.1','','2026-06-19 20:20:15'),(7434,1,'system',NULL,'create','resource_availability_rule',586,NULL,'{\"id\":\"586\",\"unit_id\":\"1\",\"resource_id\":\"224\",\"weekday\":\"0\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"224:0:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:20:15\",\"updated_at\":\"2026-06-19 20:20:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'75c848e4f559d004','127.0.0.1','','2026-06-19 20:20:15'),(7435,1,'system',NULL,'create','resource_availability_rule',587,NULL,'{\"id\":\"587\",\"unit_id\":\"1\",\"resource_id\":\"224\",\"weekday\":\"1\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"224:1:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:20:15\",\"updated_at\":\"2026-06-19 20:20:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'75c848e4f559d004','127.0.0.1','','2026-06-19 20:20:15'),(7436,1,'system',NULL,'create','resource_availability_rule',588,NULL,'{\"id\":\"588\",\"unit_id\":\"1\",\"resource_id\":\"224\",\"weekday\":\"2\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"224:2:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:20:15\",\"updated_at\":\"2026-06-19 20:20:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'75c848e4f559d004','127.0.0.1','','2026-06-19 20:20:15'),(7437,1,'system',NULL,'create','resource_availability_rule',589,NULL,'{\"id\":\"589\",\"unit_id\":\"1\",\"resource_id\":\"224\",\"weekday\":\"3\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"224:3:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:20:15\",\"updated_at\":\"2026-06-19 20:20:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'75c848e4f559d004','127.0.0.1','','2026-06-19 20:20:15'),(7438,1,'system',NULL,'create','resource_availability_rule',590,NULL,'{\"id\":\"590\",\"unit_id\":\"1\",\"resource_id\":\"224\",\"weekday\":\"4\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"224:4:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:20:15\",\"updated_at\":\"2026-06-19 20:20:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'75c848e4f559d004','127.0.0.1','','2026-06-19 20:20:15'),(7439,1,'system',NULL,'create','resource_availability_rule',591,NULL,'{\"id\":\"591\",\"unit_id\":\"1\",\"resource_id\":\"224\",\"weekday\":\"5\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"224:5:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:20:15\",\"updated_at\":\"2026-06-19 20:20:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'75c848e4f559d004','127.0.0.1','','2026-06-19 20:20:15'),(7440,1,'system',NULL,'create','resource_availability_rule',592,NULL,'{\"id\":\"592\",\"unit_id\":\"1\",\"resource_id\":\"224\",\"weekday\":\"6\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"224:6:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:20:15\",\"updated_at\":\"2026-06-19 20:20:15\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'75c848e4f559d004','127.0.0.1','','2026-06-19 20:20:15'),(7446,1,'system',NULL,'create','resource',225,NULL,'{\"id\":\"225\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDCR1781900415930\",\"name\":\"GD court rental race\",\"resource_type\":\"court\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDCR1781900415930\",\"created_at\":\"2026-06-19 20:20:16\",\"updated_at\":\"2026-06-19 20:20:16\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'5c85b74683000d6a','127.0.0.1','','2026-06-19 20:20:16'),(7447,1,'system',NULL,'create','resource_availability_rule',593,NULL,'{\"id\":\"593\",\"unit_id\":\"1\",\"resource_id\":\"225\",\"weekday\":\"0\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"225:0:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:20:16\",\"updated_at\":\"2026-06-19 20:20:16\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'5c85b74683000d6a','127.0.0.1','','2026-06-19 20:20:16'),(7448,1,'system',NULL,'create','resource_availability_rule',594,NULL,'{\"id\":\"594\",\"unit_id\":\"1\",\"resource_id\":\"225\",\"weekday\":\"1\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"225:1:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:20:16\",\"updated_at\":\"2026-06-19 20:20:16\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'5c85b74683000d6a','127.0.0.1','','2026-06-19 20:20:16'),(7449,1,'system',NULL,'create','resource_availability_rule',595,NULL,'{\"id\":\"595\",\"unit_id\":\"1\",\"resource_id\":\"225\",\"weekday\":\"2\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"225:2:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:20:16\",\"updated_at\":\"2026-06-19 20:20:16\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'5c85b74683000d6a','127.0.0.1','','2026-06-19 20:20:16'),(7450,1,'system',NULL,'create','resource_availability_rule',596,NULL,'{\"id\":\"596\",\"unit_id\":\"1\",\"resource_id\":\"225\",\"weekday\":\"3\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"225:3:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:20:16\",\"updated_at\":\"2026-06-19 20:20:16\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'5c85b74683000d6a','127.0.0.1','','2026-06-19 20:20:16'),(7451,1,'system',NULL,'create','resource_availability_rule',597,NULL,'{\"id\":\"597\",\"unit_id\":\"1\",\"resource_id\":\"225\",\"weekday\":\"4\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"225:4:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:20:16\",\"updated_at\":\"2026-06-19 20:20:16\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'5c85b74683000d6a','127.0.0.1','','2026-06-19 20:20:16'),(7452,1,'system',NULL,'create','resource_availability_rule',598,NULL,'{\"id\":\"598\",\"unit_id\":\"1\",\"resource_id\":\"225\",\"weekday\":\"5\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"225:5:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:20:16\",\"updated_at\":\"2026-06-19 20:20:16\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'5c85b74683000d6a','127.0.0.1','','2026-06-19 20:20:16'),(7453,1,'system',NULL,'create','resource_availability_rule',599,NULL,'{\"id\":\"599\",\"unit_id\":\"1\",\"resource_id\":\"225\",\"weekday\":\"6\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"225:6:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:20:16\",\"updated_at\":\"2026-06-19 20:20:16\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'5c85b74683000d6a','127.0.0.1','','2026-06-19 20:20:16'),(7455,1,'system',NULL,'booking_created','booking',941,NULL,'{\"booking_number\":\"RES-2026-000072\",\"customer_account_id\":371,\"contact_person_id\":null,\"booking_type\":\"customer_rental\",\"title\":\"Race activate\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-06-10 12:00:00\",\"ends_at_utc\":\"2099-06-10 13:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":225,\"buffer_before_minutes\":0,\"buffer_after_minutes\":0,\"occupancy_starts_at_utc\":\"2099-06-10 12:00:00\",\"occupancy_ends_at_utc\":\"2099-06-10 13:00:00\"}],\"timezone\":\"America/Sao_Paulo\"}','5c85b74683000d6a','127.0.0.1','','2026-06-19 20:20:16'),(7464,1,'system',NULL,'booking_created','booking',942,NULL,'{\"booking_number\":\"RES-2026-000073\",\"customer_account_id\":371,\"contact_person_id\":null,\"booking_type\":\"customer_rental\",\"title\":\"Race create\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-06-20 17:00:00\",\"ends_at_utc\":\"2099-06-20 18:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":225,\"buffer_before_minutes\":0,\"buffer_after_minutes\":0,\"occupancy_starts_at_utc\":\"2099-06-20 17:00:00\",\"occupancy_ends_at_utc\":\"2099-06-20 18:00:00\"}],\"timezone\":\"America/Sao_Paulo\"}','88335233196c5e98','127.0.0.1','','2026-06-19 20:20:17'),(7467,NULL,'system',NULL,'uninstall','plugin',NULL,NULL,'{\"note\":\"Dados preservados; nenhuma tabela removida.\"}',NULL,'d804b37f6297c020','127.0.0.1','','2026-06-19 20:20:18'),(7731,1,'system',NULL,'create','resource',231,NULL,'{\"id\":\"231\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDRACEnc178190048325932612\",\"name\":\"GD temporal race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDRACEnc178190048325932612\",\"created_at\":\"2026-06-19 20:21:23\",\"updated_at\":\"2026-06-19 20:21:23\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'00c8caefb364df35','127.0.0.1','','2026-06-19 20:21:23'),(7732,1,'system',NULL,'create','resource_block',114,NULL,'{\"id\":\"114\",\"unit_id\":\"1\",\"resource_id\":\"231\",\"block_type\":\"maintenance\",\"starts_at_utc\":\"2099-01-01 12:00:00\",\"ends_at_utc\":\"2099-01-01 13:00:00\",\"title\":\"Race\",\"reason\":\"Concurrency test\",\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"231:maintenance:2099-01-01 12:00:00:2099-01-01 13:00:00\",\"created_at\":\"2026-06-19 20:21:23\",\"updated_at\":\"2026-06-19 20:21:23\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'47f78360bd4d655d','127.0.0.1','','2026-06-19 20:21:23'),(7733,1,'system',NULL,'create','resource',232,NULL,'{\"id\":\"232\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17819004841591\",\"name\":\"GD booking race 1\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17819004841591\",\"created_at\":\"2026-06-19 20:21:24\",\"updated_at\":\"2026-06-19 20:21:24\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'e0a52cfd90bb6357','127.0.0.1','','2026-06-19 20:21:24'),(7734,1,'system',NULL,'create','resource_availability_exception',204,NULL,'{\"id\":\"204\",\"unit_id\":\"1\",\"resource_id\":\"232\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"232:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 20:21:24\",\"updated_at\":\"2026-06-19 20:21:24\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'e0a52cfd90bb6357','127.0.0.1','','2026-06-19 20:21:24'),(7735,1,'system',NULL,'booking_created','booking',988,NULL,'{\"booking_number\":\"RES-2026-000074\",\"customer_account_id\":null,\"contact_person_id\":null,\"booking_type\":\"internal\",\"title\":\"Concurrency booking\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-07-20 15:00:00\",\"ends_at_utc\":\"2099-07-20 16:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":232,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"}],\"timezone\":\"America/Sao_Paulo\"}','a1a456613835992e','127.0.0.1','','2026-06-19 20:21:24'),(7736,1,'system',NULL,'booking_conflict_rejected','booking',0,NULL,NULL,'{\"booking_number\":\"RES-2026-000075\",\"reason\":\"gd_booking_duplicate\"}','2de4ae43493dd1a1','127.0.0.1','','2026-06-19 20:21:24'),(7737,1,'system',NULL,'create','resource',233,NULL,'{\"id\":\"233\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17819004846741\",\"name\":\"GD booking race 1\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17819004846741\",\"created_at\":\"2026-06-19 20:21:24\",\"updated_at\":\"2026-06-19 20:21:24\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'5fef42cdf911e8ca','127.0.0.1','','2026-06-19 20:21:24'),(7738,1,'system',NULL,'create','resource_availability_exception',205,NULL,'{\"id\":\"205\",\"unit_id\":\"1\",\"resource_id\":\"233\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"233:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 20:21:24\",\"updated_at\":\"2026-06-19 20:21:24\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'5fef42cdf911e8ca','127.0.0.1','','2026-06-19 20:21:24'),(7739,1,'system',NULL,'create','resource',234,NULL,'{\"id\":\"234\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDBR17819004846742\",\"name\":\"GD booking race 2\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDBR17819004846742\",\"created_at\":\"2026-06-19 20:21:24\",\"updated_at\":\"2026-06-19 20:21:24\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'5fef42cdf911e8ca','127.0.0.1','','2026-06-19 20:21:24'),(7740,1,'system',NULL,'create','resource_availability_exception',206,NULL,'{\"id\":\"206\",\"unit_id\":\"1\",\"resource_id\":\"234\",\"exception_type\":\"open\",\"starts_at_utc\":\"2099-07-20 11:00:00\",\"ends_at_utc\":\"2099-07-20 21:00:00\",\"title\":\"Booking race open\",\"reason\":null,\"status\":\"active\",\"metadata\":null,\"active_exact_key\":\"234:open:2099-07-20 11:00:00:2099-07-20 21:00:00\",\"created_at\":\"2026-06-19 20:21:24\",\"updated_at\":\"2026-06-19 20:21:24\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'5fef42cdf911e8ca','127.0.0.1','','2026-06-19 20:21:24'),(7741,1,'system',NULL,'booking_created','booking',989,NULL,'{\"booking_number\":\"RES-2026-000076\",\"customer_account_id\":null,\"contact_person_id\":null,\"booking_type\":\"internal\",\"title\":\"Concurrency booking\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-07-20 15:00:00\",\"ends_at_utc\":\"2099-07-20 16:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":233,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"},{\"resource_id\":234,\"buffer_before_minutes\":10,\"buffer_after_minutes\":10,\"occupancy_starts_at_utc\":\"2099-07-20 14:50:00\",\"occupancy_ends_at_utc\":\"2099-07-20 16:10:00\"}],\"timezone\":\"America/Sao_Paulo\"}','ab8e913d95164fc8','127.0.0.1','','2026-06-19 20:21:24'),(7742,1,'system',NULL,'booking_conflict_rejected','booking',0,NULL,NULL,'{\"booking_number\":\"RES-2026-000077\",\"reason\":\"gd_booking_duplicate\"}','0e15ffe9262bab20','127.0.0.1','','2026-06-19 20:21:25'),(7743,1,'system',NULL,'create','resource',235,NULL,'{\"id\":\"235\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDSR1781900485164\",\"name\":\"GD series race\",\"resource_type\":\"room\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDSR1781900485164\",\"created_at\":\"2026-06-19 20:21:25\",\"updated_at\":\"2026-06-19 20:21:25\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'2d4858f1ebaf7146','127.0.0.1','','2026-06-19 20:21:25'),(7744,1,'system',NULL,'create','resource_availability_rule',624,NULL,'{\"id\":\"624\",\"unit_id\":\"1\",\"resource_id\":\"235\",\"weekday\":\"0\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"235:0:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:21:25\",\"updated_at\":\"2026-06-19 20:21:25\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'2d4858f1ebaf7146','127.0.0.1','','2026-06-19 20:21:25'),(7745,1,'system',NULL,'create','resource_availability_rule',625,NULL,'{\"id\":\"625\",\"unit_id\":\"1\",\"resource_id\":\"235\",\"weekday\":\"1\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"235:1:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:21:25\",\"updated_at\":\"2026-06-19 20:21:25\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'2d4858f1ebaf7146','127.0.0.1','','2026-06-19 20:21:25'),(7746,1,'system',NULL,'create','resource_availability_rule',626,NULL,'{\"id\":\"626\",\"unit_id\":\"1\",\"resource_id\":\"235\",\"weekday\":\"2\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"235:2:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:21:25\",\"updated_at\":\"2026-06-19 20:21:25\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'2d4858f1ebaf7146','127.0.0.1','','2026-06-19 20:21:25'),(7747,1,'system',NULL,'create','resource_availability_rule',627,NULL,'{\"id\":\"627\",\"unit_id\":\"1\",\"resource_id\":\"235\",\"weekday\":\"3\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"235:3:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:21:25\",\"updated_at\":\"2026-06-19 20:21:25\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'2d4858f1ebaf7146','127.0.0.1','','2026-06-19 20:21:25'),(7748,1,'system',NULL,'create','resource_availability_rule',628,NULL,'{\"id\":\"628\",\"unit_id\":\"1\",\"resource_id\":\"235\",\"weekday\":\"4\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"235:4:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:21:25\",\"updated_at\":\"2026-06-19 20:21:25\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'2d4858f1ebaf7146','127.0.0.1','','2026-06-19 20:21:25'),(7749,1,'system',NULL,'create','resource_availability_rule',629,NULL,'{\"id\":\"629\",\"unit_id\":\"1\",\"resource_id\":\"235\",\"weekday\":\"5\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"235:5:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:21:25\",\"updated_at\":\"2026-06-19 20:21:25\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'2d4858f1ebaf7146','127.0.0.1','','2026-06-19 20:21:25'),(7750,1,'system',NULL,'create','resource_availability_rule',630,NULL,'{\"id\":\"630\",\"unit_id\":\"1\",\"resource_id\":\"235\",\"weekday\":\"6\",\"start_time\":\"08:00:00\",\"end_time\":\"18:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"235:6:08:00:00:18:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:21:25\",\"updated_at\":\"2026-06-19 20:21:25\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'2d4858f1ebaf7146','127.0.0.1','','2026-06-19 20:21:25'),(7756,1,'system',NULL,'create','resource',236,NULL,'{\"id\":\"236\",\"unit_id\":\"1\",\"business_area_id\":null,\"cost_center_id\":null,\"code\":\"GDCR1781900486117\",\"name\":\"GD court rental race\",\"resource_type\":\"court\",\"description\":null,\"capacity\":null,\"is_bookable\":\"1\",\"is_active\":\"1\",\"sort_order\":\"0\",\"metadata\":null,\"active_code_key\":\"1:GDCR1781900486117\",\"created_at\":\"2026-06-19 20:21:26\",\"updated_at\":\"2026-06-19 20:21:26\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'3a4b3667e160b098','127.0.0.1','','2026-06-19 20:21:26'),(7757,1,'system',NULL,'create','resource_availability_rule',631,NULL,'{\"id\":\"631\",\"unit_id\":\"1\",\"resource_id\":\"236\",\"weekday\":\"0\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"236:0:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:21:26\",\"updated_at\":\"2026-06-19 20:21:26\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'3a4b3667e160b098','127.0.0.1','','2026-06-19 20:21:26'),(7758,1,'system',NULL,'create','resource_availability_rule',632,NULL,'{\"id\":\"632\",\"unit_id\":\"1\",\"resource_id\":\"236\",\"weekday\":\"1\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"236:1:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:21:26\",\"updated_at\":\"2026-06-19 20:21:26\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'3a4b3667e160b098','127.0.0.1','','2026-06-19 20:21:26'),(7759,1,'system',NULL,'create','resource_availability_rule',633,NULL,'{\"id\":\"633\",\"unit_id\":\"1\",\"resource_id\":\"236\",\"weekday\":\"2\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"236:2:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:21:26\",\"updated_at\":\"2026-06-19 20:21:26\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'3a4b3667e160b098','127.0.0.1','','2026-06-19 20:21:26'),(7760,1,'system',NULL,'create','resource_availability_rule',634,NULL,'{\"id\":\"634\",\"unit_id\":\"1\",\"resource_id\":\"236\",\"weekday\":\"3\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"236:3:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:21:26\",\"updated_at\":\"2026-06-19 20:21:26\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'3a4b3667e160b098','127.0.0.1','','2026-06-19 20:21:26'),(7761,1,'system',NULL,'create','resource_availability_rule',635,NULL,'{\"id\":\"635\",\"unit_id\":\"1\",\"resource_id\":\"236\",\"weekday\":\"4\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"236:4:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:21:26\",\"updated_at\":\"2026-06-19 20:21:26\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'3a4b3667e160b098','127.0.0.1','','2026-06-19 20:21:26'),(7762,1,'system',NULL,'create','resource_availability_rule',636,NULL,'{\"id\":\"636\",\"unit_id\":\"1\",\"resource_id\":\"236\",\"weekday\":\"5\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"236:5:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:21:26\",\"updated_at\":\"2026-06-19 20:21:26\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'3a4b3667e160b098','127.0.0.1','','2026-06-19 20:21:26'),(7763,1,'system',NULL,'create','resource_availability_rule',637,NULL,'{\"id\":\"637\",\"unit_id\":\"1\",\"resource_id\":\"236\",\"weekday\":\"6\",\"start_time\":\"08:00:00\",\"end_time\":\"22:00:00\",\"spans_next_day\":\"0\",\"valid_from\":null,\"valid_until\":null,\"status\":\"active\",\"sort_order\":\"0\",\"notes\":null,\"active_exact_key\":\"236:6:08:00:00:22:00:00:0:0000-00-00:9999-12-31\",\"created_at\":\"2026-06-19 20:21:26\",\"updated_at\":\"2026-06-19 20:21:26\",\"created_by\":null,\"updated_by\":null,\"deleted\":\"0\"}',NULL,'3a4b3667e160b098','127.0.0.1','','2026-06-19 20:21:26'),(7765,1,'system',NULL,'booking_created','booking',993,NULL,'{\"booking_number\":\"RES-2026-000081\",\"customer_account_id\":381,\"contact_person_id\":null,\"booking_type\":\"customer_rental\",\"title\":\"Race activate\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-06-10 12:00:00\",\"ends_at_utc\":\"2099-06-10 13:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":236,\"buffer_before_minutes\":0,\"buffer_after_minutes\":0,\"occupancy_starts_at_utc\":\"2099-06-10 12:00:00\",\"occupancy_ends_at_utc\":\"2099-06-10 13:00:00\"}],\"timezone\":\"America/Sao_Paulo\"}','3a4b3667e160b098','127.0.0.1','','2026-06-19 20:21:26'),(7774,1,'system',NULL,'booking_created','booking',994,NULL,'{\"booking_number\":\"RES-2026-000082\",\"customer_account_id\":381,\"contact_person_id\":null,\"booking_type\":\"customer_rental\",\"title\":\"Race create\",\"status\":\"pending_confirmation\",\"starts_at_utc\":\"2099-06-20 17:00:00\",\"ends_at_utc\":\"2099-06-20 18:00:00\",\"timezone\":\"America/Sao_Paulo\",\"hold_expires_at_utc\":null,\"source_type\":null,\"source_id\":null,\"notes\":null,\"metadata\":null}','{\"resources\":[{\"resource_id\":236,\"buffer_before_minutes\":0,\"buffer_after_minutes\":0,\"occupancy_starts_at_utc\":\"2099-06-20 17:00:00\",\"occupancy_ends_at_utc\":\"2099-06-20 18:00:00\"}],\"timezone\":\"America/Sao_Paulo\"}','7f1696db63a92b8f','127.0.0.1','','2026-06-19 20:21:27'),(7777,NULL,'system',NULL,'uninstall','plugin',NULL,NULL,'{\"note\":\"Dados preservados; nenhuma tabela removida.\"}',NULL,'f3211a34f4233d1f','127.0.0.1','','2026-06-19 20:21:28');
/*!40000 ALTER TABLE `rise_gd_audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_booking_events`
--

DROP TABLE IF EXISTS `rise_gd_booking_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_booking_events` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `booking_id` bigint(20) unsigned NOT NULL,
  `event_type` varchar(40) NOT NULL,
  `from_status` varchar(30) DEFAULT NULL,
  `to_status` varchar(30) DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `payload` mediumtext DEFAULT NULL,
  `actor_type` varchar(30) NOT NULL DEFAULT 'system',
  `actor_id` bigint(20) unsigned DEFAULT NULL,
  `request_id` varchar(64) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_booking_history` (`unit_id`,`booking_id`,`created_at`,`id`),
  KEY `idx_event_type` (`unit_id`,`event_type`,`created_at`),
  KEY `idx_request` (`request_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1564 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_booking_events`
--

LOCK TABLES `rise_gd_booking_events` WRITE;
/*!40000 ALTER TABLE `rise_gd_booking_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_booking_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_booking_resources`
--

DROP TABLE IF EXISTS `rise_gd_booking_resources`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_booking_resources` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `booking_id` bigint(20) unsigned NOT NULL,
  `resource_id` bigint(20) unsigned NOT NULL,
  `buffer_before_minutes` int(10) unsigned NOT NULL DEFAULT 0,
  `buffer_after_minutes` int(10) unsigned NOT NULL DEFAULT 0,
  `occupancy_starts_at_utc` datetime NOT NULL,
  `occupancy_ends_at_utc` datetime NOT NULL,
  `active_booking_resource_key` varchar(190) GENERATED ALWAYS AS (if(`deleted` = 0,concat(`booking_id`,':',`resource_id`),NULL)) STORED,
  `created_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_active_booking_resource` (`active_booking_resource_key`),
  KEY `idx_booking` (`unit_id`,`booking_id`,`deleted`),
  KEY `idx_resource_occupancy` (`unit_id`,`resource_id`,`deleted`,`occupancy_starts_at_utc`,`occupancy_ends_at_utc`),
  KEY `idx_resource_end` (`unit_id`,`resource_id`,`deleted`,`occupancy_ends_at_utc`)
) ENGINE=InnoDB AUTO_INCREMENT=1168 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_booking_resources`
--

LOCK TABLES `rise_gd_booking_resources` WRITE;
/*!40000 ALTER TABLE `rise_gd_booking_resources` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_booking_resources` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_booking_series`
--

DROP TABLE IF EXISTS `rise_gd_booking_series`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_booking_series` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `series_number` varchar(40) NOT NULL,
  `customer_account_id` bigint(20) unsigned DEFAULT NULL,
  `contact_person_id` bigint(20) unsigned DEFAULT NULL,
  `booking_type` varchar(30) NOT NULL,
  `title` varchar(180) NOT NULL,
  `frequency` varchar(20) NOT NULL,
  `interval_value` smallint(5) unsigned NOT NULL DEFAULT 1,
  `weekdays` varchar(32) DEFAULT NULL,
  `monthly_day` tinyint(3) unsigned DEFAULT NULL,
  `local_start_time` time NOT NULL,
  `local_end_time` time NOT NULL,
  `timezone` varchar(64) NOT NULL,
  `starts_on` date NOT NULL,
  `ends_mode` varchar(20) NOT NULL,
  `ends_on` date DEFAULT NULL,
  `max_occurrences` smallint(5) unsigned DEFAULT NULL,
  `default_booking_status` varchar(30) NOT NULL,
  `conflict_policy` varchar(24) NOT NULL,
  `generation_horizon_days` smallint(5) unsigned NOT NULL DEFAULT 90,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `notes` text DEFAULT NULL,
  `metadata` mediumtext DEFAULT NULL,
  `lock_version` int(10) unsigned NOT NULL DEFAULT 1,
  `last_generated_until` date DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_unit_series_number` (`unit_id`,`series_number`),
  KEY `idx_series_unit_status` (`unit_id`,`status`,`deleted`),
  KEY `idx_series_customer` (`unit_id`,`customer_account_id`,`deleted`),
  KEY `idx_series_dates` (`unit_id`,`starts_on`,`ends_on`),
  KEY `idx_series_updated` (`unit_id`,`updated_at`)
) ENGINE=InnoDB AUTO_INCREMENT=260 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_booking_series`
--

LOCK TABLES `rise_gd_booking_series` WRITE;
/*!40000 ALTER TABLE `rise_gd_booking_series` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_booking_series` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_booking_series_events`
--

DROP TABLE IF EXISTS `rise_gd_booking_series_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_booking_series_events` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `series_id` bigint(20) unsigned NOT NULL,
  `event_type` varchar(40) NOT NULL,
  `from_status` varchar(20) DEFAULT NULL,
  `to_status` varchar(20) DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `payload` mediumtext DEFAULT NULL,
  `actor_type` varchar(20) NOT NULL DEFAULT 'system',
  `actor_id` bigint(20) unsigned DEFAULT NULL,
  `request_id` varchar(64) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_series_events_series` (`unit_id`,`series_id`,`id`),
  KEY `idx_series_events_type` (`unit_id`,`event_type`,`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=776 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_booking_series_events`
--

LOCK TABLES `rise_gd_booking_series_events` WRITE;
/*!40000 ALTER TABLE `rise_gd_booking_series_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_booking_series_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_booking_series_exceptions`
--

DROP TABLE IF EXISTS `rise_gd_booking_series_exceptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_booking_series_exceptions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `series_id` bigint(20) unsigned NOT NULL,
  `booking_id` bigint(20) unsigned DEFAULT NULL,
  `replacement_series_id` bigint(20) unsigned DEFAULT NULL,
  `occurrence_key` varchar(40) NOT NULL,
  `local_date` date NOT NULL,
  `exception_type` varchar(24) NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `payload` mediumtext DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_series_exception` (`series_id`,`occurrence_key`,`exception_type`),
  KEY `idx_series_exception_unit` (`unit_id`,`series_id`,`local_date`),
  KEY `idx_series_exception_booking` (`unit_id`,`booking_id`)
) ENGINE=InnoDB AUTO_INCREMENT=322 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_booking_series_exceptions`
--

LOCK TABLES `rise_gd_booking_series_exceptions` WRITE;
/*!40000 ALTER TABLE `rise_gd_booking_series_exceptions` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_booking_series_exceptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_booking_series_generation_runs`
--

DROP TABLE IF EXISTS `rise_gd_booking_series_generation_runs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_booking_series_generation_runs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `series_id` bigint(20) unsigned NOT NULL,
  `conflict_policy` varchar(24) NOT NULL,
  `status` varchar(20) NOT NULL,
  `created_count` smallint(5) unsigned NOT NULL DEFAULT 0,
  `idempotent_count` smallint(5) unsigned NOT NULL DEFAULT 0,
  `skipped_count` smallint(5) unsigned NOT NULL DEFAULT 0,
  `error_code` varchar(80) DEFAULT NULL,
  `request_id` varchar(64) DEFAULT NULL,
  `started_at` datetime NOT NULL,
  `completed_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_series_runs_series` (`unit_id`,`series_id`,`id`),
  KEY `idx_series_runs_status` (`unit_id`,`status`,`started_at`)
) ENGINE=InnoDB AUTO_INCREMENT=316 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_booking_series_generation_runs`
--

LOCK TABLES `rise_gd_booking_series_generation_runs` WRITE;
/*!40000 ALTER TABLE `rise_gd_booking_series_generation_runs` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_booking_series_generation_runs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_booking_series_resources`
--

DROP TABLE IF EXISTS `rise_gd_booking_series_resources`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_booking_series_resources` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `series_id` bigint(20) unsigned NOT NULL,
  `resource_id` bigint(20) unsigned NOT NULL,
  `buffer_before_minutes` smallint(5) unsigned NOT NULL DEFAULT 0,
  `buffer_after_minutes` smallint(5) unsigned NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_series_resource_active` (`series_id`,`resource_id`,`deleted`),
  KEY `idx_series_resources_unit` (`unit_id`,`series_id`,`deleted`),
  KEY `idx_series_resources_resource` (`unit_id`,`resource_id`,`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=281 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_booking_series_resources`
--

LOCK TABLES `rise_gd_booking_series_resources` WRITE;
/*!40000 ALTER TABLE `rise_gd_booking_series_resources` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_booking_series_resources` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_bookings`
--

DROP TABLE IF EXISTS `rise_gd_bookings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_bookings` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `booking_number` varchar(40) NOT NULL,
  `customer_account_id` bigint(20) unsigned DEFAULT NULL,
  `contact_person_id` bigint(20) unsigned DEFAULT NULL,
  `booking_type` varchar(30) NOT NULL,
  `title` varchar(180) NOT NULL,
  `status` varchar(30) NOT NULL,
  `starts_at_utc` datetime NOT NULL,
  `ends_at_utc` datetime NOT NULL,
  `timezone` varchar(64) NOT NULL,
  `hold_expires_at_utc` datetime DEFAULT NULL,
  `source_type` varchar(40) DEFAULT NULL,
  `source_id` bigint(20) unsigned DEFAULT NULL,
  `series_id` bigint(20) unsigned DEFAULT NULL,
  `series_occurrence_key` varchar(40) DEFAULT NULL,
  `series_local_date` date DEFAULT NULL,
  `is_series_exception` tinyint(1) NOT NULL DEFAULT 0,
  `detached_from_series` tinyint(1) NOT NULL DEFAULT 0,
  `notes` text DEFAULT NULL,
  `metadata` mediumtext DEFAULT NULL,
  `lock_version` int(10) unsigned NOT NULL DEFAULT 1,
  `confirmed_at` datetime DEFAULT NULL,
  `confirmed_by` bigint(20) unsigned DEFAULT NULL,
  `started_at` datetime DEFAULT NULL,
  `started_by` bigint(20) unsigned DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `completed_by` bigint(20) unsigned DEFAULT NULL,
  `cancelled_at` datetime DEFAULT NULL,
  `cancelled_by` bigint(20) unsigned DEFAULT NULL,
  `cancellation_reason` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_unit_booking_number` (`unit_id`,`booking_number`),
  UNIQUE KEY `uniq_series_occurrence` (`series_id`,`series_occurrence_key`),
  KEY `idx_unit_status_deleted` (`unit_id`,`status`,`deleted`),
  KEY `idx_unit_period` (`unit_id`,`starts_at_utc`,`ends_at_utc`),
  KEY `idx_customer` (`unit_id`,`customer_account_id`,`deleted`),
  KEY `idx_contact` (`unit_id`,`contact_person_id`,`deleted`),
  KEY `idx_hold_expiry` (`status`,`hold_expires_at_utc`,`deleted`),
  KEY `idx_updated` (`unit_id`,`updated_at`),
  KEY `idx_series_local_date` (`unit_id`,`series_id`,`series_local_date`)
) ENGINE=InnoDB AUTO_INCREMENT=1040 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_bookings`
--

LOCK TABLES `rise_gd_bookings` WRITE;
/*!40000 ALTER TABLE `rise_gd_bookings` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_bookings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_business_areas`
--

DROP TABLE IF EXISTS `rise_gd_business_areas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_business_areas` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned DEFAULT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(150) NOT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'active',
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `unit_scope_id` bigint(20) unsigned GENERATED ALWAYS AS (ifnull(`unit_id`,0)) STORED,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_unit_code` (`unit_id`,`code`),
  UNIQUE KEY `uniq_scope_code` (`unit_scope_id`,`code`),
  KEY `idx_unit` (`unit_id`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_business_areas`
--

LOCK TABLES `rise_gd_business_areas` WRITE;
/*!40000 ALTER TABLE `rise_gd_business_areas` DISABLE KEYS */;
INSERT INTO `rise_gd_business_areas` VALUES (1,NULL,'school','Escola','active',0,'2026-06-18 17:39:17','2026-06-18 17:39:17',NULL,NULL,0),(2,NULL,'court_rental','Locação de Quadras','active',0,'2026-06-18 17:39:17','2026-06-18 17:39:17',NULL,NULL,0),(3,NULL,'events','Eventos e Festas','active',0,'2026-06-18 17:39:17','2026-06-18 17:39:17',NULL,NULL,0),(4,NULL,'bar','Bar','active',0,'2026-06-18 17:39:17','2026-06-18 17:39:17',NULL,NULL,0),(5,NULL,'store','Loja / Produtos','active',0,'2026-06-18 17:39:17','2026-06-18 17:39:17',NULL,NULL,0),(6,NULL,'sports_events','Campeonatos','active',0,'2026-06-18 17:39:17','2026-06-18 17:39:17',NULL,NULL,0),(7,NULL,'personal','Personal','active',0,'2026-06-18 17:39:17','2026-06-18 17:39:17',NULL,NULL,0);
/*!40000 ALTER TABLE `rise_gd_business_areas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_classes`
--

DROP TABLE IF EXISTS `rise_gd_classes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_classes` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `class_number` varchar(40) NOT NULL,
  `name` varchar(180) NOT NULL,
  `modality` varchar(100) NOT NULL,
  `class_type` varchar(20) NOT NULL,
  `instructor_user_id` bigint(20) unsigned DEFAULT NULL,
  `instructor_person_id` bigint(20) unsigned DEFAULT NULL,
  `resource_id` bigint(20) unsigned DEFAULT NULL,
  `booking_series_id` bigint(20) unsigned DEFAULT NULL,
  `booking_id` bigint(20) unsigned DEFAULT NULL,
  `weekdays` varchar(32) DEFAULT NULL,
  `local_start_time` time DEFAULT NULL,
  `local_end_time` time DEFAULT NULL,
  `timezone` varchar(64) NOT NULL,
  `capacity` smallint(5) unsigned NOT NULL DEFAULT 1,
  `min_age` tinyint(3) unsigned DEFAULT NULL,
  `max_age` tinyint(3) unsigned DEFAULT NULL,
  `starts_on` date DEFAULT NULL,
  `ends_on` date DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `notes` text DEFAULT NULL,
  `metadata` mediumtext DEFAULT NULL,
  `lock_version` int(10) unsigned NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_unit_class_number` (`unit_id`,`class_number`),
  UNIQUE KEY `uniq_class_series` (`unit_id`,`booking_series_id`),
  UNIQUE KEY `uniq_class_booking` (`unit_id`,`booking_id`),
  KEY `idx_classes_status` (`unit_id`,`status`,`class_type`,`deleted`),
  KEY `idx_classes_resource` (`unit_id`,`resource_id`,`status`,`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_classes`
--

LOCK TABLES `rise_gd_classes` WRITE;
/*!40000 ALTER TABLE `rise_gd_classes` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_classes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_contact_methods`
--

DROP TABLE IF EXISTS `rise_gd_contact_methods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_contact_methods` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `person_id` bigint(20) unsigned NOT NULL,
  `contact_type` varchar(20) NOT NULL,
  `label` varchar(80) DEFAULT NULL,
  `value` varchar(190) NOT NULL,
  `normalized_value` varchar(190) NOT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `receives_notifications` tinyint(1) NOT NULL DEFAULT 0,
  `is_verified` tinyint(1) NOT NULL DEFAULT 0,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `primary_contact_key` varchar(100) GENERATED ALWAYS AS (if(`deleted` = 0 and `status` = 'active' and `is_primary` = 1,concat(`person_id`,':',`contact_type`),NULL)) STORED,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_primary_contact` (`primary_contact_key`),
  KEY `idx_unit` (`unit_id`),
  KEY `idx_person` (`person_id`),
  KEY `idx_type` (`contact_type`),
  KEY `idx_normalized` (`normalized_value`),
  KEY `idx_status` (`status`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=321 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_contact_methods`
--

LOCK TABLES `rise_gd_contact_methods` WRITE;
/*!40000 ALTER TABLE `rise_gd_contact_methods` DISABLE KEYS */;
INSERT INTO `rise_gd_contact_methods` VALUES (13,1,14,'phone','Smoke','11987654321','11987654321',1,0,0,'active',NULL,'2026-06-18 19:00:03','2026-06-18 19:00:03',1,1,1);
/*!40000 ALTER TABLE `rise_gd_contact_methods` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_cost_centers`
--

DROP TABLE IF EXISTS `rise_gd_cost_centers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_cost_centers` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned DEFAULT NULL,
  `business_area_id` bigint(20) unsigned DEFAULT NULL,
  `parent_id` bigint(20) unsigned DEFAULT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(150) NOT NULL,
  `type` varchar(30) NOT NULL DEFAULT 'mixed',
  `status` varchar(30) NOT NULL DEFAULT 'active',
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_unit_code` (`unit_id`,`code`),
  KEY `idx_unit` (`unit_id`),
  KEY `idx_area` (`business_area_id`),
  KEY `idx_parent` (`parent_id`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_cost_centers`
--

LOCK TABLES `rise_gd_cost_centers` WRITE;
/*!40000 ALTER TABLE `rise_gd_cost_centers` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_cost_centers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_court_rental_events`
--

DROP TABLE IF EXISTS `rise_gd_court_rental_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_court_rental_events` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `rental_id` bigint(20) unsigned NOT NULL,
  `event_type` varchar(40) NOT NULL,
  `from_status` varchar(20) DEFAULT NULL,
  `to_status` varchar(20) DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `payload` mediumtext DEFAULT NULL,
  `actor_type` varchar(20) NOT NULL DEFAULT 'system',
  `actor_id` bigint(20) unsigned DEFAULT NULL,
  `request_id` varchar(64) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_rental_events_rental` (`unit_id`,`rental_id`,`id`),
  KEY `idx_rental_events_type` (`unit_id`,`event_type`,`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=387 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_court_rental_events`
--

LOCK TABLES `rise_gd_court_rental_events` WRITE;
/*!40000 ALTER TABLE `rise_gd_court_rental_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_court_rental_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_court_rental_price_items`
--

DROP TABLE IF EXISTS `rise_gd_court_rental_price_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_court_rental_price_items` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `rental_id` bigint(20) unsigned NOT NULL,
  `product_id` bigint(20) unsigned DEFAULT NULL,
  `variant_id` bigint(20) unsigned DEFAULT NULL,
  `resource_id` bigint(20) unsigned DEFAULT NULL,
  `price_id` bigint(20) unsigned DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `quantity` decimal(15,3) NOT NULL DEFAULT 1.000,
  `unit_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `currency` varchar(3) NOT NULL,
  `snapshot` mediumtext DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_price_item_rental` (`unit_id`,`rental_id`,`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=133 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_court_rental_price_items`
--

LOCK TABLES `rise_gd_court_rental_price_items` WRITE;
/*!40000 ALTER TABLE `rise_gd_court_rental_price_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_court_rental_price_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_court_rental_schedule_links`
--

DROP TABLE IF EXISTS `rise_gd_court_rental_schedule_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_court_rental_schedule_links` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `rental_id` bigint(20) unsigned NOT NULL,
  `booking_id` bigint(20) unsigned DEFAULT NULL,
  `booking_series_id` bigint(20) unsigned DEFAULT NULL,
  `link_kind` varchar(20) NOT NULL DEFAULT 'primary',
  `active_booking_guard` bigint(20) unsigned DEFAULT NULL,
  `active_series_guard` bigint(20) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_active_booking` (`unit_id`,`active_booking_guard`),
  UNIQUE KEY `uniq_active_series` (`unit_id`,`active_series_guard`),
  KEY `idx_link_rental` (`unit_id`,`rental_id`,`deleted`),
  KEY `idx_link_booking` (`unit_id`,`booking_id`),
  KEY `idx_link_series` (`unit_id`,`booking_series_id`)
) ENGINE=InnoDB AUTO_INCREMENT=80 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_court_rental_schedule_links`
--

LOCK TABLES `rise_gd_court_rental_schedule_links` WRITE;
/*!40000 ALTER TABLE `rise_gd_court_rental_schedule_links` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_court_rental_schedule_links` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_court_rentals`
--

DROP TABLE IF EXISTS `rise_gd_court_rentals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_court_rentals` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `rental_number` varchar(40) NOT NULL,
  `customer_account_id` bigint(20) unsigned NOT NULL,
  `contact_person_id` bigint(20) unsigned DEFAULT NULL,
  `rental_type` varchar(20) NOT NULL,
  `title` varchar(180) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'draft',
  `billing_cycle` varchar(20) NOT NULL,
  `preferred_due_day` tinyint(3) unsigned DEFAULT NULL,
  `effective_from` date DEFAULT NULL,
  `effective_until` date DEFAULT NULL,
  `currency` varchar(3) NOT NULL,
  `list_amount` decimal(15,2) DEFAULT NULL,
  `negotiated_amount` decimal(15,2) DEFAULT NULL,
  `discount_amount` decimal(15,2) DEFAULT NULL,
  `discount_reason` varchar(255) DEFAULT NULL,
  `product_id` bigint(20) unsigned DEFAULT NULL,
  `price_list_id` bigint(20) unsigned DEFAULT NULL,
  `price_id` bigint(20) unsigned DEFAULT NULL,
  `commercial_notes` text DEFAULT NULL,
  `metadata` mediumtext DEFAULT NULL,
  `lock_version` int(10) unsigned NOT NULL DEFAULT 1,
  `activated_at` datetime DEFAULT NULL,
  `activated_by` bigint(20) unsigned DEFAULT NULL,
  `suspended_at` datetime DEFAULT NULL,
  `suspended_by` bigint(20) unsigned DEFAULT NULL,
  `cancelled_at` datetime DEFAULT NULL,
  `cancelled_by` bigint(20) unsigned DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `completed_by` bigint(20) unsigned DEFAULT NULL,
  `cancellation_reason` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_unit_rental_number` (`unit_id`,`rental_number`),
  KEY `idx_rental_unit_status` (`unit_id`,`status`,`deleted`),
  KEY `idx_rental_customer` (`unit_id`,`customer_account_id`,`deleted`),
  KEY `idx_rental_type_status` (`unit_id`,`rental_type`,`status`),
  KEY `idx_rental_updated` (`unit_id`,`updated_at`)
) ENGINE=InnoDB AUTO_INCREMENT=154 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_court_rentals`
--

LOCK TABLES `rise_gd_court_rentals` WRITE;
/*!40000 ALTER TABLE `rise_gd_court_rentals` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_court_rentals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_customer_accounts`
--

DROP TABLE IF EXISTS `rise_gd_customer_accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_customer_accounts` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `account_type` varchar(30) NOT NULL,
  `display_name` varchar(190) NOT NULL,
  `normalized_name` varchar(190) NOT NULL,
  `legal_name` varchar(190) DEFAULT NULL,
  `trade_name` varchar(190) DEFAULT NULL,
  `document_type` varchar(20) NOT NULL DEFAULT 'none',
  `document_number` varchar(40) DEFAULT NULL,
  `document_number_normalized` varchar(40) DEFAULT NULL,
  `email` varchar(190) DEFAULT NULL,
  `email_normalized` varchar(190) DEFAULT NULL,
  `phone` varchar(40) DEFAULT NULL,
  `phone_normalized` varchar(40) DEFAULT NULL,
  `whatsapp` varchar(40) DEFAULT NULL,
  `whatsapp_normalized` varchar(40) DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'active',
  `rise_client_id` bigint(20) unsigned DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_unit` (`unit_id`),
  KEY `idx_type` (`account_type`),
  KEY `idx_status` (`status`),
  KEY `idx_name` (`normalized_name`),
  KEY `idx_document` (`document_number_normalized`),
  KEY `idx_email` (`email_normalized`),
  KEY `idx_phone` (`phone_normalized`),
  KEY `idx_rise_client` (`rise_client_id`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=391 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_customer_accounts`
--

LOCK TABLES `rise_gd_customer_accounts` WRITE;
/*!40000 ALTER TABLE `rise_gd_customer_accounts` DISABLE KEYS */;
INSERT INTO `rise_gd_customer_accounts` VALUES (20,1,'family','__phase2a_http_account_1781809201_edited','phase2a http account 1781809201 edited',NULL,NULL,'other','SMOKE-1781809201','smoke1781809201','smoke.1781809201@example.test','smoke.1781809201@example.test','11912345678','11912345678',NULL,NULL,'inactive',NULL,NULL,'2026-06-18 19:00:02','2026-06-18 19:00:02',1,1,1),(21,1,'family','__phase2a_http_duplicate_1781809201','phase2a http duplicate 1781809201',NULL,NULL,'other','SMOKE-1781809201','smoke1781809201',NULL,NULL,NULL,NULL,NULL,NULL,'active',NULL,NULL,'2026-06-18 19:00:04','2026-06-18 19:00:04',1,1,1);
/*!40000 ALTER TABLE `rise_gd_customer_accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_enrollments`
--

DROP TABLE IF EXISTS `rise_gd_enrollments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_enrollments` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `class_id` bigint(20) unsigned NOT NULL,
  `school_profile_id` bigint(20) unsigned NOT NULL,
  `product_id` bigint(20) unsigned DEFAULT NULL,
  `starts_on` date NOT NULL,
  `ends_on` date DEFAULT NULL,
  `preferred_due_day` tinyint(3) unsigned DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `notes` text DEFAULT NULL,
  `lock_version` int(10) unsigned NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `open_guard` tinyint(4) GENERATED ALWAYS AS (case when `deleted` = 0 and `status` in ('active','paused') then 1 else NULL end) STORED,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_open_enrollment` (`class_id`,`school_profile_id`,`open_guard`),
  KEY `idx_enrollment_class` (`unit_id`,`class_id`,`status`,`deleted`),
  KEY `idx_enrollment_student` (`unit_id`,`school_profile_id`,`status`,`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_enrollments`
--

LOCK TABLES `rise_gd_enrollments` WRITE;
/*!40000 ALTER TABLE `rise_gd_enrollments` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_enrollments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_people`
--

DROP TABLE IF EXISTS `rise_gd_people`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_people` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(150) DEFAULT NULL,
  `full_name` varchar(190) NOT NULL,
  `normalized_name` varchar(190) NOT NULL,
  `preferred_name` varchar(150) DEFAULT NULL,
  `birth_date` date DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'active',
  `rise_user_id` bigint(20) unsigned DEFAULT NULL,
  `rise_contact_id` bigint(20) unsigned DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_unit` (`unit_id`),
  KEY `idx_name` (`normalized_name`),
  KEY `idx_birth_date` (`birth_date`),
  KEY `idx_status` (`status`),
  KEY `idx_rise_user` (`rise_user_id`),
  KEY `idx_rise_contact` (`rise_contact_id`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=279 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_people`
--

LOCK TABLES `rise_gd_people` WRITE;
/*!40000 ALTER TABLE `rise_gd_people` DISABLE KEYS */;
INSERT INTO `rise_gd_people` VALUES (14,1,NULL,NULL,'__phase2a_http_person_1781809201_edited','phase2a http person 1781809201 edited','Smoke','1995-04-03','inactive',NULL,NULL,NULL,'2026-06-18 19:00:02','2026-06-18 19:00:02',1,1,1);
/*!40000 ALTER TABLE `rise_gd_people` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_price_lists`
--

DROP TABLE IF EXISTS `rise_gd_price_lists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_price_lists` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `currency` char(3) NOT NULL DEFAULT 'BRL',
  `priority` int(11) NOT NULL DEFAULT 0,
  `valid_from` date DEFAULT NULL,
  `valid_until` date DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `status` varchar(30) NOT NULL DEFAULT 'active',
  `active_code_key` varchar(120) GENERATED ALWAYS AS (if(`deleted` = 0,concat(`unit_id`,':',`code`),NULL)) STORED,
  `default_list_key` bigint(20) unsigned GENERATED ALWAYS AS (if(`deleted` = 0 and `status` = 'active' and `is_default` = 1,`unit_id`,NULL)) STORED,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_active_code` (`active_code_key`),
  UNIQUE KEY `uniq_default_list` (`default_list_key`),
  KEY `idx_unit` (`unit_id`),
  KEY `idx_status` (`status`),
  KEY `idx_priority` (`priority`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=251 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_price_lists`
--

LOCK TABLES `rise_gd_price_lists` WRITE;
/*!40000 ALTER TABLE `rise_gd_price_lists` DISABLE KEYS */;
INSERT INTO `rise_gd_price_lists` VALUES (3,1,'DEFAULT','Preço padrão',NULL,'BRL',0,NULL,NULL,1,'active','1:DEFAULT',1,'2026-06-18 22:06:25','2026-06-18 22:06:25',NULL,NULL,0);
/*!40000 ALTER TABLE `rise_gd_price_lists` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_prices`
--

DROP TABLE IF EXISTS `rise_gd_prices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_prices` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `price_list_id` bigint(20) unsigned NOT NULL,
  `product_id` bigint(20) unsigned NOT NULL,
  `variant_id` bigint(20) unsigned DEFAULT NULL,
  `resource_id` bigint(20) unsigned DEFAULT NULL,
  `amount` decimal(15,2) NOT NULL,
  `reference_cost` decimal(15,2) DEFAULT NULL,
  `minimum_quantity` decimal(15,3) NOT NULL DEFAULT 1.000,
  `valid_from` date DEFAULT NULL,
  `valid_until` date DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'active',
  `active_scope_key` varchar(190) GENERATED ALWAYS AS (if(`deleted` = 0 and `status` = 'active',concat(`price_list_id`,':',`product_id`,':',ifnull(`variant_id`,0),':',ifnull(`resource_id`,0),':',`minimum_quantity`,':',ifnull(`valid_from`,'0000-00-00')),NULL)) STORED,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_active_scope` (`active_scope_key`),
  KEY `idx_unit` (`unit_id`),
  KEY `idx_list` (`price_list_id`),
  KEY `idx_product` (`product_id`),
  KEY `idx_variant` (`variant_id`),
  KEY `idx_resource` (`resource_id`),
  KEY `idx_status` (`status`),
  KEY `idx_valid` (`valid_from`,`valid_until`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=480 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_prices`
--

LOCK TABLES `rise_gd_prices` WRITE;
/*!40000 ALTER TABLE `rise_gd_prices` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_prices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_product_categories`
--

DROP TABLE IF EXISTS `rise_gd_product_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_product_categories` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `parent_id` bigint(20) unsigned DEFAULT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `status` varchar(30) NOT NULL DEFAULT 'active',
  `active_code_key` varchar(120) GENERATED ALWAYS AS (if(`deleted` = 0,concat(`unit_id`,':',`code`),NULL)) STORED,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_active_code` (`active_code_key`),
  KEY `idx_unit` (`unit_id`),
  KEY `idx_parent` (`parent_id`),
  KEY `idx_status` (`status`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=93 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_product_categories`
--

LOCK TABLES `rise_gd_product_categories` WRITE;
/*!40000 ALTER TABLE `rise_gd_product_categories` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_product_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_product_variants`
--

DROP TABLE IF EXISTS `rise_gd_product_variants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_product_variants` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `product_id` bigint(20) unsigned NOT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(190) NOT NULL,
  `barcode` varchar(80) DEFAULT NULL,
  `attributes` mediumtext DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `status` varchar(30) NOT NULL DEFAULT 'active',
  `active_code_key` varchar(120) GENERATED ALWAYS AS (if(`deleted` = 0,concat(`product_id`,':',`code`),NULL)) STORED,
  `default_variant_key` bigint(20) unsigned GENERATED ALWAYS AS (if(`deleted` = 0 and `status` = 'active' and `is_default` = 1,`product_id`,NULL)) STORED,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_active_code` (`active_code_key`),
  UNIQUE KEY `uniq_default_variant` (`default_variant_key`),
  KEY `idx_unit` (`unit_id`),
  KEY `idx_product` (`product_id`),
  KEY `idx_status` (`status`),
  KEY `idx_barcode` (`barcode`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=134 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_product_variants`
--

LOCK TABLES `rise_gd_product_variants` WRITE;
/*!40000 ALTER TABLE `rise_gd_product_variants` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_product_variants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_products`
--

DROP TABLE IF EXISTS `rise_gd_products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_products` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `category_id` bigint(20) unsigned DEFAULT NULL,
  `business_area_id` bigint(20) unsigned DEFAULT NULL,
  `default_cost_center_id` bigint(20) unsigned DEFAULT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(190) NOT NULL,
  `description` text DEFAULT NULL,
  `product_type` varchar(30) NOT NULL DEFAULT 'service',
  `billing_mode` varchar(30) NOT NULL DEFAULT 'one_time',
  `unit_of_measure` varchar(30) NOT NULL DEFAULT 'unit',
  `track_stock` tinyint(1) NOT NULL DEFAULT 0,
  `allows_variants` tinyint(1) NOT NULL DEFAULT 0,
  `allows_discount` tinyint(1) NOT NULL DEFAULT 0,
  `requires_resource` tinyint(1) NOT NULL DEFAULT 0,
  `status` varchar(30) NOT NULL DEFAULT 'draft',
  `rise_item_id` bigint(20) unsigned DEFAULT NULL,
  `metadata` mediumtext DEFAULT NULL,
  `active_code_key` varchar(120) GENERATED ALWAYS AS (if(`deleted` = 0,concat(`unit_id`,':',`code`),NULL)) STORED,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_active_code` (`active_code_key`),
  KEY `idx_unit` (`unit_id`),
  KEY `idx_category` (`category_id`),
  KEY `idx_area` (`business_area_id`),
  KEY `idx_cost_center` (`default_cost_center_id`),
  KEY `idx_type` (`product_type`),
  KEY `idx_status` (`status`),
  KEY `idx_rise_item` (`rise_item_id`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=209 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_products`
--

LOCK TABLES `rise_gd_products` WRITE;
/*!40000 ALTER TABLE `rise_gd_products` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_resource_availability_exceptions`
--

DROP TABLE IF EXISTS `rise_gd_resource_availability_exceptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_resource_availability_exceptions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `resource_id` bigint(20) unsigned NOT NULL,
  `exception_type` varchar(20) NOT NULL,
  `starts_at_utc` datetime NOT NULL,
  `ends_at_utc` datetime NOT NULL,
  `title` varchar(160) NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'active',
  `metadata` mediumtext DEFAULT NULL,
  `active_exact_key` varchar(190) GENERATED ALWAYS AS (if(`deleted` = 0 and `status` = 'active',concat(`resource_id`,':',`exception_type`,':',`starts_at_utc`,':',`ends_at_utc`),NULL)) STORED,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_active_exact_exception` (`active_exact_key`),
  KEY `idx_unit_resource` (`unit_id`,`resource_id`),
  KEY `idx_resource_period` (`resource_id`,`starts_at_utc`,`ends_at_utc`),
  KEY `idx_type_status` (`exception_type`,`status`,`deleted`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=213 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_resource_availability_exceptions`
--

LOCK TABLES `rise_gd_resource_availability_exceptions` WRITE;
/*!40000 ALTER TABLE `rise_gd_resource_availability_exceptions` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_resource_availability_exceptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_resource_availability_rules`
--

DROP TABLE IF EXISTS `rise_gd_resource_availability_rules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_resource_availability_rules` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `resource_id` bigint(20) unsigned NOT NULL,
  `weekday` tinyint(3) unsigned NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `spans_next_day` tinyint(1) NOT NULL DEFAULT 0,
  `valid_from` date DEFAULT NULL,
  `valid_until` date DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'active',
  `sort_order` int(10) unsigned NOT NULL DEFAULT 0,
  `notes` text DEFAULT NULL,
  `active_exact_key` varchar(190) GENERATED ALWAYS AS (if(`deleted` = 0 and `status` = 'active',concat(`resource_id`,':',`weekday`,':',`start_time`,':',`end_time`,':',`spans_next_day`,':',ifnull(`valid_from`,'0000-00-00'),':',ifnull(`valid_until`,'9999-12-31')),NULL)) STORED,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_active_exact_rule` (`active_exact_key`),
  KEY `idx_unit_resource` (`unit_id`,`resource_id`),
  KEY `idx_resource_weekday` (`resource_id`,`weekday`,`status`,`deleted`),
  KEY `idx_validity` (`valid_from`,`valid_until`),
  KEY `idx_status` (`status`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=662 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_resource_availability_rules`
--

LOCK TABLES `rise_gd_resource_availability_rules` WRITE;
/*!40000 ALTER TABLE `rise_gd_resource_availability_rules` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_resource_availability_rules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_resource_blocks`
--

DROP TABLE IF EXISTS `rise_gd_resource_blocks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_resource_blocks` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `resource_id` bigint(20) unsigned NOT NULL,
  `block_type` varchar(30) NOT NULL,
  `starts_at_utc` datetime NOT NULL,
  `ends_at_utc` datetime NOT NULL,
  `title` varchar(160) NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'active',
  `metadata` mediumtext DEFAULT NULL,
  `active_exact_key` varchar(190) GENERATED ALWAYS AS (if(`deleted` = 0 and `status` = 'active',concat(`resource_id`,':',`block_type`,':',`starts_at_utc`,':',`ends_at_utc`),NULL)) STORED,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_active_exact_block` (`active_exact_key`),
  KEY `idx_unit_resource` (`unit_id`,`resource_id`),
  KEY `idx_resource_period` (`resource_id`,`starts_at_utc`,`ends_at_utc`),
  KEY `idx_type_status` (`block_type`,`status`,`deleted`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=118 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_resource_blocks`
--

LOCK TABLES `rise_gd_resource_blocks` WRITE;
/*!40000 ALTER TABLE `rise_gd_resource_blocks` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_resource_blocks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_resources`
--

DROP TABLE IF EXISTS `rise_gd_resources`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_resources` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `business_area_id` bigint(20) unsigned DEFAULT NULL,
  `cost_center_id` bigint(20) unsigned DEFAULT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(150) NOT NULL,
  `resource_type` varchar(30) NOT NULL DEFAULT 'other',
  `description` text DEFAULT NULL,
  `capacity` int(10) unsigned DEFAULT NULL,
  `is_bookable` tinyint(1) NOT NULL DEFAULT 1,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `metadata` mediumtext DEFAULT NULL,
  `active_code_key` varchar(120) GENERATED ALWAYS AS (if(`deleted` = 0,concat(`unit_id`,':',`code`),NULL)) STORED,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_active_code` (`active_code_key`),
  KEY `idx_unit` (`unit_id`),
  KEY `idx_area` (`business_area_id`),
  KEY `idx_cost_center` (`cost_center_id`),
  KEY `idx_type` (`resource_type`),
  KEY `idx_active` (`is_active`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=242 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_resources`
--

LOCK TABLES `rise_gd_resources` WRITE;
/*!40000 ALTER TABLE `rise_gd_resources` DISABLE KEYS */;
INSERT INTO `rise_gd_resources` VALUES (3,1,NULL,NULL,'Q2','Quadra Q2','court',NULL,NULL,1,1,0,NULL,'1:Q2','2026-06-18 22:06:25','2026-06-18 22:06:25',NULL,NULL,0),(4,1,NULL,NULL,'Q3','Quadra Q3','court',NULL,NULL,1,1,0,NULL,'1:Q3','2026-06-18 22:06:25','2026-06-18 22:06:25',NULL,NULL,0),(5,1,NULL,NULL,'Q4','Quadra Q4','court',NULL,NULL,1,1,0,NULL,'1:Q4','2026-06-18 22:06:25','2026-06-18 22:06:25',NULL,NULL,0),(6,1,NULL,NULL,'Q5','Quadra Q5','court',NULL,NULL,1,1,0,NULL,'1:Q5','2026-06-18 22:06:25','2026-06-18 22:06:25',NULL,NULL,0),(7,1,NULL,NULL,'Q6','Quadra Q6','court',NULL,NULL,1,1,0,NULL,'1:Q6','2026-06-18 22:06:25','2026-06-18 22:06:25',NULL,NULL,0);
/*!40000 ALTER TABLE `rise_gd_resources` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_schema_versions`
--

DROP TABLE IF EXISTS `rise_gd_schema_versions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_schema_versions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `version` varchar(20) NOT NULL,
  `description` varchar(190) DEFAULT NULL,
  `checksum` varchar(64) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'running',
  `started_at` datetime DEFAULT NULL,
  `finished_at` datetime DEFAULT NULL,
  `error_message` text DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_version` (`version`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_schema_versions`
--

LOCK TABLES `rise_gd_schema_versions` WRITE;
/*!40000 ALTER TABLE `rise_gd_schema_versions` DISABLE KEYS */;
INSERT INTO `rise_gd_schema_versions` VALUES (1,'001','Cria a tabela de controle de versões de schema.',NULL,'completed','2026-06-18 17:35:11','2026-06-18 17:35:11',NULL,'2026-06-18 17:35:11'),(2,'002','Cria a tabela de unidades operacionais.',NULL,'completed','2026-06-18 17:35:11','2026-06-18 17:35:12',NULL,'2026-06-18 17:35:11'),(3,'003','Cria a tabela de áreas de negócio.',NULL,'completed','2026-06-18 17:35:12','2026-06-18 17:35:12',NULL,'2026-06-18 17:35:12'),(4,'004','Cria a tabela de centros de resultado.',NULL,'completed','2026-06-18 17:35:12','2026-06-18 17:35:12',NULL,'2026-06-18 17:35:12'),(5,'005','Cria a tabela de configurações do plugin.',NULL,'completed','2026-06-18 17:35:12','2026-06-18 17:35:12',NULL,'2026-06-18 17:35:12'),(6,'006','Cria a tabela de sequências de numeração de documentos.',NULL,'completed','2026-06-18 17:35:12','2026-06-18 17:35:12',NULL,'2026-06-18 17:35:12'),(7,'007','Cria a tabela de auditoria (append-only).',NULL,'completed','2026-06-18 17:35:12','2026-06-18 17:35:12',NULL,'2026-06-18 17:35:12'),(8,'008','Cria contas universais de clientes.',NULL,'completed','2026-06-18 18:30:39','2026-06-18 18:30:39',NULL,'2026-06-18 18:30:39'),(9,'009','Cria o cadastro universal de pessoas.',NULL,'completed','2026-06-18 18:30:39','2026-06-18 18:30:40',NULL,'2026-06-18 18:30:39'),(10,'010','Cria relações N:N entre contas e pessoas.',NULL,'completed','2026-06-18 18:30:40','2026-06-18 18:30:40',NULL,'2026-06-18 18:30:40'),(11,'011','Cria métodos de contato das pessoas.',NULL,'completed','2026-06-18 18:30:40','2026-06-18 18:30:40',NULL,'2026-06-18 18:30:40'),(12,'012','Cria endereços das contas de clientes.',NULL,'completed','2026-06-18 18:30:40','2026-06-18 18:30:40',NULL,'2026-06-18 18:30:40'),(13,'013','Cria as categorias do catálogo (produtos e serviços).',NULL,'completed','2026-06-18 21:46:46','2026-06-18 21:46:47',NULL,'2026-06-18 21:46:46'),(14,'014','Cria os recursos físicos (quadras, espaços, equipamentos).',NULL,'completed','2026-06-18 21:46:47','2026-06-18 21:46:47',NULL,'2026-06-18 21:46:47'),(15,'015','Cria os produtos e serviços comercializáveis.',NULL,'completed','2026-06-18 21:46:47','2026-06-18 21:46:47',NULL,'2026-06-18 21:46:47'),(16,'016','Cria as variações de produto.',NULL,'completed','2026-06-18 21:46:47','2026-06-18 21:46:47',NULL,'2026-06-18 21:46:47'),(17,'017','Cria as tabelas (listas) de preço.',NULL,'completed','2026-06-18 21:46:47','2026-06-18 21:46:47',NULL,'2026-06-18 21:46:47'),(18,'018','Cria os preços de produtos/variações/recursos por tabela.',NULL,'completed','2026-06-18 21:46:47','2026-06-18 21:46:47',NULL,'2026-06-18 21:46:47'),(19,'019','Cria regras semanais de disponibilidade de recursos.',NULL,'completed','2026-06-19 02:23:19','2026-06-19 02:23:19',NULL,'2026-06-19 02:23:19'),(20,'020','Cria exceções pontuais de abertura e fechamento.',NULL,'completed','2026-06-19 02:23:19','2026-06-19 02:23:19',NULL,'2026-06-19 02:23:19'),(21,'021','Cria bloqueios operacionais de recursos.',NULL,'completed','2026-06-19 02:23:19','2026-06-19 02:23:20',NULL,'2026-06-19 02:23:19'),(22,'022','Cria reservas únicas.',NULL,'completed','2026-06-19 14:18:46','2026-06-19 14:18:46',NULL,'2026-06-19 14:18:46'),(23,'023','Cria recursos e ocupações das reservas.',NULL,'completed','2026-06-19 14:18:46','2026-06-19 14:18:46',NULL,'2026-06-19 14:18:46'),(24,'024','Cria histórico append-only das reservas.',NULL,'completed','2026-06-19 14:18:46','2026-06-19 14:18:46',NULL,'2026-06-19 14:18:46'),(25,'025','Cria séries de reservas.',NULL,'completed','2026-06-19 15:04:45','2026-06-19 15:04:45',NULL,'2026-06-19 15:04:45'),(26,'026','Cria recursos padrão das séries.',NULL,'completed','2026-06-19 15:04:45','2026-06-19 15:04:46',NULL,'2026-06-19 15:04:45'),(27,'027','Vincula reservas a séries e ocorrências.',NULL,'completed','2026-06-19 15:04:46','2026-06-19 15:04:46',NULL,'2026-06-19 15:04:46'),(28,'028','Cria exceções históricas das séries.',NULL,'completed','2026-06-19 15:04:46','2026-06-19 15:04:46',NULL,'2026-06-19 15:04:46'),(29,'029','Cria histórico append-only das séries.',NULL,'completed','2026-06-19 15:04:46','2026-06-19 15:04:46',NULL,'2026-06-19 15:04:46'),(30,'030','Cria locações comerciais de quadras.',NULL,'completed','2026-06-19 16:33:44','2026-06-19 16:33:44',NULL,'2026-06-19 16:33:44'),(31,'031','Cria vínculos entre locação comercial e reservas/séries.',NULL,'completed','2026-06-19 16:33:44','2026-06-19 16:33:44',NULL,'2026-06-19 16:33:44'),(32,'032','Cria o snapshot comercial (price items) da locação.',NULL,'completed','2026-06-19 16:33:44','2026-06-19 16:33:44',NULL,'2026-06-19 16:33:44'),(33,'033','Cria o histórico append-only das locações comerciais.',NULL,'completed','2026-06-19 16:33:44','2026-06-19 16:33:44',NULL,'2026-06-19 16:33:44'),(34,'034','Cria perfil escolar complementar de pessoas.',NULL,'completed','2026-06-19 19:59:32','2026-06-19 19:59:32',NULL,'2026-06-19 19:59:32'),(35,'035','Cria turmas de escola e personal.',NULL,'completed','2026-06-19 19:59:32','2026-06-19 19:59:33',NULL,'2026-06-19 19:59:32'),(36,'036','Cria matrículas escolares.',NULL,'completed','2026-06-19 19:59:33','2026-06-19 19:59:33',NULL,'2026-06-19 19:59:33'),(37,'037','Cria sessões de presença por turma e data.',NULL,'completed','2026-06-19 19:59:33','2026-06-19 19:59:33',NULL,'2026-06-19 19:59:33'),(38,'038','Cria marcações de presença por aluno.',NULL,'completed','2026-06-19 19:59:33','2026-06-19 19:59:33',NULL,'2026-06-19 19:59:33');
/*!40000 ALTER TABLE `rise_gd_schema_versions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_school_profiles`
--

DROP TABLE IF EXISTS `rise_gd_school_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_school_profiles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `person_id` bigint(20) unsigned NOT NULL,
  `family_account_id` bigint(20) unsigned NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `notes` text DEFAULT NULL,
  `metadata` mediumtext DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_school_profile_person` (`unit_id`,`person_id`,`deleted`),
  KEY `idx_school_profile_family` (`unit_id`,`family_account_id`,`status`,`deleted`),
  KEY `idx_school_profile_status` (`unit_id`,`status`,`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_school_profiles`
--

LOCK TABLES `rise_gd_school_profiles` WRITE;
/*!40000 ALTER TABLE `rise_gd_school_profiles` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_gd_school_profiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_sequences`
--

DROP TABLE IF EXISTS `rise_gd_sequences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_sequences` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned NOT NULL,
  `document_type` varchar(40) NOT NULL,
  `prefix` varchar(20) DEFAULT NULL,
  `current_value` bigint(20) NOT NULL DEFAULT 0,
  `padding` tinyint(4) NOT NULL DEFAULT 0,
  `yearly_reset` tinyint(1) NOT NULL DEFAULT 0,
  `last_reset_year` smallint(6) DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_unit_doc` (`unit_id`,`document_type`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=7976 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_sequences`
--

LOCK TABLES `rise_gd_sequences` WRITE;
/*!40000 ALTER TABLE `rise_gd_sequences` DISABLE KEYS */;
INSERT INTO `rise_gd_sequences` VALUES (986,1,'conc_1781809260170_12776','T',100,6,0,NULL,1,'2026-06-18 19:01:00','2026-06-18 19:01:00',NULL,NULL),(1462,1,'conc_1781822087271_40620','T',100,6,0,NULL,1,'2026-06-18 22:34:47','2026-06-18 22:34:47',NULL,NULL),(1598,1,'conc_1781824991554_17888','T',100,6,0,NULL,1,'2026-06-18 23:23:11','2026-06-18 23:23:11',NULL,NULL),(1802,1,'conc_1781825820854_40308','T',100,6,0,NULL,1,'2026-06-18 23:37:01','2026-06-18 23:37:01',NULL,NULL),(1972,1,'conc_1781835619805_48172','T',100,6,0,NULL,1,'2026-06-19 02:20:19','2026-06-19 02:20:20',NULL,NULL),(2142,1,'conc_1781836688345_46500','T',100,6,0,NULL,1,'2026-06-19 02:38:08','2026-06-19 02:38:08',NULL,NULL),(2244,1,'conc_1781836703922_46664','T',100,6,0,NULL,1,'2026-06-19 02:38:24','2026-06-19 02:38:24',NULL,NULL),(2347,1,'conc_1781836726540_46304','T',100,6,0,NULL,1,'2026-06-19 02:38:47','2026-06-19 02:38:47',NULL,NULL),(2482,1,'conc_1781837100634_34408','T',100,6,0,NULL,1,'2026-06-19 02:45:00','2026-06-19 02:45:00',NULL,NULL),(2618,1,'conc_1781837523309_45820','T',100,6,0,NULL,1,'2026-06-19 02:52:03','2026-06-19 02:52:03',NULL,NULL),(2754,1,'conc_1781878503122_26568','T',100,6,0,NULL,1,'2026-06-19 14:15:03','2026-06-19 14:15:03',NULL,NULL),(3026,1,'booking','RES-2026-',82,6,1,2026,0,'2026-06-19 14:32:46','2026-06-19 20:21:27',NULL,NULL),(3128,1,'conc_1781879850528_24552','T',100,6,0,NULL,1,'2026-06-19 14:37:30','2026-06-19 14:37:30',NULL,NULL),(3720,1,'booking_series','SER-2026-',17,6,1,2026,0,'2026-06-19 15:27:02','2026-06-19 20:21:26',NULL,NULL),(3902,1,'conc_1781883094345_18452','T',100,6,0,NULL,1,'2026-06-19 15:31:34','2026-06-19 15:31:34',NULL,NULL),(4162,1,'conc_1781883493822_28464','T',100,6,0,NULL,1,'2026-06-19 15:38:13','2026-06-19 15:38:14',NULL,NULL),(4422,1,'conc_1781883651353_24748','T',100,6,0,NULL,1,'2026-06-19 15:40:51','2026-06-19 15:40:51',NULL,NULL),(5788,1,'court_rental','LOC-2026-',25,6,1,2026,0,'2026-06-19 16:46:59','2026-06-19 20:21:27',NULL,NULL),(5982,1,'conc_1781887872400_28572','T',100,6,0,NULL,1,'2026-06-19 16:51:12','2026-06-19 16:51:12',NULL,NULL),(6840,1,'conc_1781900203206_34136','T',100,6,0,NULL,1,'2026-06-19 20:16:43','2026-06-19 20:16:43',NULL,NULL),(7340,1,'conc_1781900413121_27288','T',100,6,0,NULL,1,'2026-06-19 20:20:13','2026-06-19 20:20:13',NULL,NULL),(7658,1,'conc_1781900483259_32612','T',100,6,0,NULL,1,'2026-06-19 20:21:23','2026-06-19 20:21:23',NULL,NULL);
/*!40000 ALTER TABLE `rise_gd_sequences` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_settings`
--

DROP TABLE IF EXISTS `rise_gd_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_settings` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `unit_id` bigint(20) unsigned DEFAULT NULL,
  `key` varchar(120) NOT NULL,
  `value` mediumtext DEFAULT NULL,
  `value_type` varchar(20) NOT NULL DEFAULT 'string',
  `is_secret` tinyint(1) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `unit_scope_id` bigint(20) unsigned GENERATED ALWAYS AS (ifnull(`unit_id`,0)) STORED,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_scope_key` (`unit_id`,`key`),
  UNIQUE KEY `uniq_normalized_scope_key` (`unit_scope_id`,`key`),
  KEY `idx_key` (`key`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=121 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_settings`
--

LOCK TABLES `rise_gd_settings` WRITE;
/*!40000 ALTER TABLE `rise_gd_settings` DISABLE KEYS */;
INSERT INTO `rise_gd_settings` VALUES (1,NULL,'schema_version','038','string',0,0,'2026-06-18 17:38:02','2026-06-19 20:25:18',NULL,NULL,0),(2,NULL,'plugin_version','0.8.0','string',0,0,'2026-06-18 17:39:17','2026-06-19 20:25:18',NULL,NULL,0),(3,NULL,'installed_at','2026-06-18 17:39:17','string',0,0,'2026-06-18 17:39:17','2026-06-18 17:39:17',NULL,NULL,0);
/*!40000 ALTER TABLE `rise_gd_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_gd_units`
--

DROP TABLE IF EXISTS `rise_gd_units`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_gd_units` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `legal_name` varchar(190) DEFAULT NULL,
  `document` varchar(20) DEFAULT NULL,
  `timezone` varchar(64) DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'active',
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `rise_client_id` bigint(20) unsigned DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_status` (`status`),
  KEY `idx_default` (`is_default`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=223 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_gd_units`
--

LOCK TABLES `rise_gd_units` WRITE;
/*!40000 ALTER TABLE `rise_gd_units` DISABLE KEYS */;
INSERT INTO `rise_gd_units` VALUES (1,'Unidade Principal',NULL,NULL,'America/Sao_Paulo','active',1,NULL,0,'2026-06-18 17:39:17','2026-06-18 17:39:17',NULL,NULL);
/*!40000 ALTER TABLE `rise_gd_units` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_general_files`
--

DROP TABLE IF EXISTS `rise_general_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_general_files` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `file_name` text NOT NULL,
  `file_id` text DEFAULT NULL,
  `service_type` varchar(20) DEFAULT NULL,
  `description` mediumtext DEFAULT NULL,
  `file_size` double NOT NULL,
  `created_at` datetime NOT NULL,
  `client_id` int(11) NOT NULL DEFAULT 0,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `uploaded_by` int(11) NOT NULL,
  `folder_id` int(11) DEFAULT 0,
  `context` varchar(100) NOT NULL,
  `context_id` int(11) DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_general_files`
--

LOCK TABLES `rise_general_files` WRITE;
/*!40000 ALTER TABLE `rise_general_files` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_general_files` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_ad_campaigns`
--

DROP TABLE IF EXISTS `rise_green_ad_campaigns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_ad_campaigns` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `external_id` varchar(120) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `objective` varchar(120) DEFAULT NULL,
  `status` enum('active','paused','archived','unknown') NOT NULL DEFAULT 'unknown',
  `spend` decimal(14,2) DEFAULT NULL,
  `impressions` bigint(20) DEFAULT NULL,
  `reach` bigint(20) DEFAULT NULL,
  `clicks` bigint(20) DEFAULT NULL,
  `leads` int(11) DEFAULT NULL,
  `cpl` decimal(12,2) DEFAULT NULL,
  `ctr` decimal(8,4) DEFAULT NULL,
  `sales_count` int(11) DEFAULT NULL,
  `expected_commission` decimal(14,2) DEFAULT NULL,
  `roi` decimal(12,4) DEFAULT NULL,
  `last_synced_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_green_ad_campaign_ext` (`external_id`),
  KEY `idx_green_ad_campaign_status` (`status`),
  KEY `idx_green_ad_campaign_deleted` (`deleted`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_ad_campaigns`
--

LOCK TABLES `rise_green_ad_campaigns` WRITE;
/*!40000 ALTER TABLE `rise_green_ad_campaigns` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_green_ad_campaigns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_ad_sets`
--

DROP TABLE IF EXISTS `rise_green_ad_sets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_ad_sets` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `campaign_id` int(11) DEFAULT NULL,
  `external_id` varchar(120) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `status` enum('active','paused','archived','unknown') NOT NULL DEFAULT 'unknown',
  `spend` decimal(14,2) DEFAULT NULL,
  `impressions` bigint(20) DEFAULT NULL,
  `reach` bigint(20) DEFAULT NULL,
  `clicks` bigint(20) DEFAULT NULL,
  `leads` int(11) DEFAULT NULL,
  `cpl` decimal(12,2) DEFAULT NULL,
  `ctr` decimal(8,4) DEFAULT NULL,
  `sales_count` int(11) DEFAULT NULL,
  `expected_commission` decimal(14,2) DEFAULT NULL,
  `roi` decimal(12,4) DEFAULT NULL,
  `last_synced_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_green_ad_set_ext` (`external_id`),
  KEY `idx_green_ad_set_campaign` (`campaign_id`),
  KEY `idx_green_ad_set_deleted` (`deleted`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_ad_sets`
--

LOCK TABLES `rise_green_ad_sets` WRITE;
/*!40000 ALTER TABLE `rise_green_ad_sets` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_green_ad_sets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_ads`
--

DROP TABLE IF EXISTS `rise_green_ads`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_ads` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `adset_id` int(11) DEFAULT NULL,
  `campaign_id` int(11) DEFAULT NULL,
  `external_id` varchar(120) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `creative_thumb_url` varchar(255) DEFAULT NULL,
  `status` enum('active','paused','archived','unknown') NOT NULL DEFAULT 'unknown',
  `spend` decimal(14,2) DEFAULT NULL,
  `impressions` bigint(20) DEFAULT NULL,
  `reach` bigint(20) DEFAULT NULL,
  `clicks` bigint(20) DEFAULT NULL,
  `leads` int(11) DEFAULT NULL,
  `cpl` decimal(12,2) DEFAULT NULL,
  `ctr` decimal(8,4) DEFAULT NULL,
  `sales_count` int(11) DEFAULT NULL,
  `expected_commission` decimal(14,2) DEFAULT NULL,
  `roi` decimal(12,4) DEFAULT NULL,
  `last_synced_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_green_ad_ext` (`external_id`),
  KEY `idx_green_ad_adset` (`adset_id`),
  KEY `idx_green_ad_campaign` (`campaign_id`),
  KEY `idx_green_ad_deleted` (`deleted`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_ads`
--

LOCK TABLES `rise_green_ads` WRITE;
/*!40000 ALTER TABLE `rise_green_ads` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_green_ads` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_audit_logs`
--

DROP TABLE IF EXISTS `rise_green_audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_audit_logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `entity_type` varchar(80) NOT NULL,
  `entity_id` int(11) NOT NULL,
  `action` varchar(120) NOT NULL,
  `old_data` text DEFAULT NULL,
  `new_data` text DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_green_audit_entity` (`entity_type`,`entity_id`),
  KEY `idx_green_audit_user` (`user_id`),
  KEY `idx_green_audit_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_audit_logs`
--

LOCK TABLES `rise_green_audit_logs` WRITE;
/*!40000 ALTER TABLE `rise_green_audit_logs` DISABLE KEYS */;
INSERT INTO `rise_green_audit_logs` VALUES (1,'sale',12,'commission_generated',NULL,'[{\"installment_no\":1,\"commission_type\":\"comissao\",\"due_month\":5,\"due_year\":2026,\"commission_rate\":1,\"expected_amount\":1000,\"notes\":\"Teste 1\"},{\"installment_no\":2,\"commission_type\":\"comissao\",\"due_month\":6,\"due_year\":2026,\"commission_rate\":1,\"expected_amount\":1000,\"notes\":\"Teste 2\"},{\"installment_no\":3,\"commission_type\":\"comissao\",\"due_month\":7,\"due_year\":2026,\"commission_rate\":0.8,\"expected_amount\":800,\"notes\":\"Teste 3\"}]',1,'2026-06-10 01:47:37',1),(2,'commission',5,'commission_paid','{\"id\":\"5\",\"sale_id\":\"12\",\"installment_no\":\"1\",\"commission_type\":\"comissao\",\"due_month\":\"5\",\"due_year\":\"2026\",\"due_date\":\"2026-05-10\",\"base_amount\":\"1000.00\",\"commission_rate\":\"1.0000\",\"expected_amount\":\"1000.00\",\"received_amount\":\"0.00\",\"paid_at\":null,\"payment_method\":null,\"status\":\"Previsto\",\"notes\":\"Teste 1\",\"created_by\":\"1\",\"updated_by\":\"1\",\"created_at\":\"2026-06-09 22:47:37\",\"updated_at\":\"2026-06-09 22:47:37\",\"deleted\":\"0\",\"difference_amount\":\"-1000.00\",\"sale_code\":\"SALE-2026-000012\",\"sale_value\":\"1000.00\",\"plan_name\":null,\"lead_id\":\"5\",\"consultant_id\":\"1\",\"client_name\":\"Fase2 Cliente Manual 0608213321\",\"operator_name\":\"AMIL\",\"consultant_name\":\"Tiago Admin\"}','{\"id\":\"5\",\"sale_id\":\"12\",\"installment_no\":\"1\",\"commission_type\":\"comissao\",\"due_month\":\"5\",\"due_year\":\"2026\",\"due_date\":\"2026-05-10\",\"base_amount\":\"1000.00\",\"commission_rate\":\"1.0000\",\"expected_amount\":\"1000.00\",\"received_amount\":\"500.00\",\"paid_at\":\"2026-06-09 10:00:00\",\"payment_method\":\"Teste\",\"status\":\"Parcial\",\"notes\":\"Baixa parcial teste\",\"created_by\":\"1\",\"updated_by\":\"1\",\"created_at\":\"2026-06-09 22:47:37\",\"updated_at\":\"2026-06-10 01:47:37\",\"deleted\":\"0\",\"difference_amount\":\"-500.00\",\"sale_code\":\"SALE-2026-000012\",\"sale_value\":\"1000.00\",\"plan_name\":null,\"lead_id\":\"5\",\"consultant_id\":\"1\",\"client_name\":\"Fase2 Cliente Manual 0608213321\",\"operator_name\":\"AMIL\",\"consultant_name\":\"Tiago Admin\"}',1,'2026-06-10 01:47:37',1),(3,'commission',6,'commission_paid','{\"id\":\"6\",\"sale_id\":\"12\",\"installment_no\":\"2\",\"commission_type\":\"comissao\",\"due_month\":\"6\",\"due_year\":\"2026\",\"due_date\":\"2026-06-10\",\"base_amount\":\"1000.00\",\"commission_rate\":\"1.0000\",\"expected_amount\":\"1000.00\",\"received_amount\":\"0.00\",\"paid_at\":null,\"payment_method\":null,\"status\":\"Previsto\",\"notes\":\"Teste 2\",\"created_by\":\"1\",\"updated_by\":\"1\",\"created_at\":\"2026-06-09 22:47:37\",\"updated_at\":\"2026-06-09 22:47:37\",\"deleted\":\"0\",\"difference_amount\":\"-1000.00\",\"sale_code\":\"SALE-2026-000012\",\"sale_value\":\"1000.00\",\"plan_name\":null,\"lead_id\":\"5\",\"consultant_id\":\"1\",\"client_name\":\"Fase2 Cliente Manual 0608213321\",\"operator_name\":\"AMIL\",\"consultant_name\":\"Tiago Admin\"}','{\"id\":\"6\",\"sale_id\":\"12\",\"installment_no\":\"2\",\"commission_type\":\"comissao\",\"due_month\":\"6\",\"due_year\":\"2026\",\"due_date\":\"2026-06-10\",\"base_amount\":\"1000.00\",\"commission_rate\":\"1.0000\",\"expected_amount\":\"1000.00\",\"received_amount\":\"1000.00\",\"paid_at\":\"2026-06-09 11:00:00\",\"payment_method\":\"Teste\",\"status\":\"Recebido\",\"notes\":\"Baixa total teste\",\"created_by\":\"1\",\"updated_by\":\"1\",\"created_at\":\"2026-06-09 22:47:37\",\"updated_at\":\"2026-06-10 01:47:37\",\"deleted\":\"0\",\"difference_amount\":\"0.00\",\"sale_code\":\"SALE-2026-000012\",\"sale_value\":\"1000.00\",\"plan_name\":null,\"lead_id\":\"5\",\"consultant_id\":\"1\",\"client_name\":\"Fase2 Cliente Manual 0608213321\",\"operator_name\":\"AMIL\",\"consultant_name\":\"Tiago Admin\"}',1,'2026-06-10 01:47:37',1),(4,'commission',7,'commission_paid','{\"id\":\"7\",\"sale_id\":\"12\",\"installment_no\":\"3\",\"commission_type\":\"comissao\",\"due_month\":\"7\",\"due_year\":\"2026\",\"due_date\":\"2026-07-10\",\"base_amount\":\"1000.00\",\"commission_rate\":\"0.8000\",\"expected_amount\":\"800.00\",\"received_amount\":\"0.00\",\"paid_at\":null,\"payment_method\":null,\"status\":\"Previsto\",\"notes\":\"Teste 3\",\"created_by\":\"1\",\"updated_by\":\"1\",\"created_at\":\"2026-06-09 22:47:37\",\"updated_at\":\"2026-06-09 22:47:37\",\"deleted\":\"0\",\"difference_amount\":\"-800.00\",\"sale_code\":\"SALE-2026-000012\",\"sale_value\":\"1000.00\",\"plan_name\":null,\"lead_id\":\"5\",\"consultant_id\":\"1\",\"client_name\":\"Fase2 Cliente Manual 0608213321\",\"operator_name\":\"AMIL\",\"consultant_name\":\"Tiago Admin\"}','{\"id\":\"7\",\"sale_id\":\"12\",\"installment_no\":\"3\",\"commission_type\":\"comissao\",\"due_month\":\"7\",\"due_year\":\"2026\",\"due_date\":\"2026-07-10\",\"base_amount\":\"1000.00\",\"commission_rate\":\"0.8000\",\"expected_amount\":\"800.00\",\"received_amount\":\"900.00\",\"paid_at\":\"2026-06-09 12:00:00\",\"payment_method\":\"Teste\",\"status\":\"Recebido\",\"notes\":\"Baixa acima teste\",\"created_by\":\"1\",\"updated_by\":\"1\",\"created_at\":\"2026-06-09 22:47:37\",\"updated_at\":\"2026-06-10 01:47:37\",\"deleted\":\"0\",\"difference_amount\":\"100.00\",\"sale_code\":\"SALE-2026-000012\",\"sale_value\":\"1000.00\",\"plan_name\":null,\"lead_id\":\"5\",\"consultant_id\":\"1\",\"client_name\":\"Fase2 Cliente Manual 0608213321\",\"operator_name\":\"AMIL\",\"consultant_name\":\"Tiago Admin\"}',1,'2026-06-10 01:47:37',1),(5,'sale',13,'commission_generated',NULL,'[{\"installment_no\":1,\"commission_type\":\"comissao\",\"due_month\":6,\"due_year\":2026,\"commission_rate\":1,\"expected_amount\":1000,\"notes\":\"Original paga\"},{\"installment_no\":2,\"commission_type\":\"comissao\",\"due_month\":7,\"due_year\":2026,\"commission_rate\":1,\"expected_amount\":1000,\"notes\":\"Original aberta\"}]',1,'2026-06-10 01:48:53',1),(6,'commission',8,'commission_paid','{\"id\":\"8\",\"sale_id\":\"13\",\"installment_no\":\"1\",\"commission_type\":\"comissao\",\"due_month\":\"6\",\"due_year\":\"2026\",\"due_date\":\"2026-06-10\",\"base_amount\":\"1000.00\",\"commission_rate\":\"1.0000\",\"expected_amount\":\"1000.00\",\"received_amount\":\"0.00\",\"paid_at\":null,\"payment_method\":null,\"status\":\"Previsto\",\"notes\":\"Original paga\",\"created_by\":\"1\",\"updated_by\":\"1\",\"created_at\":\"2026-06-09 22:48:53\",\"updated_at\":\"2026-06-09 22:48:53\",\"deleted\":\"0\",\"difference_amount\":\"-1000.00\",\"sale_code\":\"SALE-2026-000013\",\"sale_value\":\"1000.00\",\"plan_name\":null,\"lead_id\":\"5\",\"consultant_id\":\"1\",\"client_name\":\"Fase2 Cliente Manual 0608213321\",\"operator_name\":\"AMIL\",\"consultant_name\":\"Tiago Admin\"}','{\"id\":\"8\",\"sale_id\":\"13\",\"installment_no\":\"1\",\"commission_type\":\"comissao\",\"due_month\":\"6\",\"due_year\":\"2026\",\"due_date\":\"2026-06-10\",\"base_amount\":\"1000.00\",\"commission_rate\":\"1.0000\",\"expected_amount\":\"1000.00\",\"received_amount\":\"1000.00\",\"paid_at\":\"2026-06-09 13:00:00\",\"payment_method\":\"Teste\",\"status\":\"Recebido\",\"notes\":\"Recebida antes de regenerar\",\"created_by\":\"1\",\"updated_by\":\"1\",\"created_at\":\"2026-06-09 22:48:53\",\"updated_at\":\"2026-06-10 01:48:54\",\"deleted\":\"0\",\"difference_amount\":\"0.00\",\"sale_code\":\"SALE-2026-000013\",\"sale_value\":\"1000.00\",\"plan_name\":null,\"lead_id\":\"5\",\"consultant_id\":\"1\",\"client_name\":\"Fase2 Cliente Manual 0608213321\",\"operator_name\":\"AMIL\",\"consultant_name\":\"Tiago Admin\"}',1,'2026-06-10 01:48:54',1),(7,'sale',13,'commission_generated',NULL,'[{\"installment_no\":3,\"commission_type\":\"comissao\",\"due_month\":8,\"due_year\":2026,\"commission_rate\":0.5,\"expected_amount\":500,\"notes\":\"Nova apos regenerar\"}]',1,'2026-06-10 01:48:54',1),(8,'import',1,'import_confirmed',NULL,'{\"success\":0,\"errors\":1}',1,'2026-06-10 02:39:32',1),(9,'import',2,'import_confirmed',NULL,'{\"success\":1,\"errors\":0}',1,'2026-06-10 02:40:20',1);
/*!40000 ALTER TABLE `rise_green_audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_client_contacts`
--

DROP TABLE IF EXISTS `rise_green_client_contacts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_client_contacts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `role` varchar(100) DEFAULT NULL,
  `phone_original` varchar(80) DEFAULT NULL,
  `phone_normalized` varchar(30) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `is_primary` tinyint(1) DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_client` (`client_id`),
  KEY `idx_phone` (`phone_normalized`),
  KEY `idx_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_client_contacts`
--

LOCK TABLES `rise_green_client_contacts` WRITE;
/*!40000 ALTER TABLE `rise_green_client_contacts` DISABLE KEYS */;
INSERT INTO `rise_green_client_contacts` VALUES (3,1,NULL,NULL,'11913475690','5511913475690','lead.contato.0608205431@example.test',1,'2026-06-08 23:54:31','2026-06-08 20:55:57',1,1,1),(4,6,'Maria Souza',NULL,'11988887777','5511988887777','maria.souza@example.com',1,'2026-06-09 00:33:22','2026-06-10 18:21:07',1,1,0),(5,7,NULL,NULL,'11977776666','5511977776666','fase2.convertido.0608213321@example.test',1,'2026-06-09 00:33:24','2026-06-09 00:33:24',1,1,0),(6,10,NULL,NULL,'11912345678','5511912345678','codex.ux.20260609174725@example.test',1,'2026-06-09 20:47:26','2026-06-09 17:48:29',1,1,1),(7,11,NULL,NULL,'11987654321','5511987654321','codex.ux.lead.20260609174725@example.test',1,'2026-06-09 17:47:43','2026-06-09 17:48:29',1,1,1),(8,7,'Teste Contato 20260609180212','Compras','(11) 99999-0000','5511999990000','teste.ficha@example.com',0,'2026-06-09 21:02:13','2026-06-09 21:02:52',1,1,1),(9,12,NULL,NULL,'(11) 90000-0000','5511900000000',NULL,1,'2026-06-09 21:32:07','2026-06-09 18:32:08',1,1,1),(10,13,NULL,NULL,'(11) 91111-0000','5511911110000',NULL,1,'2026-06-09 21:45:05','2026-06-09 18:45:05',1,1,1),(11,15,'DQTEST Contato',NULL,'11999999999','5511999999999','dqtest@example.com',1,'2026-06-09 23:48:34','2026-06-09 23:49:00',1,1,1);
/*!40000 ALTER TABLE `rise_green_client_contacts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_clients`
--

DROP TABLE IF EXISTS `rise_green_clients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_clients` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_code` varchar(50) DEFAULT NULL,
  `client_type` enum('PF','PJ','NAO_INFORMADO') DEFAULT 'NAO_INFORMADO',
  `name` varchar(255) NOT NULL,
  `legal_name` varchar(255) DEFAULT NULL,
  `document_type` enum('CPF','CNPJ','NAO_INFORMADO') DEFAULT 'NAO_INFORMADO',
  `document_number` varchar(30) DEFAULT NULL,
  `status` enum('Ativo','Inativo') DEFAULT 'Ativo',
  `notes` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_document` (`document_type`,`document_number`),
  KEY `idx_name` (`name`),
  KEY `idx_deleted` (`deleted`),
  KEY `idx_client_code` (`client_code`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_clients`
--

LOCK TABLES `rise_green_clients` WRITE;
/*!40000 ALTER TABLE `rise_green_clients` DISABLE KEYS */;
INSERT INTO `rise_green_clients` VALUES (1,NULL,'PF','Lead Editado 0608205431',NULL,'CPF','12345678900','Ativo',NULL,'2026-06-08 22:33:44','2026-06-08 20:55:57',1,1,1),(2,NULL,'PF','Cliente Teste Green 2',NULL,'CPF','98765432100','Ativo',NULL,'2026-06-08 22:34:17','2026-06-08 20:56:17',1,1,1),(5,NULL,'NAO_INFORMADO','Lead Apenas Nome 0608205431',NULL,'NAO_INFORMADO',NULL,'Ativo',NULL,'2026-06-08 23:54:31','2026-06-08 20:55:57',1,1,1),(6,NULL,'NAO_INFORMADO','Maria Souza',NULL,'CPF','11122233344','Ativo',NULL,'2026-06-09 00:33:22','2026-06-10 18:21:07',1,1,0),(7,NULL,'PF','Fase2 Cliente Convertido 0608213321',NULL,'CPF','55566677788','Ativo',NULL,'2026-06-09 00:33:24','2026-06-09 00:33:24',1,1,0),(9,NULL,'PF','Codex Test Flow 20260609172703',NULL,'NAO_INFORMADO',NULL,'Ativo',NULL,'2026-06-09 17:27:03','2026-06-09 17:29:20',1,1,1),(10,NULL,'PF','Codex UX Cliente Rapido 20260609174725',NULL,'CPF','12345678909','Ativo',NULL,'2026-06-09 20:47:26','2026-06-09 17:48:29',1,1,1),(11,NULL,'PF','Codex UX Cliente Lead 20260609174725',NULL,'CPF','98765432100','Ativo',NULL,'2026-06-09 17:47:43','2026-06-09 17:48:29',1,1,1),(12,NULL,'NAO_INFORMADO','Teste Checklist Implantacao 20260609183207',NULL,'NAO_INFORMADO',NULL,'Ativo',NULL,'2026-06-09 21:32:07','2026-06-09 18:32:08',1,1,1),(13,NULL,'NAO_INFORMADO','Teste Reajuste Fidelidade 20260609184505',NULL,'NAO_INFORMADO',NULL,'Ativo',NULL,'2026-06-09 21:45:05','2026-06-09 18:45:05',1,1,1),(14,NULL,'NAO_INFORMADO','Cliente Importacao Teste',NULL,'NAO_INFORMADO',NULL,'Ativo',NULL,'2026-06-09 23:40:20','2026-06-09 23:41:02',1,1,1),(15,NULL,'PF','DQTEST Cliente Sem Documento',NULL,'NAO_INFORMADO',NULL,'Ativo',NULL,'2026-06-09 23:48:34','2026-06-09 23:49:00',1,1,1),(16,NULL,'PF','DASHTEST Cliente',NULL,'CPF','12345678901','Ativo',NULL,'2026-06-09 23:59:18','2026-06-09 23:59:30',1,1,1),(17,NULL,'PF','DASHTEST Cliente 2',NULL,'CPF','12345678902','Ativo',NULL,'2026-06-09 23:59:49','2026-06-09 23:59:50',1,1,1);
/*!40000 ALTER TABLE `rise_green_clients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_commission_installments`
--

DROP TABLE IF EXISTS `rise_green_commission_installments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_commission_installments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `sale_id` int(11) NOT NULL,
  `installment_no` int(11) NOT NULL DEFAULT 1,
  `commission_type` enum('comissao','bonus','ajuste','estorno') NOT NULL DEFAULT 'comissao',
  `due_month` tinyint(2) NOT NULL,
  `due_year` smallint(4) NOT NULL,
  `due_date` date DEFAULT NULL,
  `base_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `commission_rate` decimal(10,4) DEFAULT NULL,
  `expected_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `legacy_rate` decimal(10,4) DEFAULT NULL,
  `legacy_amount` decimal(12,2) DEFAULT NULL,
  `legacy_month_name` varchar(40) DEFAULT NULL,
  `received_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `paid_at` datetime DEFAULT NULL,
  `payment_method` varchar(120) DEFAULT NULL,
  `status` enum('Previsto','A receber','Recebido','Parcial','Cancelado','Estornado') NOT NULL DEFAULT 'Previsto',
  `notes` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_green_commission_sale` (`sale_id`),
  KEY `idx_green_commission_status` (`status`),
  KEY `idx_green_commission_due` (`due_year`,`due_month`),
  KEY `idx_green_commission_type` (`commission_type`),
  KEY `idx_green_commission_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_commission_installments`
--

LOCK TABLES `rise_green_commission_installments` WRITE;
/*!40000 ALTER TABLE `rise_green_commission_installments` DISABLE KEYS */;
INSERT INTO `rise_green_commission_installments` VALUES (5,12,1,'comissao',5,2026,'2026-05-10',1000.00,1.0000,1000.00,NULL,NULL,NULL,500.00,'2026-06-09 10:00:00','Teste','Parcial','Baixa parcial teste',1,1,'2026-06-09 22:47:37','2026-06-09 22:47:38',1),(6,12,2,'comissao',6,2026,'2026-06-10',1000.00,1.0000,1000.00,NULL,NULL,NULL,1000.00,'2026-06-09 11:00:00','Teste','Recebido','Baixa total teste',1,1,'2026-06-09 22:47:37','2026-06-09 22:47:38',1),(7,12,3,'comissao',7,2026,'2026-07-10',1000.00,0.8000,800.00,NULL,NULL,NULL,900.00,'2026-06-09 12:00:00','Teste','Recebido','Baixa acima teste',1,1,'2026-06-09 22:47:37','2026-06-09 22:47:38',1),(8,13,1,'comissao',6,2026,'2026-06-10',1000.00,1.0000,1000.00,NULL,NULL,NULL,1000.00,'2026-06-09 13:00:00','Teste','Recebido','Recebida antes de regenerar',1,1,'2026-06-09 22:48:53','2026-06-09 22:48:54',1),(9,13,2,'comissao',7,2026,'2026-07-10',1000.00,1.0000,1000.00,NULL,NULL,NULL,0.00,NULL,NULL,'Cancelado','Original aberta',1,1,'2026-06-09 22:48:53','2026-06-09 22:48:54',1),(10,13,3,'comissao',8,2026,'2026-08-10',1000.00,0.5000,500.00,NULL,NULL,NULL,0.00,NULL,NULL,'Previsto','Nova apos regenerar',1,1,'2026-06-09 22:48:54','2026-06-09 22:48:54',1),(11,14,1,'comissao',1,2026,'2026-01-10',1000.00,1.0000,1000.00,1.0000,1000.00,'JANEIRO',0.00,NULL,NULL,'Previsto','Importacao Excel CRM Vendidos',1,1,'2026-06-09 23:40:20','2026-06-09 23:41:02',1),(12,14,2,'comissao',2,2026,'2026-02-10',1000.00,1.0000,1000.00,1.0000,1000.00,'FEVEREIRO',0.00,NULL,NULL,'Previsto','Importacao Excel CRM Vendidos',1,1,'2026-06-09 23:40:20','2026-06-09 23:41:02',1),(13,14,3,'comissao',3,2026,'2026-03-10',1000.00,0.8000,800.00,0.8000,800.00,'MARCO',0.00,NULL,NULL,'Previsto','Importacao Excel CRM Vendidos',1,1,'2026-06-09 23:40:20','2026-06-09 23:41:02',1),(14,14,4,'bonus',6,2026,'2026-06-10',1000.00,NULL,100.00,NULL,NULL,'BONUS',0.00,NULL,NULL,'Previsto','Bonus importado do Excel CRM Vendidos',1,1,'2026-06-09 23:40:20','2026-06-09 23:41:02',1),(15,15,1,'comissao',5,2026,'2026-05-30',1000.00,1.0000,1000.00,NULL,NULL,NULL,0.00,NULL,NULL,'Previsto',NULL,1,1,'2026-06-09 23:48:34','2026-06-09 23:49:00',1),(16,16,1,'comissao',6,2026,'2026-06-09',1000.00,1.0000,1000.00,NULL,NULL,NULL,200.00,NULL,NULL,'Parcial',NULL,1,1,'2026-06-09 23:59:18','2026-06-09 23:59:30',1),(17,17,1,'comissao',6,2026,'2026-06-09',1000.00,1.0000,1000.00,NULL,NULL,NULL,200.00,NULL,NULL,'Parcial',NULL,1,1,'2026-06-09 23:59:49','2026-06-09 23:59:50',1);
/*!40000 ALTER TABLE `rise_green_commission_installments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_import_batches`
--

DROP TABLE IF EXISTS `rise_green_import_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_import_batches` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `file_name` varchar(255) NOT NULL,
  `source_type` varchar(80) NOT NULL DEFAULT 'crm_vendidos',
  `imported_by` int(11) DEFAULT NULL,
  `total_rows` int(11) NOT NULL DEFAULT 0,
  `success_rows` int(11) NOT NULL DEFAULT 0,
  `error_rows` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_green_import_batches_source` (`source_type`),
  KEY `idx_green_import_batches_user` (`imported_by`),
  KEY `idx_green_import_batches_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_import_batches`
--

LOCK TABLES `rise_green_import_batches` WRITE;
/*!40000 ALTER TABLE `rise_green_import_batches` DISABLE KEYS */;
INSERT INTO `rise_green_import_batches` VALUES (1,'green_import_vendidos_test.xlsx','crm_vendidos',1,1,0,1,'2026-06-09 23:39:32','2026-06-09 23:41:02',1),(2,'green_import_vendidos_test.xlsx','crm_vendidos',1,1,1,0,'2026-06-09 23:40:20','2026-06-09 23:41:02',1);
/*!40000 ALTER TABLE `rise_green_import_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_import_rows`
--

DROP TABLE IF EXISTS `rise_green_import_rows`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_import_rows` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `batch_id` int(11) NOT NULL,
  `row_number` int(11) NOT NULL,
  `raw_json` longtext DEFAULT NULL,
  `action` varchar(120) DEFAULT NULL,
  `entity_type` varchar(80) DEFAULT NULL,
  `target_id` int(11) DEFAULT NULL,
  `error_message` text DEFAULT NULL,
  `warning_message` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_green_import_rows_batch` (`batch_id`),
  KEY `idx_green_import_rows_row` (`row_number`),
  KEY `idx_green_import_rows_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_import_rows`
--

LOCK TABLES `rise_green_import_rows` WRITE;
/*!40000 ALTER TABLE `rise_green_import_rows` DISABLE KEYS */;
INSERT INTO `rise_green_import_rows` VALUES (1,1,2,'{\"A\":\"Cliente Importacao Teste\",\"B\":null,\"C\":\"10/06/2026\",\"D\":\"SULAMERICA\",\"E\":\"PRATA PRÓ\",\"F\":\"1000\",\"G\":null,\"H\":null,\"I\":\"2.8\",\"J\":\"100\",\"K\":\"1\",\"L\":\"1000\",\"M\":\"1\",\"N\":\"1000\",\"O\":\"0.8\",\"P\":\"800\",\"Q\":null,\"R\":null,\"S\":null,\"T\":null,\"U\":null,\"V\":null,\"W\":null,\"X\":null,\"Y\":null,\"Z\":null,\"AA\":null,\"AB\":null,\"AC\":null,\"AD\":null,\"AE\":null,\"AF\":null,\"AG\":null,\"AH\":null,\"AI\":\"2900\"}','Erro','sale',0,'App\\Models\\Crud_model::ci_save(): Argument #1 ($data) cannot be passed by reference','CPF/CNPJ vazio; Implantacao vazia; Fidelidade vazia','2026-06-09 23:39:32','2026-06-09 23:41:02',1),(2,2,2,'{\"A\":\"Cliente Importacao Teste\",\"B\":null,\"C\":\"10/06/2026\",\"D\":\"SULAMERICA\",\"E\":\"PRATA PRÓ\",\"F\":\"1000\",\"G\":null,\"H\":null,\"I\":\"2.8\",\"J\":\"100\",\"K\":\"1\",\"L\":\"1000\",\"M\":\"1\",\"N\":\"1000\",\"O\":\"0.8\",\"P\":\"800\",\"Q\":null,\"R\":null,\"S\":null,\"T\":null,\"U\":null,\"V\":null,\"W\":null,\"X\":null,\"Y\":null,\"Z\":null,\"AA\":null,\"AB\":null,\"AC\":null,\"AD\":null,\"AE\":null,\"AF\":null,\"AG\":null,\"AH\":null,\"AI\":\"2900\"}','Criar venda','sale',14,'','CPF/CNPJ vazio; Implantacao vazia; Fidelidade vazia','2026-06-09 23:40:20','2026-06-09 23:41:02',1);
/*!40000 ALTER TABLE `rise_green_import_rows` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_interactions`
--

DROP TABLE IF EXISTS `rise_green_interactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_interactions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `lead_id` int(11) NOT NULL,
  `interaction_type` varchar(80) DEFAULT 'system',
  `subject` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_green_interactions_lead` (`lead_id`),
  KEY `idx_green_interactions_type` (`interaction_type`),
  KEY `idx_green_interactions_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_interactions`
--

LOCK TABLES `rise_green_interactions` WRITE;
/*!40000 ALTER TABLE `rise_green_interactions` DISABLE KEYS */;
INSERT INTO `rise_green_interactions` VALUES (1,7,'system','Cotação aceita','Cotação marcada como aceita. A venda ainda precisa ser criada.',1,NULL,'2026-06-09 20:28:23','2026-06-09 17:29:20',1),(2,7,'system','Venda criada','Lead convertido em venda.',1,NULL,'2026-06-09 20:28:59','2026-06-09 17:29:20',1),(3,8,'system','Venda criada','Lead convertido em venda.',1,NULL,'2026-06-09 20:47:58','2026-06-09 17:48:29',1),(4,6,'manual','Teste ficha interacao 20260609180212','Criado pelo teste automatizado da ficha 360.',1,1,'2026-06-09 21:02:13','2026-06-09 18:02:52',1),(5,5,'system','Cotação aceita','Cotação marcada como aceita. A venda ainda precisa ser criada.',1,NULL,'2026-06-09 22:11:22','2026-06-09 19:11:22',1),(6,5,'system','Venda criada','Lead convertido em venda.',1,NULL,'2026-06-09 22:11:22','2026-06-09 19:11:22',1),(7,5,'system','Venda criada','Lead convertido em venda.',1,NULL,'2026-06-10 01:45:17','2026-06-09 22:45:24',1),(8,5,'system','Venda criada','Lead convertido em venda.',1,NULL,'2026-06-10 01:46:20','2026-06-09 22:46:53',1),(9,5,'system','Venda criada','Lead convertido em venda.',1,NULL,'2026-06-10 01:47:37','2026-06-09 22:47:38',1),(10,5,'system','Baixa de comissão','Baixa de comissão registrada. Recebido: R$ 500,00. Esperado: R$ 1.000,00.',1,NULL,'2026-06-10 01:47:37','2026-06-09 22:47:38',1),(11,5,'system','Baixa de comissão','Baixa de comissão registrada. Recebido: R$ 1.000,00. Esperado: R$ 1.000,00.',1,NULL,'2026-06-10 01:47:37','2026-06-09 22:47:38',1),(12,5,'system','Baixa de comissão','Baixa de comissão registrada. Recebido: R$ 900,00. Esperado: R$ 800,00.',1,NULL,'2026-06-10 01:47:37','2026-06-09 22:47:38',1),(13,5,'system','Venda criada','Lead convertido em venda.',1,NULL,'2026-06-10 01:48:53','2026-06-09 22:48:54',1),(14,5,'system','Baixa de comissão','Baixa de comissão registrada. Recebido: R$ 1.000,00. Esperado: R$ 1.000,00.',1,NULL,'2026-06-10 01:48:54','2026-06-09 22:48:54',1),(17,5,'system','Status alterado','Status alterado de Novo para Primeiro contato',1,NULL,'2026-06-10 03:30:00','2026-06-10 00:30:00',0),(18,5,'system','Status alterado','Status alterado de Primeiro contato para Em qualificação',1,NULL,'2026-06-10 03:30:04','2026-06-10 00:30:04',0),(19,5,'system','Status alterado','Status alterado de Em qualificação para Novo',1,NULL,'2026-06-10 03:30:07','2026-06-10 00:30:07',0),(20,5,'system','Status alterado','Status alterado de Novo para Primeiro contato',1,NULL,'2026-06-10 12:28:08','2026-06-10 09:28:08',0),(21,5,'system','Status alterado','Status alterado de Primeiro contato para Em qualificação',1,NULL,'2026-06-10 12:28:09','2026-06-10 09:28:09',0),(22,5,'system','Status alterado','Status alterado de Em qualificação para Qualificado',1,NULL,'2026-06-10 12:28:10','2026-06-10 09:28:10',0),(23,5,'system','Status alterado','Status alterado de Qualificado para Novo',1,NULL,'2026-06-10 12:28:19','2026-06-10 09:28:19',0),(24,5,'system','Status alterado','Status alterado de Novo para Primeiro contato',1,NULL,'2026-06-10 20:48:31','2026-06-10 17:48:31',0),(25,5,'system','Status alterado','Status alterado de Primeiro contato para Novo',1,NULL,'2026-06-10 20:48:32','2026-06-10 17:48:32',0),(26,5,'system','Status alterado','Status alterado de Novo para Primeiro contato',1,NULL,'2026-06-10 20:48:33','2026-06-10 17:48:33',0),(27,5,'system','Status alterado','Status alterado de Primeiro contato para Novo',1,NULL,'2026-06-10 20:48:33','2026-06-10 17:48:33',0),(28,5,'system','Status alterado','Status alterado de Novo para Primeiro contato',1,NULL,'2026-06-10 20:48:34','2026-06-10 17:48:34',0),(29,5,'system','Status alterado','Status alterado de Primeiro contato para Em qualificação',1,NULL,'2026-06-10 20:48:35','2026-06-10 17:48:35',0),(30,5,'system','Status alterado','Status alterado de Em qualificação para Qualificado',1,NULL,'2026-06-10 20:48:36','2026-06-10 17:48:36',0),(31,5,'system','Status alterado','Status alterado de Qualificado para Proposta enviada',1,NULL,'2026-06-10 20:48:37','2026-06-10 17:48:37',0),(32,5,'system','Status alterado','Status alterado de Proposta enviada para Novo',1,NULL,'2026-06-10 20:48:41','2026-06-10 17:48:41',0),(33,5,'system','Status alterado','Status alterado de Novo para Primeiro contato',1,NULL,'2026-06-10 20:49:08','2026-06-10 17:49:08',0),(34,5,'system','Status alterado','Status alterado de Primeiro contato para Em qualificação',1,NULL,'2026-06-10 20:49:08','2026-06-10 17:49:08',0),(35,5,'system','Status alterado','Status alterado de Em qualificação para Qualificado',1,NULL,'2026-06-10 20:49:09','2026-06-10 17:49:09',0),(36,5,'system','Status alterado','Status alterado de Qualificado para Proposta enviada',1,NULL,'2026-06-10 20:49:10','2026-06-10 17:49:10',0),(37,5,'system','Status alterado','Status alterado de Proposta enviada para Novo',1,NULL,'2026-06-10 20:49:11','2026-06-10 17:49:11',0),(38,5,'system','Status alterado','Status alterado de Novo para Primeiro contato',1,NULL,'2026-06-10 20:49:14','2026-06-10 17:49:14',0),(39,5,'system','Status alterado','Status alterado de Primeiro contato para Em qualificação',1,NULL,'2026-06-10 20:49:16','2026-06-10 17:49:16',0),(40,5,'system','Status alterado','Status alterado de Em qualificação para Qualificado',1,NULL,'2026-06-10 20:49:17','2026-06-10 17:49:17',0),(41,5,'system','Status alterado','Status alterado de Qualificado para Proposta enviada',1,NULL,'2026-06-10 20:49:19','2026-06-10 17:49:19',0),(42,5,'system','Status alterado','Status alterado de Proposta enviada para Proposta aceita',1,NULL,'2026-06-10 20:49:24','2026-06-10 17:49:24',0),(43,5,'system','Status alterado','Status alterado de Proposta aceita para Novo',1,NULL,'2026-06-10 20:49:33','2026-06-10 17:49:33',0),(46,5,'system','Status alterado','Status alterado de Novo para Primeiro contato',1,NULL,'2026-06-11 01:14:44','2026-06-10 22:14:44',0),(47,5,'system','Status alterado','Status alterado de Primeiro contato para Em qualificação',1,NULL,'2026-06-11 01:15:25','2026-06-10 22:15:25',0),(48,5,'system','Status alterado','Status alterado de Em qualificação para Qualificado',1,NULL,'2026-06-11 01:15:28','2026-06-10 22:15:28',0),(49,5,'system','Status alterado','Status alterado de Qualificado para Proposta enviada',1,NULL,'2026-06-11 01:15:29','2026-06-10 22:15:29',0),(50,5,'system','Status alterado','Status alterado de Proposta enviada para Novo',1,NULL,'2026-06-11 01:15:41','2026-06-10 22:15:41',0),(51,5,'system','Status alterado','Status alterado de Novo para Primeiro contato',1,NULL,'2026-06-11 13:35:47','2026-06-11 10:35:47',0),(52,5,'system','Status alterado','Status alterado de Primeiro contato para Em qualificação',1,NULL,'2026-06-11 13:35:57','2026-06-11 10:35:57',0),(53,5,'system','Status alterado','Status alterado de Em qualificação para Qualificado',1,NULL,'2026-06-11 13:36:05','2026-06-11 10:36:05',0),(54,5,'system','Status alterado','Status alterado de Qualificado para Proposta enviada',1,NULL,'2026-06-11 13:36:16','2026-06-11 10:36:16',0),(55,5,'system','Status alterado','Status alterado de Proposta enviada para Primeiro contato',1,NULL,'2026-06-11 13:36:53','2026-06-11 10:36:53',0),(56,5,'system','Status alterado','Status alterado de Primeiro contato para Novo',1,NULL,'2026-06-11 13:36:55','2026-06-11 10:36:55',0);
/*!40000 ALTER TABLE `rise_green_interactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_lead_lives`
--

DROP TABLE IF EXISTS `rise_green_lead_lives`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_lead_lives` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `lead_id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `birth_date` date DEFAULT NULL,
  `relationship` varchar(80) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_green_lead_lives_lead` (`lead_id`),
  KEY `idx_green_lead_lives_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_lead_lives`
--

LOCK TABLES `rise_green_lead_lives` WRITE;
/*!40000 ALTER TABLE `rise_green_lead_lives` DISABLE KEYS */;
INSERT INTO `rise_green_lead_lives` VALUES (1,6,'Teste Vida 20260609180212',33,'1993-05-12','Titular',1,1,'2026-06-09 21:02:13','2026-06-09 18:02:52',1);
/*!40000 ALTER TABLE `rise_green_lead_lives` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_lead_statuses`
--

DROP TABLE IF EXISTS `rise_green_lead_statuses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_lead_statuses` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(120) NOT NULL,
  `sort` int(11) DEFAULT 0,
  `is_final` tinyint(1) DEFAULT 0,
  `is_won` tinyint(1) DEFAULT 0,
  `is_lost` tinyint(1) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_title` (`title`)
) ENGINE=InnoDB AUTO_INCREMENT=9648 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_lead_statuses`
--

LOCK TABLES `rise_green_lead_statuses` WRITE;
/*!40000 ALTER TABLE `rise_green_lead_statuses` DISABLE KEYS */;
INSERT INTO `rise_green_lead_statuses` VALUES (1,'Novo',1,0,0,0,'2026-06-08 19:28:32','2026-06-08 19:28:32',NULL,NULL,0),(2,'Primeiro contato',2,0,0,0,'2026-06-08 19:28:32','2026-06-08 19:28:32',NULL,NULL,0),(3,'Em qualificação',3,0,0,0,'2026-06-08 19:28:32','2026-06-08 20:53:53',NULL,NULL,0),(4,'Qualificado',4,0,0,0,'2026-06-08 19:28:32','2026-06-08 19:28:32',NULL,NULL,0),(5,'Proposta enviada',5,0,0,0,'2026-06-08 19:28:32','2026-06-09 17:16:57',NULL,NULL,0),(6,'Vendido',10,1,1,0,'2026-06-08 19:28:32','2026-06-18 12:27:38',NULL,NULL,0),(7,'Perdido',11,1,0,1,'2026-06-08 19:28:32','2026-06-18 12:27:38',NULL,NULL,0),(8,'green_old_status_8',8,1,1,0,'2026-06-08 19:28:32','2026-06-08 20:53:53',NULL,NULL,1),(9,'green_old_status_9',9,1,0,1,'2026-06-08 19:28:32','2026-06-08 20:53:53',NULL,NULL,1),(10,'green_old_status_10',10,0,1,0,'2026-06-08 19:28:32','2026-06-08 20:53:53',NULL,NULL,1),(11,'green_old_status_11',11,1,1,0,'2026-06-08 19:28:32','2026-06-08 20:53:53',NULL,NULL,1),(12,'green_old_status_12',12,0,1,0,'2026-06-08 19:28:32','2026-06-08 20:53:53',NULL,NULL,1),(13,'Proposta aceita',8,0,0,0,'2026-06-09 17:26:23','2026-06-09 17:26:23',NULL,NULL,0),(9634,'Em atendimento',3,0,0,0,'2026-06-18 12:27:38','2026-06-18 12:27:38',NULL,NULL,0),(9635,'Aguardando documentos',5,0,0,0,'2026-06-18 12:27:38','2026-06-18 12:27:38',NULL,NULL,0),(9636,'Aguardando estudo/cotação',6,0,0,0,'2026-06-18 12:27:38','2026-06-18 12:27:38',NULL,NULL,0),(9637,'Cotação enviada',7,0,0,0,'2026-06-18 12:27:38','2026-06-18 12:27:38',NULL,NULL,0),(9638,'Cliente analisando',8,0,0,0,'2026-06-18 12:27:38','2026-06-18 12:27:38',NULL,NULL,0),(9639,'Negociação',9,0,0,0,'2026-06-18 12:27:38','2026-06-18 12:27:38',NULL,NULL,0),(9640,'Implantação pendente',12,0,0,0,'2026-06-18 12:27:38','2026-06-18 12:27:38',NULL,NULL,0),(9641,'Implantado',13,0,0,0,'2026-06-18 12:27:38','2026-06-18 12:27:38',NULL,NULL,0);
/*!40000 ALTER TABLE `rise_green_lead_statuses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_leads`
--

DROP TABLE IF EXISTS `rise_green_leads`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_leads` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `lead_code` varchar(50) DEFAULT NULL,
  `client_id` int(11) NOT NULL,
  `source_id` int(11) DEFAULT NULL,
  `source_lead_id` varchar(120) DEFAULT NULL,
  `status_id` int(11) DEFAULT NULL,
  `temperature` enum('quente','morno','frio','sem_classificacao') DEFAULT 'sem_classificacao',
  `owner_id` int(11) DEFAULT NULL,
  `current_operator_id` int(11) DEFAULT NULL,
  `current_plan_name` varchar(255) DEFAULT NULL,
  `desired_plan_type` varchar(120) DEFAULT NULL,
  `lives_qty` int(11) DEFAULT NULL,
  `ages_text` varchar(255) DEFAULT NULL,
  `renewal_month` tinyint(2) DEFAULT NULL,
  `current_paid_value` decimal(12,2) DEFAULT NULL,
  `proposed_value` decimal(12,2) DEFAULT NULL,
  `region` varchar(255) DEFAULT NULL,
  `preferred_hospital_text` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `lost_reason` varchar(255) DEFAULT NULL,
  `next_followup_at` datetime DEFAULT NULL,
  `last_interaction_at` datetime DEFAULT NULL,
  `status_changed_at` datetime DEFAULT NULL,
  `temperature_changed_at` datetime DEFAULT NULL,
  `campaign_id` varchar(120) DEFAULT NULL,
  `adset_id` varchar(120) DEFAULT NULL,
  `ad_id` varchar(120) DEFAULT NULL,
  `meta_form_id` varchar(120) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_client` (`client_id`),
  KEY `idx_status` (`status_id`),
  KEY `idx_source_lead` (`source_id`,`source_lead_id`),
  KEY `idx_owner` (`owner_id`),
  KEY `idx_deleted` (`deleted`),
  KEY `idx_green_leads_campaign` (`campaign_id`),
  KEY `idx_green_leads_adset` (`adset_id`),
  KEY `idx_green_leads_ad` (`ad_id`),
  KEY `idx_green_leads_temperature` (`temperature`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_leads`
--

LOCK TABLES `rise_green_leads` WRITE;
/*!40000 ALTER TABLE `rise_green_leads` DISABLE KEYS */;
INSERT INTO `rise_green_leads` VALUES (3,'LEAD-2026-000003',5,1,NULL,1,'sem_classificacao',1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-06-08 23:54:31','2026-06-08 23:54:32',1,1,1),(4,'LEAD-2026-000004',1,3,'WPP-0608205431',4,'morno',1,2,'Plano Editado',NULL,3,'30,35,5',8,1100.00,950.00,'RJ','Hospital Editado','Teste editado fase 1',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-06-08 23:54:31','2026-06-08 20:55:10',1,1,1),(5,'LEAD-2026-000005',6,1,'F2M-0608213321',1,'morno',1,1,'S750',NULL,1,'40',6,1500.00,1450.00,'SP','Hospital Manual','Teste Fase 2 manual',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-06-09 00:33:22','2026-06-11 13:36:55',1,1,0),(6,'LEAD-2026-000006',7,3,'F2C-0608213321',6,'quente',1,2,'PRATA PRO',NULL,2,'31,29',9,1600.00,1400.00,'RJ','Hospital Convertido','Teste Fase 2 convertido',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-06-09 00:33:24','2026-06-11 13:32:29',1,1,0),(7,'CODEX-LEAD-9',9,1,NULL,6,'sem_classificacao',1,1,'PRATA PRO',NULL,NULL,NULL,NULL,NULL,1000.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-06-09 17:27:03','2026-06-09 17:29:20',1,1,1),(8,'CODEX-UX-LEAD-11',11,1,NULL,6,'quente',1,2,'PRATA PRO',NULL,NULL,NULL,NULL,1550.00,1490.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-06-09 17:47:43','2026-06-09 17:48:29',1,1,1),(9,'DQTEST-LEAD',15,1,NULL,1,'quente',1,1,'Plano Teste',NULL,1,NULL,1,100.00,NULL,NULL,NULL,NULL,NULL,'2026-06-16 23:48:34',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-06-09 23:48:34','2026-06-09 23:49:00',1,1,1);
/*!40000 ALTER TABLE `rise_green_leads` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_meta_raw_leads`
--

DROP TABLE IF EXISTS `rise_green_meta_raw_leads`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_meta_raw_leads` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `facebook_lead_id` varchar(80) NOT NULL,
  `facebook_page_id` varchar(80) DEFAULT NULL,
  `facebook_form_id` varchar(80) DEFAULT NULL,
  `facebook_ad_id` varchar(80) DEFAULT NULL,
  `facebook_campaign_id` varchar(80) DEFAULT NULL,
  `facebook_adset_id` varchar(80) DEFAULT NULL,
  `form_name` varchar(255) DEFAULT NULL,
  `campaign_name` varchar(255) DEFAULT NULL,
  `ad_name` varchar(255) DEFAULT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `phone_original` varchar(80) DEFAULT NULL,
  `phone_normalized` varchar(40) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `region` varchar(255) DEFAULT NULL,
  `extra_fields` longtext DEFAULT NULL,
  `raw_payload` longtext DEFAULT NULL,
  `facebook_created_time` datetime DEFAULT NULL,
  `green_client_id` int(11) DEFAULT NULL,
  `green_lead_id` int(11) DEFAULT NULL,
  `process_status` varchar(40) DEFAULT 'pending',
  `process_message` text DEFAULT NULL,
  `imported_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_green_meta_fb_lead_id` (`facebook_lead_id`),
  KEY `idx_green_meta_phone` (`phone_normalized`),
  KEY `idx_green_meta_form` (`facebook_form_id`),
  KEY `idx_green_meta_green_lead` (`green_lead_id`),
  KEY `idx_green_meta_process_status` (`process_status`),
  KEY `idx_green_meta_deleted` (`deleted`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_meta_raw_leads`
--

LOCK TABLES `rise_green_meta_raw_leads` WRITE;
/*!40000 ALTER TABLE `rise_green_meta_raw_leads` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_green_meta_raw_leads` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_meta_sync_runs`
--

DROP TABLE IF EXISTS `rise_green_meta_sync_runs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_meta_sync_runs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `started_at` datetime DEFAULT NULL,
  `finished_at` datetime DEFAULT NULL,
  `status` varchar(40) DEFAULT 'running',
  `processed` int(11) DEFAULT 0,
  `created` int(11) DEFAULT 0,
  `updated` int(11) DEFAULT 0,
  `duplicate_updates` int(11) DEFAULT 0,
  `errors` int(11) DEFAULT 0,
  `message` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_green_meta_run_started` (`started_at`),
  KEY `idx_green_meta_run_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_meta_sync_runs`
--

LOCK TABLES `rise_green_meta_sync_runs` WRITE;
/*!40000 ALTER TABLE `rise_green_meta_sync_runs` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_green_meta_sync_runs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_operators`
--

DROP TABLE IF EXISTS `rise_green_operators`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_operators` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `normalized_name` varchar(255) DEFAULT NULL,
  `aliases` text DEFAULT NULL,
  `status` enum('Ativo','Inativo') DEFAULT 'Ativo',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_normalized_name` (`normalized_name`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_operators`
--

LOCK TABLES `rise_green_operators` WRITE;
/*!40000 ALTER TABLE `rise_green_operators` DISABLE KEYS */;
INSERT INTO `rise_green_operators` VALUES (1,'AMIL','AMIL','AML','Ativo','2026-06-08 19:28:32','2026-06-08 19:28:32',NULL,NULL,0),(2,'PORTO SEGURO','PORTO SEGURO','PORTO,PORTOSEG','Ativo','2026-06-08 19:28:32','2026-06-08 19:28:32',NULL,NULL,0),(3,'BRADESCO','BRADESCO','','Ativo','2026-06-08 19:28:32','2026-06-08 19:28:32',NULL,NULL,0),(4,'ALICE','ALICE','','Ativo','2026-06-08 19:28:32','2026-06-08 19:28:32',NULL,NULL,0),(5,'SULAMÉRICA','SULAMERICA','SUL AMERICA,SULAMERICA,SULAMÉRICA','Ativo','2026-06-08 19:28:32','2026-06-09 17:26:23',NULL,NULL,0),(6,'MEDSENIOR PF','MEDSENIOR PF','','Ativo','2026-06-08 19:28:32','2026-06-08 19:28:32',NULL,NULL,0),(7,'SULAMÉRICA','SULAM\'ERICA',NULL,'Ativo','2026-06-09 23:40:20','2026-06-09 23:40:46',NULL,NULL,1);
/*!40000 ALTER TABLE `rise_green_operators` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_password_vault`
--

DROP TABLE IF EXISTS `rise_green_password_vault`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_password_vault` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `category` varchar(120) DEFAULT NULL,
  `system_url` varchar(255) DEFAULT NULL,
  `login_username` varchar(255) DEFAULT NULL,
  `encrypted_password` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `owner_user_id` int(11) DEFAULT NULL,
  `visibility_scope` enum('team','private') NOT NULL DEFAULT 'team',
  `last_rotated_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_green_vault_category` (`category`),
  KEY `idx_green_vault_owner` (`owner_user_id`),
  KEY `idx_green_vault_deleted` (`deleted`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_password_vault`
--

LOCK TABLES `rise_green_password_vault` WRITE;
/*!40000 ALTER TABLE `rise_green_password_vault` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_green_password_vault` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_plans`
--

DROP TABLE IF EXISTS `rise_green_plans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_plans` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `operator_id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `normalized_name` varchar(200) NOT NULL,
  `product_type` varchar(80) DEFAULT NULL,
  `accommodation` varchar(80) DEFAULT NULL,
  `coparticipation` tinyint(1) DEFAULT 0,
  `status` enum('Ativo','Inativo') DEFAULT 'Ativo',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_green_plan_norm` (`operator_id`,`normalized_name`),
  KEY `idx_green_plans_operator` (`operator_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17702 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_plans`
--

LOCK TABLES `rise_green_plans` WRITE;
/*!40000 ALTER TABLE `rise_green_plans` DISABLE KEYS */;
INSERT INTO `rise_green_plans` VALUES (1,1,'S750','S750',NULL,NULL,0,'Ativo','2026-06-08 21:33:21','2026-06-08 21:33:21',0),(2,1,'BRONZE SP','BRONZE SP',NULL,NULL,0,'Ativo','2026-06-08 21:33:21','2026-06-08 21:33:21',0),(3,1,'PRATA','PRATA',NULL,NULL,0,'Ativo','2026-06-08 21:33:21','2026-06-08 21:33:21',0),(4,2,'PORTOMED','PORTOMED',NULL,NULL,0,'Ativo','2026-06-08 21:33:21','2026-06-08 21:33:21',0),(5,2,'P320','P320',NULL,NULL,0,'Ativo','2026-06-08 21:33:21','2026-06-08 21:33:21',0),(6,2,'PRATA PRO','PRATA PRO',NULL,NULL,0,'Ativo','2026-06-08 21:33:21','2026-06-08 21:33:21',0),(7,3,'EFETIVO PLUS','EFETIVO PLUS',NULL,NULL,0,'Ativo','2026-06-08 21:33:21','2026-06-08 21:33:21',0),(8,3,'NACIONAL III','NACIONAL III',NULL,NULL,0,'Ativo','2026-06-08 21:33:21','2026-06-08 21:33:21',0),(9,4,'SUPER CONFORTO','SUPER CONFORTO',NULL,NULL,0,'Ativo','2026-06-08 21:33:21','2026-06-08 21:33:21',0),(10,4,'EQUILIBRIO / CONFORTO / SUPER CONFORTO','EQUILIBRIO / CONFORTO / SUPER CONFORTO',NULL,NULL,0,'Ativo','2026-06-08 21:33:21','2026-06-08 21:33:21',0),(11,5,'ESPECIAL 100','ESPECIAL 100',NULL,NULL,0,'Ativo','2026-06-08 21:33:21','2026-06-08 21:33:21',0),(12,5,'ESPECIAL VITAL','ESPECIAL VITAL',NULL,NULL,0,'Ativo','2026-06-08 21:33:21','2026-06-08 21:33:21',0),(13,6,'BLACK','BLACK',NULL,NULL,0,'Ativo','2026-06-08 21:33:21','2026-06-08 21:33:21',0),(6164,7,'PRATA PRO','PRATA PRO',NULL,NULL,0,'Ativo','2026-06-09 23:40:20','2026-06-09 23:40:20',0);
/*!40000 ALTER TABLE `rise_green_plans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_quote_options`
--

DROP TABLE IF EXISTS `rise_green_quote_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_quote_options` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `quote_id` int(11) NOT NULL,
  `operator_id` int(11) DEFAULT NULL,
  `plan_id` int(11) DEFAULT NULL,
  `plan_name` varchar(255) DEFAULT NULL,
  `monthly_value` decimal(12,2) DEFAULT NULL,
  `lives_qty` int(11) DEFAULT NULL,
  `accommodation` varchar(80) DEFAULT NULL,
  `coparticipation` tinyint(1) DEFAULT 0,
  `economy_amount` decimal(12,2) DEFAULT NULL,
  `economy_percent` decimal(8,2) DEFAULT NULL,
  `hospital_match` tinyint(1) DEFAULT 0,
  `highlight_label` varchar(120) DEFAULT NULL,
  `network_notes` text DEFAULT NULL,
  `pros` text DEFAULT NULL,
  `cons` text DEFAULT NULL,
  `is_selected` tinyint(1) DEFAULT 0,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_green_quote_options_quote` (`quote_id`),
  KEY `idx_green_quote_options_operator` (`operator_id`),
  KEY `idx_green_quote_options_plan` (`plan_id`),
  KEY `idx_green_quote_options_selected` (`is_selected`),
  KEY `idx_green_quote_options_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_quote_options`
--

LOCK TABLES `rise_green_quote_options` WRITE;
/*!40000 ALTER TABLE `rise_green_quote_options` DISABLE KEYS */;
INSERT INTO `rise_green_quote_options` VALUES (1,1,1,NULL,'PRATA PRO',1000.00,1,NULL,0,NULL,NULL,0,NULL,NULL,NULL,NULL,1,1,NULL,'2026-06-09 17:27:03','2026-06-09 17:29:20',1),(2,2,1,NULL,'Plano Comparador A',1000.00,3,'Apartamento',0,500.00,33.33,1,'Melhor preço','Rede A','Menor preço','Rede mais enxuta',0,1,1,'2026-06-09 22:11:20','2026-06-09 19:11:22',1),(3,2,2,NULL,'Plano Comparador B',1200.00,3,'Enfermaria',1,300.00,20.00,1,'Mais equilibrado','Rede B com bons hospitais','Boa rede','Coparticipação',1,1,1,'2026-06-09 22:11:20','2026-06-09 19:11:22',1),(4,2,3,NULL,'Plano Comparador C',1600.00,3,'Apartamento',0,-100.00,-6.67,1,'Melhor rede','Rede C ampla','Rede premium','Mais caro',0,1,1,'2026-06-09 22:11:21','2026-06-09 19:11:22',1);
/*!40000 ALTER TABLE `rise_green_quote_options` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_quotes`
--

DROP TABLE IF EXISTS `rise_green_quotes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_quotes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `quote_code` varchar(50) DEFAULT NULL,
  `lead_id` int(11) NOT NULL,
  `status` enum('Rascunho','Enviada','Aceita','Recusada','Vencida','Cancelada') DEFAULT 'Rascunho',
  `valid_until` date DEFAULT NULL,
  `selected_option_id` int(11) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_green_quotes_lead` (`lead_id`),
  KEY `idx_green_quotes_status` (`status`),
  KEY `idx_green_quotes_selected_option` (`selected_option_id`),
  KEY `idx_green_quotes_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_quotes`
--

LOCK TABLES `rise_green_quotes` WRITE;
/*!40000 ALTER TABLE `rise_green_quotes` DISABLE KEYS */;
INSERT INTO `rise_green_quotes` VALUES (1,'CODEX-QUOTE-7',7,'Aceita',NULL,1,1,1,'2026-06-09 17:27:03','2026-06-09 17:29:20',1),(2,'QUOTE-2026-000002',5,'Aceita','2026-06-30',3,1,1,'2026-06-09 19:11:20','2026-06-09 19:11:22',1);
/*!40000 ALTER TABLE `rise_green_quotes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_sale_implantation_checklist`
--

DROP TABLE IF EXISTS `rise_green_sale_implantation_checklist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_sale_implantation_checklist` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `sale_id` int(11) NOT NULL,
  `item_key` varchar(100) NOT NULL,
  `title` varchar(255) NOT NULL,
  `status` enum('pendente','concluido','nao_aplica') DEFAULT 'pendente',
  `completed_at` datetime DEFAULT NULL,
  `completed_by` int(11) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_green_implantation_sale_item` (`sale_id`,`item_key`,`deleted`),
  KEY `idx_green_implantation_sale` (`sale_id`),
  KEY `idx_green_implantation_status` (`status`),
  KEY `idx_green_implantation_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_sale_implantation_checklist`
--

LOCK TABLES `rise_green_sale_implantation_checklist` WRITE;
/*!40000 ALTER TABLE `rise_green_sale_implantation_checklist` DISABLE KEYS */;
INSERT INTO `rise_green_sale_implantation_checklist` VALUES (1,7,'documentos_recebidos','Documentos recebidos','concluido','2026-06-09 21:32:08',1,'Documento recebido no teste','2026-06-09 21:32:07','2026-06-09 18:32:08',1,1,1),(2,7,'proposta_preenchida','Proposta preenchida','pendente',NULL,NULL,NULL,'2026-06-09 21:32:07','2026-06-09 18:32:08',1,1,1),(3,7,'proposta_assinada','Proposta assinada','pendente',NULL,NULL,NULL,'2026-06-09 21:32:07','2026-06-09 18:32:08',1,1,1),(4,7,'boleto_enviado','Boleto enviado','pendente',NULL,NULL,NULL,'2026-06-09 21:32:07','2026-06-09 18:32:08',1,1,1),(5,7,'pagamento_confirmado','Pagamento confirmado','pendente',NULL,NULL,NULL,'2026-06-09 21:32:07','2026-06-09 18:32:08',1,1,1),(6,7,'protocolo_operadora','Protocolo enviado à operadora','pendente',NULL,NULL,NULL,'2026-06-09 21:32:07','2026-06-09 18:32:08',1,1,1),(7,7,'implantacao_solicitada','Implantação solicitada','pendente',NULL,NULL,NULL,'2026-06-09 21:32:07','2026-06-09 18:32:08',1,1,1),(8,7,'implantacao_concluida','Implantação concluída','concluido','2026-06-09 21:32:08',1,'Implantação concluída no teste','2026-06-09 21:32:07','2026-06-09 18:32:08',1,1,1),(9,7,'carteirinha_enviada','Carteirinha enviada ao cliente','pendente',NULL,NULL,NULL,'2026-06-09 21:32:07','2026-06-09 18:32:08',1,1,1),(10,8,'documentos_recebidos','Documentos recebidos','pendente',NULL,NULL,NULL,'2026-06-09 21:45:05','2026-06-09 18:45:05',1,1,1),(11,8,'proposta_preenchida','Proposta preenchida','pendente',NULL,NULL,NULL,'2026-06-09 21:45:05','2026-06-09 18:45:05',1,1,1),(12,8,'proposta_assinada','Proposta assinada','pendente',NULL,NULL,NULL,'2026-06-09 21:45:05','2026-06-09 18:45:05',1,1,1),(13,8,'boleto_enviado','Boleto enviado','pendente',NULL,NULL,NULL,'2026-06-09 21:45:05','2026-06-09 18:45:05',1,1,1),(14,8,'pagamento_confirmado','Pagamento confirmado','pendente',NULL,NULL,NULL,'2026-06-09 21:45:05','2026-06-09 18:45:05',1,1,1),(15,8,'protocolo_operadora','Protocolo enviado à operadora','pendente',NULL,NULL,NULL,'2026-06-09 21:45:05','2026-06-09 18:45:05',1,1,1),(16,8,'implantacao_solicitada','Implantação solicitada','pendente',NULL,NULL,NULL,'2026-06-09 21:45:05','2026-06-09 18:45:05',1,1,1),(17,8,'implantacao_concluida','Implantação concluída','pendente',NULL,NULL,NULL,'2026-06-09 21:45:05','2026-06-09 18:45:05',1,1,1),(18,8,'carteirinha_enviada','Carteirinha enviada ao cliente','pendente',NULL,NULL,NULL,'2026-06-09 21:45:05','2026-06-09 18:45:05',1,1,1),(19,9,'documentos_recebidos','Documentos recebidos','pendente',NULL,NULL,NULL,'2026-06-09 22:11:22','2026-06-09 19:11:22',1,1,1),(20,9,'proposta_preenchida','Proposta preenchida','pendente',NULL,NULL,NULL,'2026-06-09 22:11:22','2026-06-09 19:11:22',1,1,1),(21,9,'proposta_assinada','Proposta assinada','pendente',NULL,NULL,NULL,'2026-06-09 22:11:22','2026-06-09 19:11:22',1,1,1),(22,9,'boleto_enviado','Boleto enviado','pendente',NULL,NULL,NULL,'2026-06-09 22:11:22','2026-06-09 19:11:22',1,1,1),(23,9,'pagamento_confirmado','Pagamento confirmado','pendente',NULL,NULL,NULL,'2026-06-09 22:11:22','2026-06-09 19:11:22',1,1,1),(24,9,'protocolo_operadora','Protocolo enviado à operadora','pendente',NULL,NULL,NULL,'2026-06-09 22:11:22','2026-06-09 19:11:22',1,1,1),(25,9,'implantacao_solicitada','Implantação solicitada','pendente',NULL,NULL,NULL,'2026-06-09 22:11:22','2026-06-09 19:11:22',1,1,1),(26,9,'implantacao_concluida','Implantação concluída','pendente',NULL,NULL,NULL,'2026-06-09 22:11:22','2026-06-09 19:11:22',1,1,1),(27,9,'carteirinha_enviada','Carteirinha enviada ao cliente','pendente',NULL,NULL,NULL,'2026-06-09 22:11:22','2026-06-09 19:11:22',1,1,1),(28,10,'documentos_recebidos','Documentos recebidos','pendente',NULL,NULL,NULL,'2026-06-10 01:45:17','2026-06-09 22:45:24',1,1,1),(29,10,'proposta_preenchida','Proposta preenchida','pendente',NULL,NULL,NULL,'2026-06-10 01:45:17','2026-06-09 22:45:24',1,1,1),(30,10,'proposta_assinada','Proposta assinada','pendente',NULL,NULL,NULL,'2026-06-10 01:45:17','2026-06-09 22:45:24',1,1,1),(31,10,'boleto_enviado','Boleto enviado','pendente',NULL,NULL,NULL,'2026-06-10 01:45:17','2026-06-09 22:45:24',1,1,1),(32,10,'pagamento_confirmado','Pagamento confirmado','pendente',NULL,NULL,NULL,'2026-06-10 01:45:17','2026-06-09 22:45:24',1,1,1),(33,10,'protocolo_operadora','Protocolo enviado à operadora','pendente',NULL,NULL,NULL,'2026-06-10 01:45:17','2026-06-09 22:45:24',1,1,1),(34,10,'implantacao_solicitada','Implantação solicitada','pendente',NULL,NULL,NULL,'2026-06-10 01:45:17','2026-06-09 22:45:24',1,1,1),(35,10,'implantacao_concluida','Implantação concluída','pendente',NULL,NULL,NULL,'2026-06-10 01:45:17','2026-06-09 22:45:24',1,1,1),(36,10,'carteirinha_enviada','Carteirinha enviada ao cliente','pendente',NULL,NULL,NULL,'2026-06-10 01:45:17','2026-06-09 22:45:24',1,1,1),(37,11,'documentos_recebidos','Documentos recebidos','pendente',NULL,NULL,NULL,'2026-06-10 01:46:20','2026-06-09 22:46:53',1,1,1),(38,11,'proposta_preenchida','Proposta preenchida','pendente',NULL,NULL,NULL,'2026-06-10 01:46:20','2026-06-09 22:46:53',1,1,1),(39,11,'proposta_assinada','Proposta assinada','pendente',NULL,NULL,NULL,'2026-06-10 01:46:20','2026-06-09 22:46:53',1,1,1),(40,11,'boleto_enviado','Boleto enviado','pendente',NULL,NULL,NULL,'2026-06-10 01:46:20','2026-06-09 22:46:53',1,1,1),(41,11,'pagamento_confirmado','Pagamento confirmado','pendente',NULL,NULL,NULL,'2026-06-10 01:46:20','2026-06-09 22:46:53',1,1,1),(42,11,'protocolo_operadora','Protocolo enviado à operadora','pendente',NULL,NULL,NULL,'2026-06-10 01:46:20','2026-06-09 22:46:53',1,1,1),(43,11,'implantacao_solicitada','Implantação solicitada','pendente',NULL,NULL,NULL,'2026-06-10 01:46:20','2026-06-09 22:46:53',1,1,1),(44,11,'implantacao_concluida','Implantação concluída','pendente',NULL,NULL,NULL,'2026-06-10 01:46:20','2026-06-09 22:46:53',1,1,1),(45,11,'carteirinha_enviada','Carteirinha enviada ao cliente','pendente',NULL,NULL,NULL,'2026-06-10 01:46:20','2026-06-09 22:46:53',1,1,1),(46,12,'documentos_recebidos','Documentos recebidos','pendente',NULL,NULL,NULL,'2026-06-10 01:47:37','2026-06-09 22:47:38',1,1,1),(47,12,'proposta_preenchida','Proposta preenchida','pendente',NULL,NULL,NULL,'2026-06-10 01:47:37','2026-06-09 22:47:38',1,1,1),(48,12,'proposta_assinada','Proposta assinada','pendente',NULL,NULL,NULL,'2026-06-10 01:47:37','2026-06-09 22:47:38',1,1,1),(49,12,'boleto_enviado','Boleto enviado','pendente',NULL,NULL,NULL,'2026-06-10 01:47:37','2026-06-09 22:47:38',1,1,1),(50,12,'pagamento_confirmado','Pagamento confirmado','pendente',NULL,NULL,NULL,'2026-06-10 01:47:37','2026-06-09 22:47:38',1,1,1),(51,12,'protocolo_operadora','Protocolo enviado à operadora','pendente',NULL,NULL,NULL,'2026-06-10 01:47:37','2026-06-09 22:47:38',1,1,1),(52,12,'implantacao_solicitada','Implantação solicitada','pendente',NULL,NULL,NULL,'2026-06-10 01:47:37','2026-06-09 22:47:38',1,1,1),(53,12,'implantacao_concluida','Implantação concluída','pendente',NULL,NULL,NULL,'2026-06-10 01:47:37','2026-06-09 22:47:38',1,1,1),(54,12,'carteirinha_enviada','Carteirinha enviada ao cliente','pendente',NULL,NULL,NULL,'2026-06-10 01:47:37','2026-06-09 22:47:38',1,1,1),(55,13,'documentos_recebidos','Documentos recebidos','pendente',NULL,NULL,NULL,'2026-06-10 01:48:53','2026-06-09 22:48:54',1,1,1),(56,13,'proposta_preenchida','Proposta preenchida','pendente',NULL,NULL,NULL,'2026-06-10 01:48:53','2026-06-09 22:48:54',1,1,1),(57,13,'proposta_assinada','Proposta assinada','pendente',NULL,NULL,NULL,'2026-06-10 01:48:53','2026-06-09 22:48:54',1,1,1),(58,13,'boleto_enviado','Boleto enviado','pendente',NULL,NULL,NULL,'2026-06-10 01:48:53','2026-06-09 22:48:54',1,1,1),(59,13,'pagamento_confirmado','Pagamento confirmado','pendente',NULL,NULL,NULL,'2026-06-10 01:48:53','2026-06-09 22:48:54',1,1,1),(60,13,'protocolo_operadora','Protocolo enviado à operadora','pendente',NULL,NULL,NULL,'2026-06-10 01:48:53','2026-06-09 22:48:54',1,1,1),(61,13,'implantacao_solicitada','Implantação solicitada','pendente',NULL,NULL,NULL,'2026-06-10 01:48:53','2026-06-09 22:48:54',1,1,1),(62,13,'implantacao_concluida','Implantação concluída','pendente',NULL,NULL,NULL,'2026-06-10 01:48:53','2026-06-09 22:48:54',1,1,1),(63,13,'carteirinha_enviada','Carteirinha enviada ao cliente','pendente',NULL,NULL,NULL,'2026-06-10 01:48:53','2026-06-09 22:48:54',1,1,1),(64,2,'documentos_recebidos','Documentos recebidos','pendente',NULL,NULL,NULL,'2026-06-10 13:52:34','2026-06-11 13:32:23',1,1,0),(65,2,'proposta_preenchida','Proposta preenchida','pendente',NULL,NULL,NULL,'2026-06-10 13:52:34','2026-06-11 13:32:24',1,1,0),(66,2,'proposta_assinada','Proposta assinada','pendente',NULL,NULL,NULL,'2026-06-10 13:52:34','2026-06-11 13:32:25',1,1,0),(67,2,'boleto_enviado','Boleto enviado','pendente',NULL,NULL,NULL,'2026-06-10 13:52:34','2026-06-10 13:52:34',1,1,0),(68,2,'pagamento_confirmado','Pagamento confirmado','pendente',NULL,NULL,NULL,'2026-06-10 13:52:34','2026-06-10 13:52:34',1,1,0),(69,2,'protocolo_operadora','Protocolo enviado à operadora','pendente',NULL,NULL,NULL,'2026-06-10 13:52:34','2026-06-10 13:52:34',1,1,0),(70,2,'implantacao_solicitada','Implantação solicitada','pendente',NULL,NULL,NULL,'2026-06-10 13:52:34','2026-06-10 13:52:34',1,1,0),(71,2,'implantacao_concluida','Implantação concluída','pendente',NULL,NULL,NULL,'2026-06-10 13:52:34','2026-06-10 13:52:34',1,1,0),(72,2,'carteirinha_enviada','Carteirinha enviada ao cliente','pendente',NULL,NULL,NULL,'2026-06-10 13:52:34','2026-06-10 13:52:34',1,1,0);
/*!40000 ALTER TABLE `rise_green_sale_implantation_checklist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_sales`
--

DROP TABLE IF EXISTS `rise_green_sales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_sales` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `sale_code` varchar(50) DEFAULT NULL,
  `lead_id` int(11) DEFAULT NULL,
  `client_id` int(11) NOT NULL,
  `operator_id` int(11) DEFAULT NULL,
  `plan_id` int(11) DEFAULT NULL,
  `plan_name` varchar(200) DEFAULT NULL,
  `sale_date` date NOT NULL,
  `sale_value` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total_commission_multiplier` decimal(10,4) DEFAULT NULL,
  `bonus_amount` decimal(12,2) DEFAULT NULL,
  `legacy_total` decimal(12,2) DEFAULT NULL,
  `implantation_date` date DEFAULT NULL,
  `fidelity_until` date DEFAULT NULL,
  `contract_number` varchar(120) DEFAULT NULL,
  `consultant_id` int(11) DEFAULT NULL,
  `status` enum('Vendida','Implantacao pendente','Implantada','Cancelada','Estornada') DEFAULT 'Vendida',
  `implantation_status` enum('nao_iniciada','pendente','em_andamento','implantada','cancelada') DEFAULT 'nao_iniciada',
  `notes` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_green_sales_client` (`client_id`),
  KEY `idx_green_sales_lead` (`lead_id`),
  KEY `idx_green_sales_operator` (`operator_id`),
  KEY `idx_green_sales_plan` (`plan_id`),
  KEY `idx_green_sales_date` (`sale_date`),
  KEY `idx_green_sales_fidelity` (`fidelity_until`),
  KEY `idx_green_sales_status` (`status`),
  KEY `idx_green_sales_implantation_status` (`implantation_status`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_sales`
--

LOCK TABLES `rise_green_sales` WRITE;
/*!40000 ALTER TABLE `rise_green_sales` DISABLE KEYS */;
INSERT INTO `rise_green_sales` VALUES (1,'SALE-2026-000001',NULL,6,2,4,'PORTOMED','2026-06-08',1700.00,NULL,NULL,NULL,'2026-06-09','2027-06-08','F2-ME-0608213321',1,'Cancelada','cancelada','Venda manual editada Fase 2',1,1,'2026-06-09 00:33:23','2026-06-09 00:33:23',0),(2,'SALE-2026-000002',6,7,2,NULL,'PRATA PRO','2026-06-08',1400.00,NULL,NULL,NULL,NULL,'2027-06-08','F2-C-0608213321',1,'Vendida','pendente','Venda convertida Fase 2',1,1,'2026-06-09 00:33:24','2026-06-11 13:32:29',0),(4,'SALE-2026-000004',7,9,1,NULL,'PRATA PRO','2026-06-09',1000.00,NULL,NULL,NULL,NULL,NULL,NULL,1,'Vendida','pendente',NULL,1,1,'2026-06-09 20:28:59','2026-06-09 17:29:20',1),(5,'SALE-2026-000005',NULL,10,1,NULL,NULL,'2026-06-09',1234.56,NULL,NULL,NULL,NULL,NULL,'CODUX-20260609174725',1,'Vendida','pendente','Multiplicador de comissao total informado: 2,5\nBonus informado: 100,00',1,1,'2026-06-09 20:47:26','2026-06-09 17:48:29',1),(6,'SALE-2026-000006',8,11,2,NULL,'PRATA PRO','2026-06-09',1490.00,NULL,NULL,NULL,NULL,NULL,'CODUX-LEAD',1,'Vendida','pendente',NULL,1,1,'2026-06-09 20:47:58','2026-06-09 17:48:29',1),(7,'SALE-2026-000007',NULL,12,1,NULL,NULL,'2026-06-09',1000.00,NULL,NULL,NULL,'2026-06-09',NULL,NULL,1,'Implantada','implantada',NULL,1,1,'2026-06-09 21:32:07','2026-06-09 18:32:08',1),(8,'SALE-2026-000008',NULL,13,1,NULL,NULL,'2026-06-09',1000.00,NULL,NULL,NULL,NULL,'2026-06-30',NULL,1,'Vendida','pendente',NULL,1,1,'2026-06-09 21:45:05','2026-06-09 18:45:05',1),(9,'SALE-2026-000009',5,6,2,NULL,'Plano Comparador B','2026-06-09',1200.00,NULL,NULL,NULL,NULL,NULL,NULL,1,'Vendida','pendente','Venda gerada a partir da cotacao QUOTE-2026-000002.',1,1,'2026-06-09 22:11:22','2026-06-09 19:11:22',1),(10,'SALE-2026-000010',5,6,1,NULL,NULL,'2026-06-09',1000.00,NULL,NULL,NULL,NULL,NULL,NULL,1,'Vendida','pendente',NULL,1,1,'2026-06-10 01:45:17','2026-06-09 22:45:24',1),(11,'SALE-2026-000011',5,6,1,NULL,NULL,'2026-06-09',1000.00,NULL,NULL,NULL,NULL,NULL,NULL,1,'Vendida','pendente',NULL,1,1,'2026-06-10 01:46:20','2026-06-09 22:46:53',1),(12,'SALE-2026-000012',5,6,1,NULL,NULL,'2026-06-09',1000.00,NULL,NULL,NULL,NULL,NULL,NULL,1,'Vendida','pendente',NULL,1,1,'2026-06-10 01:47:37','2026-06-09 22:47:38',1),(13,'SALE-2026-000013',5,6,1,NULL,NULL,'2026-06-09',1000.00,NULL,NULL,NULL,NULL,NULL,NULL,1,'Vendida','pendente',NULL,1,1,'2026-06-10 01:48:53','2026-06-09 22:48:54',1),(14,'SALE-2026-000014',NULL,14,7,6164,'PRATA PRÓ','2026-06-10',1000.00,2.8000,100.00,2900.00,NULL,NULL,NULL,1,'Vendida','pendente',NULL,1,1,'2026-06-09 23:40:20','2026-06-09 23:41:02',1),(15,'DQTEST-SALE',9,15,1,NULL,'Plano Teste','2026-04-30',1000.00,NULL,NULL,NULL,NULL,'2027-04-05','DQTEST-CONTRACT',1,'Vendida','pendente',NULL,1,1,'2026-06-09 23:48:34','2026-06-09 23:49:00',1),(16,'DASHTEST-SALE',NULL,16,1,NULL,'Plano Dash','2026-06-09',1000.00,NULL,NULL,NULL,NULL,NULL,NULL,1,'Vendida','pendente',NULL,1,1,'2026-06-09 23:59:18','2026-06-09 23:59:30',1),(17,'DASHTEST-SALE-2',NULL,17,1,NULL,'Plano Dash','2026-06-09',1000.00,NULL,NULL,NULL,NULL,NULL,NULL,1,'Vendida','pendente',NULL,1,1,'2026-06-09 23:59:49','2026-06-09 23:59:50',1);
/*!40000 ALTER TABLE `rise_green_sales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_sources`
--

DROP TABLE IF EXISTS `rise_green_sources`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_sources` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(120) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_title` (`title`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_sources`
--

LOCK TABLES `rise_green_sources` WRITE;
/*!40000 ALTER TABLE `rise_green_sources` DISABLE KEYS */;
INSERT INTO `rise_green_sources` VALUES (1,'Manual','2026-06-08 19:28:32','2026-06-08 19:28:32',NULL,NULL,0),(2,'Excel legado','2026-06-08 19:28:32','2026-06-08 19:28:32',NULL,NULL,0),(3,'WhatsApp','2026-06-08 19:28:32','2026-06-08 19:28:32',NULL,NULL,0),(4,'Indicação','2026-06-08 19:28:32','2026-06-08 20:53:53',NULL,NULL,0),(5,'Meta Ads','2026-06-08 19:28:32','2026-06-08 19:28:32',NULL,NULL,0),(6,'Site','2026-06-08 19:28:32','2026-06-08 19:28:32',NULL,NULL,0),(7,'Outro','2026-06-08 19:28:32','2026-06-08 19:28:32',NULL,NULL,0),(8,'Facebook Lead Ads','2026-06-10 18:21:07','2026-06-10 18:29:39',NULL,NULL,1);
/*!40000 ALTER TABLE `rise_green_sources` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_green_tasks`
--

DROP TABLE IF EXISTS `rise_green_tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_green_tasks` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `lead_id` int(11) DEFAULT NULL,
  `client_id` int(11) DEFAULT NULL,
  `sale_id` int(11) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `due_date` datetime DEFAULT NULL,
  `responsible_id` int(11) DEFAULT NULL,
  `priority` enum('baixa','media','alta','urgente') NOT NULL DEFAULT 'media',
  `status` enum('aberta','em_andamento','concluida','cancelada') NOT NULL DEFAULT 'aberta',
  `notes` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_green_tasks_lead` (`lead_id`),
  KEY `idx_green_tasks_status` (`status`),
  KEY `idx_green_tasks_responsible` (`responsible_id`),
  KEY `idx_green_tasks_deleted` (`deleted`),
  KEY `idx_green_tasks_due` (`due_date`),
  KEY `idx_green_tasks_priority` (`priority`),
  KEY `idx_green_tasks_client` (`client_id`),
  KEY `idx_green_tasks_sale` (`sale_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_green_tasks`
--

LOCK TABLES `rise_green_tasks` WRITE;
/*!40000 ALTER TABLE `rise_green_tasks` DISABLE KEYS */;
INSERT INTO `rise_green_tasks` VALUES (1,6,NULL,NULL,'Teste ficha tarefa 20260609180212',NULL,'2026-06-10 00:00:00',1,'media','concluida','Criado pelo teste automatizado da ficha 360.',1,1,'2026-06-09 21:02:13','2026-06-09 18:03:11',1),(2,5,NULL,NULL,'Follow-up de reajuste',NULL,'2026-06-15 09:00:00',1,'media','aberta','Criado pelo módulo Green Reajustes.',1,1,'2026-06-09 21:45:05','2026-06-18 12:27:38',1);
/*!40000 ALTER TABLE `rise_green_tasks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_help_articles`
--

DROP TABLE IF EXISTS `rise_help_articles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_help_articles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `description` longtext NOT NULL,
  `category_id` int(11) NOT NULL,
  `created_by` int(11) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `files` text NOT NULL,
  `total_views` int(11) NOT NULL DEFAULT 0,
  `sort` int(11) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `labels` text DEFAULT NULL,
  `related_article_ids` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_help_articles`
--

LOCK TABLES `rise_help_articles` WRITE;
/*!40000 ALTER TABLE `rise_help_articles` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_help_articles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_help_categories`
--

DROP TABLE IF EXISTS `rise_help_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_help_categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `description` text NOT NULL,
  `type` enum('help','knowledge_base') NOT NULL,
  `sort` int(11) NOT NULL,
  `articles_order` varchar(3) NOT NULL DEFAULT '',
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `related_articles` text DEFAULT NULL,
  `banner_image` mediumtext NOT NULL,
  `banner_url` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_help_categories`
--

LOCK TABLES `rise_help_categories` WRITE;
/*!40000 ALTER TABLE `rise_help_categories` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_help_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_invoice_items`
--

DROP TABLE IF EXISTS `rise_invoice_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_invoice_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `description` text DEFAULT NULL,
  `quantity` double NOT NULL,
  `unit_type` varchar(20) NOT NULL DEFAULT '',
  `rate` double NOT NULL,
  `total` double NOT NULL,
  `sort` int(11) NOT NULL DEFAULT 0,
  `invoice_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL DEFAULT 0,
  `taxable` tinyint(1) NOT NULL DEFAULT 1,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_invoice_items`
--

LOCK TABLES `rise_invoice_items` WRITE;
/*!40000 ALTER TABLE `rise_invoice_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_invoice_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_invoice_payments`
--

DROP TABLE IF EXISTS `rise_invoice_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_invoice_payments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `amount` double NOT NULL,
  `payment_date` date NOT NULL,
  `payment_method_id` int(11) NOT NULL,
  `note` text DEFAULT NULL,
  `invoice_id` int(11) NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `transaction_id` tinytext DEFAULT NULL,
  `created_by` int(11) DEFAULT 1,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `id` (`id`),
  KEY `id_2` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_invoice_payments`
--

LOCK TABLES `rise_invoice_payments` WRITE;
/*!40000 ALTER TABLE `rise_invoice_payments` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_invoice_payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_invoices`
--

DROP TABLE IF EXISTS `rise_invoices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_invoices` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` enum('invoice','credit_note') NOT NULL DEFAULT 'invoice',
  `client_id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL DEFAULT 0,
  `bill_date` date NOT NULL,
  `due_date` date NOT NULL,
  `note` mediumtext DEFAULT NULL,
  `labels` text DEFAULT NULL,
  `last_email_sent_date` date DEFAULT NULL,
  `status` enum('draft','not_paid','cancelled','credited') NOT NULL DEFAULT 'draft',
  `tax_id` int(11) NOT NULL DEFAULT 0,
  `tax_id2` int(11) NOT NULL DEFAULT 0,
  `tax_id3` int(11) NOT NULL DEFAULT 0,
  `recurring` tinyint(4) NOT NULL DEFAULT 0,
  `recurring_invoice_id` int(11) NOT NULL DEFAULT 0,
  `repeat_every` int(11) NOT NULL DEFAULT 0,
  `repeat_type` enum('days','weeks','months','years') DEFAULT NULL,
  `no_of_cycles` int(11) NOT NULL DEFAULT 0,
  `next_recurring_date` date DEFAULT NULL,
  `no_of_cycles_completed` int(11) NOT NULL DEFAULT 0,
  `due_reminder_date` date DEFAULT NULL,
  `recurring_reminder_date` date DEFAULT NULL,
  `discount_amount` double NOT NULL,
  `discount_amount_type` enum('percentage','fixed_amount') NOT NULL,
  `discount_type` enum('before_tax','after_tax') NOT NULL,
  `cancelled_at` datetime DEFAULT NULL,
  `cancelled_by` int(11) NOT NULL,
  `files` mediumtext NOT NULL,
  `company_id` int(11) NOT NULL DEFAULT 0,
  `estimate_id` int(11) NOT NULL DEFAULT 0,
  `main_invoice_id` int(11) NOT NULL DEFAULT 0,
  `subscription_id` int(11) NOT NULL DEFAULT 0,
  `invoice_total` double NOT NULL,
  `invoice_subtotal` double NOT NULL,
  `discount_total` double NOT NULL,
  `tax` double NOT NULL,
  `tax2` double NOT NULL,
  `tax3` double NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `order_id` int(11) NOT NULL DEFAULT 0,
  `display_id` text NOT NULL,
  `number_year` int(11) DEFAULT NULL,
  `number_sequence` int(11) DEFAULT NULL,
  `created_by` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `status` (`status`),
  KEY `due_date` (`due_date`),
  KEY `client_id` (`client_id`),
  KEY `project_id` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_invoices`
--

LOCK TABLES `rise_invoices` WRITE;
/*!40000 ALTER TABLE `rise_invoices` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_invoices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_item_categories`
--

DROP TABLE IF EXISTS `rise_item_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_item_categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_item_categories`
--

LOCK TABLES `rise_item_categories` WRITE;
/*!40000 ALTER TABLE `rise_item_categories` DISABLE KEYS */;
INSERT INTO `rise_item_categories` VALUES (1,'General item',0);
/*!40000 ALTER TABLE `rise_item_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_items`
--

DROP TABLE IF EXISTS `rise_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `description` text DEFAULT NULL,
  `unit_type` varchar(20) NOT NULL DEFAULT '',
  `rate` double NOT NULL,
  `files` mediumtext NOT NULL,
  `show_in_client_portal` tinyint(1) NOT NULL DEFAULT 0,
  `category_id` int(11) NOT NULL,
  `taxable` tinyint(1) NOT NULL DEFAULT 0,
  `sort` int(11) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_items`
--

LOCK TABLES `rise_items` WRITE;
/*!40000 ALTER TABLE `rise_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_labels`
--

DROP TABLE IF EXISTS `rise_labels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_labels` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `color` varchar(15) NOT NULL,
  `context` enum('event','invoice','note','project','task','ticket','to_do','subscription','client','help','knowledge_base') DEFAULT NULL,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `deleted` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `context` (`context`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_labels`
--

LOCK TABLES `rise_labels` WRITE;
/*!40000 ALTER TABLE `rise_labels` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_labels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_lead_source`
--

DROP TABLE IF EXISTS `rise_lead_source`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_lead_source` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `sort` int(11) NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_lead_source`
--

LOCK TABLES `rise_lead_source` WRITE;
/*!40000 ALTER TABLE `rise_lead_source` DISABLE KEYS */;
INSERT INTO `rise_lead_source` VALUES (1,'Google',1,0),(2,'Facebook',2,0),(3,'Twitter',3,0),(4,'Youtube',4,0),(5,'Elsewhere',5,0);
/*!40000 ALTER TABLE `rise_lead_source` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_lead_status`
--

DROP TABLE IF EXISTS `rise_lead_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_lead_status` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `color` varchar(7) NOT NULL,
  `sort` int(11) NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_lead_status`
--

LOCK TABLES `rise_lead_status` WRITE;
/*!40000 ALTER TABLE `rise_lead_status` DISABLE KEYS */;
INSERT INTO `rise_lead_status` VALUES (1,'New','#f1c40f',0,0),(2,'Qualified','#2d9cdb',1,0),(3,'Discussion','#29c2c2',2,0),(4,'Negotiation','#2d9cdb',3,0),(5,'Won','#83c340',4,0),(6,'Lost','#e74c3c',5,0);
/*!40000 ALTER TABLE `rise_lead_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_leave_applications`
--

DROP TABLE IF EXISTS `rise_leave_applications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_leave_applications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `leave_type_id` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `total_hours` decimal(7,2) NOT NULL,
  `total_days` decimal(5,2) NOT NULL,
  `applicant_id` int(11) NOT NULL,
  `reason` mediumtext NOT NULL,
  `status` enum('pending','approved','rejected','canceled') NOT NULL DEFAULT 'pending',
  `created_at` datetime NOT NULL,
  `created_by` int(11) NOT NULL,
  `checked_at` datetime DEFAULT NULL,
  `checked_by` int(11) NOT NULL DEFAULT 0,
  `files` text NOT NULL,
  `deleted` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `leave_type_id` (`leave_type_id`),
  KEY `user_id` (`applicant_id`),
  KEY `checked_by` (`checked_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_leave_applications`
--

LOCK TABLES `rise_leave_applications` WRITE;
/*!40000 ALTER TABLE `rise_leave_applications` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_leave_applications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_leave_types`
--

DROP TABLE IF EXISTS `rise_leave_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_leave_types` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `color` varchar(7) NOT NULL,
  `description` text DEFAULT NULL,
  `deleted` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_leave_types`
--

LOCK TABLES `rise_leave_types` WRITE;
/*!40000 ALTER TABLE `rise_leave_types` DISABLE KEYS */;
INSERT INTO `rise_leave_types` VALUES (1,'Casual Leave','active','#83c340','',0);
/*!40000 ALTER TABLE `rise_leave_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_likes`
--

DROP TABLE IF EXISTS `rise_likes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_likes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `project_comment_id` int(11) NOT NULL,
  `created_by` int(11) NOT NULL,
  `created_at` datetime NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_likes`
--

LOCK TABLES `rise_likes` WRITE;
/*!40000 ALTER TABLE `rise_likes` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_likes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_messages`
--

DROP TABLE IF EXISTS `rise_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_messages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `subject` varchar(255) NOT NULL DEFAULT 'Untitled',
  `message` mediumtext NOT NULL,
  `created_at` datetime NOT NULL,
  `from_user_id` int(11) NOT NULL,
  `to_user_id` int(11) NOT NULL,
  `status` enum('unread','read') NOT NULL DEFAULT 'unread',
  `message_id` int(11) NOT NULL DEFAULT 0,
  `deleted` int(11) NOT NULL DEFAULT 0,
  `files` longtext NOT NULL,
  `deleted_by_users` text NOT NULL,
  PRIMARY KEY (`id`),
  KEY `message_from` (`from_user_id`),
  KEY `message_to` (`to_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_messages`
--

LOCK TABLES `rise_messages` WRITE;
/*!40000 ALTER TABLE `rise_messages` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_milestones`
--

DROP TABLE IF EXISTS `rise_milestones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_milestones` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `project_id` int(11) NOT NULL,
  `due_date` date NOT NULL,
  `description` text NOT NULL,
  `deleted` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_milestones`
--

LOCK TABLES `rise_milestones` WRITE;
/*!40000 ALTER TABLE `rise_milestones` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_milestones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_note_category`
--

DROP TABLE IF EXISTS `rise_note_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_note_category` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` text DEFAULT NULL,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_note_category`
--

LOCK TABLES `rise_note_category` WRITE;
/*!40000 ALTER TABLE `rise_note_category` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_note_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_notes`
--

DROP TABLE IF EXISTS `rise_notes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_notes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `created_by` int(11) NOT NULL,
  `created_at` datetime NOT NULL,
  `title` text NOT NULL,
  `description` mediumtext DEFAULT NULL,
  `project_id` int(11) NOT NULL DEFAULT 0,
  `client_id` int(11) NOT NULL DEFAULT 0,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `labels` text DEFAULT NULL,
  `files` mediumtext NOT NULL,
  `is_public` tinyint(1) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `category_id` int(11) DEFAULT 0,
  `color` varchar(14) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_notes`
--

LOCK TABLES `rise_notes` WRITE;
/*!40000 ALTER TABLE `rise_notes` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_notes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_notification_settings`
--

DROP TABLE IF EXISTS `rise_notification_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_notification_settings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `event` varchar(250) NOT NULL,
  `category` varchar(50) NOT NULL,
  `enable_email` int(11) NOT NULL DEFAULT 0,
  `enable_web` int(11) NOT NULL DEFAULT 0,
  `enable_slack` int(11) NOT NULL DEFAULT 0,
  `notify_to_team` text NOT NULL,
  `notify_to_team_members` text NOT NULL,
  `notify_to_terms` text NOT NULL,
  `sort` int(11) NOT NULL,
  `deleted` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `event` (`event`)
) ENGINE=InnoDB AUTO_INCREMENT=86 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_notification_settings`
--

LOCK TABLES `rise_notification_settings` WRITE;
/*!40000 ALTER TABLE `rise_notification_settings` DISABLE KEYS */;
INSERT INTO `rise_notification_settings` VALUES (1,'project_created','project',0,0,0,'','','',1,0),(2,'project_deleted','project',0,0,0,'','','',2,0),(3,'project_task_created','project',0,1,0,'','','task_assignee,task_collaborators',3,0),(4,'project_task_updated','project',0,1,0,'','','task_assignee,task_collaborators',4,0),(5,'project_task_assigned','project',0,1,0,'','','task_assignee,task_collaborators',5,0),(7,'project_task_started','project',0,0,0,'','','',7,0),(8,'project_task_finished','project',0,0,0,'','','',8,0),(9,'project_task_reopened','project',0,0,0,'','','',9,0),(10,'project_task_deleted','project',0,1,0,'','','task_assignee,task_collaborators',10,0),(11,'project_task_commented','project',0,1,0,'','','task_assignee,task_collaborators,mentioned_members',11,0),(12,'project_member_added','project',0,1,0,'','','project_members',12,0),(13,'project_member_deleted','project',0,1,0,'','','project_members',13,0),(14,'project_file_added','project',0,1,0,'','','project_members',14,0),(15,'project_file_deleted','project',0,1,0,'','','project_members',15,0),(16,'project_file_commented','project',0,1,0,'','','project_members,mentioned_members',16,0),(17,'project_comment_added','project',0,1,0,'','','project_members,mentioned_members',17,0),(18,'project_comment_replied','project',0,1,0,'','','project_members,comment_creator,mentioned_members',18,0),(19,'project_customer_feedback_added','project',0,1,0,'','','project_members,mentioned_members',19,0),(20,'project_customer_feedback_replied','project',0,1,0,'','','project_members,client_primary_contact,comment_creator,mentioned_members',20,0),(21,'client_signup','client',0,0,0,'','','',21,0),(22,'invoice_online_payment_received','invoice',0,0,0,'','','',22,0),(23,'leave_application_submitted','leave',0,0,0,'','','',23,0),(24,'leave_approved','leave',0,1,0,'','','leave_applicant',24,0),(25,'leave_assigned','leave',0,1,0,'','','leave_applicant',25,0),(26,'leave_rejected','leave',0,1,0,'','','leave_applicant',26,0),(27,'leave_canceled','leave',0,0,0,'','','',27,0),(28,'ticket_created','ticket',0,0,0,'','','ticket_assignee',28,0),(29,'ticket_commented','ticket',0,1,0,'','','client_primary_contact,ticket_creator,ticket_assignee',29,0),(30,'ticket_closed','ticket',0,1,0,'','','client_primary_contact,ticket_creator,ticket_assignee',30,0),(31,'ticket_reopened','ticket',0,1,0,'','','client_primary_contact,ticket_creator,ticket_assignee',31,0),(32,'estimate_request_received','estimate',0,0,0,'','','',32,0),(34,'estimate_accepted','estimate',0,0,0,'','','',34,0),(35,'estimate_rejected','estimate',0,0,0,'','','',35,0),(36,'new_message_sent','message',0,0,0,'','','',36,0),(37,'message_reply_sent','message',0,0,0,'','','',37,0),(38,'invoice_payment_confirmation','invoice',0,0,0,'','','',22,0),(39,'new_event_added_in_calendar','event',0,1,0,'','','recipient',39,0),(40,'recurring_invoice_created_vai_cron_job','invoice',0,0,0,'','','client_primary_contact',22,0),(41,'new_announcement_created','announcement',0,1,0,'','','recipient',41,0),(42,'invoice_due_reminder_before_due_date','invoice',0,1,0,'','','client_primary_contact',22,0),(43,'invoice_overdue_reminder','invoice',0,1,0,'','','client_primary_contact',22,0),(44,'recurring_invoice_creation_reminder','invoice',0,0,0,'','','',22,0),(45,'project_completed','project',0,0,0,'','','',2,0),(46,'lead_created','lead',0,0,0,'','','',21,0),(47,'client_created_from_lead','lead',0,0,0,'','','',21,0),(48,'project_task_deadline_pre_reminder','project',0,1,0,'','','task_assignee',20,0),(49,'project_task_reminder_on_the_day_of_deadline','project',0,1,0,'','','task_assignee',20,0),(50,'project_task_deadline_overdue_reminder','project',0,1,0,'','','task_assignee',20,0),(51,'recurring_task_created_via_cron_job','project',0,1,0,'','','project_members,task_assignee',20,0),(52,'calendar_event_modified','event',0,0,0,'','','',39,0),(53,'client_contact_requested_account_removal','client',0,0,0,'','','',21,0),(54,'bitbucket_push_received','project',0,0,0,'','','',45,0),(55,'github_push_received','project',0,0,0,'','','',45,0),(56,'invited_client_contact_signed_up','client',0,0,0,'','','',21,0),(57,'created_a_new_post','timeline',0,0,0,'','','',52,0),(58,'timeline_post_commented','timeline',0,1,0,'','','post_creator',52,0),(59,'ticket_assigned','ticket',0,1,0,'','','ticket_assignee',31,0),(60,'new_order_received','order',0,0,0,'','','',1,0),(61,'order_status_updated','order',0,0,0,'','','',2,0),(62,'proposal_accepted','proposal',0,0,0,'','','',34,0),(63,'proposal_rejected','proposal',0,0,0,'','','',35,0),(64,'estimate_commented','estimate',0,0,0,'','','',35,0),(65,'invoice_manual_payment_added','invoice',0,0,0,'','','',22,0),(66,'contract_accepted','contract',0,0,0,'','','',66,0),(67,'contract_rejected','contract',0,0,0,'','','',67,0),(68,'subscription_request_sent','subscription',0,1,0,'','','client_primary_contact',68,0),(69,'subscription_started','subscription',0,1,0,'','','client_primary_contact',68,0),(70,'subscription_invoice_created_via_cron_job','subscription',0,1,0,'','','client_primary_contact',68,0),(71,'general_task_created','general_task',0,1,0,'','','task_assignee,task_collaborators',69,0),(72,'general_task_updated','general_task',0,1,0,'','','task_assignee,task_collaborators',70,0),(73,'general_task_assigned','general_task',0,1,0,'','','task_assignee,task_collaborators',71,0),(74,'general_task_started','general_task',0,0,0,'','','',72,0),(75,'general_task_finished','general_task',0,0,0,'','','',73,0),(76,'general_task_reopened','general_task',0,0,0,'','','',74,0),(77,'general_task_deleted','general_task',0,1,0,'','','task_assignee,task_collaborators',75,0),(78,'general_task_commented','general_task',0,1,0,'','','task_assignee,task_collaborators,mentioned_members',76,0),(79,'proposal_commented','proposal',0,0,0,'','','',77,0),(80,'subscription_cancelled','subscription',0,0,0,'','','',68,0),(81,'proposal_preview_opened','proposal',0,0,0,'','','',77,0),(82,'proposal_email_opened','proposal',0,0,0,'','','',77,0),(83,'subscription_renewal_reminder','subscription',0,0,0,'','','',68,0),(84,'upcoming_event','event',0,0,0,'','','',81,0),(85,'upcoming_reminder','reminder',0,0,0,'','','',82,0);
/*!40000 ALTER TABLE `rise_notification_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_notifications`
--

DROP TABLE IF EXISTS `rise_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_notifications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `description` longtext NOT NULL,
  `created_at` datetime NOT NULL,
  `notify_to` mediumtext NOT NULL,
  `read_by` mediumtext NOT NULL,
  `event` varchar(250) NOT NULL,
  `project_id` int(11) NOT NULL,
  `task_id` int(11) NOT NULL,
  `project_comment_id` int(11) NOT NULL,
  `ticket_id` int(11) NOT NULL,
  `ticket_comment_id` int(11) NOT NULL,
  `project_file_id` int(11) NOT NULL,
  `leave_id` int(11) NOT NULL,
  `post_id` int(11) NOT NULL,
  `to_user_id` int(11) NOT NULL,
  `activity_log_id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `lead_id` int(11) NOT NULL,
  `invoice_payment_id` int(11) NOT NULL,
  `invoice_id` int(11) NOT NULL,
  `estimate_id` int(11) NOT NULL,
  `contract_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `estimate_request_id` int(11) NOT NULL,
  `actual_message_id` int(11) NOT NULL,
  `parent_message_id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `announcement_id` int(11) NOT NULL,
  `proposal_id` int(11) NOT NULL,
  `estimate_comment_id` int(11) NOT NULL,
  `subscription_id` int(11) NOT NULL,
  `expense_id` int(11) NOT NULL,
  `proposal_comment_id` int(11) NOT NULL,
  `reminder_log_id` int(11) NOT NULL,
  `deleted` int(11) NOT NULL DEFAULT 0,
  `reminder_id` int(11) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_notifications`
--

LOCK TABLES `rise_notifications` WRITE;
/*!40000 ALTER TABLE `rise_notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_order_items`
--

DROP TABLE IF EXISTS `rise_order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_order_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `description` text DEFAULT NULL,
  `quantity` double NOT NULL,
  `unit_type` varchar(20) NOT NULL DEFAULT '',
  `rate` double NOT NULL,
  `total` double NOT NULL,
  `order_id` int(11) NOT NULL,
  `created_by` int(11) NOT NULL,
  `item_id` int(11) NOT NULL DEFAULT 0,
  `sort` int(11) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `created_by_hash` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_order_items`
--

LOCK TABLES `rise_order_items` WRITE;
/*!40000 ALTER TABLE `rise_order_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_order_status`
--

DROP TABLE IF EXISTS `rise_order_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_order_status` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `color` varchar(7) NOT NULL,
  `sort` int(11) NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_order_status`
--

LOCK TABLES `rise_order_status` WRITE;
/*!40000 ALTER TABLE `rise_order_status` DISABLE KEYS */;
INSERT INTO `rise_order_status` VALUES (1,'New','#f1c40f',0,0),(2,'Processing','#29c2c2',1,0),(3,'Confirmed','#83c340',2,0);
/*!40000 ALTER TABLE `rise_order_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_orders`
--

DROP TABLE IF EXISTS `rise_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_orders` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `order_date` date NOT NULL,
  `note` mediumtext DEFAULT NULL,
  `status_id` int(11) NOT NULL,
  `tax_id` int(11) NOT NULL DEFAULT 0,
  `tax_id2` int(11) NOT NULL DEFAULT 0,
  `discount_amount` double NOT NULL,
  `discount_amount_type` enum('percentage','fixed_amount') NOT NULL,
  `discount_type` enum('before_tax','after_tax') NOT NULL,
  `created_by` int(11) NOT NULL DEFAULT 0,
  `project_id` int(11) NOT NULL DEFAULT 0,
  `files` longtext NOT NULL,
  `company_id` int(11) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `created_by_hash` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_orders`
--

LOCK TABLES `rise_orders` WRITE;
/*!40000 ALTER TABLE `rise_orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_pages`
--

DROP TABLE IF EXISTS `rise_pages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_pages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text DEFAULT NULL,
  `content` longtext DEFAULT NULL,
  `slug` text DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `internal_use_only` tinyint(1) NOT NULL DEFAULT 0,
  `visible_to_team_members_only` tinyint(1) NOT NULL DEFAULT 0,
  `visible_to_clients_only` tinyint(1) NOT NULL DEFAULT 0,
  `full_width` tinyint(1) NOT NULL DEFAULT 0,
  `hide_topbar` tinyint(1) NOT NULL DEFAULT 0,
  `deleted` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_pages`
--

LOCK TABLES `rise_pages` WRITE;
/*!40000 ALTER TABLE `rise_pages` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_pages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_payment_methods`
--

DROP TABLE IF EXISTS `rise_payment_methods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_payment_methods` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `type` varchar(100) NOT NULL DEFAULT 'custom',
  `description` text NOT NULL,
  `online_payable` tinyint(1) NOT NULL DEFAULT 0,
  `available_on_invoice` tinyint(1) NOT NULL DEFAULT 0,
  `minimum_payment_amount` double NOT NULL DEFAULT 0,
  `settings` longtext NOT NULL,
  `sort` int(11) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_payment_methods`
--

LOCK TABLES `rise_payment_methods` WRITE;
/*!40000 ALTER TABLE `rise_payment_methods` DISABLE KEYS */;
INSERT INTO `rise_payment_methods` VALUES (1,'Cash','custom','Cash payments',0,0,0,'',0,0),(2,'Stripe','stripe','Stripe online payments',1,0,0,'a:3:{s:15:\"pay_button_text\";s:6:\"Stripe\";s:10:\"secret_key\";s:6:\"\";s:15:\"publishable_key\";s:6:\"\";}',0,0),(3,'PayPal Payments Standard','paypal_payments_standard','PayPal Payments Standard Online Payments',1,0,0,'a:4:{s:15:\"pay_button_text\";s:6:\"PayPal\";s:5:\"email\";s:4:\"\";s:11:\"paypal_live\";s:1:\"0\";s:5:\"debug\";s:1:\"0\";}',0,0),(4,'Paytm','paytm','Paytm online payments',1,0,0,'',0,0),(5,'Client Wallet','client_wallet','Client wallet to store and allocate funds to invoices',0,0,0,'',0,0);
/*!40000 ALTER TABLE `rise_payment_methods` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_paypal_ipn`
--

DROP TABLE IF EXISTS `rise_paypal_ipn`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_paypal_ipn` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `verification_code` text NOT NULL,
  `payment_verification_code` text NOT NULL,
  `invoice_id` int(11) NOT NULL,
  `contact_user_id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `payment_method_id` int(11) NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_paypal_ipn`
--

LOCK TABLES `rise_paypal_ipn` WRITE;
/*!40000 ALTER TABLE `rise_paypal_ipn` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_paypal_ipn` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_pin_comments`
--

DROP TABLE IF EXISTS `rise_pin_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_pin_comments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `project_comment_id` int(11) NOT NULL DEFAULT 0,
  `ticket_comment_id` int(11) NOT NULL DEFAULT 0,
  `pinned_by` int(11) NOT NULL,
  `created_at` datetime NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_pin_comments`
--

LOCK TABLES `rise_pin_comments` WRITE;
/*!40000 ALTER TABLE `rise_pin_comments` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_pin_comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_posts`
--

DROP TABLE IF EXISTS `rise_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_posts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `created_by` int(11) NOT NULL,
  `created_at` datetime NOT NULL,
  `description` mediumtext NOT NULL,
  `post_id` int(11) NOT NULL,
  `share_with` text DEFAULT NULL,
  `files` longtext DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_posts`
--

LOCK TABLES `rise_posts` WRITE;
/*!40000 ALTER TABLE `rise_posts` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_project_comments`
--

DROP TABLE IF EXISTS `rise_project_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_project_comments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `created_by` int(11) NOT NULL,
  `created_at` datetime NOT NULL,
  `description` mediumtext NOT NULL,
  `project_id` int(11) NOT NULL DEFAULT 0,
  `comment_id` int(11) NOT NULL DEFAULT 0,
  `task_id` int(11) NOT NULL DEFAULT 0,
  `file_id` int(11) NOT NULL DEFAULT 0,
  `customer_feedback_id` int(11) NOT NULL DEFAULT 0,
  `files` longtext DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_project_comments`
--

LOCK TABLES `rise_project_comments` WRITE;
/*!40000 ALTER TABLE `rise_project_comments` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_project_comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_project_files`
--

DROP TABLE IF EXISTS `rise_project_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_project_files` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `file_name` text NOT NULL,
  `file_id` text DEFAULT NULL,
  `service_type` varchar(20) DEFAULT NULL,
  `description` mediumtext DEFAULT NULL,
  `file_size` double NOT NULL,
  `created_at` datetime NOT NULL,
  `project_id` int(11) NOT NULL,
  `uploaded_by` int(11) NOT NULL,
  `category_id` int(11) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `folder_id` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_project_files`
--

LOCK TABLES `rise_project_files` WRITE;
/*!40000 ALTER TABLE `rise_project_files` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_project_files` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_project_members`
--

DROP TABLE IF EXISTS `rise_project_members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_project_members` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `is_leader` tinyint(1) DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `project_id` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_project_members`
--

LOCK TABLES `rise_project_members` WRITE;
/*!40000 ALTER TABLE `rise_project_members` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_project_members` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_project_settings`
--

DROP TABLE IF EXISTS `rise_project_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_project_settings` (
  `project_id` int(11) NOT NULL,
  `setting_name` varchar(100) NOT NULL,
  `setting_value` mediumtext NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  UNIQUE KEY `unique_index` (`project_id`,`setting_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_project_settings`
--

LOCK TABLES `rise_project_settings` WRITE;
/*!40000 ALTER TABLE `rise_project_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_project_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_project_status`
--

DROP TABLE IF EXISTS `rise_project_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_project_status` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `title_language_key` text NOT NULL,
  `key_name` varchar(100) NOT NULL,
  `icon` varchar(50) NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_project_status`
--

LOCK TABLES `rise_project_status` WRITE;
/*!40000 ALTER TABLE `rise_project_status` DISABLE KEYS */;
INSERT INTO `rise_project_status` VALUES (1,'Open','open','open','grid',0),(2,'Completed','completed','completed','check-circle',0),(3,'Hold','hold','','pause-circle',0),(4,'Canceled','canceled','','x-circle',0);
/*!40000 ALTER TABLE `rise_project_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_project_time`
--

DROP TABLE IF EXISTS `rise_project_time`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_project_time` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `project_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `start_time` datetime NOT NULL,
  `end_time` datetime DEFAULT NULL,
  `hours` float NOT NULL,
  `status` enum('open','logged','approved') NOT NULL DEFAULT 'logged',
  `note` text DEFAULT NULL,
  `task_id` int(11) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_project_time`
--

LOCK TABLES `rise_project_time` WRITE;
/*!40000 ALTER TABLE `rise_project_time` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_project_time` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_projects`
--

DROP TABLE IF EXISTS `rise_projects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_projects` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `description` mediumtext DEFAULT NULL,
  `project_type` enum('client_project','internal_project') NOT NULL DEFAULT 'client_project',
  `start_date` date DEFAULT NULL,
  `deadline` date DEFAULT NULL,
  `client_id` int(11) NOT NULL,
  `created_date` date DEFAULT NULL,
  `created_by` int(11) NOT NULL DEFAULT 0,
  `status` enum('open','completed','hold','canceled') NOT NULL DEFAULT 'open',
  `status_id` int(11) NOT NULL DEFAULT 1,
  `labels` text DEFAULT NULL,
  `price` double NOT NULL DEFAULT 0,
  `starred_by` mediumtext NOT NULL,
  `estimate_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `proposal_id` int(11) DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `client_id` (`client_id`),
  KEY `status_id` (`status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_projects`
--

LOCK TABLES `rise_projects` WRITE;
/*!40000 ALTER TABLE `rise_projects` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_projects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_proposal_comments`
--

DROP TABLE IF EXISTS `rise_proposal_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_proposal_comments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `created_by` int(11) NOT NULL,
  `created_at` datetime NOT NULL,
  `description` mediumtext NOT NULL,
  `proposal_id` int(11) NOT NULL DEFAULT 0,
  `files` longtext DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_proposal_comments`
--

LOCK TABLES `rise_proposal_comments` WRITE;
/*!40000 ALTER TABLE `rise_proposal_comments` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_proposal_comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_proposal_items`
--

DROP TABLE IF EXISTS `rise_proposal_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_proposal_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `description` text DEFAULT NULL,
  `quantity` double NOT NULL,
  `unit_type` varchar(20) NOT NULL DEFAULT '',
  `rate` double NOT NULL,
  `total` double NOT NULL,
  `sort` int(11) NOT NULL DEFAULT 0,
  `proposal_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_proposal_items`
--

LOCK TABLES `rise_proposal_items` WRITE;
/*!40000 ALTER TABLE `rise_proposal_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_proposal_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_proposal_templates`
--

DROP TABLE IF EXISTS `rise_proposal_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_proposal_templates` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(50) NOT NULL,
  `template` mediumtext DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_proposal_templates`
--

LOCK TABLES `rise_proposal_templates` WRITE;
/*!40000 ALTER TABLE `rise_proposal_templates` DISABLE KEYS */;
INSERT INTO `rise_proposal_templates` VALUES (1,'Template 3.9','<p><br></p>\r\n<p><br></p>\r\n<p><br></p>\r\n<h1 style=\"text-align: center;\">Web Design Proposal</h1>\r\n<p style=\"text-align: center;\"><br></p>\r\n\r\n\r\n<p><img src=\"/assets/images/image_preview.png\" style=\"width: 100%;\"><br>\r\n</p>\r\n<p><br></p>\r\n<p style=\"text-align: justify;\">In response to the growing demands and opportunities within the industry, we propose to develop a comprehensive solution tailored to address key challenges and capitalize on emerging trends. Our proposal aims to deliver tangible value by leveraging our expertise, innovative approaches, and commitment to excellence.</p>\r\n<p style=\"text-align: justify;\"><br></p>\r\n<p><br></p>\r\n<h3 style=\"text-align: left;\">{PROPOSAL_ID}</h3>\r\n<p style=\"text-align: left;\">Issued on {PROPOSAL_DATE}. Please note: this proposal expires on {PROPOSAL_EXPIRY_DATE}.</p>\r\n<p style=\"text-align: left;\"><br></p>\r\n<p style=\"text-align: left;\">To:</p>\r\n<p style=\"text-align: left;\">{PROPOSAL_TO_INFO}</p>\r\n<p style=\"text-align: left;\"><br></p>\r\n<p style=\"text-align: left;\">Proposal from:&nbsp;</p>\r\n<p style=\"text-align: left;\">{COMPANY_INFO}</p>\r\n<p><br></p>\r\n<p><br></p>\r\n<h3>Our Best Offer</h3>\r\n<p>In consideration of your unique needs and aspirations, we are pleased to present our best offer, crafted with meticulous attention to detail and driven by a commitment to delivering exceptional value.</p>\r\n<p>{PROPOSAL_ITEMS}</p>\r\n<p><br></p>\r\n<h3><br></h3>\r\n<h3><br></h3>\r\n<h3>Our Objective</h3>\r\n<p>Our objective is to align seamlessly with your business goals, leveraging our expertise and resources to drive tangible results and foster long-term success. Through a collaborative partnership, we aim to understand your unique challenges, opportunities, and aspirations, enabling us to tailor our approach to meet your specific needs. By focusing on measurable outcomes, continuous improvement, and proactive communication, we are committed to exceeding your expectations and establishing a foundation for sustained growth and competitiveness in a dynamic business environment.</p>\r\n<p><img src=\"/assets/images/image_preview.png\" style=\"width: 100%;\"><br>\r\n</p>\r\n<p><br></p>\r\n<p><br></p>\r\n<p><br></p>\r\n<p><br></p>\r\n<p><br></p>\r\n<p><br></p>\r\n<h3>Our Portfolio</h3>\r\n<p>Some of our recent work here:</p>\r\n<table class=\"table table-bordered\">\r\n<tbody>\r\n<tr>\r\n<td>\r\n<p>\r\n<span class=\"timeline-images inline-block\"><img class=\"pasted-image\" src=\"/assets/images/image_preview.png\"></span><br>\r\n</p>\r\n</td>\r\n<td>\r\n<p>\r\n<span class=\"timeline-images inline-block\"><img class=\"pasted-image\" src=\"/assets/images/image_preview.png\"></span>\r\n</p>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td>\r\n<p>\r\n<span class=\"timeline-images inline-block\"><img class=\"pasted-image\" src=\"/assets/images/image_preview.png\"></span>\r\n</p>\r\n</td>\r\n<td>\r\n<p>\r\n<span class=\"timeline-images inline-block\"><img class=\"pasted-image\" src=\"/assets/images/image_preview.png\"></span>\r\n\r\n</p>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<p><br></p>\r\n<h3>Let’s Connect</h3>\r\n<p>We are excited about the chance to collaborate. Drop us a line at {COMPANY_EMAIL} or give us a call at {COMPANY_PHONE} — we would love to hear from you.</p>',0);
/*!40000 ALTER TABLE `rise_proposal_templates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_proposals`
--

DROP TABLE IF EXISTS `rise_proposals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_proposals` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `proposal_date` date NOT NULL,
  `valid_until` date NOT NULL,
  `note` mediumtext DEFAULT NULL,
  `last_email_sent_date` date DEFAULT NULL,
  `status` enum('draft','sent','accepted','declined') NOT NULL DEFAULT 'draft',
  `tax_id` int(11) NOT NULL DEFAULT 0,
  `tax_id2` int(11) NOT NULL DEFAULT 0,
  `discount_type` enum('before_tax','after_tax') NOT NULL,
  `discount_amount` double NOT NULL,
  `discount_amount_type` enum('percentage','fixed_amount') NOT NULL,
  `content` mediumtext NOT NULL,
  `public_key` varchar(10) NOT NULL,
  `accepted_by` int(11) NOT NULL DEFAULT 0,
  `created_by` int(11) NOT NULL DEFAULT 0,
  `total_views` int(11) NOT NULL DEFAULT 0,
  `last_preview_seen` datetime DEFAULT NULL,
  `meta_data` text NOT NULL,
  `company_id` int(11) NOT NULL DEFAULT 0,
  `project_id` int(11) DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_proposals`
--

LOCK TABLES `rise_proposals` WRITE;
/*!40000 ALTER TABLE `rise_proposals` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_proposals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_reminder_logs`
--

DROP TABLE IF EXISTS `rise_reminder_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_reminder_logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `context` varchar(255) NOT NULL,
  `context_id` int(11) NOT NULL,
  `reminder_event` varchar(255) DEFAULT NULL,
  `notification_status` enum('draft','completed') NOT NULL DEFAULT 'draft',
  `reminder_date` date DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `reminder_time` time DEFAULT NULL,
  `notify_to` mediumtext NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_reminder_logs`
--

LOCK TABLES `rise_reminder_logs` WRITE;
/*!40000 ALTER TABLE `rise_reminder_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_reminder_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_reminder_settings`
--

DROP TABLE IF EXISTS `rise_reminder_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_reminder_settings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(20) NOT NULL DEFAULT 'app',
  `context` text NOT NULL,
  `reminder_event` text NOT NULL,
  `reminder1` varchar(255) DEFAULT NULL,
  `reminder2` int(11) DEFAULT NULL,
  `reminder3` int(11) DEFAULT NULL,
  `reminder4` int(11) DEFAULT NULL,
  `reminder5` int(11) DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `user_id` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_reminder_settings`
--

LOCK TABLES `rise_reminder_settings` WRITE;
/*!40000 ALTER TABLE `rise_reminder_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_reminder_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_roles`
--

DROP TABLE IF EXISTS `rise_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_roles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `permissions` mediumtext DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_roles`
--

LOCK TABLES `rise_roles` WRITE;
/*!40000 ALTER TABLE `rise_roles` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_settings`
--

DROP TABLE IF EXISTS `rise_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_settings` (
  `setting_name` varchar(100) NOT NULL,
  `setting_value` mediumtext NOT NULL,
  `type` varchar(20) NOT NULL DEFAULT 'app',
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  UNIQUE KEY `setting_name` (`setting_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_settings`
--

LOCK TABLES `rise_settings` WRITE;
/*!40000 ALTER TABLE `rise_settings` DISABLE KEYS */;
INSERT INTO `rise_settings` VALUES ('accepted_file_formats','jpg,jpeg,png,doc,xlsx,txt,pdf,zip,webm','app',0),('allowed_ip_addresses','','app',0),('app_title','Green Consultoria','app',0),('app_verification_key','B6EC8KXGYQYLVVFA326B6494F81290E079FBUYATGP8A8F3','app',0),('contract_color','#000000','app',0),('currency_symbol','$','app',0),('date_format','Y-m-d','app',0),('decimal_separator','.','app',0),('default_contract_template','1','app',0),('default_currency','USD','app',0),('default_due_date_after_billing_date','14','app',0),('default_left_menu','a:49:{i:0;a:1:{s:4:\"name\";s:14:\"booking_series\";}i:1;a:1:{s:4:\"name\";s:13:\"court_rentals\";}i:2;a:1:{s:4:\"name\";s:8:\"bookings\";}i:3;a:1:{s:4:\"name\";s:12:\"Grupo Donato\";}i:4;a:1:{s:4:\"name\";s:6:\"people\";}i:5;a:1:{s:4:\"name\";s:7:\"catalog\";}i:6;a:1:{s:4:\"name\";s:9:\"resources\";}i:7;a:1:{s:4:\"name\";s:8:\"calendar\";}i:8;a:1:{s:4:\"name\";s:7:\"pricing\";}i:9;a:1:{s:4:\"name\";s:17:\"customer_accounts\";}i:10;a:1:{s:4:\"name\";s:15:\"Clientes / Capa\";}i:11;a:1:{s:4:\"name\";s:10:\"Cotações\";}i:12;a:1:{s:4:\"name\";s:13:\"Tráfego Pago\";}i:13;a:1:{s:4:\"name\";s:9:\"Dashboard\";}i:14;a:1:{s:4:\"name\";s:5:\"Leads\";}i:15;a:1:{s:4:\"name\";s:5:\"Funil\";}i:16;a:1:{s:4:\"name\";s:10:\"Cotações\";}i:17;a:1:{s:4:\"name\";s:10:\"Comissões\";}i:18;a:1:{s:4:\"name\";s:10:\"Comissões\";}i:19;a:1:{s:4:\"name\";s:6:\"Vendas\";}i:20;a:1:{s:4:\"name\";s:10:\"Cotações\";}i:21;a:1:{s:4:\"name\";s:10:\"Comissões\";}i:22;a:1:{s:4:\"name\";s:9:\"Reajustes\";}i:23;a:1:{s:4:\"name\";s:15:\"Dados Pendentes\";}i:24;a:1:{s:4:\"name\";s:15:\"Configurações\";}i:25;a:1:{s:4:\"name\";s:6:\"Ativos\";}i:26;a:1:{s:4:\"name\";s:10:\"Cancelados\";}i:27;a:1:{s:4:\"name\";s:11:\"Concluídos\";}i:28;a:1:{s:4:\"name\";s:13:\"Responsáveis\";}i:29;a:1:{s:4:\"name\";s:9:\"Presença\";}i:30;a:1:{s:4:\"name\";s:10:\"Pagamentos\";}i:31;a:1:{s:4:\"name\";s:14:\"Inadimplência\";}i:32;a:1:{s:4:\"name\";s:6:\"Custos\";}i:33;a:1:{s:4:\"name\";s:9:\"Materiais\";}i:34;a:1:{s:4:\"name\";s:10:\"Captação\";}i:35;a:1:{s:4:\"name\";s:9:\"Mensagens\";}i:36;a:1:{s:4:\"name\";s:8:\"Unidades\";}i:37;a:1:{s:4:\"name\";s:8:\"messages\";}i:38;a:1:{s:4:\"name\";s:5:\"notes\";}i:39;a:1:{s:4:\"name\";s:4:\"team\";}i:40;a:2:{s:4:\"name\";s:12:\"team_members\";s:11:\"is_sub_menu\";s:1:\"1\";}i:41;a:2:{s:4:\"name\";s:10:\"attendance\";s:11:\"is_sub_menu\";s:1:\"1\";}i:42;a:2:{s:4:\"name\";s:6:\"leaves\";s:11:\"is_sub_menu\";s:1:\"1\";}i:43;a:2:{s:4:\"name\";s:8:\"timeline\";s:11:\"is_sub_menu\";s:1:\"1\";}i:44;a:2:{s:4:\"name\";s:13:\"announcements\";s:11:\"is_sub_menu\";s:1:\"1\";}i:45;a:2:{s:4:\"name\";s:4:\"help\";s:11:\"is_sub_menu\";s:1:\"1\";}i:46;a:1:{s:4:\"name\";s:5:\"files\";}i:47;a:1:{s:4:\"name\";s:8:\"settings\";}i:48;a:1:{s:4:\"name\";s:8:\"projects\";}}','app',0),('default_permissions_for_non_primary_contact','projects','app',0),('default_proposal_template','1','app',0),('default_theme_color','F2F2F2','app',0),('email_sent_from_address','admin@localhost.test','app',0),('email_sent_from_name','Tiago','app',0),('enable_audio_recording','1','app',0),('estimate_color','#000000','app',0),('favicon','a:1:{s:9:\"file_name\";s:30:\"_file6a340ebf396e6-favicon.png\";}','app',0),('filter_bar','','app',0),('first_day_of_week','0','app',0),('hide_chat_icon','yes','app',0),('invoice_color','#000000','app',0),('invoice_item_list_background','#f4f4f4','app',0),('invoice_logo','default-invoice-logo.png','app',0),('invoice_number_format','{SERIAL}','app',0),('invoice_prefix','INVOICE #','app',0),('item_purchase_code','67ae0233-5b3a-4bd8-9e79-52a371122eab','app',0),('landing_page','','app',0),('module_announcement','1','app',0),('module_attendance','1','app',0),('module_chat','1','app',0),('module_contract','1','app',0),('module_estimate','1','app',0),('module_estimate_request','1','app',0),('module_event','1','app',0),('module_expense','1','app',0),('module_file_manager','1','app',0),('module_gantt','1','app',0),('module_help','1','app',0),('module_invoice','1','app',0),('module_knowledge_base','1','app',0),('module_lead','1','app',0),('module_leave','1','app',0),('module_message','1','app',0),('module_note','1','app',0),('module_order','1','app',0),('module_project_timesheet','1','app',0),('module_proposal','1','app',0),('module_reminder','1','app',0),('module_subscription','1','app',0),('module_ticket','1','app',0),('module_timeline','1','app',0),('module_todo','1','app',0),('order_color','#000000','app',0),('phone_input_default_country','br','app',0),('plugins','a:1:{s:19:\"grupo_donato_gestao\";s:9:\"activated\";}','app',0),('proposal_color','#000000','app',0),('pwa_icon','a:1:{s:9:\"file_name\";s:31:\"_file6a340e898d385-pwa_icon.png\";}','app',0),('pwa_theme_color','#006611','app',0),('rows_per_page','50','app',0),('scrollbar','native','app',0),('show_background_image_in_signin_page','yes','app',0),('show_logo_in_signin_page','yes','app',0),('show_the_status_checkbox_in_tasks_list','1','app',0),('show_theme_color_changer','yes','app',0),('signin_page_background','a:4:{s:9:\"file_name\";s:71:\"system_file6a29c8bca8c41-ChatGPT-Image-10-de-jun.-de-2026,-17_26_07.png\";s:9:\"file_size\";s:7:\"1440293\";s:7:\"file_id\";N;s:12:\"service_type\";N;}','app',0),('site_logo','a:1:{s:9:\"file_name\";s:32:\"_file6a295eef98e75-site-logo.png\";}','app',0),('task_point_range','5','app',0),('time_format','small','app',0),('timezone','UTC','app',0),('user_1_dashboard','','user',0);
/*!40000 ALTER TABLE `rise_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_siamesa_alunos`
--

DROP TABLE IF EXISTS `rise_siamesa_alunos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_siamesa_alunos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `matricula` varchar(50) DEFAULT NULL,
  `unidade_id` int(11) NOT NULL,
  `responsavel_id` int(11) NOT NULL,
  `nome_aluno` varchar(255) NOT NULL,
  `nascimento_aluno` date DEFAULT NULL,
  `rg_aluno` varchar(50) DEFAULT NULL,
  `cpf_aluno` varchar(20) DEFAULT NULL,
  `turma` varchar(50) DEFAULT NULL,
  `curso_nome` varchar(255) DEFAULT NULL,
  `num_parcelas` int(11) DEFAULT 12,
  `quer_camisa` tinyint(1) DEFAULT 0,
  `tamanho_camisa` varchar(10) DEFAULT NULL,
  `tamanho_camiseta` varchar(10) DEFAULT NULL,
  `valor_mensalidade` decimal(10,2) DEFAULT 237.00,
  `valor_inscricao` decimal(10,2) DEFAULT 100.00,
  `data_inscricao` date DEFAULT NULL,
  `valor_mensal` decimal(10,2) DEFAULT 237.00,
  `data_primeira_parcela` date DEFAULT NULL,
  `data_matricula` date DEFAULT NULL,
  `data_inicio` date DEFAULT NULL,
  `matricula_efetuada` tinyint(1) DEFAULT 0,
  `uniforme_efetuado` tinyint(1) DEFAULT 0,
  `material_efetuado` tinyint(1) DEFAULT 0,
  `melhor_horario_ligacao` varchar(20) DEFAULT NULL,
  `cidade_assinatura` varchar(255) DEFAULT NULL,
  `estado_assinatura` varchar(2) DEFAULT NULL,
  `dia_assinatura` varchar(20) DEFAULT NULL,
  `mes_assinatura` varchar(50) DEFAULT NULL,
  `ano_assinatura` varchar(4) DEFAULT NULL,
  `assinatura_contratada` varchar(255) DEFAULT NULL,
  `assinatura_contratante` varchar(255) DEFAULT NULL,
  `li_ciente` tinyint(1) DEFAULT 0,
  `status` enum('Ativo','Cancelado','Inativo','Pendente','Inadimplente','Concluido') DEFAULT 'Ativo',
  `telefone_1` varchar(20) DEFAULT NULL,
  `telefone_2` varchar(20) DEFAULT NULL,
  `camiseta` varchar(50) DEFAULT NULL,
  `camiseta_status` varchar(50) DEFAULT NULL,
  `camiseta_data` date DEFAULT NULL,
  `material_01` varchar(50) DEFAULT NULL,
  `material_01_status` varchar(50) DEFAULT NULL,
  `material_01_data` date DEFAULT NULL,
  `material_02` varchar(50) DEFAULT NULL,
  `material_02_status` varchar(50) DEFAULT NULL,
  `material_02_data` date DEFAULT NULL,
  `materiais_observacao` text DEFAULT NULL,
  `horario` varchar(50) DEFAULT NULL,
  `pelotao` varchar(100) DEFAULT NULL,
  `data_cancelamento` date DEFAULT NULL,
  `motivo_cancelamento` varchar(255) DEFAULT NULL,
  `observacao_cancelamento` text DEFAULT NULL,
  `cancelado_por` int(11) DEFAULT NULL,
  `deleted` tinyint(1) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_unidade` (`unidade_id`),
  KEY `idx_responsavel` (`responsavel_id`),
  KEY `idx_matricula` (`matricula`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_siamesa_alunos`
--

LOCK TABLES `rise_siamesa_alunos` WRITE;
/*!40000 ALTER TABLE `rise_siamesa_alunos` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_siamesa_alunos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_siamesa_cobrancas`
--

DROP TABLE IF EXISTS `rise_siamesa_cobrancas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_siamesa_cobrancas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `aluno_id` int(11) NOT NULL,
  `responsavel_id` int(11) DEFAULT NULL,
  `unit_id` int(11) DEFAULT NULL,
  `vencimento` date NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `competencia` varchar(20) DEFAULT NULL,
  `mes_referencia` tinyint(2) DEFAULT NULL,
  `ano_referencia` smallint(4) DEFAULT NULL,
  `descricao` varchar(255) DEFAULT NULL,
  `status` enum('Pendente','Pago','Cancelado','Isento','Sem registro','Vencido') DEFAULT 'Pendente',
  `tipo` varchar(50) DEFAULT 'Mensalidade',
  `data_pagamento` datetime DEFAULT NULL,
  `forma_pagamento` varchar(50) DEFAULT NULL,
  `observacao` text DEFAULT NULL,
  `origem_importacao` varchar(100) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_aluno` (`aluno_id`),
  KEY `idx_unit` (`unit_id`),
  KEY `idx_competencia` (`competencia`),
  KEY `idx_vencimento` (`vencimento`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_siamesa_cobrancas`
--

LOCK TABLES `rise_siamesa_cobrancas` WRITE;
/*!40000 ALTER TABLE `rise_siamesa_cobrancas` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_siamesa_cobrancas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_siamesa_comprovantes`
--

DROP TABLE IF EXISTS `rise_siamesa_comprovantes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_siamesa_comprovantes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero_comprovante` varchar(50) DEFAULT NULL,
  `data_emissao` date DEFAULT NULL,
  `responsavel_id` int(11) NOT NULL,
  `responsavel_nome` varchar(255) DEFAULT NULL,
  `responsavel_cpf` varchar(20) DEFAULT NULL,
  `aluno_id` int(11) NOT NULL,
  `aluno_nome` varchar(255) DEFAULT NULL,
  `aluno_nome_adicional` varchar(255) DEFAULT NULL,
  `mensalidade_numero` tinyint(4) DEFAULT NULL,
  `valor` decimal(10,2) NOT NULL,
  `forma_pagamento` enum('BOLETO','CRÉDITO','DÉBITO','PIX') DEFAULT NULL,
  `conferido_por` varchar(255) DEFAULT NULL,
  `data_conferencia` date DEFAULT NULL,
  `cobranca_id` int(11) DEFAULT NULL,
  `arquivo_path` varchar(500) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_responsavel` (`responsavel_id`),
  KEY `idx_aluno` (`aluno_id`),
  KEY `idx_cobranca` (`cobranca_id`),
  KEY `idx_numero` (`numero_comprovante`),
  KEY `idx_data_emissao` (`data_emissao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_siamesa_comprovantes`
--

LOCK TABLES `rise_siamesa_comprovantes` WRITE;
/*!40000 ALTER TABLE `rise_siamesa_comprovantes` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_siamesa_comprovantes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_siamesa_custos_unidade`
--

DROP TABLE IF EXISTS `rise_siamesa_custos_unidade`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_siamesa_custos_unidade` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `unit_id` int(11) NOT NULL,
  `descricao` varchar(255) NOT NULL,
  `categoria` varchar(100) DEFAULT 'Operacional',
  `valor` decimal(12,2) NOT NULL DEFAULT 0.00,
  `data_custo` date NOT NULL,
  `mes_referencia` tinyint(2) DEFAULT NULL,
  `ano_referencia` smallint(4) DEFAULT NULL,
  `status` enum('Previsto','Pago','Cancelado') DEFAULT 'Pago',
  `forma_pagamento` varchar(100) DEFAULT NULL,
  `observacao` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_unit` (`unit_id`),
  KEY `idx_categoria` (`categoria`),
  KEY `idx_status` (`status`),
  KEY `idx_data_custo` (`data_custo`),
  KEY `idx_referencia` (`mes_referencia`,`ano_referencia`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_siamesa_custos_unidade`
--

LOCK TABLES `rise_siamesa_custos_unidade` WRITE;
/*!40000 ALTER TABLE `rise_siamesa_custos_unidade` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_siamesa_custos_unidade` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_siamesa_leads_palestra`
--

DROP TABLE IF EXISTS `rise_siamesa_leads_palestra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_siamesa_leads_palestra` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `unit_id` int(11) NOT NULL,
  `responsavel_nome` varchar(255) DEFAULT NULL,
  `aluno_nome` varchar(255) DEFAULT NULL,
  `telefone` varchar(40) DEFAULT NULL,
  `telefone_normalizado` varchar(20) DEFAULT NULL,
  `status` enum('compareceu_palestra','matriculado','nao_matriculado','em_negociacao','perdido','sem_status') DEFAULT 'sem_status',
  `compareceu_palestra` tinyint(1) DEFAULT 1,
  `aluno_id` int(11) DEFAULT NULL,
  `responsavel_id` int(11) DEFAULT NULL,
  `origem` varchar(100) DEFAULT NULL,
  `observacao` text DEFAULT NULL,
  `data_evento` date DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_unit` (`unit_id`),
  KEY `idx_status` (`status`),
  KEY `idx_telefone` (`telefone_normalizado`),
  KEY `idx_aluno` (`aluno_id`),
  KEY `idx_responsavel` (`responsavel_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_siamesa_leads_palestra`
--

LOCK TABLES `rise_siamesa_leads_palestra` WRITE;
/*!40000 ALTER TABLE `rise_siamesa_leads_palestra` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_siamesa_leads_palestra` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_siamesa_person_unit_access`
--

DROP TABLE IF EXISTS `rise_siamesa_person_unit_access`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_siamesa_person_unit_access` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `unit_id` int(11) NOT NULL,
  `role` enum('owner','director','manager','staff','viewer') DEFAULT 'viewer',
  `can_view_finance` tinyint(1) DEFAULT 0,
  `can_manage_finance` tinyint(1) DEFAULT 0,
  `can_view_students` tinyint(1) DEFAULT 1,
  `can_manage_students` tinyint(1) DEFAULT 0,
  `can_view_leads` tinyint(1) DEFAULT 0,
  `can_manage_leads` tinyint(1) DEFAULT 0,
  `can_view_templates` tinyint(1) DEFAULT 0,
  `can_manage_templates` tinyint(1) DEFAULT 0,
  `can_view_messages` tinyint(1) DEFAULT 0,
  `can_manage_messages` tinyint(1) DEFAULT 0,
  `can_import_data` tinyint(1) DEFAULT 0,
  `can_export_reports` tinyint(1) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_user_unit` (`user_id`,`unit_id`),
  KEY `idx_unit` (`unit_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_siamesa_person_unit_access`
--

LOCK TABLES `rise_siamesa_person_unit_access` WRITE;
/*!40000 ALTER TABLE `rise_siamesa_person_unit_access` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_siamesa_person_unit_access` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_siamesa_presenca`
--

DROP TABLE IF EXISTS `rise_siamesa_presenca`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_siamesa_presenca` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `aluno_id` int(11) NOT NULL,
  `data_aula` date NOT NULL,
  `status` tinyint(1) DEFAULT 0,
  `status_tipo` enum('presente','falta','feriado','aula_cancelada','sem_registro') DEFAULT 'sem_registro',
  `turma` varchar(50) DEFAULT NULL,
  `observacao` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_aluno_data` (`aluno_id`,`data_aula`),
  KEY `idx_aluno` (`aluno_id`),
  KEY `idx_data` (`data_aula`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_siamesa_presenca`
--

LOCK TABLES `rise_siamesa_presenca` WRITE;
/*!40000 ALTER TABLE `rise_siamesa_presenca` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_siamesa_presenca` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_siamesa_responsaveis`
--

DROP TABLE IF EXISTS `rise_siamesa_responsaveis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_siamesa_responsaveis` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) NOT NULL,
  `nascimento` date DEFAULT NULL,
  `rg` varchar(50) DEFAULT NULL,
  `cpf` varchar(20) DEFAULT NULL,
  `whats` varchar(20) DEFAULT NULL,
  `celular` varchar(20) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `endereco` varchar(500) DEFAULT NULL,
  `numero` varchar(20) DEFAULT NULL,
  `complemento` varchar(255) DEFAULT NULL,
  `bairro` varchar(255) DEFAULT NULL,
  `cep` varchar(20) DEFAULT NULL,
  `cidade` varchar(255) DEFAULT NULL,
  `recado` varchar(20) DEFAULT NULL,
  `status` enum('Ativo','Inativo') DEFAULT 'Ativo',
  `deleted` tinyint(1) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_cpf` (`cpf`),
  KEY `idx_whats` (`whats`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_siamesa_responsaveis`
--

LOCK TABLES `rise_siamesa_responsaveis` WRITE;
/*!40000 ALTER TABLE `rise_siamesa_responsaveis` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_siamesa_responsaveis` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_siamesa_unidades`
--

DROP TABLE IF EXISTS `rise_siamesa_unidades`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_siamesa_unidades` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `slug` varchar(120) DEFAULT NULL,
  `is_default` tinyint(1) DEFAULT 0,
  `nome_unidade` varchar(255) NOT NULL,
  `cidade` varchar(255) NOT NULL,
  `endereco` varchar(500) DEFAULT NULL,
  `status` enum('Ativo','Inativo') DEFAULT 'Ativo',
  `deleted` tinyint(1) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_slug` (`slug`),
  KEY `idx_default` (`is_default`),
  KEY `idx_status` (`status`),
  KEY `idx_cidade` (`cidade`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_siamesa_unidades`
--

LOCK TABLES `rise_siamesa_unidades` WRITE;
/*!40000 ALTER TABLE `rise_siamesa_unidades` DISABLE KEYS */;
INSERT INTO `rise_siamesa_unidades` VALUES (1,'sao_bernardo_do_campo',1,'Sao Bernardo do Campo','Sao Bernardo do Campo',NULL,'Ativo',0,'2026-06-08 11:43:10','2026-06-08 11:43:10');
/*!40000 ALTER TABLE `rise_siamesa_unidades` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_social_links`
--

DROP TABLE IF EXISTS `rise_social_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_social_links` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `facebook` text DEFAULT NULL,
  `twitter` text DEFAULT NULL,
  `linkedin` text DEFAULT NULL,
  `googleplus` text DEFAULT NULL,
  `digg` text DEFAULT NULL,
  `youtube` text DEFAULT NULL,
  `pinterest` text DEFAULT NULL,
  `instagram` text DEFAULT NULL,
  `github` text DEFAULT NULL,
  `tumblr` text DEFAULT NULL,
  `vine` text DEFAULT NULL,
  `whatsapp` text DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_social_links`
--

LOCK TABLES `rise_social_links` WRITE;
/*!40000 ALTER TABLE `rise_social_links` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_social_links` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_stripe_ipn`
--

DROP TABLE IF EXISTS `rise_stripe_ipn`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_stripe_ipn` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `session_id` text NOT NULL,
  `verification_code` text NOT NULL,
  `payment_verification_code` text NOT NULL,
  `invoice_id` int(11) NOT NULL,
  `contact_user_id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `payment_method_id` int(11) NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `setup_intent` text NOT NULL,
  `subscription_id` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_stripe_ipn`
--

LOCK TABLES `rise_stripe_ipn` WRITE;
/*!40000 ALTER TABLE `rise_stripe_ipn` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_stripe_ipn` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_subscription_items`
--

DROP TABLE IF EXISTS `rise_subscription_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_subscription_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `description` text DEFAULT NULL,
  `quantity` double NOT NULL,
  `unit_type` varchar(20) NOT NULL DEFAULT '',
  `rate` double NOT NULL,
  `total` double NOT NULL,
  `sort` int(11) NOT NULL DEFAULT 0,
  `subscription_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_subscription_items`
--

LOCK TABLES `rise_subscription_items` WRITE;
/*!40000 ALTER TABLE `rise_subscription_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_subscription_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_subscriptions`
--

DROP TABLE IF EXISTS `rise_subscriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_subscriptions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `client_id` int(11) NOT NULL,
  `bill_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `note` mediumtext DEFAULT NULL,
  `labels` text NOT NULL,
  `status` enum('draft','pending','active','cancelled') NOT NULL DEFAULT 'draft',
  `payment_status` enum('success','failed') NOT NULL DEFAULT 'success',
  `tax_id` int(11) NOT NULL DEFAULT 0,
  `tax_id2` int(11) NOT NULL DEFAULT 0,
  `repeat_every` int(11) NOT NULL DEFAULT 1,
  `repeat_type` enum('days','weeks','months','years') DEFAULT NULL,
  `no_of_cycles` int(11) NOT NULL DEFAULT 0,
  `next_recurring_date` date DEFAULT NULL,
  `no_of_cycles_completed` int(11) NOT NULL DEFAULT 0,
  `cancelled_at` datetime DEFAULT NULL,
  `cancelled_by` int(11) NOT NULL,
  `files` mediumtext NOT NULL,
  `company_id` int(11) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `type` enum('app','stripe') NOT NULL DEFAULT 'app',
  `stripe_subscription_id` text NOT NULL,
  `stripe_product_id` text NOT NULL,
  `stripe_product_price_id` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_subscriptions`
--

LOCK TABLES `rise_subscriptions` WRITE;
/*!40000 ALTER TABLE `rise_subscriptions` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_subscriptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_task_priority`
--

DROP TABLE IF EXISTS `rise_task_priority`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_task_priority` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `icon` varchar(20) NOT NULL,
  `color` varchar(7) NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_task_priority`
--

LOCK TABLES `rise_task_priority` WRITE;
/*!40000 ALTER TABLE `rise_task_priority` DISABLE KEYS */;
INSERT INTO `rise_task_priority` VALUES (1,'Minor','arrow-down','#aab7b7',0),(2,'Major','arrow-up','#e18a00',0),(3,'Critical ','alert-circle','#ad159e',0),(4,'Blocker ','alert-octagon','#e74c3c',0);
/*!40000 ALTER TABLE `rise_task_priority` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_task_status`
--

DROP TABLE IF EXISTS `rise_task_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_task_status` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `key_name` varchar(100) NOT NULL,
  `color` varchar(7) NOT NULL,
  `sort` int(11) NOT NULL,
  `hide_from_kanban` tinyint(1) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `hide_from_non_project_related_tasks` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_task_status`
--

LOCK TABLES `rise_task_status` WRITE;
/*!40000 ALTER TABLE `rise_task_status` DISABLE KEYS */;
INSERT INTO `rise_task_status` VALUES (1,'To Do','to_do','#F9A52D',0,0,0,0),(2,'In progress','in_progress','#1672B9',1,0,0,0),(3,'Done','done','#00B393',2,0,0,0);
/*!40000 ALTER TABLE `rise_task_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_tasks`
--

DROP TABLE IF EXISTS `rise_tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_tasks` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `description` mediumtext DEFAULT NULL,
  `project_id` int(11) NOT NULL,
  `milestone_id` int(11) NOT NULL DEFAULT 0,
  `assigned_to` int(11) NOT NULL,
  `deadline` datetime DEFAULT NULL,
  `labels` text DEFAULT NULL,
  `points` tinyint(4) NOT NULL DEFAULT 1,
  `status` enum('to_do','in_progress','done') NOT NULL DEFAULT 'to_do',
  `status_id` int(11) NOT NULL,
  `priority_id` int(11) NOT NULL,
  `start_date` datetime DEFAULT NULL,
  `collaborators` text NOT NULL,
  `sort` double NOT NULL DEFAULT 0,
  `recurring` tinyint(1) NOT NULL DEFAULT 0,
  `repeat_every` int(11) NOT NULL DEFAULT 0,
  `repeat_type` enum('days','weeks','months','years') DEFAULT NULL,
  `no_of_cycles` int(11) NOT NULL DEFAULT 0,
  `recurring_task_id` int(11) NOT NULL DEFAULT 0,
  `no_of_cycles_completed` int(11) NOT NULL DEFAULT 0,
  `created_date` date DEFAULT NULL,
  `blocking` text NOT NULL,
  `blocked_by` text NOT NULL,
  `parent_task_id` int(11) NOT NULL,
  `next_recurring_date` date DEFAULT NULL,
  `reminder_date` date DEFAULT NULL,
  `ticket_id` int(11) NOT NULL,
  `status_changed_at` datetime DEFAULT NULL,
  `deleted` tinyint(4) NOT NULL DEFAULT 0,
  `expense_id` int(11) NOT NULL DEFAULT 0,
  `subscription_id` int(11) NOT NULL DEFAULT 0,
  `proposal_id` int(11) NOT NULL DEFAULT 0,
  `contract_id` int(11) NOT NULL DEFAULT 0,
  `order_id` int(11) NOT NULL DEFAULT 0,
  `estimate_id` int(11) NOT NULL DEFAULT 0,
  `invoice_id` int(11) NOT NULL DEFAULT 0,
  `lead_id` int(11) NOT NULL DEFAULT 0,
  `client_id` int(11) NOT NULL DEFAULT 0,
  `context` enum('project','client','lead','invoice','estimate','order','contract','proposal','subscription','ticket','expense','general') NOT NULL DEFAULT 'general',
  `created_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `status_id` (`status_id`),
  KEY `priority_id` (`priority_id`),
  KEY `sort` (`sort`),
  KEY `project_id` (`project_id`),
  KEY `milestone_id` (`milestone_id`),
  KEY `assigned_to` (`assigned_to`),
  KEY `ticket_id` (`ticket_id`),
  KEY `client_id` (`client_id`),
  KEY `invoice_id` (`invoice_id`),
  KEY `estimate_id` (`estimate_id`),
  KEY `order_id` (`order_id`),
  KEY `contract_id` (`contract_id`),
  KEY `proposal_id` (`proposal_id`),
  KEY `subscription_id` (`subscription_id`),
  KEY `expense_id` (`expense_id`),
  KEY `lead_id` (`lead_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_tasks`
--

LOCK TABLES `rise_tasks` WRITE;
/*!40000 ALTER TABLE `rise_tasks` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_tasks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_taxes`
--

DROP TABLE IF EXISTS `rise_taxes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_taxes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` tinytext NOT NULL,
  `percentage` double NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `stripe_tax_id` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_taxes`
--

LOCK TABLES `rise_taxes` WRITE;
/*!40000 ALTER TABLE `rise_taxes` DISABLE KEYS */;
INSERT INTO `rise_taxes` VALUES (1,'Tax (10%)',10,0,'');
/*!40000 ALTER TABLE `rise_taxes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_team`
--

DROP TABLE IF EXISTS `rise_team`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_team` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `members` mediumtext NOT NULL,
  `deleted` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_team`
--

LOCK TABLES `rise_team` WRITE;
/*!40000 ALTER TABLE `rise_team` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_team` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_team_member_job_info`
--

DROP TABLE IF EXISTS `rise_team_member_job_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_team_member_job_info` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `date_of_hire` date DEFAULT NULL,
  `deleted` int(11) NOT NULL DEFAULT 0,
  `salary` double NOT NULL DEFAULT 0,
  `salary_term` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_team_member_job_info`
--

LOCK TABLES `rise_team_member_job_info` WRITE;
/*!40000 ALTER TABLE `rise_team_member_job_info` DISABLE KEYS */;
INSERT INTO `rise_team_member_job_info` VALUES (1,2,'0000-00-00',0,0,'');
/*!40000 ALTER TABLE `rise_team_member_job_info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_ticket_comments`
--

DROP TABLE IF EXISTS `rise_ticket_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_ticket_comments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `created_by` int(11) NOT NULL,
  `created_at` datetime NOT NULL,
  `description` mediumtext NOT NULL,
  `ticket_id` int(11) NOT NULL,
  `files` longtext DEFAULT NULL,
  `is_note` tinyint(1) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_ticket_comments`
--

LOCK TABLES `rise_ticket_comments` WRITE;
/*!40000 ALTER TABLE `rise_ticket_comments` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_ticket_comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_ticket_templates`
--

DROP TABLE IF EXISTS `rise_ticket_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_ticket_templates` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `description` mediumtext NOT NULL,
  `ticket_type_id` int(11) NOT NULL,
  `private` mediumtext NOT NULL,
  `created_by` int(11) NOT NULL,
  `created_at` datetime NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_ticket_templates`
--

LOCK TABLES `rise_ticket_templates` WRITE;
/*!40000 ALTER TABLE `rise_ticket_templates` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_ticket_templates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_ticket_types`
--

DROP TABLE IF EXISTS `rise_ticket_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_ticket_types` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_ticket_types`
--

LOCK TABLES `rise_ticket_types` WRITE;
/*!40000 ALTER TABLE `rise_ticket_types` DISABLE KEYS */;
INSERT INTO `rise_ticket_types` VALUES (1,'General Support',0);
/*!40000 ALTER TABLE `rise_ticket_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_tickets`
--

DROP TABLE IF EXISTS `rise_tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_tickets` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL DEFAULT 0,
  `ticket_type_id` int(11) NOT NULL,
  `title` text NOT NULL,
  `created_by` int(11) NOT NULL,
  `requested_by` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL,
  `status` enum('new','client_replied','open','closed') NOT NULL DEFAULT 'new',
  `last_activity_at` datetime DEFAULT NULL,
  `assigned_to` int(11) NOT NULL DEFAULT 0,
  `creator_name` varchar(100) NOT NULL,
  `creator_email` varchar(255) NOT NULL,
  `labels` text DEFAULT NULL,
  `task_id` int(11) NOT NULL,
  `closed_at` datetime NOT NULL,
  `merged_with_ticket_id` int(11) NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `cc_contacts_and_emails` text DEFAULT NULL,
  `client_last_activity_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `client_id` (`client_id`),
  KEY `ticket_type_id` (`ticket_type_id`),
  KEY `assigned_to` (`assigned_to`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_tickets`
--

LOCK TABLES `rise_tickets` WRITE;
/*!40000 ALTER TABLE `rise_tickets` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_tickets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_to_do`
--

DROP TABLE IF EXISTS `rise_to_do`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_to_do` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `created_by` int(11) NOT NULL,
  `created_at` datetime NOT NULL,
  `title` text NOT NULL,
  `description` mediumtext DEFAULT NULL,
  `labels` text DEFAULT NULL,
  `status` enum('to_do','done') NOT NULL DEFAULT 'to_do',
  `start_date` date DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `files` mediumtext NOT NULL,
  `sort` double NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `created_by` (`created_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_to_do`
--

LOCK TABLES `rise_to_do` WRITE;
/*!40000 ALTER TABLE `rise_to_do` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_to_do` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_users`
--

DROP TABLE IF EXISTS `rise_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `user_type` enum('staff','client','lead') NOT NULL DEFAULT 'client',
  `is_admin` tinyint(1) NOT NULL DEFAULT 0,
  `role_id` int(11) NOT NULL DEFAULT 0,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `image` text DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `message_checked_at` datetime DEFAULT NULL,
  `client_id` int(11) NOT NULL DEFAULT 0,
  `notification_checked_at` datetime DEFAULT NULL,
  `is_primary_contact` tinyint(1) NOT NULL DEFAULT 0,
  `job_title` varchar(100) NOT NULL DEFAULT 'Untitled',
  `disable_login` tinyint(1) NOT NULL DEFAULT 0,
  `note` mediumtext DEFAULT NULL,
  `address` text DEFAULT NULL,
  `alternative_address` text DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `alternative_phone` varchar(20) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `ssn` varchar(20) DEFAULT NULL,
  `gender` enum('male','female','other') DEFAULT NULL,
  `sticky_note` mediumtext DEFAULT NULL,
  `skype` text DEFAULT NULL,
  `language` varchar(50) NOT NULL,
  `enable_web_notification` tinyint(1) NOT NULL DEFAULT 1,
  `enable_email_notification` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT NULL,
  `last_online` datetime DEFAULT NULL,
  `requested_account_removal` tinyint(1) NOT NULL DEFAULT 0,
  `client_permissions` text DEFAULT NULL,
  `deleted` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `user_type` (`user_type`),
  KEY `email` (`email`),
  KEY `client_id` (`client_id`),
  KEY `deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_users`
--

LOCK TABLES `rise_users` WRITE;
/*!40000 ALTER TABLE `rise_users` DISABLE KEYS */;
INSERT INTO `rise_users` VALUES (1,'Tiago','Admin','staff',1,0,'tiagowillyfrank080103@gmail.com','$2y$10$JcWgPU6dbrxtJvjWLamYoO8dM/kGhYTjtT4X9xepqKMeGNo8Bx4QW',NULL,'active','2026-06-10 16:26:45',0,NULL,0,'Admin',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'male',NULL,NULL,'portuguese',1,1,'0000-00-00 00:00:00','2026-06-19 20:25:38',0,NULL,0),(2,'Tiago','Frank','staff',0,0,'tiagowilly2003@gmail.com','$2y$10$TPJhw3pKsBjwiyBF0613rOwBqFJLgnL2G7qS6cK3qBC609FKasHqK',NULL,'active',NULL,0,NULL,0,'Suporte Geral',0,NULL,'Rua Gustavo Garcia\r\n16',NULL,'+5511963998061',NULL,NULL,NULL,'male',NULL,NULL,'',1,1,'2026-06-11 13:42:46',NULL,0,NULL,1);
/*!40000 ALTER TABLE `rise_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rise_verification`
--

DROP TABLE IF EXISTS `rise_verification`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rise_verification` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `type` enum('invoice_payment','reset_password','verify_email','invitation') NOT NULL,
  `code` varchar(10) NOT NULL,
  `params` text NOT NULL,
  `deleted` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rise_verification`
--

LOCK TABLES `rise_verification` WRITE;
/*!40000 ALTER TABLE `rise_verification` DISABLE KEYS */;
/*!40000 ALTER TABLE `rise_verification` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'rise_crm'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-19 17:25:50
