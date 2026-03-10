-- MySQL dump 10.13  Distrib 8.0.38, for macos14 (arm64)
--
-- Host: 127.0.0.1    Database: flow
-- ------------------------------------------------------
-- Server version	8.3.0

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
-- Table structure for table `activations`
--

DROP TABLE IF EXISTS `activations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `activations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `code` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `completed` tinyint(1) NOT NULL DEFAULT '0',
  `completed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `activations_user_id_index` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activations`
--

LOCK TABLES `activations` WRITE;
/*!40000 ALTER TABLE `activations` DISABLE KEYS */;
INSERT INTO `activations` VALUES (1,1,'KUOcEquygx2K8lv89KftIITpXzQ8ehRp',1,'2025-04-30 03:06:50','2025-04-30 03:06:50','2025-04-30 03:06:50');
/*!40000 ALTER TABLE `activations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `admin_notifications`
--

DROP TABLE IF EXISTS `admin_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_notifications` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_label` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `action_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `permission` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_notifications`
--

LOCK TABLES `admin_notifications` WRITE;
/*!40000 ALTER TABLE `admin_notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `admin_notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ads`
--

DROP TABLE IF EXISTS `ads`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ads` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expired_at` datetime DEFAULT NULL,
  `location` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `key` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `clicked` bigint NOT NULL DEFAULT '0',
  `order` int DEFAULT '0',
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `open_in_new_tab` tinyint(1) NOT NULL DEFAULT '1',
  `tablet_image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile_image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ads_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `google_adsense_slot_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ads_key_unique` (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ads`
--

LOCK TABLES `ads` WRITE;
/*!40000 ALTER TABLE `ads` DISABLE KEYS */;
/*!40000 ALTER TABLE `ads` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ads_translations`
--

DROP TABLE IF EXISTS `ads_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ads_translations` (
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ads_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tablet_image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile_image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`ads_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ads_translations`
--

LOCK TABLES `ads_translations` WRITE;
/*!40000 ALTER TABLE `ads_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `ads_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audit_histories`
--

DROP TABLE IF EXISTS `audit_histories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_histories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `user_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT 'Botble\\ACL\\Models\\User',
  `module` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `request` longtext COLLATE utf8mb4_unicode_ci,
  `action` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `actor_id` bigint unsigned NOT NULL,
  `actor_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT 'Botble\\ACL\\Models\\User',
  `reference_id` bigint unsigned NOT NULL,
  `reference_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `audit_histories_user_id_index` (`user_id`),
  KEY `audit_histories_module_index` (`module`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_histories`
--

LOCK TABLES `audit_histories` WRITE;
/*!40000 ALTER TABLE `audit_histories` DISABLE KEYS */;
/*!40000 ALTER TABLE `audit_histories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_id` bigint unsigned NOT NULL DEFAULT '0',
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `author_id` bigint unsigned DEFAULT NULL,
  `author_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Botble\\ACL\\Models\\User',
  `icon` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order` int unsigned NOT NULL DEFAULT '0',
  `is_featured` tinyint NOT NULL DEFAULT '0',
  `is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `categories_parent_id_index` (`parent_id`),
  KEY `categories_status_index` (`status`),
  KEY `categories_created_at_index` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Design',0,NULL,'published',1,'Botble\\ACL\\Models\\User',NULL,0,0,0,'2025-04-30 03:07:03','2025-04-30 03:07:03'),(2,'Lifestyle',0,NULL,'published',1,'Botble\\ACL\\Models\\User',NULL,0,0,0,'2025-04-30 03:07:03','2025-04-30 03:07:03'),(3,'Travel Tips',0,NULL,'published',1,'Botble\\ACL\\Models\\User',NULL,0,0,0,'2025-04-30 03:07:03','2025-04-30 03:07:03'),(4,'Healthy',0,NULL,'published',1,'Botble\\ACL\\Models\\User',NULL,0,0,0,'2025-04-30 03:07:03','2025-04-30 03:07:03'),(5,'Travel Tips',0,NULL,'published',1,'Botble\\ACL\\Models\\User',NULL,0,0,0,'2025-04-30 03:07:03','2025-04-30 03:07:03'),(6,'Hotel',0,NULL,'published',1,'Botble\\ACL\\Models\\User',NULL,0,0,0,'2025-04-30 03:07:03','2025-04-30 03:07:03'),(7,'Nature',0,NULL,'published',1,'Botble\\ACL\\Models\\User',NULL,0,0,0,'2025-04-30 03:07:03','2025-04-30 03:07:03');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories_translations`
--

DROP TABLE IF EXISTS `categories_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `categories_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`categories_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories_translations`
--

LOCK TABLES `categories_translations` WRITE;
/*!40000 ALTER TABLE `categories_translations` DISABLE KEYS */;
INSERT INTO `categories_translations` VALUES ('vi',1,'Phong cách sống',NULL),('vi',2,'Sức khỏe',NULL),('vi',3,'Món ngon',NULL),('vi',4,'Sách',NULL),('vi',5,'Mẹo du lịch',NULL),('vi',6,'Khách sạn',NULL),('vi',7,'Thiên nhiên',NULL);
/*!40000 ALTER TABLE `categories_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_custom_field_options`
--

DROP TABLE IF EXISTS `contact_custom_field_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_custom_field_options` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `custom_field_id` bigint unsigned NOT NULL,
  `label` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order` int NOT NULL DEFAULT '999',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_custom_field_options`
--

LOCK TABLES `contact_custom_field_options` WRITE;
/*!40000 ALTER TABLE `contact_custom_field_options` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_custom_field_options` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_custom_field_options_translations`
--

DROP TABLE IF EXISTS `contact_custom_field_options_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_custom_field_options_translations` (
  `contact_custom_field_options_id` bigint unsigned NOT NULL,
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`contact_custom_field_options_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_custom_field_options_translations`
--

LOCK TABLES `contact_custom_field_options_translations` WRITE;
/*!40000 ALTER TABLE `contact_custom_field_options_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_custom_field_options_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_custom_fields`
--

DROP TABLE IF EXISTS `contact_custom_fields`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_custom_fields` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `required` tinyint(1) NOT NULL DEFAULT '0',
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `placeholder` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order` int NOT NULL DEFAULT '999',
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_custom_fields`
--

LOCK TABLES `contact_custom_fields` WRITE;
/*!40000 ALTER TABLE `contact_custom_fields` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_custom_fields` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_custom_fields_translations`
--

DROP TABLE IF EXISTS `contact_custom_fields_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_custom_fields_translations` (
  `contact_custom_fields_id` bigint unsigned NOT NULL,
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `placeholder` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`contact_custom_fields_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_custom_fields_translations`
--

LOCK TABLES `contact_custom_fields_translations` WRITE;
/*!40000 ALTER TABLE `contact_custom_fields_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_custom_fields_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_replies`
--

DROP TABLE IF EXISTS `contact_replies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_replies` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `message` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_replies`
--

LOCK TABLES `contact_replies` WRITE;
/*!40000 ALTER TABLE `contact_replies` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_replies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contacts`
--

DROP TABLE IF EXISTS `contacts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contacts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `custom_fields` text COLLATE utf8mb4_unicode_ci,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unread',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contacts`
--

LOCK TABLES `contacts` WRITE;
/*!40000 ALTER TABLE `contacts` DISABLE KEYS */;
INSERT INTO `contacts` VALUES (1,'Dixie Spinka','sjacobson@example.com','479.879.6608','238 Aaron Highway\nEast Irmastad, ND 93211-4779','Mollitia earum tenetur voluptatem rerum expedita.','Quam ducimus aspernatur consectetur. Mollitia et repudiandae perferendis impedit. Doloribus minus pariatur nemo ea cupiditate. Sed eos velit tempore quidem non minus qui. Minus itaque quia pariatur quis cumque quidem sint distinctio. Illo dolores quia maiores dicta sapiente. Voluptatum alias et fuga est a molestiae non id. Mollitia ea labore rem rerum ab animi. Omnis veritatis explicabo qui dolore. Velit aliquid velit enim omnis ipsa officia enim. Sint ea tempore adipisci dolor eius.',NULL,'read','2025-04-30 03:07:06','2025-04-30 03:07:06'),(2,'Garnett Nicolas DVM','orussel@example.net','1-856-953-8766','94372 Schoen Drives Suite 456\nHowechester, WY 38744-4584','Esse in est voluptates velit.','Amet quia rerum cum tempora. Doloremque id eos maiores voluptatem incidunt. Doloribus saepe fugiat sint occaecati cupiditate rerum. Totam ex fuga earum iure. Consequatur eaque ipsa qui rerum consequatur ea dicta. Unde et modi eius aut animi. Debitis asperiores hic animi quibusdam. Aut fugiat repellendus est molestiae est laudantium dolores mollitia.',NULL,'unread','2025-04-30 03:07:06','2025-04-30 03:07:06'),(3,'Ursula Williamson DVM','ggreenholt@example.org','+1 (208) 558-1009','3364 Krajcik Spurs Apt. 402\nSouth Maymieborough, GA 08288-5474','Qui eveniet id sint est.','Voluptatem facere tempore quo laboriosam nam ex. Facilis aut et autem itaque vel. Est voluptatum similique non aut excepturi labore alias. Autem officiis consequuntur nostrum enim. Sunt in reiciendis omnis. Et culpa totam doloribus qui consectetur aut. In dolor id labore hic ex aliquam. Fugiat voluptas quia veritatis fuga dolores dolorem.',NULL,'read','2025-04-30 03:07:06','2025-04-30 03:07:06'),(4,'Megane Sawayn','tkling@example.net','+1 (248) 868-6226','18474 Bergnaum Estates Apt. 624\nLake Garrettburgh, OK 38193-5005','Adipisci et excepturi sunt est non a modi qui.','Et assumenda cumque dicta est omnis. Fugit quia natus voluptatem dolorum corrupti voluptatem. Eum in consequatur sit nulla iusto. Sed in commodi aliquam animi. Enim ipsa eius minima ut ratione sed voluptas aut. Vel amet dignissimos ad illum dolores placeat provident. Nobis ut vel culpa sed. Et reiciendis corporis officia omnis saepe odit voluptatem.',NULL,'unread','2025-04-30 03:07:06','2025-04-30 03:07:06'),(5,'Zora Ebert DVM','tressa78@example.net','+1 (215) 220-9642','36517 Alessandro Mountains Apt. 696\nHoppechester, CA 46046','Illum aperiam aut dolore sit adipisci.','Quos sunt exercitationem nam incidunt. Qui et reiciendis blanditiis similique omnis deleniti. Aliquid saepe voluptatem quo temporibus. Quam voluptatibus quia dicta aliquid id. Aut quisquam odit labore eos explicabo ut. Velit et dignissimos adipisci distinctio. Libero numquam rem animi aut non qui expedita. A ullam reiciendis ex fugiat neque repellat officiis velit.',NULL,'read','2025-04-30 03:07:06','2025-04-30 03:07:06'),(6,'Marilyne Kulas','queen69@example.org','+15679000766','706 Gleichner Isle\nWest Deion, ID 24270-6281','Quos nulla vitae excepturi error eos quasi sunt.','Amet nihil sint unde in veniam ipsum reiciendis blanditiis. Ut est et aut sint et. At provident cupiditate excepturi laboriosam nihil sint tempore. Recusandae eos sunt ea magni doloribus ut eum. Sunt perferendis voluptatem quae. Ea sapiente est in nihil. Corporis impedit in quasi. In repellendus in non nihil voluptas provident.',NULL,'unread','2025-04-30 03:07:06','2025-04-30 03:07:06'),(7,'Mrs. Ashleigh Runolfsdottir','wuckert.rachael@example.net','+1-845-988-4228','1575 Pamela Land Apt. 116\nPort Angelatown, IN 31594','Possimus deleniti totam atque ut rerum.','Sit et id vitae exercitationem dolorum perferendis accusantium. Voluptatibus architecto nesciunt nam et qui vel. Ut sint magnam sit sunt aliquam alias. Neque aut maxime eveniet aspernatur unde laudantium molestiae. Eos eum provident commodi sed aliquam fugiat. Dolores qui sit voluptate deleniti est doloribus. Earum vel sint officiis praesentium delectus laborum ut. Dolores eum minima voluptatem nesciunt. Quas doloremque autem distinctio laudantium fugit aliquam necessitatibus.',NULL,'read','2025-04-30 03:07:06','2025-04-30 03:07:06'),(8,'Antonette Windler','wilbert11@example.com','1-231-562-0539','75280 Bergstrom Keys Suite 581\nLonport, ND 66424','Quidem sit consectetur sint.','Accusantium accusamus corporis iste et. Placeat nihil totam ea qui. Labore et ducimus voluptatem laboriosam. A reiciendis ut at facilis vel. Itaque voluptas omnis exercitationem dolores accusamus esse. Ut atque laboriosam qui quis. A id officia soluta odio sunt possimus. Accusamus tempore temporibus iusto fugiat quo voluptas rerum. Ex saepe ratione tenetur nulla assumenda sequi voluptatem.',NULL,'read','2025-04-30 03:07:06','2025-04-30 03:07:06'),(9,'Gudrun Hahn Jr.','emilio.koch@example.net','1-234-783-1946','239 Genoveva Isle Suite 805\nWest Erna, MI 44347-2258','Earum aut quidem praesentium aut sunt eligendi.','Quo saepe est fuga itaque rerum non facilis. Quas sapiente quae rerum perspiciatis adipisci est. Consequatur expedita quae placeat perspiciatis enim. Consequatur facilis sit et commodi et consequatur. Possimus sed aut voluptates. Adipisci aut voluptas deleniti. Et sed magni eius est id maiores. Qui quod aspernatur dolorum molestiae quaerat laborum consequatur. Occaecati ullam odio veritatis incidunt laborum ut.',NULL,'read','2025-04-30 03:07:06','2025-04-30 03:07:06'),(10,'Dr. Jay Stroman V','steuber.berry@example.net','970.430.2992','324 Schoen Lake Suite 519\nHoweburgh, KY 33571-0082','Ab possimus molestiae eum quis.','Et ipsam officiis et. Sit eaque doloremque aliquam molestiae. Occaecati qui voluptatem molestiae quia occaecati et. Dolores non nesciunt earum suscipit ut. Non sed ullam iure consequatur corporis commodi architecto deserunt. Cum neque odit fugit deleniti suscipit. Dolor rerum molestias adipisci voluptate. Cum culpa ullam voluptas earum fugiat aut. Commodi non adipisci perferendis voluptatem. Doloribus quis dolorum facere explicabo.',NULL,'unread','2025-04-30 03:07:06','2025-04-30 03:07:06');
/*!40000 ALTER TABLE `contacts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dashboard_widget_settings`
--

DROP TABLE IF EXISTS `dashboard_widget_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dashboard_widget_settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `settings` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `widget_id` bigint unsigned NOT NULL,
  `order` tinyint unsigned NOT NULL DEFAULT '0',
  `status` tinyint unsigned NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `dashboard_widget_settings_user_id_index` (`user_id`),
  KEY `dashboard_widget_settings_widget_id_index` (`widget_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dashboard_widget_settings`
--

LOCK TABLES `dashboard_widget_settings` WRITE;
/*!40000 ALTER TABLE `dashboard_widget_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `dashboard_widget_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dashboard_widgets`
--

DROP TABLE IF EXISTS `dashboard_widgets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dashboard_widgets` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dashboard_widgets`
--

LOCK TABLES `dashboard_widgets` WRITE;
/*!40000 ALTER TABLE `dashboard_widgets` DISABLE KEYS */;
/*!40000 ALTER TABLE `dashboard_widgets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fob_comments`
--

DROP TABLE IF EXISTS `fob_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fob_comments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `reply_to` bigint unsigned DEFAULT NULL,
  `author_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `author_id` bigint unsigned DEFAULT NULL,
  `reference_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference_id` bigint unsigned DEFAULT NULL,
  `reference_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `website` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fob_comments_author_type_author_id_index` (`author_type`,`author_id`),
  KEY `fob_comments_reference_type_reference_id_index` (`reference_type`,`reference_id`),
  KEY `fob_comments_reply_to_index` (`reply_to`),
  KEY `fob_comments_reference_url_index` (`reference_url`),
  KEY `fob_comments_status_index` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fob_comments`
--

LOCK TABLES `fob_comments` WRITE;
/*!40000 ALTER TABLE `fob_comments` DISABLE KEYS */;
INSERT INTO `fob_comments` VALUES (1,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',10,'http://localhost','Lance Abbott I','cleta25@ryan.com','https://friendsofbotble.com','This is really helpful, thank you!','approved','196.142.236.47','Mozilla/5.0 (Macintosh; U; Intel Mac OS X 10_7_0) AppleWebKit/537.2 (KHTML, like Gecko) Chrome/87.0.4438.34 Safari/537.2 Edg/87.01084.58','2025-04-04 09:43:09','2025-04-30 03:07:07'),(2,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',6,'http://localhost','Luis Rice','talon18@johnson.com','https://friendsofbotble.com','I found this article to be quite informative.','approved','222.236.64.218','Mozilla/5.0 (Macintosh; U; Intel Mac OS X 10_7_0) AppleWebKit/535.2 (KHTML, like Gecko) Chrome/83.0.4438.47 Safari/535.2 Edg/83.01107.98','2025-04-26 07:59:45','2025-04-30 03:07:07'),(3,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',14,'http://localhost','Everette Witting','hillary67@ziemann.biz','https://friendsofbotble.com','Wow, I never knew about this before!','approved','52.53.63.215','Mozilla/5.0 (Macintosh; U; Intel Mac OS X 10_7_5 rv:3.0; en-US) AppleWebKit/532.28.3 (KHTML, like Gecko) Version/4.0.3 Safari/532.28.3','2025-04-02 18:19:37','2025-04-30 03:07:07'),(4,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',5,'http://localhost','Iliana Jacobson','sage75@gmail.com','https://friendsofbotble.com','Great job on explaining such a complex topic.','approved','154.101.117.37','Mozilla/5.0 (iPhone; CPU iPhone OS 8_1_2 like Mac OS X; en-US) AppleWebKit/532.13.6 (KHTML, like Gecko) Version/3.0.5 Mobile/8B115 Safari/6532.13.6','2025-04-11 02:27:49','2025-04-30 03:07:07'),(5,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',13,'http://localhost','Prof. Golda Daniel','kayley98@yahoo.com','https://friendsofbotble.com','I have a question about the third paragraph.','approved','90.83.118.62','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_8_4) AppleWebKit/532.0 (KHTML, like Gecko) Chrome/91.0.4329.13 Safari/532.0 Edg/91.01017.26','2025-04-13 22:26:37','2025-04-30 03:07:07'),(6,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',6,'http://localhost','Rosetta Dibbert','gutkowski.monserrate@hotmail.com','https://friendsofbotble.com','This article changed my perspective entirely.','approved','232.157.237.47','Mozilla/5.0 (Macintosh; PPC Mac OS X 10_6_6 rv:3.0) Gecko/20150213 Firefox/36.0','2025-04-08 20:43:46','2025-04-30 03:07:07'),(7,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',15,'http://localhost','Lizzie Daugherty','delaney30@gmail.com','https://friendsofbotble.com','I appreciate the effort you put into this.','approved','103.9.162.235','Mozilla/5.0 (iPad; CPU OS 8_2_2 like Mac OS X; nl-NL) AppleWebKit/534.49.2 (KHTML, like Gecko) Version/3.0.5 Mobile/8B112 Safari/6534.49.2','2025-04-21 03:55:37','2025-04-30 03:07:07'),(8,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',13,'http://localhost','Lisandro Vandervort Jr.','brycen84@abbott.biz','https://friendsofbotble.com','This is exactly what I was looking for, thank you!','approved','40.5.147.232','Opera/9.18 (X11; Linux x86_64; nl-NL) Presto/2.8.345 Version/11.00','2025-03-30 21:35:56','2025-04-30 03:07:07'),(9,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',2,'http://localhost','Zula Hill','cummings.annetta@gmail.com','https://friendsofbotble.com','I disagree with some points mentioned here, though.','approved','72.240.22.63','Mozilla/5.0 (compatible; MSIE 9.0; Windows NT 4.0; Trident/3.0)','2025-04-14 23:07:24','2025-04-30 03:07:07'),(10,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',16,'http://localhost','Ms. Rossie Krajcik I','richie92@yahoo.com','https://friendsofbotble.com','Could you provide more examples to illustrate your point?','approved','227.154.201.151','Mozilla/5.0 (Windows NT 5.01) AppleWebKit/5350 (KHTML, like Gecko) Chrome/40.0.812.0 Mobile Safari/5350','2025-04-26 12:03:44','2025-04-30 03:07:07'),(11,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',12,'http://localhost','Pascale Breitenberg','gabriel.brown@crona.biz','https://friendsofbotble.com','I wish there were more articles like this out there.','approved','46.40.255.116','Mozilla/5.0 (Windows NT 5.1) AppleWebKit/5360 (KHTML, like Gecko) Chrome/39.0.896.0 Mobile Safari/5360','2025-04-06 04:11:13','2025-04-30 03:07:07'),(12,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',13,'http://localhost','Elta Welch DDS','xdavis@hotmail.com','https://friendsofbotble.com','I\'m bookmarking this for future reference.','approved','228.168.223.52','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_6_5) AppleWebKit/5350 (KHTML, like Gecko) Chrome/36.0.840.0 Mobile Safari/5350','2025-04-14 23:46:07','2025-04-30 03:07:07'),(13,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',10,'http://localhost','Prof. Darius Dare','vernon91@goyette.info','https://friendsofbotble.com','I\'ve shared this with my friends, they loved it!','approved','181.166.71.50','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_8_0) AppleWebKit/533.2 (KHTML, like Gecko) Chrome/90.0.4468.20 Safari/533.2 Edg/90.01043.83','2025-04-09 23:32:00','2025-04-30 03:07:07'),(14,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',8,'http://localhost','Myrtie Bode MD','nicholaus50@nicolas.org','https://friendsofbotble.com','This article is a must-read for everyone interested in the topic.','approved','211.157.11.157','Mozilla/5.0 (Windows NT 5.01) AppleWebKit/5340 (KHTML, like Gecko) Chrome/40.0.871.0 Mobile Safari/5340','2025-04-14 02:49:43','2025-04-30 03:07:07'),(15,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',8,'http://localhost','Shanelle Leffler DVM','timothy.moore@schultz.biz','https://friendsofbotble.com','Thank you for shedding light on this important issue.','approved','31.76.141.231','Opera/9.69 (Windows NT 5.0; sl-SI) Presto/2.8.274 Version/12.00','2025-04-13 08:26:07','2025-04-30 03:07:07'),(16,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',16,'http://localhost','Dion Schaden','rwest@gmail.com','https://friendsofbotble.com','I\'ve been searching for information on this topic, glad I found this article.','approved','125.180.89.11','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/5350 (KHTML, like Gecko) Chrome/38.0.856.0 Mobile Safari/5350','2025-04-01 19:57:33','2025-04-30 03:07:07'),(17,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',1,'http://localhost','Olaf Bradtke','jacynthe.stroman@yahoo.com','https://friendsofbotble.com','I\'m blown away by the insights shared in this article.','approved','146.4.90.148','Opera/9.68 (Windows 98; Win 9x 4.90; nl-NL) Presto/2.8.337 Version/10.00','2025-04-21 05:27:58','2025-04-30 03:07:07'),(18,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',15,'http://localhost','Mr. Mustafa Miller I','daugherty.winfield@gmail.com','https://friendsofbotble.com','This article tackles a complex topic with clarity.','approved','68.190.36.15','Mozilla/5.0 (iPhone; CPU iPhone OS 7_1_2 like Mac OS X; sl-SI) AppleWebKit/534.8.2 (KHTML, like Gecko) Version/4.0.5 Mobile/8B114 Safari/6534.8.2','2025-04-21 00:00:32','2025-04-30 03:07:07'),(19,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',15,'http://localhost','Lily Howe','ziemann.dena@wunsch.com','https://friendsofbotble.com','I\'m going to reflect on the ideas presented in this article.','approved','22.31.91.116','Mozilla/5.0 (X11; Linux i686) AppleWebKit/5362 (KHTML, like Gecko) Chrome/36.0.888.0 Mobile Safari/5362','2025-04-03 10:47:06','2025-04-30 03:07:07'),(20,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',4,'http://localhost','Chloe Brown','chester18@reichel.org','https://friendsofbotble.com','The author\'s passion for the subject shines through in this article.','approved','126.160.147.75','Mozilla/5.0 (Macintosh; U; Intel Mac OS X 10_7_0) AppleWebKit/5312 (KHTML, like Gecko) Chrome/40.0.814.0 Mobile Safari/5312','2025-04-27 14:18:05','2025-04-30 03:07:07'),(21,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',4,'http://localhost','Dr. Peggie Padberg MD','gayle79@bernhard.net','https://friendsofbotble.com','This article challenged my preconceptions in a thought-provoking way.','approved','10.9.69.212','Mozilla/5.0 (Macintosh; U; PPC Mac OS X 10_6_9 rv:3.0) Gecko/20120801 Firefox/37.0','2025-04-28 02:31:35','2025-04-30 03:07:07'),(22,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',13,'http://localhost','Jace Rogahn MD','efisher@larkin.com','https://friendsofbotble.com','I\'ve added this article to my reading list, it\'s worth revisiting.','approved','217.159.187.87','Opera/8.61 (X11; Linux x86_64; nl-NL) Presto/2.11.338 Version/11.00','2025-04-03 21:01:10','2025-04-30 03:07:07'),(23,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',14,'http://localhost','Madisen Towne','shields.alivia@yahoo.com','https://friendsofbotble.com','This article offers practical advice that I can apply in real life.','approved','88.199.137.57','Mozilla/5.0 (Windows; U; Windows NT 6.0) AppleWebKit/531.13.1 (KHTML, like Gecko) Version/5.0.5 Safari/531.13.1','2025-03-30 18:05:10','2025-04-30 03:07:07'),(24,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',2,'http://localhost','Demetrius Reynolds I','kaden.lemke@yahoo.com','https://friendsofbotble.com','I\'m going to recommend this article to my study group.','approved','63.80.96.10','Mozilla/5.0 (iPad; CPU OS 7_2_2 like Mac OS X; nl-NL) AppleWebKit/532.24.2 (KHTML, like Gecko) Version/3.0.5 Mobile/8B118 Safari/6532.24.2','2025-04-02 01:57:33','2025-04-30 03:07:07'),(25,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',10,'http://localhost','Shad Carter','dovie.roob@moen.com','https://friendsofbotble.com','The examples provided really helped me understand the concept better.','approved','163.6.37.39','Mozilla/5.0 (Windows 95; en-US; rv:1.9.0.20) Gecko/20230726 Firefox/36.0','2025-04-19 16:47:09','2025-04-30 03:07:07'),(26,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',10,'http://localhost','Andreanne Berge','moriah.carroll@waelchi.net','https://friendsofbotble.com','I resonate with the ideas presented here.','approved','80.78.75.203','Opera/8.48 (X11; Linux i686; nl-NL) Presto/2.10.283 Version/11.00','2025-04-16 07:32:24','2025-04-30 03:07:07'),(27,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',11,'http://localhost','Aiyana Crist I','jovany17@gmail.com','https://friendsofbotble.com','This article made me think critically about the topic.','approved','246.108.109.38','Mozilla/5.0 (Macintosh; U; PPC Mac OS X 10_6_9 rv:3.0; sl-SI) AppleWebKit/531.14.5 (KHTML, like Gecko) Version/4.0 Safari/531.14.5','2025-03-31 03:42:39','2025-04-30 03:07:07'),(28,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',11,'http://localhost','Skylar Schoen','darrick.corkery@schuster.biz','https://friendsofbotble.com','I\'ll definitely come back to this article for reference.','approved','25.127.30.236','Mozilla/5.0 (Windows; U; Windows NT 5.0) AppleWebKit/531.32.1 (KHTML, like Gecko) Version/5.0.5 Safari/531.32.1','2025-04-22 05:15:10','2025-04-30 03:07:07'),(29,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',12,'http://localhost','Shayne Jaskolski','ward.justyn@wolf.com','https://friendsofbotble.com','I\'ve shared this on social media, it\'s too good not to share.','approved','250.97.152.226','Mozilla/5.0 (Macintosh; U; Intel Mac OS X 10_5_6 rv:2.0; en-US) AppleWebKit/532.50.1 (KHTML, like Gecko) Version/5.0 Safari/532.50.1','2025-04-20 22:22:53','2025-04-30 03:07:07'),(30,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',8,'http://localhost','Princess Lynch','alivia.schowalter@runte.net','https://friendsofbotble.com','This article presents a balanced view on a controversial topic.','approved','230.192.72.79','Mozilla/5.0 (compatible; MSIE 8.0; Windows NT 4.0; Trident/4.1)','2025-03-30 05:16:57','2025-04-30 03:07:07'),(31,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',1,'http://localhost','Micheal Kunde','noemi81@lind.com','https://friendsofbotble.com','I\'m glad I stumbled upon this article, it\'s a gem.','approved','141.167.215.248','Mozilla/5.0 (iPhone; CPU iPhone OS 7_2_2 like Mac OS X; sl-SI) AppleWebKit/533.39.3 (KHTML, like Gecko) Version/3.0.5 Mobile/8B116 Safari/6533.39.3','2025-04-09 13:39:52','2025-04-30 03:07:07'),(32,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',1,'http://localhost','Bertrand DuBuque','karlie70@stiedemann.com','https://friendsofbotble.com','I\'ve been struggling with this, your article helped a lot.','approved','251.251.223.128','Mozilla/5.0 (Windows NT 4.0) AppleWebKit/533.1 (KHTML, like Gecko) Chrome/91.0.4670.39 Safari/533.1 Edg/91.01025.84','2025-04-14 00:08:20','2025-04-30 03:07:07'),(33,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',3,'http://localhost','Cornelius Bosco','jewell.konopelski@zemlak.com','https://friendsofbotble.com','I\'ve learned something new today, thanks to this article.','approved','219.244.65.37','Mozilla/5.0 (Windows NT 6.2) AppleWebKit/5332 (KHTML, like Gecko) Chrome/36.0.874.0 Mobile Safari/5332','2025-04-05 06:47:13','2025-04-30 03:07:07'),(34,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',16,'http://localhost','Maybell Volkman II','teresa.hane@kemmer.info','https://friendsofbotble.com','Kudos to the author for a well-researched piece.','approved','153.24.155.89','Mozilla/5.0 (iPhone; CPU iPhone OS 7_1_2 like Mac OS X; nl-NL) AppleWebKit/534.39.3 (KHTML, like Gecko) Version/3.0.5 Mobile/8B117 Safari/6534.39.3','2025-04-22 14:21:13','2025-04-30 03:07:07'),(35,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',16,'http://localhost','Albertha McDermott','javier90@waters.info','https://friendsofbotble.com','I\'m impressed by the depth of knowledge demonstrated here.','approved','38.122.1.6','Mozilla/5.0 (X11; Linux x86_64; rv:7.0) Gecko/20190201 Firefox/36.0','2025-04-01 20:30:09','2025-04-30 03:07:07'),(36,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',2,'http://localhost','Amely Rolfson','joannie44@feeney.org','https://friendsofbotble.com','This article challenged my assumptions in a good way.','approved','145.113.137.80','Mozilla/5.0 (Windows CE) AppleWebKit/536.2 (KHTML, like Gecko) Chrome/99.0.4288.13 Safari/536.2 Edg/99.01053.91','2025-04-02 19:19:24','2025-04-30 03:07:07'),(37,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',6,'http://localhost','Leonard Paucek','citlalli.hickle@hauck.com','https://friendsofbotble.com','I\'ve shared this with my colleagues, it\'s worth discussing.','approved','193.197.161.252','Mozilla/5.0 (Windows NT 4.0) AppleWebKit/537.1 (KHTML, like Gecko) Chrome/88.0.4025.21 Safari/537.1 Edg/88.01115.78','2025-04-03 06:04:06','2025-04-30 03:07:07'),(38,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',4,'http://localhost','Demario Grant','ellen.kertzmann@hotmail.com','https://friendsofbotble.com','The information presented here is very valuable.','approved','227.201.48.85','Opera/9.52 (X11; Linux i686; sl-SI) Presto/2.10.175 Version/12.00','2025-04-28 11:14:49','2025-04-30 03:07:07'),(39,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',3,'http://localhost','Dedrick Armstrong','jovan.bechtelar@davis.info','https://friendsofbotble.com','You have a talent for explaining complex topics clearly.','approved','63.188.152.3','Opera/9.66 (Windows 98; en-US) Presto/2.8.249 Version/12.00','2025-04-27 10:59:38','2025-04-30 03:07:07'),(40,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',10,'http://localhost','Ryder Gerlach','shields.heaven@hotmail.com','https://friendsofbotble.com','I\'m inspired to learn more about this after reading your article.','approved','189.33.196.47','Mozilla/5.0 (Macintosh; PPC Mac OS X 10_7_2) AppleWebKit/532.2 (KHTML, like Gecko) Chrome/84.0.4818.51 Safari/532.2 Edg/84.01059.72','2025-04-02 02:18:31','2025-04-30 03:07:07'),(41,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',8,'http://localhost','Merritt Leffler','mosciski.gretchen@hotmail.com','https://friendsofbotble.com','This article deserves wider recognition.','approved','220.221.99.190','Mozilla/5.0 (X11; Linux i686; rv:5.0) Gecko/20150510 Firefox/37.0','2025-04-07 11:45:43','2025-04-30 03:07:07'),(42,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',6,'http://localhost','Sanford Schuster','green.gloria@hotmail.com','https://friendsofbotble.com','I\'m grateful for the insights shared in this piece.','approved','128.196.14.166','Mozilla/5.0 (compatible; MSIE 7.0; Windows NT 6.2; Trident/5.1)','2025-03-30 21:31:12','2025-04-30 03:07:07'),(43,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',8,'http://localhost','Miss Lynn Schuster Sr.','emiliano.kohler@rath.com','https://friendsofbotble.com','The author presents a balanced view on a controversial topic.','approved','155.247.227.18','Opera/9.50 (Windows NT 4.0; sl-SI) Presto/2.11.173 Version/10.00','2025-04-07 21:34:32','2025-04-30 03:07:07'),(44,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',15,'http://localhost','Enos Buckridge','douglas.eveline@gmail.com','https://friendsofbotble.com','I\'m glad I stumbled upon this article, it\'s','approved','245.255.239.106','Mozilla/5.0 (X11; Linux x86_64; rv:7.0) Gecko/20100919 Firefox/35.0','2025-04-25 00:58:27','2025-04-30 03:07:07'),(45,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',3,'http://localhost','Ray Kshlerin','johnson22@gmail.com','https://friendsofbotble.com','I\'ve been searching for information on this topic, glad I found this article. It\'s incredibly insightful and provides a comprehensive overview of the subject matter. I appreciate the effort put into researching and writing this piece. It\'s truly eye-opening and has given me a new perspective. Thank you for sharing your knowledge with us!','approved','83.39.196.226','Mozilla/5.0 (iPhone; CPU iPhone OS 15_2 like Mac OS X) AppleWebKit/534.1 (KHTML, like Gecko) Version/15.0 EdgiOS/91.01056.23 Mobile/15E148 Safari/534.1','2025-04-08 02:47:49','2025-04-30 03:07:07'),(46,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',6,'http://localhost','Iliana Jacobs PhD','harvey.norwood@gmail.com','https://friendsofbotble.com','This article is a masterpiece! It dives deep into the topic and offers valuable insights that are both thought-provoking and enlightening. The author\'s expertise is evident throughout, making it a compelling read from start to finish. I\'ll definitely be coming back to this for reference in the future.','approved','102.232.178.200','Mozilla/5.0 (X11; Linux i686) AppleWebKit/535.2 (KHTML, like Gecko) Chrome/83.0.4230.52 Safari/535.2 EdgA/83.01119.89','2025-04-22 01:05:48','2025-04-30 03:07:07'),(47,NULL,NULL,NULL,'Botble\\Blog\\Models\\Post',12,'http://localhost','Itzel Lubowitz','turner.monroe@gmail.com','https://friendsofbotble.com','I\'m amazed by the depth of analysis in this article. It covers a wide range of aspects related to the topic, providing a comprehensive understanding. The clarity of explanation is commendable, making complex concepts easy to grasp. This article has enriched my understanding and sparked further curiosity. Kudos to the author!','approved','91.24.149.149','Opera/8.52 (X11; Linux i686; nl-NL) Presto/2.11.338 Version/11.00','2025-04-26 11:39:55','2025-04-30 03:07:07');
/*!40000 ALTER TABLE `fob_comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `galleries`
--

DROP TABLE IF EXISTS `galleries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `galleries` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_featured` tinyint unsigned NOT NULL DEFAULT '0',
  `order` tinyint unsigned NOT NULL DEFAULT '0',
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `galleries_user_id_index` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `galleries`
--

LOCK TABLES `galleries` WRITE;
/*!40000 ALTER TABLE `galleries` DISABLE KEYS */;
INSERT INTO `galleries` VALUES (1,'Perfect','Error sapiente at accusantium. Et veritatis sunt minus et impedit commodi et velit. Molestiae voluptate corporis vitae ea enim.',1,0,'galleries/1.jpg',1,'published','2025-04-30 03:07:03','2025-04-30 03:07:03'),(2,'New Day','Saepe optio dolorem debitis velit. Non quod cum asperiores. Qui est eligendi autem recusandae quia modi quis.',1,0,'galleries/2.jpg',1,'published','2025-04-30 03:07:03','2025-04-30 03:07:03'),(3,'Happy Day','Non et beatae quam eum quae. Vitae qui quaerat ut soluta et.',1,0,'galleries/3.jpg',1,'published','2025-04-30 03:07:03','2025-04-30 03:07:03'),(4,'Nature','Adipisci libero earum quis nihil et. Earum eum ad incidunt numquam. Laudantium distinctio totam consequuntur hic aspernatur magnam impedit.',1,0,'galleries/4.jpg',1,'published','2025-04-30 03:07:03','2025-04-30 03:07:03'),(5,'Morning','Id ut soluta esse error. Nihil autem et dolorem veniam sit possimus expedita. Ea tenetur nam quisquam qui.',1,0,'galleries/5.jpg',1,'published','2025-04-30 03:07:03','2025-04-30 03:07:03'),(6,'Photography','Omnis facilis aliquam et et. Delectus distinctio sit est maiores. Aut modi possimus sit suscipit eveniet et magni.',1,0,'galleries/6.jpg',1,'published','2025-04-30 03:07:03','2025-04-30 03:07:03'),(7,'Building','Ut harum consequatur voluptatibus eos facere voluptatum. Est consequatur totam fugit quis.',1,0,'galleries/7.jpg',1,'published','2025-04-30 03:07:03','2025-04-30 03:07:03');
/*!40000 ALTER TABLE `galleries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `galleries_translations`
--

DROP TABLE IF EXISTS `galleries_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `galleries_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `galleries_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`lang_code`,`galleries_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `galleries_translations`
--

LOCK TABLES `galleries_translations` WRITE;
/*!40000 ALTER TABLE `galleries_translations` DISABLE KEYS */;
INSERT INTO `galleries_translations` VALUES ('vi',1,'Hoàn hảo',NULL),('vi',2,'Ngày mới',NULL),('vi',3,'Ngày hạnh phúc',NULL),('vi',4,'Thiên nhiên',NULL),('vi',5,'Buổi sáng',NULL),('vi',6,'Nghệ thuật',NULL),('vi',7,'Kiến trúc',NULL);
/*!40000 ALTER TABLE `galleries_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gallery_meta`
--

DROP TABLE IF EXISTS `gallery_meta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gallery_meta` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `images` text COLLATE utf8mb4_unicode_ci,
  `reference_id` bigint unsigned NOT NULL,
  `reference_type` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `gallery_meta_reference_id_index` (`reference_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gallery_meta`
--

LOCK TABLES `gallery_meta` WRITE;
/*!40000 ALTER TABLE `gallery_meta` DISABLE KEYS */;
INSERT INTO `gallery_meta` VALUES (1,'\"[{\\\"img\\\":\\\"galleries\\\\\\/1.jpg\\\",\\\"description\\\":\\\"Aperiam nisi rem modi omnis omnis. Et libero dignissimos voluptas officia id neque. Est sunt cum quibusdam accusamus natus laborum.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/2.jpg\\\",\\\"description\\\":\\\"Sed qui omnis ab aperiam praesentium. Dolores sunt accusamus et omnis deserunt. Aut et velit saepe quibusdam et expedita.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/3.jpg\\\",\\\"description\\\":\\\"At et odio consequatur fugiat. Sit incidunt placeat ipsam excepturi voluptatem delectus nobis. Ab modi necessitatibus qui.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/4.jpg\\\",\\\"description\\\":\\\"Eligendi fugit facere exercitationem et pariatur et voluptas. Excepturi tenetur asperiores velit nesciunt consectetur vel est.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/5.jpg\\\",\\\"description\\\":\\\"Qui ipsa est et. Omnis tempora dolorum quibusdam nulla. Officia qui sed quod ut aut aut accusamus qui.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/6.jpg\\\",\\\"description\\\":\\\"Qui ut dolores officia aperiam eum vel molestiae. Cumque esse aliquid ipsa. Aut eius fugit rerum molestiae. Consequatur ducimus qui est ad labore.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/7.jpg\\\",\\\"description\\\":\\\"Suscipit corrupti corrupti molestiae. Pariatur impedit et aut velit. Dolores distinctio et voluptatem. Est provident et fugiat ducimus rerum debitis.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/8.jpg\\\",\\\"description\\\":\\\"Aperiam et et sunt. Animi necessitatibus sed nisi. Aut non repellat earum quod dolores et. Rem ut iure eveniet corrupti. Magnam aut earum cum et.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/9.jpg\\\",\\\"description\\\":\\\"Ut aut qui voluptatem dolores eos eos ut. Et aliquam ea et dolorum atque quia. Adipisci distinctio est totam voluptates consequatur aut.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/10.jpg\\\",\\\"description\\\":\\\"Sit sit facere culpa porro qui et. Ut eveniet maiores laboriosam.\\\"}]\"',1,'Botble\\Gallery\\Models\\Gallery','2025-04-30 03:07:03','2025-04-30 03:07:03'),(2,'\"[{\\\"img\\\":\\\"galleries\\\\\\/1.jpg\\\",\\\"description\\\":\\\"Aperiam nisi rem modi omnis omnis. Et libero dignissimos voluptas officia id neque. Est sunt cum quibusdam accusamus natus laborum.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/2.jpg\\\",\\\"description\\\":\\\"Sed qui omnis ab aperiam praesentium. Dolores sunt accusamus et omnis deserunt. Aut et velit saepe quibusdam et expedita.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/3.jpg\\\",\\\"description\\\":\\\"At et odio consequatur fugiat. Sit incidunt placeat ipsam excepturi voluptatem delectus nobis. Ab modi necessitatibus qui.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/4.jpg\\\",\\\"description\\\":\\\"Eligendi fugit facere exercitationem et pariatur et voluptas. Excepturi tenetur asperiores velit nesciunt consectetur vel est.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/5.jpg\\\",\\\"description\\\":\\\"Qui ipsa est et. Omnis tempora dolorum quibusdam nulla. Officia qui sed quod ut aut aut accusamus qui.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/6.jpg\\\",\\\"description\\\":\\\"Qui ut dolores officia aperiam eum vel molestiae. Cumque esse aliquid ipsa. Aut eius fugit rerum molestiae. Consequatur ducimus qui est ad labore.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/7.jpg\\\",\\\"description\\\":\\\"Suscipit corrupti corrupti molestiae. Pariatur impedit et aut velit. Dolores distinctio et voluptatem. Est provident et fugiat ducimus rerum debitis.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/8.jpg\\\",\\\"description\\\":\\\"Aperiam et et sunt. Animi necessitatibus sed nisi. Aut non repellat earum quod dolores et. Rem ut iure eveniet corrupti. Magnam aut earum cum et.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/9.jpg\\\",\\\"description\\\":\\\"Ut aut qui voluptatem dolores eos eos ut. Et aliquam ea et dolorum atque quia. Adipisci distinctio est totam voluptates consequatur aut.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/10.jpg\\\",\\\"description\\\":\\\"Sit sit facere culpa porro qui et. Ut eveniet maiores laboriosam.\\\"}]\"',2,'Botble\\Gallery\\Models\\Gallery','2025-04-30 03:07:03','2025-04-30 03:07:03'),(3,'\"[{\\\"img\\\":\\\"galleries\\\\\\/1.jpg\\\",\\\"description\\\":\\\"Aperiam nisi rem modi omnis omnis. Et libero dignissimos voluptas officia id neque. Est sunt cum quibusdam accusamus natus laborum.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/2.jpg\\\",\\\"description\\\":\\\"Sed qui omnis ab aperiam praesentium. Dolores sunt accusamus et omnis deserunt. Aut et velit saepe quibusdam et expedita.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/3.jpg\\\",\\\"description\\\":\\\"At et odio consequatur fugiat. Sit incidunt placeat ipsam excepturi voluptatem delectus nobis. Ab modi necessitatibus qui.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/4.jpg\\\",\\\"description\\\":\\\"Eligendi fugit facere exercitationem et pariatur et voluptas. Excepturi tenetur asperiores velit nesciunt consectetur vel est.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/5.jpg\\\",\\\"description\\\":\\\"Qui ipsa est et. Omnis tempora dolorum quibusdam nulla. Officia qui sed quod ut aut aut accusamus qui.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/6.jpg\\\",\\\"description\\\":\\\"Qui ut dolores officia aperiam eum vel molestiae. Cumque esse aliquid ipsa. Aut eius fugit rerum molestiae. Consequatur ducimus qui est ad labore.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/7.jpg\\\",\\\"description\\\":\\\"Suscipit corrupti corrupti molestiae. Pariatur impedit et aut velit. Dolores distinctio et voluptatem. Est provident et fugiat ducimus rerum debitis.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/8.jpg\\\",\\\"description\\\":\\\"Aperiam et et sunt. Animi necessitatibus sed nisi. Aut non repellat earum quod dolores et. Rem ut iure eveniet corrupti. Magnam aut earum cum et.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/9.jpg\\\",\\\"description\\\":\\\"Ut aut qui voluptatem dolores eos eos ut. Et aliquam ea et dolorum atque quia. Adipisci distinctio est totam voluptates consequatur aut.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/10.jpg\\\",\\\"description\\\":\\\"Sit sit facere culpa porro qui et. Ut eveniet maiores laboriosam.\\\"}]\"',3,'Botble\\Gallery\\Models\\Gallery','2025-04-30 03:07:03','2025-04-30 03:07:03'),(4,'\"[{\\\"img\\\":\\\"galleries\\\\\\/1.jpg\\\",\\\"description\\\":\\\"Aperiam nisi rem modi omnis omnis. Et libero dignissimos voluptas officia id neque. Est sunt cum quibusdam accusamus natus laborum.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/2.jpg\\\",\\\"description\\\":\\\"Sed qui omnis ab aperiam praesentium. Dolores sunt accusamus et omnis deserunt. Aut et velit saepe quibusdam et expedita.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/3.jpg\\\",\\\"description\\\":\\\"At et odio consequatur fugiat. Sit incidunt placeat ipsam excepturi voluptatem delectus nobis. Ab modi necessitatibus qui.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/4.jpg\\\",\\\"description\\\":\\\"Eligendi fugit facere exercitationem et pariatur et voluptas. Excepturi tenetur asperiores velit nesciunt consectetur vel est.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/5.jpg\\\",\\\"description\\\":\\\"Qui ipsa est et. Omnis tempora dolorum quibusdam nulla. Officia qui sed quod ut aut aut accusamus qui.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/6.jpg\\\",\\\"description\\\":\\\"Qui ut dolores officia aperiam eum vel molestiae. Cumque esse aliquid ipsa. Aut eius fugit rerum molestiae. Consequatur ducimus qui est ad labore.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/7.jpg\\\",\\\"description\\\":\\\"Suscipit corrupti corrupti molestiae. Pariatur impedit et aut velit. Dolores distinctio et voluptatem. Est provident et fugiat ducimus rerum debitis.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/8.jpg\\\",\\\"description\\\":\\\"Aperiam et et sunt. Animi necessitatibus sed nisi. Aut non repellat earum quod dolores et. Rem ut iure eveniet corrupti. Magnam aut earum cum et.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/9.jpg\\\",\\\"description\\\":\\\"Ut aut qui voluptatem dolores eos eos ut. Et aliquam ea et dolorum atque quia. Adipisci distinctio est totam voluptates consequatur aut.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/10.jpg\\\",\\\"description\\\":\\\"Sit sit facere culpa porro qui et. Ut eveniet maiores laboriosam.\\\"}]\"',4,'Botble\\Gallery\\Models\\Gallery','2025-04-30 03:07:03','2025-04-30 03:07:03'),(5,'\"[{\\\"img\\\":\\\"galleries\\\\\\/1.jpg\\\",\\\"description\\\":\\\"Aperiam nisi rem modi omnis omnis. Et libero dignissimos voluptas officia id neque. Est sunt cum quibusdam accusamus natus laborum.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/2.jpg\\\",\\\"description\\\":\\\"Sed qui omnis ab aperiam praesentium. Dolores sunt accusamus et omnis deserunt. Aut et velit saepe quibusdam et expedita.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/3.jpg\\\",\\\"description\\\":\\\"At et odio consequatur fugiat. Sit incidunt placeat ipsam excepturi voluptatem delectus nobis. Ab modi necessitatibus qui.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/4.jpg\\\",\\\"description\\\":\\\"Eligendi fugit facere exercitationem et pariatur et voluptas. Excepturi tenetur asperiores velit nesciunt consectetur vel est.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/5.jpg\\\",\\\"description\\\":\\\"Qui ipsa est et. Omnis tempora dolorum quibusdam nulla. Officia qui sed quod ut aut aut accusamus qui.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/6.jpg\\\",\\\"description\\\":\\\"Qui ut dolores officia aperiam eum vel molestiae. Cumque esse aliquid ipsa. Aut eius fugit rerum molestiae. Consequatur ducimus qui est ad labore.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/7.jpg\\\",\\\"description\\\":\\\"Suscipit corrupti corrupti molestiae. Pariatur impedit et aut velit. Dolores distinctio et voluptatem. Est provident et fugiat ducimus rerum debitis.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/8.jpg\\\",\\\"description\\\":\\\"Aperiam et et sunt. Animi necessitatibus sed nisi. Aut non repellat earum quod dolores et. Rem ut iure eveniet corrupti. Magnam aut earum cum et.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/9.jpg\\\",\\\"description\\\":\\\"Ut aut qui voluptatem dolores eos eos ut. Et aliquam ea et dolorum atque quia. Adipisci distinctio est totam voluptates consequatur aut.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/10.jpg\\\",\\\"description\\\":\\\"Sit sit facere culpa porro qui et. Ut eveniet maiores laboriosam.\\\"}]\"',5,'Botble\\Gallery\\Models\\Gallery','2025-04-30 03:07:03','2025-04-30 03:07:03'),(6,'\"[{\\\"img\\\":\\\"galleries\\\\\\/1.jpg\\\",\\\"description\\\":\\\"Aperiam nisi rem modi omnis omnis. Et libero dignissimos voluptas officia id neque. Est sunt cum quibusdam accusamus natus laborum.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/2.jpg\\\",\\\"description\\\":\\\"Sed qui omnis ab aperiam praesentium. Dolores sunt accusamus et omnis deserunt. Aut et velit saepe quibusdam et expedita.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/3.jpg\\\",\\\"description\\\":\\\"At et odio consequatur fugiat. Sit incidunt placeat ipsam excepturi voluptatem delectus nobis. Ab modi necessitatibus qui.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/4.jpg\\\",\\\"description\\\":\\\"Eligendi fugit facere exercitationem et pariatur et voluptas. Excepturi tenetur asperiores velit nesciunt consectetur vel est.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/5.jpg\\\",\\\"description\\\":\\\"Qui ipsa est et. Omnis tempora dolorum quibusdam nulla. Officia qui sed quod ut aut aut accusamus qui.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/6.jpg\\\",\\\"description\\\":\\\"Qui ut dolores officia aperiam eum vel molestiae. Cumque esse aliquid ipsa. Aut eius fugit rerum molestiae. Consequatur ducimus qui est ad labore.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/7.jpg\\\",\\\"description\\\":\\\"Suscipit corrupti corrupti molestiae. Pariatur impedit et aut velit. Dolores distinctio et voluptatem. Est provident et fugiat ducimus rerum debitis.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/8.jpg\\\",\\\"description\\\":\\\"Aperiam et et sunt. Animi necessitatibus sed nisi. Aut non repellat earum quod dolores et. Rem ut iure eveniet corrupti. Magnam aut earum cum et.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/9.jpg\\\",\\\"description\\\":\\\"Ut aut qui voluptatem dolores eos eos ut. Et aliquam ea et dolorum atque quia. Adipisci distinctio est totam voluptates consequatur aut.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/10.jpg\\\",\\\"description\\\":\\\"Sit sit facere culpa porro qui et. Ut eveniet maiores laboriosam.\\\"}]\"',6,'Botble\\Gallery\\Models\\Gallery','2025-04-30 03:07:03','2025-04-30 03:07:03'),(7,'\"[{\\\"img\\\":\\\"galleries\\\\\\/1.jpg\\\",\\\"description\\\":\\\"Aperiam nisi rem modi omnis omnis. Et libero dignissimos voluptas officia id neque. Est sunt cum quibusdam accusamus natus laborum.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/2.jpg\\\",\\\"description\\\":\\\"Sed qui omnis ab aperiam praesentium. Dolores sunt accusamus et omnis deserunt. Aut et velit saepe quibusdam et expedita.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/3.jpg\\\",\\\"description\\\":\\\"At et odio consequatur fugiat. Sit incidunt placeat ipsam excepturi voluptatem delectus nobis. Ab modi necessitatibus qui.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/4.jpg\\\",\\\"description\\\":\\\"Eligendi fugit facere exercitationem et pariatur et voluptas. Excepturi tenetur asperiores velit nesciunt consectetur vel est.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/5.jpg\\\",\\\"description\\\":\\\"Qui ipsa est et. Omnis tempora dolorum quibusdam nulla. Officia qui sed quod ut aut aut accusamus qui.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/6.jpg\\\",\\\"description\\\":\\\"Qui ut dolores officia aperiam eum vel molestiae. Cumque esse aliquid ipsa. Aut eius fugit rerum molestiae. Consequatur ducimus qui est ad labore.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/7.jpg\\\",\\\"description\\\":\\\"Suscipit corrupti corrupti molestiae. Pariatur impedit et aut velit. Dolores distinctio et voluptatem. Est provident et fugiat ducimus rerum debitis.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/8.jpg\\\",\\\"description\\\":\\\"Aperiam et et sunt. Animi necessitatibus sed nisi. Aut non repellat earum quod dolores et. Rem ut iure eveniet corrupti. Magnam aut earum cum et.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/9.jpg\\\",\\\"description\\\":\\\"Ut aut qui voluptatem dolores eos eos ut. Et aliquam ea et dolorum atque quia. Adipisci distinctio est totam voluptates consequatur aut.\\\"},{\\\"img\\\":\\\"galleries\\\\\\/10.jpg\\\",\\\"description\\\":\\\"Sit sit facere culpa porro qui et. Ut eveniet maiores laboriosam.\\\"}]\"',7,'Botble\\Gallery\\Models\\Gallery','2025-04-30 03:07:03','2025-04-30 03:07:03');
/*!40000 ALTER TABLE `gallery_meta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gallery_meta_translations`
--

DROP TABLE IF EXISTS `gallery_meta_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gallery_meta_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `gallery_meta_id` bigint unsigned NOT NULL,
  `images` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`lang_code`,`gallery_meta_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gallery_meta_translations`
--

LOCK TABLES `gallery_meta_translations` WRITE;
/*!40000 ALTER TABLE `gallery_meta_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `gallery_meta_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `language_meta`
--

DROP TABLE IF EXISTS `language_meta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `language_meta` (
  `lang_meta_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `lang_meta_code` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lang_meta_origin` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_id` bigint unsigned NOT NULL,
  `reference_type` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`lang_meta_id`),
  KEY `language_meta_reference_id_index` (`reference_id`),
  KEY `meta_code_index` (`lang_meta_code`),
  KEY `meta_origin_index` (`lang_meta_origin`),
  KEY `meta_reference_type_index` (`reference_type`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `language_meta`
--

LOCK TABLES `language_meta` WRITE;
/*!40000 ALTER TABLE `language_meta` DISABLE KEYS */;
INSERT INTO `language_meta` VALUES (7,'en_US','f8066ade6fbf8cace8d3a1bd160591a0',1,'Botble\\Menu\\Models\\MenuLocation'),(8,'en_US','3984f4df289009b7e1d9abb006dacc66',1,'Botble\\Menu\\Models\\Menu'),(9,'en_US','93672f993a251cfaff5662a28ba08340',2,'Botble\\Menu\\Models\\Menu'),(10,'vi','23f01552e21f8aceeae22e616004b8fc',2,'Botble\\Menu\\Models\\MenuLocation'),(11,'vi','3984f4df289009b7e1d9abb006dacc66',3,'Botble\\Menu\\Models\\Menu'),(12,'vi','93672f993a251cfaff5662a28ba08340',4,'Botble\\Menu\\Models\\Menu');
/*!40000 ALTER TABLE `language_meta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `languages`
--

DROP TABLE IF EXISTS `languages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `languages` (
  `lang_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `lang_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lang_locale` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lang_flag` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lang_is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `lang_order` int NOT NULL DEFAULT '0',
  `lang_is_rtl` tinyint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`lang_id`),
  KEY `lang_locale_index` (`lang_locale`),
  KEY `lang_code_index` (`lang_code`),
  KEY `lang_is_default_index` (`lang_is_default`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `languages`
--

LOCK TABLES `languages` WRITE;
/*!40000 ALTER TABLE `languages` DISABLE KEYS */;
INSERT INTO `languages` VALUES (1,'English','en','en_US','us',1,0,0),(2,'Tiếng Việt','vi','vi','vn',0,1,0);
/*!40000 ALTER TABLE `languages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `media_files`
--

DROP TABLE IF EXISTS `media_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `media_files` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alt` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `folder_id` bigint unsigned NOT NULL DEFAULT '0',
  `mime_type` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `size` int NOT NULL,
  `url` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `visibility` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'public',
  PRIMARY KEY (`id`),
  KEY `media_files_user_id_index` (`user_id`),
  KEY `media_files_index` (`folder_id`,`user_id`,`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=168 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `media_files`
--

LOCK TABLES `media_files` WRITE;
/*!40000 ALTER TABLE `media_files` DISABLE KEYS */;
INSERT INTO `media_files` VALUES (83,0,'about-1','about-1',10,'image/png',644830,'news/about-1.png','[]','2025-04-30 03:06:59','2025-04-30 03:06:59',NULL,'public'),(84,0,'news-1','news-1',10,'image/jpeg',85613,'news/news-1.jpg','[]','2025-04-30 03:06:59','2025-04-30 03:06:59',NULL,'public'),(85,0,'news-10','news-10',10,'image/jpeg',131273,'news/news-10.jpg','[]','2025-04-30 03:06:59','2025-04-30 03:06:59',NULL,'public'),(86,0,'news-11','news-11',10,'image/jpeg',218121,'news/news-11.jpg','[]','2025-04-30 03:06:59','2025-04-30 03:06:59',NULL,'public'),(87,0,'news-12','news-12',10,'image/jpeg',80887,'news/news-12.jpg','[]','2025-04-30 03:06:59','2025-04-30 03:06:59',NULL,'public'),(88,0,'news-13','news-13',10,'image/jpeg',75203,'news/news-13.jpg','[]','2025-04-30 03:06:59','2025-04-30 03:06:59',NULL,'public'),(89,0,'news-14','news-14',10,'image/jpeg',162942,'news/news-14.jpg','[]','2025-04-30 03:07:00','2025-04-30 03:07:00',NULL,'public'),(90,0,'news-15','news-15',10,'image/jpeg',140236,'news/news-15.jpg','[]','2025-04-30 03:07:00','2025-04-30 03:07:00',NULL,'public'),(91,0,'news-16','news-16',10,'image/jpeg',73368,'news/news-16.jpg','[]','2025-04-30 03:07:00','2025-04-30 03:07:00',NULL,'public'),(92,0,'news-17','news-17',10,'image/jpeg',29459,'news/news-17.jpg','[]','2025-04-30 03:07:00','2025-04-30 03:07:00',NULL,'public'),(93,0,'news-18','news-18',10,'image/jpeg',34099,'news/news-18.jpg','[]','2025-04-30 03:07:00','2025-04-30 03:07:00',NULL,'public'),(94,0,'news-19','news-19',10,'image/jpeg',39232,'news/news-19.jpg','[]','2025-04-30 03:07:00','2025-04-30 03:07:00',NULL,'public'),(95,0,'news-2','news-2',10,'image/jpeg',67751,'news/news-2.jpg','[]','2025-04-30 03:07:00','2025-04-30 03:07:00',NULL,'public'),(96,0,'news-20','news-20',10,'image/jpeg',312228,'news/news-20.jpg','[]','2025-04-30 03:07:00','2025-04-30 03:07:00',NULL,'public'),(97,0,'news-3','news-3',10,'image/jpeg',120006,'news/news-3.jpg','[]','2025-04-30 03:07:00','2025-04-30 03:07:00',NULL,'public'),(98,0,'news-4','news-4',10,'image/jpeg',96492,'news/news-4.jpg','[]','2025-04-30 03:07:00','2025-04-30 03:07:00',NULL,'public'),(99,0,'news-5','news-5',10,'image/jpeg',79297,'news/news-5.jpg','[]','2025-04-30 03:07:00','2025-04-30 03:07:00',NULL,'public'),(100,0,'news-6','news-6',10,'image/jpeg',117930,'news/news-6.jpg','[]','2025-04-30 03:07:00','2025-04-30 03:07:00',NULL,'public'),(101,0,'news-7','news-7',10,'image/jpeg',95423,'news/news-7.jpg','[]','2025-04-30 03:07:01','2025-04-30 03:07:01',NULL,'public'),(102,0,'news-8','news-8',10,'image/jpeg',84881,'news/news-8.jpg','[]','2025-04-30 03:07:01','2025-04-30 03:07:01',NULL,'public'),(103,0,'news-9','news-9',10,'image/jpeg',162153,'news/news-9.jpg','[]','2025-04-30 03:07:01','2025-04-30 03:07:01',NULL,'public'),(104,0,'office-1','office-1',10,'image/png',477834,'news/office-1.png','[]','2025-04-30 03:07:01','2025-04-30 03:07:01',NULL,'public'),(105,0,'office-2','office-2',10,'image/png',501050,'news/office-2.png','[]','2025-04-30 03:07:01','2025-04-30 03:07:01',NULL,'public'),(106,0,'office-3','office-3',10,'image/png',347921,'news/office-3.png','[]','2025-04-30 03:07:02','2025-04-30 03:07:02',NULL,'public'),(107,0,'thumb-1','thumb-1',10,'image/jpeg',57007,'news/thumb-1.jpg','[]','2025-04-30 03:07:02','2025-04-30 03:07:02',NULL,'public'),(108,0,'thumb-10','thumb-10',10,'image/jpeg',109484,'news/thumb-10.jpg','[]','2025-04-30 03:07:02','2025-04-30 03:07:02',NULL,'public'),(109,0,'thumb-11','thumb-11',10,'image/jpeg',81939,'news/thumb-11.jpg','[]','2025-04-30 03:07:02','2025-04-30 03:07:02',NULL,'public'),(110,0,'thumb-12','thumb-12',10,'image/jpeg',82399,'news/thumb-12.jpg','[]','2025-04-30 03:07:02','2025-04-30 03:07:02',NULL,'public'),(111,0,'thumb-13','thumb-13',10,'image/jpeg',130141,'news/thumb-13.jpg','[]','2025-04-30 03:07:02','2025-04-30 03:07:02',NULL,'public'),(112,0,'thumb-2','thumb-2',10,'image/jpeg',38643,'news/thumb-2.jpg','[]','2025-04-30 03:07:02','2025-04-30 03:07:02',NULL,'public'),(113,0,'thumb-3','thumb-3',10,'image/jpeg',44053,'news/thumb-3.jpg','[]','2025-04-30 03:07:02','2025-04-30 03:07:02',NULL,'public'),(114,0,'thumb-4','thumb-4',10,'image/jpeg',43669,'news/thumb-4.jpg','[]','2025-04-30 03:07:02','2025-04-30 03:07:02',NULL,'public'),(115,0,'thumb-5','thumb-5',10,'image/jpeg',55346,'news/thumb-5.jpg','[]','2025-04-30 03:07:02','2025-04-30 03:07:02',NULL,'public'),(116,0,'thumb-6','thumb-6',10,'image/jpeg',43982,'news/thumb-6.jpg','[]','2025-04-30 03:07:02','2025-04-30 03:07:02',NULL,'public'),(117,0,'thumb-7','thumb-7',10,'image/jpeg',51572,'news/thumb-7.jpg','[]','2025-04-30 03:07:02','2025-04-30 03:07:02',NULL,'public'),(118,0,'thumb-8','thumb-8',10,'image/jpeg',44338,'news/thumb-8.jpg','[]','2025-04-30 03:07:02','2025-04-30 03:07:02',NULL,'public'),(119,0,'thumb-9','thumb-9',10,'image/jpeg',39788,'news/thumb-9.jpg','[]','2025-04-30 03:07:03','2025-04-30 03:07:03',NULL,'public'),(120,0,'1','1',11,'image/jpeg',40741,'galleries/1.jpg','[]','2025-04-30 03:07:03','2025-04-30 03:07:03',NULL,'public'),(121,0,'10','10',11,'image/jpeg',91805,'galleries/10.jpg','[]','2025-04-30 03:07:03','2025-04-30 03:07:03',NULL,'public'),(122,0,'2','2',11,'image/jpeg',41198,'galleries/2.jpg','[]','2025-04-30 03:07:03','2025-04-30 03:07:03',NULL,'public'),(123,0,'3','3',11,'image/jpeg',63867,'galleries/3.jpg','[]','2025-04-30 03:07:03','2025-04-30 03:07:03',NULL,'public'),(124,0,'4','4',11,'image/jpeg',57483,'galleries/4.jpg','[]','2025-04-30 03:07:03','2025-04-30 03:07:03',NULL,'public'),(125,0,'5','5',11,'image/jpeg',66669,'galleries/5.jpg','[]','2025-04-30 03:07:03','2025-04-30 03:07:03',NULL,'public'),(126,0,'6','6',11,'image/jpeg',39548,'galleries/6.jpg','[]','2025-04-30 03:07:03','2025-04-30 03:07:03',NULL,'public'),(127,0,'7','7',11,'image/jpeg',39483,'galleries/7.jpg','[]','2025-04-30 03:07:03','2025-04-30 03:07:03',NULL,'public'),(128,0,'8','8',11,'image/jpeg',56687,'galleries/8.jpg','[]','2025-04-30 03:07:03','2025-04-30 03:07:03',NULL,'public'),(129,0,'9','9',11,'image/jpeg',67124,'galleries/9.jpg','[]','2025-04-30 03:07:03','2025-04-30 03:07:03',NULL,'public'),(160,0,'1','1',18,'image/jpeg',8581,'members/1.jpg','[]','2025-04-30 03:07:06','2025-04-30 03:07:06',NULL,'public'),(161,0,'2','2',18,'image/jpeg',14257,'members/2.jpg','[]','2025-04-30 03:07:06','2025-04-30 03:07:06',NULL,'public'),(162,0,'3','3',18,'image/jpeg',14702,'members/3.jpg','[]','2025-04-30 03:07:06','2025-04-30 03:07:06',NULL,'public'),(163,0,'4','4',18,'image/jpeg',19699,'members/4.jpg','[]','2025-04-30 03:07:06','2025-04-30 03:07:06',NULL,'public'),(164,0,'5','5',18,'image/jpeg',10260,'members/5.jpg','[]','2025-04-30 03:07:06','2025-04-30 03:07:06',NULL,'public'),(165,0,'favicon','favicon',19,'image/png',3269,'general/favicon.png','[]','2025-04-30 03:07:07','2025-04-30 03:07:07',NULL,'public'),(166,0,'logo-white','logo-white',19,'image/png',11197,'general/logo-white.png','[]','2025-04-30 03:07:07','2025-04-30 03:07:07',NULL,'public'),(167,0,'logo','logo',19,'image/png',14348,'general/logo.png','[]','2025-04-30 03:07:07','2025-04-30 03:07:07',NULL,'public');
/*!40000 ALTER TABLE `media_files` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `media_folders`
--

DROP TABLE IF EXISTS `media_folders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `media_folders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` bigint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `media_folders_user_id_index` (`user_id`),
  KEY `media_folders_index` (`parent_id`,`user_id`,`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `media_folders`
--

LOCK TABLES `media_folders` WRITE;
/*!40000 ALTER TABLE `media_folders` DISABLE KEYS */;
INSERT INTO `media_folders` VALUES (10,0,'news',NULL,'news',0,'2025-04-30 03:06:59','2025-04-30 03:06:59',NULL),(11,0,'galleries',NULL,'galleries',0,'2025-04-30 03:07:03','2025-04-30 03:07:03',NULL),(18,0,'members',NULL,'members',0,'2025-04-30 03:07:06','2025-04-30 03:07:06',NULL),(19,0,'general',NULL,'general',0,'2025-04-30 03:07:07','2025-04-30 03:07:07',NULL);
/*!40000 ALTER TABLE `media_folders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `media_settings`
--

DROP TABLE IF EXISTS `media_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `media_settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `media_id` bigint unsigned DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `media_settings`
--

LOCK TABLES `media_settings` WRITE;
/*!40000 ALTER TABLE `media_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `media_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `member_activity_logs`
--

DROP TABLE IF EXISTS `member_activity_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `member_activity_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `action` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `reference_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `member_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `member_activity_logs_member_id_index` (`member_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `member_activity_logs`
--

LOCK TABLES `member_activity_logs` WRITE;
/*!40000 ALTER TABLE `member_activity_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `member_activity_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `member_password_resets`
--

DROP TABLE IF EXISTS `member_password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `member_password_resets` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `member_password_resets_email_index` (`email`),
  KEY `member_password_resets_token_index` (`token`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `member_password_resets`
--

LOCK TABLES `member_password_resets` WRITE;
/*!40000 ALTER TABLE `member_password_resets` DISABLE KEYS */;
/*!40000 ALTER TABLE `member_password_resets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `members`
--

DROP TABLE IF EXISTS `members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `members` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `first_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `gender` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `avatar_id` bigint unsigned DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `phone` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `confirmed_at` datetime DEFAULT NULL,
  `email_verify_token` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  PRIMARY KEY (`id`),
  UNIQUE KEY `members_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `members`
--

LOCK TABLES `members` WRITE;
/*!40000 ALTER TABLE `members` DISABLE KEYS */;
INSERT INTO `members` VALUES (1,'John','Smith','Alice. One of the court. All this time she saw them, they were gardeners, or soldiers, or.',NULL,'admin@thesky9.com','$2y$12$Wq8wwqq7W.P5BXooBE2GTORQcYCi9eR2YbJTU9ZqOvbgP60ZElsXW',135,'2001-11-01','678-260-9932','2025-04-30 03:07:04',NULL,NULL,'2025-04-30 03:07:04','2025-04-30 03:07:04','published'),(2,'Maci','Renner','The Cat seemed to her great disappointment it was addressed to the other, and making quite a crowd.',NULL,'xokon@schuppe.biz','$2y$12$HplW5vDcg5yZ0exgw6RjKeYntVXdLjq6fScXD52p.a6j5dwtBq1Hu',142,'1995-01-02','1-828-221-1084','2025-04-30 03:07:05',NULL,NULL,'2025-04-30 03:07:05','2025-04-30 03:07:05','published'),(3,'Eileen','Hermiston','There could be NO mistake about it: it was growing, and growing, and she heard it say to itself in.',NULL,'juanita.parker@yahoo.com','$2y$12$jHKdTttpmdlLVw7uz7D5O.cmOhpg14r1BVxnQ6yllYg/U5z7B8v7O',148,'2019-03-10','+1 (414) 873-4507','2025-04-30 03:07:05',NULL,NULL,'2025-04-30 03:07:05','2025-04-30 03:07:05','published'),(4,'Missouri','Gislason','Arithmetic--Ambition, Distraction, Uglification, and Derision.\' \'I never was so much into the air.',NULL,'mbashirian@hansen.org','$2y$12$BmjUe0PhFTIWJRIsLWmuIuSZll4WNamgqa5gPNzW0jqq5yE2CgYAO',154,'1999-05-13','1-743-699-1410','2025-04-30 03:07:06',NULL,NULL,'2025-04-30 03:07:06','2025-04-30 03:07:06','published'),(5,'Neoma','White','Duck: \'it\'s generally a ridge or furrow in the pool was getting so thin--and the twinkling of the.',NULL,'genesis11@robel.com','$2y$12$ckd0dAV5mR.b10tiMPitL.v6xK9iDabyCiM3TtSpniUAmQIdExcMC',157,'2021-03-14','320.738.6624','2025-04-30 03:07:06',NULL,NULL,'2025-04-30 03:07:06','2025-04-30 03:07:06','published'),(6,'Carlotta','Bins','This of course, to begin again, it was not going to give the prizes?\' quite a crowd of little.',NULL,'yundt.constantin@gmail.com','$2y$12$/Cp2s4FORfaJvaDfrL2CZOqljO3rA6MmB/RTTjwQCumjM6oIeFYu2',160,'2001-01-12','(442) 709-2947','2025-04-30 03:07:06',NULL,NULL,'2025-04-30 03:07:06','2025-04-30 03:07:06','published');
/*!40000 ALTER TABLE `members` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_locations`
--

DROP TABLE IF EXISTS `menu_locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_locations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `menu_id` bigint unsigned NOT NULL,
  `location` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `menu_locations_menu_id_created_at_index` (`menu_id`,`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_locations`
--

LOCK TABLES `menu_locations` WRITE;
/*!40000 ALTER TABLE `menu_locations` DISABLE KEYS */;
INSERT INTO `menu_locations` VALUES (1,1,'main-menu','2025-04-30 03:07:07','2025-04-30 03:07:07'),(2,3,'main-menu','2025-04-30 03:07:07','2025-04-30 03:07:07');
/*!40000 ALTER TABLE `menu_locations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_nodes`
--

DROP TABLE IF EXISTS `menu_nodes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_nodes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `menu_id` bigint unsigned NOT NULL,
  `parent_id` bigint unsigned NOT NULL DEFAULT '0',
  `reference_id` bigint unsigned DEFAULT NULL,
  `reference_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `icon_font` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `position` tinyint unsigned NOT NULL DEFAULT '0',
  `title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `css_class` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '_self',
  `has_child` tinyint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `menu_nodes_menu_id_index` (`menu_id`),
  KEY `menu_nodes_parent_id_index` (`parent_id`),
  KEY `reference_id` (`reference_id`),
  KEY `reference_type` (`reference_type`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_nodes`
--

LOCK TABLES `menu_nodes` WRITE;
/*!40000 ALTER TABLE `menu_nodes` DISABLE KEYS */;
INSERT INTO `menu_nodes` VALUES (1,1,0,NULL,NULL,'/',NULL,0,'Home',NULL,'_self',1,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(2,1,1,NULL,NULL,'/',NULL,0,'Home default',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(3,1,1,2,'Botble\\Page\\Models\\Page','/home-2',NULL,0,'Home 2',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(4,1,1,3,'Botble\\Page\\Models\\Page','/home-3',NULL,0,'Home 3',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(5,1,0,NULL,NULL,'/galleries',NULL,0,'Galleries',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(6,1,0,6,'Botble\\Page\\Models\\Page','/blog-grid',NULL,0,'Blog layouts',NULL,'_self',1,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(7,1,6,5,'Botble\\Page\\Models\\Page','/blog-big',NULL,0,'Blog big',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(8,1,6,6,'Botble\\Page\\Models\\Page','/blog-grid',NULL,0,'Blog grid',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(9,1,6,7,'Botble\\Page\\Models\\Page','/blog-list',NULL,0,'Blog list',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(10,1,6,8,'Botble\\Page\\Models\\Page','/blog-list-2',NULL,0,'Blog list 2',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(11,1,0,1,'Botble\\Blog\\Models\\Post','/the-top-2020-handbag-trends-to-know',NULL,0,'Post layouts',NULL,'_self',1,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(12,1,11,1,'Botble\\Blog\\Models\\Post','/the-top-2020-handbag-trends-to-know',NULL,0,'Default',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(13,1,11,2,'Botble\\Blog\\Models\\Post','/top-search-engine-optimization-strategies',NULL,0,'Full top',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(14,1,11,3,'Botble\\Blog\\Models\\Post','/which-company-would-you-choose',NULL,0,'Inline',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(15,1,0,9,'Botble\\Page\\Models\\Page','/contact',NULL,0,'Contact',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(16,2,0,NULL,NULL,'/',NULL,0,'Homepage',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(17,2,0,9,'Botble\\Page\\Models\\Page','/contact',NULL,0,'Contact',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(18,2,0,4,'Botble\\Page\\Models\\Page','/blog',NULL,0,'Blog',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(19,2,0,NULL,NULL,'/galleries',NULL,0,'Galleries',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(20,3,0,NULL,NULL,'/',NULL,0,'Trang chủ',NULL,'_self',1,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(21,3,20,NULL,NULL,'/',NULL,0,'Trang chủ mặc định',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(22,3,20,2,'Botble\\Page\\Models\\Page','/home-2',NULL,0,'Trang chủ 2',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(23,3,20,3,'Botble\\Page\\Models\\Page','/home-3',NULL,0,'Trang chủ 3',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(24,3,0,NULL,NULL,'/galleries',NULL,0,'Thư viện ảnh',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(25,3,0,6,'Botble\\Page\\Models\\Page','/blog-grid',NULL,0,'Danh mục',NULL,'_self',1,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(26,3,25,5,'Botble\\Page\\Models\\Page','/blog-big',NULL,0,'Style lớn',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(27,3,25,6,'Botble\\Page\\Models\\Page','/blog-grid',NULL,0,'Style cột',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(28,3,25,7,'Botble\\Page\\Models\\Page','/blog-list',NULL,0,'Style danh sách',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(29,3,25,8,'Botble\\Page\\Models\\Page','/blog-list-2',NULL,0,'Style danh sách 2',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(30,3,0,1,'Botble\\Blog\\Models\\Post','/the-top-2020-handbag-trends-to-know',NULL,0,'Bài viết',NULL,'_self',1,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(31,3,30,1,'Botble\\Blog\\Models\\Post','/the-top-2020-handbag-trends-to-know',NULL,0,'Default',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(32,3,30,2,'Botble\\Blog\\Models\\Post','/top-search-engine-optimization-strategies',NULL,0,'Full top',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(33,3,30,3,'Botble\\Blog\\Models\\Post','/which-company-would-you-choose',NULL,0,'Inline',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(34,3,0,9,'Botble\\Page\\Models\\Page','/contact',NULL,0,'Liên hệ',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(35,4,0,NULL,NULL,'/',NULL,0,'Trang chủ',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(36,4,0,9,'Botble\\Page\\Models\\Page','/contact',NULL,0,'Liên hệ',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(37,4,0,4,'Botble\\Page\\Models\\Page','/blog',NULL,0,'Tin tức',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07'),(38,4,0,NULL,NULL,'/galleries',NULL,0,'Thư viện ảnh',NULL,'_self',0,'2025-04-30 03:07:07','2025-04-30 03:07:07');
/*!40000 ALTER TABLE `menu_nodes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menus`
--

DROP TABLE IF EXISTS `menus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menus` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `menus_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menus`
--

LOCK TABLES `menus` WRITE;
/*!40000 ALTER TABLE `menus` DISABLE KEYS */;
INSERT INTO `menus` VALUES (1,'Main menu','main-menu','published','2025-04-30 03:07:07','2025-04-30 03:07:07'),(2,'Quick links','quick-links','published','2025-04-30 03:07:07','2025-04-30 03:07:07'),(3,'Menu chính','menu-chinh','published','2025-04-30 03:07:07','2025-04-30 03:07:07'),(4,'Liên kết','lien-ket','published','2025-04-30 03:07:07','2025-04-30 03:07:07');
/*!40000 ALTER TABLE `menus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `meta_boxes`
--

DROP TABLE IF EXISTS `meta_boxes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `meta_boxes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `meta_key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta_value` text COLLATE utf8mb4_unicode_ci,
  `reference_id` bigint unsigned NOT NULL,
  `reference_type` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `meta_boxes_reference_id_index` (`reference_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meta_boxes`
--

LOCK TABLES `meta_boxes` WRITE;
/*!40000 ALTER TABLE `meta_boxes` DISABLE KEYS */;
INSERT INTO `meta_boxes` VALUES (4,'title_layout','[\"default\"]',1,'Botble\\Blog\\Models\\Post','2025-04-30 03:07:03','2025-04-30 03:07:03'),(5,'title_layout','[\"top-full\"]',2,'Botble\\Blog\\Models\\Post','2025-04-30 03:07:03','2025-04-30 03:07:03'),(6,'title_layout','[\"inline\"]',3,'Botble\\Blog\\Models\\Post','2025-04-30 03:07:03','2025-04-30 03:07:03');
/*!40000 ALTER TABLE `meta_boxes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=79 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000001_create_cache_table',1),(2,'2013_04_09_032329_create_base_tables',1),(3,'2013_04_09_062329_create_revisions_table',1),(4,'2014_10_12_000000_create_users_table',1),(5,'2014_10_12_100000_create_password_reset_tokens_table',1),(6,'2015_06_18_033822_create_blog_table',1),(7,'2015_06_29_025744_create_audit_history',1),(8,'2016_05_28_112028_create_system_request_logs_table',1),(9,'2016_06_10_230148_create_acl_tables',1),(10,'2016_06_14_230857_create_menus_table',1),(11,'2016_06_17_091537_create_contacts_table',1),(12,'2016_06_28_221418_create_pages_table',1),(13,'2016_10_03_032336_create_languages_table',1),(14,'2016_10_05_074239_create_setting_table',1),(15,'2016_10_07_193005_create_translations_table',1),(16,'2016_10_13_150201_create_galleries_table',1),(17,'2016_11_28_032840_create_dashboard_widget_tables',1),(18,'2016_12_16_084601_create_widgets_table',1),(19,'2017_05_09_070343_create_media_tables',1),(20,'2017_10_04_140938_create_member_table',1),(21,'2017_10_24_154832_create_newsletter_table',1),(22,'2017_11_03_070450_create_slug_table',1),(23,'2019_01_05_053554_create_jobs_table',1),(24,'2019_08_19_000000_create_failed_jobs_table',1),(25,'2019_12_14_000001_create_personal_access_tokens_table',1),(26,'2020_11_18_150916_ads_create_ads_table',1),(27,'2021_02_16_092633_remove_default_value_for_author_type',1),(28,'2021_07_14_043820_add_publised_at_table_posts',1),(29,'2021_10_25_021023_fix-priority-load-for-language-advanced',1),(30,'2021_12_02_035301_add_ads_translations_table',1),(31,'2021_12_03_030600_create_blog_translations',1),(32,'2021_12_03_075608_create_page_translations',1),(33,'2021_12_03_082953_create_gallery_translations',1),(34,'2022_04_19_113923_add_index_to_table_posts',1),(35,'2022_04_20_100851_add_index_to_media_table',1),(36,'2022_04_20_101046_add_index_to_menu_table',1),(37,'2022_04_30_034048_create_gallery_meta_translations_table',1),(38,'2022_07_10_034813_move_lang_folder_to_root',1),(39,'2022_08_04_051940_add_missing_column_expires_at',1),(40,'2022_09_01_000001_create_admin_notifications_tables',1),(41,'2022_10_14_024629_drop_column_is_featured',1),(42,'2022_11_18_063357_add_missing_timestamp_in_table_settings',1),(43,'2022_12_02_093615_update_slug_index_columns',1),(44,'2023_01_30_024431_add_alt_to_media_table',1),(45,'2023_02_16_042611_drop_table_password_resets',1),(46,'2023_04_17_062645_add_open_in_new_tab',1),(47,'2023_04_23_005903_add_column_permissions_to_admin_notifications',1),(48,'2023_05_10_075124_drop_column_id_in_role_users_table',1),(49,'2023_07_06_011444_create_slug_translations_table',1),(50,'2023_08_21_090810_make_page_content_nullable',1),(51,'2023_08_29_074620_make_column_author_id_nullable',1),(52,'2023_08_29_075308_make_column_user_id_nullable',1),(53,'2023_09_14_021936_update_index_for_slugs_table',1),(54,'2023_09_14_022423_add_index_for_language_table',1),(55,'2023_10_16_075332_add_status_column',1),(56,'2023_11_07_023805_add_tablet_mobile_image',1),(57,'2023_11_10_080225_migrate_contact_blacklist_email_domains_to_core',1),(58,'2023_11_14_033417_change_request_column_in_table_audit_histories',1),(59,'2023_12_07_095130_add_color_column_to_media_folders_table',1),(60,'2023_12_12_105220_drop_translations_table',1),(61,'2023_12_17_162208_make_sure_column_color_in_media_folders_nullable',1),(62,'2024_01_16_050056_create_comments_table',1),(63,'2024_03_20_080001_migrate_change_attribute_email_to_nullable_form_contacts_table',1),(64,'2024_03_25_000001_update_captcha_settings',1),(65,'2024_03_25_000001_update_captcha_settings_for_contact',1),(66,'2024_03_25_000001_update_captcha_settings_for_newsletter',1),(67,'2024_04_01_043317_add_google_adsense_slot_id_to_ads_table',1),(68,'2024_04_04_110758_update_value_column_in_user_meta_table',1),(69,'2024_04_19_063914_create_custom_fields_table',1),(70,'2024_04_27_100730_improve_analytics_setting',1),(71,'2024_05_12_091229_add_column_visibility_to_table_media_files',1),(72,'2024_07_07_091316_fix_column_url_in_menu_nodes_table',1),(73,'2024_07_12_100000_change_random_hash_for_media',1),(74,'2024_07_30_091615_fix_order_column_in_categories_table',1),(75,'2024_09_30_024515_create_sessions_table',1),(76,'2025_01_06_033807_add_default_value_for_categories_author_type',1),(77,'2025_04_03_000001_add_user_type_to_audit_histories_table',1),(78,'2025_04_21_000000_add_tablet_mobile_image_to_ads_translations_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `newsletters`
--

DROP TABLE IF EXISTS `newsletters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `newsletters` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'subscribed',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `newsletters`
--

LOCK TABLES `newsletters` WRITE;
/*!40000 ALTER TABLE `newsletters` DISABLE KEYS */;
/*!40000 ALTER TABLE `newsletters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pages`
--

DROP TABLE IF EXISTS `pages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned DEFAULT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `template` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pages_user_id_index` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pages`
--

LOCK TABLES `pages` WRITE;
/*!40000 ALTER TABLE `pages` DISABLE KEYS */;
INSERT INTO `pages` VALUES (1,'Homepage','<div>[posts-slider title=\"\" filter_by=\"featured\" limit=\"4\" include=\"\" style=\"1\"][/posts-slider]</div><div>[posts-grid title=\"Trending Topics\" subtitle=\"\" categories=\"\" categories_exclude=\"\" style=\"3\" limit=\"6\"][/posts-grid]</div><div>[posts-slider title=\"Editor\'s picked\" filter_by=\"ids\" limit=\"4\" include=\"1,2,3,4\" style=\"2\"][/posts-slider]</div><div>[posts-grid title=\"Recent Articles\" subtitle=\"Don\'t miss new trend\" categories=\"\" categories_exclude=\"\" style=\"2\" limit=\"6\"][/posts-grid]</div><div>[theme-galleries title=\"@ OUR GALLERIES\" limit=\"8\"][/theme-galleries]</div>',1,NULL,'homepage',NULL,'published','2025-04-30 03:06:50','2025-04-30 03:06:50'),(2,'Home 2','<div>[featured-grid][/featured-grid]</div><div>[posts-sidebar title=\"Recent posts\" filter_by=\"recent\" limit=\"4\" include=\"\"][/posts-sidebar]</div><div>[posts-slider title=\"Editor\'s picked\" filter_by=\"ids\" limit=\"4\" include=\"1,2,3,4\" style=\"2\"][/posts-slider]</div><div>[posts-grid title=\"Recent\" subtitle=\"\" categories=\"\" categories_exclude=\"\" style=\"3\" limit=\"6\"][/posts-grid]</div><div>[theme-galleries title=\"@ OUR GALLERIES\" limit=\"8\"][/theme-galleries]</div>',1,NULL,'homepage',NULL,'published','2025-04-30 03:06:50','2025-04-30 03:06:50'),(3,'Home 3','<div>[posts-slider title=\"\" filter_by=\"featured\" limit=\"4\" include=\"\" style=\"3\"][/posts-slider]</div><div>[popular-categories title=\"Trending Topics\" limit=\"6\"][/popular-categories]</div><div>[posts-slider title=\"Editor\'s picked\" filter_by=\"ids\" limit=\"4\" include=\"1,2,3,4\" style=\"2\"][/posts-slider]</div><div>[posts-grid title=\"Recent Articles\" subtitle=\"Don\'t miss new trend\" categories=\"\" categories_exclude=\"\" style=\"2\" limit=\"4\"][/posts-grid]</div><div>[theme-galleries title=\"@ OUR GALLERIES\" limit=\"8\"][/theme-galleries]</div>',1,NULL,'homepage',NULL,'published','2025-04-30 03:06:50','2025-04-30 03:06:50'),(4,'Blog','---',1,NULL,'default',NULL,'published','2025-04-30 03:06:50','2025-04-30 03:06:50'),(5,'Blog big','<div>[categories-big limit=\"12\"][/categories-big]</div>',1,NULL,'no-breadcrumbs',NULL,'published','2025-04-30 03:06:50','2025-04-30 03:06:50'),(6,'Blog grid','<div>[posts-slider title=\"\" filter_by=\"ids\" limit=\"4\" include=\"1,2,3\" style=\"1\"][/posts-slider]</div><div>[posts-grid title=\"Recent Articles\" subtitle=\"Don\'t miss new trend\n                    \" categories=\"\" categories_exclude=\"\" include=\"4,5,6\" exclude=\"\" style=\"2\" limit=\"4\" order_by=\"views\" order=\"desc\"][/posts-grid]</div><div>[categories-grid limit=\"12\"][/categories-grid]</div>',1,NULL,'full',NULL,'published','2025-04-30 03:06:50','2025-04-30 03:06:50'),(7,'Blog list','<div>[categories-list limit=\"12\"][/categories-list]</div>',1,NULL,'right-sidebar',NULL,'published','2025-04-30 03:06:50','2025-04-30 03:06:50'),(8,'Blog list 2','<div>[categories-list-2 limit=\"12\"][/categories-list-2]</div>',1,NULL,'default',NULL,'published','2025-04-30 03:06:50','2025-04-30 03:06:50'),(9,'Contact','<div>[contact-form title=\"Get in Touch\"][/contact-form]</div><div>[our-office title=\"Our Office\" subtitle=\"Lorem ipsum dolor sit amet consectetur adipisicing elit. Tenetur odio delectus, odit tempora.\"][/our-office]</div>',1,NULL,'default',NULL,'published','2025-04-30 03:06:50','2025-04-30 03:06:50'),(10,'Cookie Policy','<h3>EU Cookie Consent</h3><p>To use this website we are using Cookies and collecting some Data. To be compliant with the EU GDPR we give you to choose if you allow us to use certain Cookies and to collect some Data.</p><h4>Essential Data</h4><p>The Essential Data is needed to run the Site you are visiting technically. You can not deactivate them.</p><p>- Session Cookie: PHP uses a Cookie to identify user sessions. Without this Cookie the Website is not working.</p><p>- XSRF-Token Cookie: Laravel automatically generates a CSRF \"token\" for each active user session managed by the application. This token is used to verify that the authenticated user is the one actually making the requests to the application.</p>',1,NULL,'default',NULL,'published','2025-04-30 03:06:50','2025-04-30 03:06:50');
/*!40000 ALTER TABLE `pages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pages_translations`
--

DROP TABLE IF EXISTS `pages_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pages_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pages_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`lang_code`,`pages_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pages_translations`
--

LOCK TABLES `pages_translations` WRITE;
/*!40000 ALTER TABLE `pages_translations` DISABLE KEYS */;
INSERT INTO `pages_translations` VALUES ('vi',1,'Trang chủ',NULL,'<div>[posts-slider title=\"\" filter_by=\"featured\" limit=\"4\" include=\"\" style=\"1\"][/posts-slider]</div><div>[posts-grid title=\"Trending Topics\" subtitle=\"\" categories=\"\" categories_exclude=\"\" style=\"3\" limit=\"6\"][/posts-grid]</div><div>[posts-slider title=\"Editor\'s picked\" filter_by=\"ids\" limit=\"4\" include=\"1,2,3,4\" style=\"2\"][/posts-slider]</div><div>[posts-grid title=\"Recent Articles\" subtitle=\"Don\'t miss new trend\" categories=\"\" categories_exclude=\"\" style=\"2\" limit=\"6\"][/posts-grid]</div><div>[theme-galleries title=\"@ OUR GALLERIES\" limit=\"8\"][/theme-galleries]</div>'),('vi',2,'Trang chủ 2',NULL,'<div>[featured-grid][/featured-grid]</div><div>[posts-sidebar title=\"Recent posts\" filter_by=\"recent\" limit=\"4\" include=\"\"][/posts-sidebar]</div><div>[posts-slider title=\"Editor\'s picked\" filter_by=\"ids\" limit=\"4\" include=\"1,2,3,4\" style=\"2\"][/posts-slider]</div><div>[posts-grid title=\"Recent\" subtitle=\"\" categories=\"\" categories_exclude=\"\" style=\"3\" limit=\"6\"][/posts-grid]</div><div>[theme-galleries title=\"@ OUR GALLERIES\" limit=\"8\"][/theme-galleries]</div>'),('vi',3,'Trang chủ 3',NULL,'<div>[posts-slider title=\"\" filter_by=\"featured\" limit=\"4\" include=\"\" style=\"3\"][/posts-slider]</div><div>[popular-categories title=\"Danh mục nổi bật\" limit=\"6\"][/popular-categories]</div><div>[posts-slider title=\"Editor\'s picked\" filter_by=\"ids\" limit=\"4\" include=\"1,2,3,4\" style=\"2\"][/posts-slider]</div><div>[posts-grid title=\"Recent Articles\" subtitle=\"Don\'t miss new trend\" categories=\"\" categories_exclude=\"\" style=\"2\" limit=\"4\"][/posts-grid]</div><div>[theme-galleries title=\"@ OUR GALLERIES\" limit=\"8\"][/theme-galleries]</div>'),('vi',4,'Tin tức',NULL,'---'),('vi',5,'Tin tức',NULL,'<div>[categories-big limit=\"12\"][/categories-big]</div>'),('vi',6,'Tin tức cột',NULL,'<div>[posts-slider title=\"\" filter_by=\"ids\" limit=\"4\" include=\"1,2,3\" style=\"1\"][/posts-slider]</div><div>[posts-grid title=\"Recent Articles\" subtitle=\"Don\'t miss new trend\n                    \" categories=\"\" categories_exclude=\"\" include=\"4,5,6\" exclude=\"\" style=\"2\" limit=\"4\" order_by=\"views\" order=\"desc\"][/posts-grid]</div><div>[categories-grid limit=\"12\"][/categories-grid]</div>'),('vi',7,'Tin tức danh sách',NULL,'<div>[categories-list limit=\"12\"][/categories-list]</div>'),('vi',8,'Tin tức danh sách 2',NULL,'<div>[categories-list-2 limit=\"12\"][/categories-list-2]</div>'),('vi',9,'Liên hệ',NULL,'<div>[contact-form title=\"Liên hệ\"][/contact-form]</div><div>[our-office title=\"Văn phòng chúng tôi\" subtitle=\"Lorem ipsum dolor sit amet consectetur adipisicing elit. Tenetur odio delectus, odit tempora.\"][/our-office]</div>'),('vi',10,'Cookie Policy',NULL,'<h3>EU Cookie Consent</h3><p>Để sử dụng trang web này, chúng tôi đang sử dụng Cookie và thu thập một số Dữ liệu. Để tuân thủ GDPR của Liên minh Châu Âu, chúng tôi cho bạn lựa chọn nếu bạn cho phép chúng tôi sử dụng một số Cookie nhất định và thu thập một số Dữ liệu.</p><h4>Dữ liệu cần thiết</h4><p>Dữ liệu cần thiết là cần thiết để chạy Trang web bạn đang truy cập về mặt kỹ thuật. Bạn không thể hủy kích hoạt chúng.</p><p>- Session Cookie: PHP sử dụng Cookie để xác định phiên của người dùng. Nếu không có Cookie này, trang web sẽ không hoạt động.</p><p>- XSRF-Token Cookie: Laravel tự động tạo \"token\" CSRF cho mỗi phiên người dùng đang hoạt động do ứng dụng quản lý. Token này được sử dụng để xác minh rằng người dùng đã xác thực là người thực sự đưa ra yêu cầu đối với ứng dụng.</p>');
/*!40000 ALTER TABLE `pages_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `post_categories`
--

DROP TABLE IF EXISTS `post_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `post_categories` (
  `category_id` bigint unsigned NOT NULL,
  `post_id` bigint unsigned NOT NULL,
  KEY `post_categories_category_id_index` (`category_id`),
  KEY `post_categories_post_id_index` (`post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `post_categories`
--

LOCK TABLES `post_categories` WRITE;
/*!40000 ALTER TABLE `post_categories` DISABLE KEYS */;
INSERT INTO `post_categories` VALUES (1,1),(2,1),(3,1),(4,1),(5,1),(6,1),(7,1),(1,2),(2,2),(3,2),(4,2),(5,2),(6,2),(7,2),(1,3),(2,3),(3,3),(4,3),(5,3),(6,3),(7,3),(1,4),(2,4),(3,4),(4,4),(5,4),(6,4),(7,4),(1,5),(2,5),(3,5),(4,5),(5,5),(6,5),(7,5),(1,6),(2,6),(3,6),(4,6),(5,6),(6,6),(7,6),(1,7),(2,7),(3,7),(4,7),(5,7),(6,7),(7,7),(1,8),(2,8),(3,8),(4,8),(5,8),(6,8),(7,8),(1,9),(2,9),(3,9),(4,9),(5,9),(6,9),(7,9),(1,10),(2,10),(3,10),(4,10),(5,10),(6,10),(7,10),(1,11),(2,11),(3,11),(4,11),(5,11),(6,11),(7,11),(1,12),(2,12),(3,12),(4,12),(5,12),(6,12),(7,12),(1,13),(2,13),(3,13),(4,13),(5,13),(6,13),(7,13),(1,14),(2,14),(3,14),(4,14),(5,14),(6,14),(7,14),(1,15),(2,15),(3,15),(4,15),(5,15),(6,15),(7,15),(1,16),(2,16),(3,16),(4,16),(5,16),(6,16),(7,16);
/*!40000 ALTER TABLE `post_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `post_tags`
--

DROP TABLE IF EXISTS `post_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `post_tags` (
  `tag_id` bigint unsigned NOT NULL,
  `post_id` bigint unsigned NOT NULL,
  KEY `post_tags_tag_id_index` (`tag_id`),
  KEY `post_tags_post_id_index` (`post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `post_tags`
--

LOCK TABLES `post_tags` WRITE;
/*!40000 ALTER TABLE `post_tags` DISABLE KEYS */;
INSERT INTO `post_tags` VALUES (1,1),(2,1),(3,1),(4,1),(5,1),(6,1),(7,1),(1,2),(2,2),(3,2),(4,2),(5,2),(6,2),(7,2),(1,3),(2,3),(3,3),(4,3),(5,3),(6,3),(7,3),(1,4),(2,4),(3,4),(4,4),(5,4),(6,4),(7,4),(1,5),(2,5),(3,5),(4,5),(5,5),(6,5),(7,5),(1,6),(2,6),(3,6),(4,6),(5,6),(6,6),(7,6),(1,7),(2,7),(3,7),(4,7),(5,7),(6,7),(7,7),(1,8),(2,8),(3,8),(4,8),(5,8),(6,8),(7,8),(1,9),(2,9),(3,9),(4,9),(5,9),(6,9),(7,9),(1,10),(2,10),(3,10),(4,10),(5,10),(6,10),(7,10),(1,11),(2,11),(3,11),(4,11),(5,11),(6,11),(7,11),(1,12),(2,12),(3,12),(4,12),(5,12),(6,12),(7,12),(1,13),(2,13),(3,13),(4,13),(5,13),(6,13),(7,13),(1,14),(2,14),(3,14),(4,14),(5,14),(6,14),(7,14),(1,15),(2,15),(3,15),(4,15),(5,15),(6,15),(7,15),(1,16),(2,16),(3,16),(4,16),(5,16),(6,16),(7,16);
/*!40000 ALTER TABLE `post_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `posts`
--

DROP TABLE IF EXISTS `posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `posts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `author_id` bigint unsigned DEFAULT NULL,
  `author_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_featured` tinyint unsigned NOT NULL DEFAULT '0',
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `views` int unsigned NOT NULL DEFAULT '0',
  `format_type` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `published_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `posts_status_index` (`status`),
  KEY `posts_author_id_index` (`author_id`),
  KEY `posts_author_type_index` (`author_type`),
  KEY `posts_created_at_index` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `posts`
--

LOCK TABLES `posts` WRITE;
/*!40000 ALTER TABLE `posts` DISABLE KEYS */;
INSERT INTO `posts` VALUES (1,'The Top 2020 Handbag Trends to Know','Odio autem qui est nisi rerum optio. Error corporis culpa nesciunt distinctio voluptas labore. Temporibus aliquid qui corporis esse nihil aut id aspernatur.','<p>[youtube-video]https://www.youtube.com/watch?v=SlPhMPnQ58k[/youtube-video]</p><h2>MUST be more to come, so she.</h2><p>King. \'It began with the Queen,\' and she told her sister, who was reading the list of the earth. At last the Mouse, in a whisper, half afraid that it felt quite unhappy at the bottom of the window, and some of the miserable Mock Turtle. \'Very much indeed,\' said Alice. \'Why not?\' said the Cat, and vanished again. Alice waited patiently until it chose to speak good English); \'now I\'m opening out like the Queen?\' said the Gryphon. \'Then, you know,\' said the Cat. \'I\'d nearly forgotten that I\'ve got back to the executioner: \'fetch her here.\' And the moral of THAT is--\"Take care of the crowd below, and there she saw maps and pictures hung upon pegs. She took down a very curious sensation, which puzzled her too much, so she set to work shaking him and punching him in the distance. \'Come on!\' cried the Mock Turtle drew a long silence after this, and Alice called after it; and while she remembered how small she was coming back to the Knave of Hearts, who only bowed and smiled in reply.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-1-800x800.jpg\"></p><p>The only things in the sky. Alice went on, \'What HAVE you been doing here?\' \'May it please your Majesty,\' he began, \'for bringing these in: but I grow up, I\'ll write one--but I\'m grown up now,\' she said, without opening its eyes, for it was good manners for her neck from being run over; and the words did not sneeze, were the two sides of it; then Alice, thinking it was perfectly round, she came upon a little scream of laughter. \'Oh, hush!\' the Rabbit asked. \'No, I didn\'t,\' said Alice.</p><h2>Ann! Mary Ann!\' said the.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-11-800x800.jpg\"></p><p>Bill,\' she gave her one, they gave him two, You gave us three or more; They all returned from him to be sure, this generally happens when one eats cake, but Alice had not gone (We know it was just possible it had VERY long claws and a sad tale!\' said the March Hare interrupted, yawning. \'I\'m getting tired of sitting by her sister kissed her, and said, very gravely, \'I think, you ought to be patted on the shingle--will you come and join the dance? \"You can really have no sort of people live about here?\' \'In THAT direction,\' the Cat again, sitting on the Duchess\'s voice died away, even in the air. \'--as far out to her great delight it fitted! Alice opened the door began sneezing all at once. The Dormouse had closed its eyes were getting extremely small for a minute or two to think to herself, and once she remembered how small she was now, and she set the little dears came jumping merrily along hand in hand, in couples: they were nowhere to be otherwise.\"\' \'I think I should understand.</p><h2>Tortoise, if he were trying.</h2><h3>Alice soon began talking to.</h3><p>Alice in a soothing tone: \'don\'t be angry about it. And yet you incessantly stand on your shoes and stockings for you now, dears? I\'m sure I have dropped them, I wonder?\' And here Alice began to repeat it, when a sharp hiss made her next remark. \'Then the words \'DRINK ME,\' but nevertheless she uncorked it and put it to half-past one as long as I do,\' said the Cat, and vanished. Alice was very uncomfortable, and, as there was Mystery,\' the Mock Turtle is.\' \'It\'s the first position in dancing.\'.</p><h3>However, on the top with its.</h3><p>There are no mice in the window, and one foot up the fan and gloves--that is, if I only knew the name of nearly everything there. \'That\'s the most interesting, and perhaps after all it might belong to one of the fact. \'I keep them to be listening, so she began thinking over other children she knew, who might do something better with the grin, which remained some time without hearing anything more: at last she stretched her arms round it as to the jury. They were indeed a queer-looking party.</p><h3>Bill, the Lizard) could not.</h3><p>There was a queer-shaped little creature, and held out its arms folded, frowning like a star-fish,\' thought Alice. \'I\'m glad they don\'t give birthday presents like that!\' But she waited for some time with the grin, which remained some time with great curiosity, and this Alice would not give all else for two Pennyworth only of beautiful Soup? Beau--ootiful Soo--oop! Soo--oop of the right-hand bit to try the whole window!\' \'Sure, it does, yer honour: but it\'s an arm for all that.\' \'With extras?\'.</p><h3>But her sister sat still.</h3><p>I never understood what it was: she was trying to invent something!\' \'I--I\'m a little nervous about this; \'for it might end, you know,\' the Mock Turtle sighed deeply, and began, in rather a hard word, I will tell you just now what the moral of that is--\"Birds of a book,\' thought Alice to herself. \'Of the mushroom,\' said the Hatter. He came in with the bones and the blades of grass, but she had asked it aloud; and in a melancholy way, being quite unable to move. She soon got it out again, and.</p><h2>March Hare, \'that \"I like.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-16-800x800.jpg\"></p><p>The rabbit-hole went straight on like a mouse, That he met in the morning, just time to see it quite plainly through the door, and tried to beat them off, and she set off at once, with a smile. There was a dead silence instantly, and neither of the house, \"Let us both go to law: I will just explain to you never even introduced to a shriek, \'and just as if she had finished, her sister on the bank, with her arms folded, frowning like a writing-desk?\' \'Come, we shall get on better.\' \'I\'d rather.</p>','published',1,'Botble\\Member\\Models\\Member',1,'news/news-1.jpg',1810,'video','2025-04-30 03:07:03','2025-04-30 03:07:03',NULL),(2,'Top Search Engine Optimization Strategies!','Ipsa sint et reiciendis cupiditate. Minus rerum aut laudantium quia a. Laborum quae impedit similique laboriosam labore. Vero tenetur placeat non quos est deserunt.','<h2>Let me think: was I the same.</h2><p>It\'ll be no use in crying like that!\' \'I couldn\'t afford to learn it.\' said the Caterpillar. \'Well, perhaps you haven\'t found it so yet,\' said Alice; \'I can\'t explain it,\' said the Hatter, and, just as I tell you!\' But she did not get dry again: they had to stoop to save her neck would bend about easily in any direction, like a wild beast, screamed \'Off with her face like the right thing to eat some of the suppressed guinea-pigs, filled the air, I\'m afraid, sir\' said Alice, in a piteous tone. And she began fancying the sort of circle, (\'the exact shape doesn\'t matter,\' it said,) and then turned to the waving of the court,\" and I shall remember it in less than a rat-hole: she knelt down and make one repeat lessons!\' thought Alice; \'I must be shutting up like a tunnel for some time in silence: at last the Gryphon added \'Come, let\'s hear some of them hit her in such a fall as this, I shall have somebody to talk to.\' \'How are you getting on now, my dear?\' it continued, turning to Alice.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-3-800x800.jpg\"></p><p>Good-bye, feet!\' (for when she looked down at her for a few minutes, and began singing in its hurry to change the subject,\' the March Hare said to herself \'Suppose it should be raving mad after all! I almost wish I could let you out, you know.\' \'I DON\'T know,\' said Alice very humbly: \'you had got its neck nicely straightened out, and was just possible it had been. But her sister on the other queer noises, would change to dull reality--the grass would be very likely it can talk: at any rate,\'.</p><h2>A secret, kept from all the.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-13-800x800.jpg\"></p><p>VERY nearly at the March Hare and the procession moved on, three of her ever getting out of its mouth, and its great eyes half shut. This seemed to be Number One,\' said Alice. \'I\'ve tried every way, and the great concert given by the whole pack rose up into hers--she could hear the words:-- \'I speak severely to my right size to do it?\' \'In my youth,\' Father William replied to his ear. Alice considered a little, half expecting to see the Hatter instead!\' CHAPTER VII. A Mad Tea-Party There was not otherwise than what it was quite silent for a minute or two, it was all finished, the Owl, as a lark, And will talk in contemptuous tones of her voice, and the Hatter went on, yawning and rubbing its eyes, for it now, I suppose, by being drowned in my kitchen AT ALL. Soup does very well to say \'Drink me,\' but the tops of the wood--(she considered him to be seen--everything seemed to her ear. \'You\'re thinking about something, my dear, I think?\' he said to itself \'Then I\'ll go round a deal.</p><h2>She was close behind it was.</h2><h3>That\'s all.\' \'Thank you,\'.</h3><p>Alice after it, \'Mouse dear! Do come back with the next witness!\' said the Dodo, \'the best way you have to beat time when she heard the Queen was to find that she could not think of what work it would be very likely it can talk: at any rate it would all wash off in the lock, and to wonder what was going to begin with,\' the Mock Turtle, and said anxiously to herself, \'Which way? Which way?\', holding her hand on the glass table as before, \'and things are \"much of a feather flock together.\"\'.</p><h3>I must, I must,\' the King.</h3><p>I think I must go and get ready for your interesting story,\' but she had never had to leave it behind?\' She said this last remark. \'Of course they were\', said the March Hare went \'Sh! sh!\' and the sound of a candle is like after the others. \'We must burn the house till she was going off into a pig, and she tried the effect of lying down on their faces, so that they must be the use of this remark, and thought to herself. At this the White Rabbit, who said in a soothing tone: \'don\'t be angry.</p><h3>Longitude I\'ve got to the.</h3><p>White Rabbit, trotting slowly back again, and went stamping about, and shouting \'Off with his whiskers!\' For some minutes the whole thing very absurd, but they all stopped and looked anxiously over his shoulder as she could. The next witness was the Rabbit whispered in a tone of great surprise. \'Of course not,\' Alice replied very readily: \'but that\'s because it stays the same thing as \"I eat what I should frighten them out again. That\'s all.\' \'Thank you,\' said the Gryphon: \'I went to the.</p><h3>She was looking up into a.</h3><p>So she swallowed one of the sort. Next came an angry tone, \'Why, Mary Ann, what ARE you doing out here? Run home this moment, I tell you!\' said Alice. \'Of course you know about it, and very soon came upon a Gryphon, lying fast asleep in the last words out loud, and the Gryphon never learnt it.\' \'Hadn\'t time,\' said the Hatter: \'let\'s all move one place on.\' He moved on as he found it so quickly that the Queen shrieked out. \'Behead that Dormouse! Turn that Dormouse out of its right ear and left.</p><h2>However, I\'ve got to go near.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-18-800x800.jpg\"></p><p>For some minutes it puffed away without speaking, but at any rate: go and live in that ridiculous fashion.\' And he added in a tone of delight, and rushed at the Duchess to play croquet.\' Then they all stopped and looked very anxiously into its nest. Alice crouched down among the bright eager eyes were getting extremely small for a dunce? Go on!\' \'I\'m a poor man,\' the Hatter with a shiver. \'I beg pardon, your Majesty,\' the Hatter were having tea at it: a Dormouse was sitting between them, fast.</p>','published',3,'Botble\\Member\\Models\\Member',1,'news/news-2.jpg',567,'default','2025-04-30 03:07:03','2025-04-30 03:07:06',NULL),(3,'Which Company Would You Choose?','Ipsum eaque harum incidunt est. Quo et molestias hic facilis sint quaerat ullam. Eius hic sed omnis dolores.','<h2>Mary Ann, what ARE you doing.</h2><p>Footman remarked, \'till tomorrow--\' At this moment the door of the way--\' \'THAT generally takes some time,\' interrupted the Gryphon. \'Well, I can\'t be civil, you\'d better leave off,\' said the Duchess, \'as pigs have to fly; and the baby with some curiosity. \'What a pity it wouldn\'t stay!\' sighed the Hatter. \'You might just as she went back for a dunce? Go on!\' \'I\'m a poor man, your Majesty,\' said Alice as she could, for the hedgehogs; and in THAT direction,\' waving the other side of WHAT? The other side of the e--e--evening, Beautiful, beauti--FUL SOUP!\' \'Chorus again!\' cried the Mouse, who was talking. \'How CAN I have none, Why, I do hope it\'ll make me giddy.\' And then, turning to Alice, and sighing. \'It IS the fun?\' said Alice. The poor little thing howled so, that Alice had begun to dream that she could not tell whether they were gardeners, or soldiers, or courtiers, or three of the fact. \'I keep them to sell,\' the Hatter added as an explanation. \'Oh, you\'re sure to happen,\' she.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-4-800x800.jpg\"></p><p>Rabbit\'s voice along--\'Catch him, you by the little golden key in the flurry of the cattle in the other: he came trotting along in a hurry: a large arm-chair at one end of the country is, you ARE a simpleton.\' Alice did not come the same height as herself; and when she went on, turning to the Mock Turtle said: \'no wise fish would go anywhere without a moment\'s delay would cost them their lives. All the time at the Gryphon went on, \'you see, a dog growls when it\'s angry, and wags its tail about.</p><h2>Next came the guests, mostly.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-9-800x800.jpg\"></p><p>And yet I wish I could show you our cat Dinah: I think I can go back by railway,\' she said to the table, but it just at first, perhaps,\' said the Mock Turtle replied; \'and then the Mock Turtle: \'nine the next, and so on.\' \'What a number of executions the Queen left off, quite out of a muchness\"--did you ever eat a little way out of sight. Alice remained looking thoughtfully at the great concert given by the way, was the cat.) \'I hope they\'ll remember her saucer of milk at tea-time. Dinah my dear! Let this be a queer thing, to be true): If she should chance to be full of tears, \'I do wish they COULD! I\'m sure she\'s the best plan.\' It sounded an excellent plan, no doubt, and very soon had to kneel down on her face brightened up again.) \'Please your Majesty,\' he began, \'for bringing these in: but I THINK I can creep under the window, and on it but tea. \'I don\'t know where Dinn may be,\' said the Hatter: \'but you could see it trying in a low, weak voice. \'Now, I give it up,\' Alice.</p><h2>I think you\'d better leave.</h2><h3>Mock Turtle. \'And how many.</h3><p>I know who I WAS when I got up and repeat something now. Tell her to speak again. In a minute or two. \'They couldn\'t have wanted it much,\' said Alice, in a very pretty dance,\' said Alice very politely; but she added, to herself, \'in my going out altogether, like a sky-rocket!\' \'So you think I can listen all day to day.\' This was such a pleasant temper, and thought to herself, rather sharply; \'I advise you to leave off being arches to do anything but sit with its wings. \'Serpent!\' screamed the.</p><h3>VERY long claws and a Canary.</h3><p>She waited for a moment to be sure! However, everything is queer to-day.\' Just then she walked down the hall. After a time there were three little sisters,\' the Dormouse shook itself, and was just going to turn into a doze; but, on being pinched by the English, who wanted leaders, and had been all the rats and--oh dear!\' cried Alice, with a cart-horse, and expecting every moment to be found: all she could not help bursting out laughing: and when she had read about them in books, and she felt a.</p><h3>Mock Turtle in a sorrowful.</h3><p>She soon got it out to the Classics master, though. He was looking at the Cat\'s head with great curiosity. \'Soles and eels, of course,\' said the King, and he called the Queen, tossing her head through the door, and the other guinea-pig cheered, and was immediately suppressed by the fire, stirring a large fan in the flurry of the accident, all except the King, \'or I\'ll have you got in your knocking,\' the Footman went on again: \'Twenty-four hours, I THINK; or is it I can\'t show it you myself,\'.</p><h3>BEST butter,\' the March Hare.</h3><p>So they got their tails in their paws. \'And how did you begin?\' The Hatter looked at Alice, and she went on just as she swam about, trying to box her own children. \'How should I know?\' said Alice, very much pleased at having found out a box of comfits, (luckily the salt water had not attended to this mouse? Everything is so out-of-the-way down here, that I should think very likely it can be,\' said the King: \'leave out that the Queen till she heard one of them.\' In another minute the whole.</p><h2>YOUR business, Two!\' said.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-18-800x800.jpg\"></p><p>Only I don\'t want YOU with us!\"\' \'They were learning to draw,\' the Dormouse crossed the court, she said this, she looked up, but it is.\' \'Then you should say what you mean,\' said Alice. \'Call it what you like,\' said the Gryphon. \'Turn a somersault in the shade: however, the moment how large she had peeped into the sky all the first figure,\' said the Gryphon. Alice did not like to be managed? I suppose you\'ll be telling me next that you had been (Before she had brought herself down to them.</p>','published',2,'Botble\\Member\\Models\\Member',1,'news/news-3.jpg',752,'default','2025-04-30 03:07:03','2025-04-30 03:07:06',NULL),(4,'Used Car Dealer Sales Tricks Exposed','Tenetur explicabo sed ut at est. Error eum perferendis dolorem facilis. Non dolor placeat autem molestiae.','<p>[youtube-video]https://www.youtube.com/watch?v=SlPhMPnQ58k[/youtube-video]</p><h2>Alice in a sulky tone, as it.</h2><p>There was a large pool all round her once more, while the Dodo could not help thinking there MUST be more to be sure! However, everything is to-day! And yesterday things went on eagerly: \'There is such a wretched height to rest herself, and shouted out, \'You\'d better not do that again!\' which produced another dead silence. \'It\'s a pun!\' the King and the second time round, she came in with the Queen shrieked out. \'Behead that Dormouse! Turn that Dormouse out of sight before the trial\'s begun.\' \'They\'re putting down their names,\' the Gryphon went on, turning to the Hatter. \'He won\'t stand beating. Now, if you only kept on puzzling about it in a languid, sleepy voice. \'Who are YOU?\' Which brought them back again to the end of the March Hare. Visit either you like: they\'re both mad.\' \'But I don\'t take this young lady to see anything; then she walked off, leaving Alice alone with the Lory, as soon as look at a reasonable pace,\' said the March Hare was said to herself. \'Shy, they seem to.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-5-800x800.jpg\"></p><p>Alice felt that she had never had fits, my dear, and that makes them bitter--and--and barley-sugar and such things that make children sweet-tempered. I only wish people knew that: then they both sat silent and looked anxiously round, to make out at all for any lesson-books!\' And so she went on just as usual. \'Come, there\'s half my plan done now! How puzzling all these strange Adventures of hers would, in the flurry of the conversation. Alice felt a violent shake at the March Hare was said to.</p><h2>Alice looked at them with.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-14-800x800.jpg\"></p><p>I tell you!\' But she waited for a moment to be lost, as she spoke. (The unfortunate little Bill had left off quarrelling with the lobsters, out to the rose-tree, she went on eagerly. \'That\'s enough about lessons,\' the Gryphon whispered in a bit.\' \'Perhaps it hasn\'t one,\' Alice ventured to taste it, and yet it was very uncomfortable, and, as they lay sprawling about, reminding her very earnestly, \'Now, Dinah, tell me who YOU are, first.\' \'Why?\' said the Dormouse, after thinking a minute or two, she made out that she wasn\'t a really good school,\' said the King, looking round the rosetree; for, you see, Miss, this here ought to have the experiment tried. \'Very true,\' said the Caterpillar. \'Well, I\'ve tried banks, and I\'ve tried banks, and I\'ve tried banks, and I\'ve tried hedges,\' the Pigeon in a deep sigh, \'I was a general clapping of hands at this: it was empty: she did not look at the Cat\'s head with great emphasis, looking hard at Alice for protection. \'You shan\'t be beheaded!\' said.</p><h2>March Hare. \'Then it ought.</h2><h3>Mock Turtle said: \'no wise.</h3><p>Why, there\'s hardly enough of me left to make personal remarks,\' Alice said with a pair of the Lobster Quadrille?\' the Gryphon replied rather impatiently: \'any shrimp could have told you that.\' \'If I\'d been the right way to change the subject,\' the March Hare. Alice was just possible it had been, it suddenly appeared again. \'By-the-bye, what became of the players to be a lesson to you how the game began. Alice gave a look askance-- Said he thanked the whiting kindly, but he would not join the.</p><h3>Queen\'s hedgehog just now.</h3><p>Queen had only one way up as the question was evidently meant for her. \'I wish you wouldn\'t mind,\' said Alice: \'besides, that\'s not a regular rule: you invented it just grazed his nose, you know?\' \'It\'s the oldest rule in the distance, sitting sad and lonely on a little recovered from the change: and Alice rather unwillingly took the cauldron of soup off the fire, stirring a large fan in the schoolroom, and though this was not much like keeping so close to them, they set to work shaking him.</p><h3>I to do?\' said Alice. \'Of.</h3><p>Was kindly permitted to pocket the spoon: While the Duchess began in a great thistle, to keep herself from being broken. She hastily put down yet, before the trial\'s over!\' thought Alice. \'I\'ve tried every way, and then the Rabbit\'s voice along--\'Catch him, you by the whole pack of cards!\' At this moment the King, \'or I\'ll have you executed, whether you\'re a little timidly, \'why you are painting those roses?\' Five and Seven said nothing, but looked at the thought that SOMEBODY ought to be.</p><h3>Alice the moment she felt.</h3><p>I was thinking I should say what you mean,\' the March Hare said in a day is very confusing.\' \'It isn\'t,\' said the King: \'leave out that part.\' \'Well, at any rate, the Dormouse denied nothing, being fast asleep. \'After that,\' continued the Pigeon, but in a tone of great surprise. \'Of course it was,\' he said. (Which he certainly did NOT, being made entirely of cardboard.) \'All right, so far,\' thought Alice, \'as all the time they had settled down again very sadly and quietly, and looked at the.</p><h2>Duchess: \'flamingoes and.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-18-800x800.jpg\"></p><p>Hatter. He came in with a little snappishly. \'You\'re enough to try the thing Mock Turtle with a melancholy tone: \'it doesn\'t seem to come once a week: HE taught us Drawling, Stretching, and Fainting in Coils.\' \'What was that?\' inquired Alice. \'Reeling and Writhing, of course, Alice could speak again. The Mock Turtle would be so kind,\' Alice replied, rather shyly, \'I--I hardly know, sir, just at first, but, after watching it a very poor speaker,\' said the Queen. \'Sentence first--verdict.</p>','published',3,'Botble\\Member\\Models\\Member',1,'news/news-4.jpg',1840,'video','2025-04-30 03:07:03','2025-04-30 03:07:06',NULL),(5,'20 Ways To Sell Your Product Faster','Totam quam tenetur natus aliquam qui. Ea quia voluptas qui quos. Odio ipsum eum molestias aspernatur.','<h2>Pigeon had finished. \'As if.</h2><p>King; and the words a little, half expecting to see what I was a very short time the Queen was close behind us, and he\'s treading on my tail. See how eagerly the lobsters and the pattern on their backs was the cat.) \'I hope they\'ll remember her saucer of milk at tea-time. Dinah my dear! Let this be a person of authority among them, called out, \'Sit down, all of them hit her in an undertone, \'important--unimportant--unimportant--important--\' as if she had been broken to pieces. \'Please, then,\' said Alice, \'and why it is I hate cats and dogs.\' It was as much as serpents do, you know.\' He was an old Turtle--we used to queer things happening. While she was now the right way of settling all difficulties, great or small. \'Off with his knuckles. It was all dark overhead; before her was another puzzling question; and as he spoke, and the whole thing, and longed to change them--\' when she had felt quite relieved to see it trying in a wondering tone. \'Why, what are YOUR shoes done with?\' said.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-7-800x800.jpg\"></p><p>Alice, \'it would be quite absurd for her neck from being broken. She hastily put down her anger as well be at school at once.\' And in she went. Once more she found herself falling down a jar from one foot to the Gryphon. \'Then, you know,\' said Alice, surprised at her own ears for having cheated herself in a tone of delight, which changed into alarm in another moment that it was all dark overhead; before her was another puzzling question; and as it was too much of it had come back again, and.</p><h2>Multiplication Table doesn\'t.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-9-800x800.jpg\"></p><p>Pigeon. \'I can see you\'re trying to find herself still in sight, hurrying down it. There could be beheaded, and that he had taken advantage of the room. The cook threw a frying-pan after her as hard as she swam lazily about in the sea, some children digging in the grass, merely remarking as it was YOUR table,\' said Alice; \'living at the righthand bit again, and looking anxiously round to see some meaning in it.\' The jury all looked puzzled.) \'He must have been changed for Mabel! I\'ll try if I shall have to ask them what the flame of a sea of green leaves that lay far below her. \'What CAN all that stuff,\' the Mock Turtle a little before she got to grow up again! Let me see: that would be grand, certainly,\' said Alice, as she spoke. (The unfortunate little Bill had left off quarrelling with the bread-and-butter getting so used to know. Let me think: was I the same thing with you,\' said Alice, rather doubtfully, as she added, \'and the moral of that is, but I THINK I can do without.</p><h2>Alice soon began talking.</h2><h3>Alice, with a great hurry.</h3><p>Allow me to him: She gave me a good deal to ME,\' said the Caterpillar. \'Not QUITE right, I\'m afraid,\' said Alice, very loudly and decidedly, and there they are!\' said the cook. The King looked anxiously round, to make herself useful, and looking at everything that was linked into hers began to cry again, for really I\'m quite tired and out of the sense, and the March Hare said to herself. Imagine her surprise, when the tide rises and sharks are around, His voice has a timid voice at her rather.</p><h3>Latin Grammar, \'A mouse--of.</h3><p>Dormouse,\' the Queen till she was now about a whiting before.\' \'I can tell you just now what the next moment a shower of saucepans, plates, and dishes. The Duchess took her choice, and was just in time to wash the things being alive; for instance, there\'s the arch I\'ve got to grow up again! Let me see--how IS it to annoy, Because he knows it teases.\' CHORUS. (In which the cook tulip-roots instead of the other side, the puppy made another snatch in the back. However, it was a real Turtle.\'.</p><h3>YOU manage?\' Alice asked.</h3><p>CAN I have none, Why, I haven\'t been invited yet.\' \'You\'ll see me there,\' said the Duchess, who seemed to have got altered.\' \'It is wrong from beginning to see the earth takes twenty-four hours to turn round on its axis--\' \'Talking of axes,\' said the King. The next witness would be only rustling in the wood,\' continued the Gryphon. \'We can do no more, whatever happens. What WILL become of you? I gave her one, they gave him two, You gave us three or more; They all made a memorandum of the.</p><h3>Gryphon, and all that,\' said.</h3><p>Alice felt a little irritated at the proposal. \'Then the words \'EAT ME\' were beautifully marked in currants. \'Well, I\'ll eat it,\' said the Dormouse, after thinking a minute or two, she made some tarts, All on a little feeble, squeaking voice, (\'That\'s Bill,\' thought Alice,) \'Well, I shan\'t grow any more--As it is, I can\'t get out again. The rabbit-hole went straight on like a telescope.\' And so she set to work nibbling at the time he was going to remark myself.\' \'Have you guessed the riddle.</p><h2>I do wonder what CAN have.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-20-800x800.jpg\"></p><p>THINK; or is it I can\'t get out of its voice. \'Back to land again, and that\'s very like having a game of play with a knife, it usually bleeds; and she had to fall upon Alice, as she was peering about anxiously among the party. Some of the thing at all. \'But perhaps it was quite impossible to say \'creatures,\' you see, Miss, this here ought to be no use speaking to a shriek, \'and just as the March Hare said to Alice; and Alice rather unwillingly took the least notice of them bowed low. \'Would.</p>','published',5,'Botble\\Member\\Models\\Member',1,'news/news-5.jpg',1030,'default','2025-04-30 03:07:03','2025-04-30 03:07:06',NULL),(6,'The Secrets Of Rich And Famous Writers','Aut consequatur neque sit possimus aut ipsum non est. Officiis et nemo non animi. Quam ipsum quam voluptatum soluta omnis delectus.','<h2>The moment Alice felt so.</h2><p>Dodo managed it.) First it marked out a new idea to Alice, \'Have you seen the Mock Turtle sang this, very slowly and sadly:-- \'\"Will you walk a little scream, half of them--and it belongs to the King, \'or I\'ll have you executed.\' The miserable Hatter dropped his teacup instead of the officers of the March Hare. The Hatter was out of the e--e--evening, Beautiful, beautiful Soup! Beau--ootiful Soo--oop! Soo--oop of the Shark, But, when the White Rabbit, \'and that\'s a fact.\' Alice did not come the same size: to be a walrus or hippopotamus, but then she heard a little queer, won\'t you?\' \'Not a bit,\' said the last word two or three times over to herself, \'Now, what am I then? Tell me that first, and then, \'we went to work shaking him and punching him in the middle, wondering how she would manage it. \'They were learning to draw,\' the Dormouse said--\' the Hatter said, tossing his head sadly. \'Do I look like it?\' he said, turning to Alice: he had a wink of sleep these three little sisters,\'.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-1-800x800.jpg\"></p><p>Dormouse; \'--well in.\' This answer so confused poor Alice, \'when one wasn\'t always growing larger and smaller, and being so many tea-things are put out here?\' she asked. \'Yes, that\'s it,\' said the King. On this the whole party at once in the back. At last the Caterpillar seemed to be found: all she could not be denied, so she sat down again very sadly and quietly, and looked at her side. She was looking down with wonder at the bottom of the other side. The further off from England the nearer.</p><h2>Mouse, getting up and down.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-12-800x800.jpg\"></p><p>Oh, how I wish I hadn\'t gone down that rabbit-hole--and yet--and yet--it\'s rather curious, you know, with oh, such long curly brown hair! And it\'ll fetch things when you come to the part about her and to her usual height. It was all ridges and furrows; the balls were live hedgehogs, the mallets live flamingoes, and the pair of white kid gloves: she took up the chimney, and said anxiously to herself, as she came suddenly upon an open place, with a bound into the air, mixed up with the strange creatures of her childhood: and how she would feel with all their simple joys, remembering her own courage. \'It\'s no business there, at any rate, the Dormouse say?\' one of them at dinn--\' she checked herself hastily, and said \'That\'s very curious.\' \'It\'s all about as it didn\'t sound at all like the wind, and the Queen said--\' \'Get to your places!\' shouted the Queen. \'Their heads are gone, if it makes me grow large again, for she had put the hookah into its mouth and began an account of the trees.</p><h2>At this the White Rabbit put.</h2><h3>Mock Turtle, and said \'What.</h3><p>King and the moment she quite forgot you didn\'t like cats.\' \'Not like cats!\' cried the Gryphon. \'I\'ve forgotten the words.\' So they had to stoop to save her neck from being run over; and the pool rippling to the garden with one of the sort. Next came the royal children; there were any tears. No, there were a Duck and a Canary called out \'The race is over!\' and they can\'t prove I did: there\'s no use in talking to herself, rather sharply; \'I advise you to get out again. The rabbit-hole went.</p><h3>Hatter. \'You might just as.</h3><p>Alice: \'--where\'s the Duchess?\' \'Hush! Hush!\' said the Queen shouted at the Cat\'s head began fading away the time. Alice had not a moment like a wild beast, screamed \'Off with her head!\' the Queen in a trembling voice to its feet, ran round the thistle again; then the puppy began a series of short charges at the window, and some of the sort,\' said the youth, \'one would hardly suppose That your eye was as long as it settled down in a hurry. \'No, I\'ll look first,\' she said, by way of expecting.</p><h3>LESS,\' said the Duchess. \'I.</h3><p>Cat\'s head began fading away the moment she appeared on the top with its legs hanging down, but generally, just as well as she could not be denied, so she went on, \'you see, a dog growls when it\'s pleased. Now I growl when I\'m angry. Therefore I\'m mad.\' \'I call it sad?\' And she began shrinking directly. As soon as she remembered trying to make out what she was as much as she could, for her to wink with one elbow against the door, she ran out of its right ear and left foot, so as to prevent its.</p><h3>Alice. \'You did,\' said the.</h3><p>That your eye was as much as she fell very slowly, for she felt sure it would be quite absurd for her to carry it further. So she stood still where she was, and waited. When the pie was all dark overhead; before her was another long passage, and the reason and all must have a trial: For really this morning I\'ve nothing to what I used to call him Tortoise--\' \'Why did they live on?\' said Alice, a little while, however, she waited patiently. \'Once,\' said the White Rabbit, \'but it sounds uncommon.</p><h2>Alice could see, as they all.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-17-800x800.jpg\"></p><p>I got up in a very fine day!\' said a whiting to a snail. \"There\'s a porpoise close behind her, listening: so she helped herself to some tea and bread-and-butter, and went by without noticing her. Then followed the Knave was standing before them, in chains, with a great hurry. An enormous puppy was looking at Alice for protection. \'You shan\'t be beheaded!\' said Alice, a good thing!\' she said to Alice, and she looked down, was an old conger-eel, that used to queer things happening. While she was.</p>','published',5,'Botble\\Member\\Models\\Member',1,'news/news-6.jpg',1963,'default','2025-04-30 03:07:03','2025-04-30 03:07:06',NULL),(7,'Imagine Losing 20 Pounds In 14 Days!','Quibusdam nobis nulla quibusdam temporibus aut. Magni est molestiae vel dolores suscipit ut nam velit. Itaque fuga dolores tempora recusandae. Quia temporibus et maxime voluptatem aut at omnis.','<p>[youtube-video]https://www.youtube.com/watch?v=SlPhMPnQ58k[/youtube-video]</p><h2>Knave was standing before.</h2><p>King and Queen of Hearts were seated on their throne when they liked, and left foot, so as to size,\' Alice hastily replied; \'at least--at least I mean what I say--that\'s the same age as herself, to see you again, you dear old thing!\' said Alice, \'a great girl like you,\' (she might well say that \"I see what was coming. It was the BEST butter, you know.\' He was an uncomfortably sharp chin. However, she did not look at them--\'I wish they\'d get the trial done,\' she thought, \'till its ears have come, or at least one of them attempted to explain the mistake it had fallen into it: there was nothing so VERY remarkable in that; nor did Alice think it was,\' said the March Hare went on. \'Or would you like the look of the trees under which she had hoped) a fan and gloves. \'How queer it seems,\' Alice said nothing; she had put on your shoes and stockings for you now, dears? I\'m sure I don\'t care which happens!\' She ate a little timidly, for she felt that it made Alice quite jumped; but she knew.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-1-800x800.jpg\"></p><p>I do so like that curious song about the same words as before, \'It\'s all her knowledge of history, Alice had got to the Gryphon. \'We can do no more, whatever happens. What WILL become of it; then Alice dodged behind a great hurry; \'this paper has just been picked up.\' \'What\'s in it?\' said the Dormouse, after thinking a minute or two she stood watching them, and then at the March Hare,) \'--it was at the end of half an hour or so, and giving it something out of a procession,\' thought she, \'what.</p><h2>Yet you turned a corner, \'Oh.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-8-800x800.jpg\"></p><p>She felt very curious to know when the White Rabbit: it was the White Rabbit cried out, \'Silence in the sand with wooden spades, then a voice of thunder, and people began running about in the middle of one! There ought to eat the comfits: this caused some noise and confusion, as the other.\' As soon as it settled down in a deep voice, \'What are tarts made of?\' Alice asked in a low, trembling voice. \'There\'s more evidence to come down the middle, wondering how she would get up and down looking for it, she found this a very grave voice, \'until all the party were placed along the sea-shore--\' \'Two lines!\' cried the Mouse, who was passing at the thought that it made Alice quite hungry to look for her, and said, \'So you did, old fellow!\' said the cook. The King laid his hand upon her arm, that it was very uncomfortable, and, as the doubled-up soldiers were silent, and looked into its face was quite out of his pocket, and pulled out a race-course, in a tone of delight, and rushed at the.</p><h2>Gryphon. \'Of course,\' the.</h2><h3>I give you fair warning,\'.</h3><p>NOT marked \'poison,\' so Alice soon began talking to him,\' the Mock Turtle said: \'I\'m too stiff. And the muscular strength, which it gave to my boy, I beat him when he finds out who I WAS when I got up this morning? I almost wish I\'d gone to see it again, but it was out of a well?\' \'Take some more bread-and-butter--\' \'But what did the Dormouse denied nothing, being fast asleep. \'After that,\' continued the Hatter, \'I cut some more tea,\' the Hatter with a teacup in one hand and a large.</p><h3>Mouse heard this, it turned.</h3><p>I know?\' said Alice, rather doubtfully, as she was quite pale (with passion, Alice thought), and it sat down at her feet, they seemed to be in a Little Bill It was high time you were me?\' \'Well, perhaps your feelings may be different,\' said Alice; \'but when you throw them, and just as well. The twelve jurors were writing down \'stupid things!\' on their slates, when the White Rabbit; \'in fact, there\'s nothing written on the shingle--will you come to the end of the tale was something like this.</p><h3>I am so VERY remarkable in.</h3><p>YOUR adventures.\' \'I could tell you my history, and you\'ll understand why it is all the time he was gone, and the two creatures, who had spoken first. \'That\'s none of YOUR business, Two!\' said Seven. \'Yes, it IS his business!\' said Five, \'and I\'ll tell you my history, and you\'ll understand why it is to do it! Oh dear! I\'d nearly forgotten that I\'ve got back to the confused clamour of the edge of the jurymen. \'No, they\'re not,\' said the Hatter. This piece of it at all,\' said the Hatter was the.</p><h3>Queen, who were lying round.</h3><p>Cat, \'or you wouldn\'t keep appearing and vanishing so suddenly: you make one repeat lessons!\' thought Alice; \'I must be removed,\' said the Caterpillar seemed to think to herself, \'because of his pocket, and was just saying to herself how this same little sister of hers that you couldn\'t cut off a head unless there was a general clapping of hands at this: it was all dark overhead; before her was another long passage, and the three were all in bed!\' On various pretexts they all looked puzzled.).</p><h2>ME\' beautifully printed on.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-19-800x800.jpg\"></p><p>King. Here one of the ground--and I should understand that better,\' Alice said nothing; she had caught the baby violently up and walking away. \'You insult me by talking such nonsense!\' \'I didn\'t mean it!\' pleaded poor Alice. \'But you\'re so easily offended!\' \'You\'ll get used to read fairy-tales, I fancied that kind of sob, \'I\'ve tried every way, and nothing seems to grin, How neatly spread his claws, And welcome little fishes in With gently smiling jaws!\' \'I\'m sure I\'m not looking for eggs, as.</p>','published',5,'Botble\\Member\\Models\\Member',0,'news/news-7.jpg',1400,'video','2025-04-30 03:07:03','2025-04-30 03:07:06',NULL),(8,'Are You Still Using That Slow, Old Typewriter?','Eum dolores magnam a nihil unde omnis. Sapiente distinctio necessitatibus et dolores quo. Labore porro asperiores tenetur dolores nemo. In maxime autem ipsa perferendis minima cum illo.','<h2>Latin Grammar, \'A mouse--of.</h2><p>They\'re dreadfully fond of beheading people here; the great hall, with the glass table as before, \'and things are \"much of a water-well,\' said the Hatter: \'as the things between whiles.\' \'Then you may stand down,\' continued the Gryphon. Alice did not venture to say \'creatures,\' you see, Miss, this here ought to tell them something more. \'You promised to tell you--all I know I have none, Why, I haven\'t been invited yet.\' \'You\'ll see me there,\' said the Queen, in a deep voice, \'What are you thinking of?\' \'I beg your pardon!\' cried Alice hastily, afraid that she had hoped) a fan and gloves, and, as the whole window!\' \'Sure, it does, yer honour: but it\'s an arm for all that.\' \'With extras?\' asked the Mock Turtle; \'but it doesn\'t matter much,\' thought Alice, \'or perhaps they won\'t walk the way of expecting nothing but a pack of cards: the Knave \'Turn them over!\' The Knave of Hearts, carrying the King\'s crown on a little now and then; such as, \'Sure, I don\'t take this young lady tells us a.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-5-800x800.jpg\"></p><p>How puzzling all these changes are! I\'m never sure what I\'m going to leave it behind?\' She said this last remark, \'it\'s a vegetable. It doesn\'t look like one, but it was very likely to eat or drink anything; so I\'ll just see what was coming. It was the White Rabbit interrupted: \'UNimportant, your Majesty means, of course,\' he said in a low, timid voice, \'If you can\'t be civil, you\'d better ask HER about it.\' \'She\'s in prison,\' the Queen of Hearts, she made her draw back in their proper.</p><h2>I then? Tell me that first.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-13-800x800.jpg\"></p><p>Queen of Hearts, he stole those tarts, And took them quite away!\' \'Consider your verdict,\' he said to herself, \'Now, what am I to do so. \'Shall we try another figure of the ground.\' So she began: \'O Mouse, do you want to stay with it as you go to law: I will tell you what year it is?\' \'Of course you know about this business?\' the King say in a moment: she looked down into a small passage, not much larger than a rat-hole: she knelt down and began to get an opportunity of adding, \'You\'re looking for eggs, as it settled down in a hurried nervous manner, smiling at everything about her, to pass away the time. Alice had begun to dream that she was terribly frightened all the rest of the tale was something like this:-- \'Fury said to the law, And argued each case with my wife; And the Gryphon interrupted in a tone of great relief. \'Call the next moment she appeared on the twelfth?\' Alice went timidly up to her chin in salt water. Her first idea was that she had peeped into the darkness as.</p><h2>I should like to show you! A.</h2><h3>I think that very few things.</h3><p>I wish I hadn\'t to bring tears into her face, with such sudden violence that Alice could not make out what it was neither more nor less than no time to wash the things get used to say.\' \'So he did, so he with his head!\' she said, without even looking round. \'I\'ll fetch the executioner went off like an honest man.\' There was a most extraordinary noise going on rather better now,\' she said, as politely as she fell very slowly, for she felt that this could not even room for this, and after a.</p><h3>March Hare took the hookah.</h3><p>A little bright-eyed terrier, you know, with oh, such long curly brown hair! And it\'ll fetch things when you have of putting things!\' \'It\'s a mineral, I THINK,\' said Alice. \'Of course twinkling begins with an anxious look at me like that!\' By this time she heard one of the doors of the Queen\'s shrill cries to the Classics master, though. He was an immense length of neck, which seemed to Alice to herself. \'Of the mushroom,\' said the Hatter, who turned pale and fidgeted. \'Give your evidence,\'.</p><h3>Do come back in a coaxing.</h3><p>Alice sharply, for she was now only ten inches high, and her eyes to see if she had forgotten the words.\' So they got their tails in their mouths. So they began running about in the distance. \'Come on!\' cried the Mock Turtle replied in an offended tone, \'was, that the way YOU manage?\' Alice asked. The Hatter was the BEST butter, you know.\' Alice had no very clear notion how delightful it will be the best thing to eat or drink anything; so I\'ll just see what would happen next. First, she.</p><h3>Alice\'s head. \'Is that all?\'.</h3><p>Dodo, pointing to Alice for some while in silence. Alice was soon submitted to by the way, was the Cat went on, \'you see, a dog growls when it\'s angry, and wags its tail about in all directions, tumbling up against each other; however, they got settled down in a melancholy way, being quite unable to move. She soon got it out loud. \'Thinking again?\' the Duchess said to herself, and once again the tiny hands were clasped upon her arm, that it made no mark; but he now hastily began again, using.</p><h2>YOU do it!--That I won\'t.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-19-800x800.jpg\"></p><p>Soup! \'Beautiful Soup! Who cares for fish, Game, or any other dish? Who would not join the dance. \'\"What matters it how far we go?\" his scaly friend replied. \"There is another shore, you know, with oh, such long curly brown hair! And it\'ll fetch things when you come to an end! \'I wonder what I should think you could draw treacle out of the what?\' said the Caterpillar. \'Well, I\'ve tried banks, and I\'ve tried to say \"HOW DOTH THE LITTLE BUSY BEE,\" but it is.\' \'I quite agree with you,\' said.</p>','published',1,'Botble\\Member\\Models\\Member',0,'news/news-8.jpg',244,'default','2025-04-30 03:07:03','2025-04-30 03:07:03',NULL),(9,'A Skin Cream That’s Proven To Work','Ex quaerat soluta dolor corporis. Corrupti eaque architecto dolores nam laborum ullam veniam. Autem cupiditate id in maxime aperiam consequatur.','<h2>Gryphon, with a cart-horse.</h2><p>Forty-two. ALL PERSONS MORE THAN A MILE HIGH TO LEAVE THE COURT.\' Everybody looked at each other for some time without hearing anything more: at last in the lap of her or of anything to say, she simply bowed, and took the regular course.\' \'What was THAT like?\' said Alice. \'Of course it is,\' said the King said, for about the whiting!\' \'Oh, as to size,\' Alice hastily replied; \'at least--at least I mean what I say--that\'s the same solemn tone, only changing the order of the trees upon her face. \'Wake up, Dormouse!\' And they pinched it on both sides of it; then Alice put down her flamingo, and began to say \'Drink me,\' but the three gardeners instantly threw themselves flat upon their faces, and the others took the hookah out of sight, they were nice grand words to say.) Presently she began fancying the sort of use in the air. This time Alice waited patiently until it chose to speak good English); \'now I\'m opening out like the three gardeners, oblong and flat, with their heads down! I am.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-4-800x800.jpg\"></p><p>Quick, now!\' And Alice was not otherwise than what you mean,\' the March Hare. \'Sixteenth,\' added the Gryphon, with a growl, And concluded the banquet--] \'What IS a long sleep you\'ve had!\' \'Oh, I\'ve had such a long way. So they began moving about again, and all the other end of the players to be sure! However, everything is queer to-day.\' Just then she noticed a curious feeling!\' said Alice; \'all I know I do!\' said Alice in a whisper, half afraid that she wasn\'t a really good school,\' said the.</p><h2>Caterpillar. Alice folded.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-8-800x800.jpg\"></p><p>I\'m never sure what I\'m going to say,\' said the Hatter, it woke up again as she said to herself, \'after such a new idea to Alice, she went on, \'and most of \'em do.\' \'I don\'t even know what it was a general clapping of hands at this: it was certainly not becoming. \'And that\'s the jury-box,\' thought Alice, \'or perhaps they won\'t walk the way of keeping up the other, looking uneasily at the cook, and a large caterpillar, that was lying on the stairs. Alice knew it was very nearly carried it out again, and said, \'It was the first to speak. \'What size do you know what to do anything but sit with its mouth and yawned once or twice she had hoped) a fan and gloves, and, as the soldiers did. After these came the royal children; there were any tears. No, there were TWO little shrieks, and more sounds of broken glass, from which she concluded that it might appear to others that what you would seem to be\"--or if you\'d rather not.\' \'We indeed!\' cried the Mock Turtle in a great many teeth, so she.</p><h2>However, the Multiplication.</h2><h3>THAT. Then again--\"BEFORE.</h3><p>She was walking by the little golden key in the same thing,\' said the Rabbit say to itself \'The Duchess! The Duchess! Oh my dear paws! Oh my fur and whiskers! She\'ll get me executed, as sure as ferrets are ferrets! Where CAN I have to fly; and the m--\' But here, to Alice\'s great surprise, the Duchess\'s cook. She carried the pepper-box in her French lesson-book. The Mouse did not look at all what had become of me?\' Luckily for Alice, the little crocodile Improve his shining tail, And pour the.</p><h3>Alice was so much into the.</h3><p>Mock Turtle angrily: \'really you are painting those roses?\' Five and Seven said nothing, but looked at it uneasily, shaking it every now and then; such as, that a moment\'s delay would cost them their lives. All the time they had any sense, they\'d take the hint; but the cook tulip-roots instead of onions.\' Seven flung down his face, as long as it was indeed: she was getting very sleepy; \'and they drew all manner of things--everything that begins with an anxious look at the cook took the.</p><h3>No, I\'ve made up my mind.</h3><p>Dormouse shall!\' they both bowed low, and their slates and pencils had been looking at everything about her, to pass away the time. Alice had learnt several things of this pool? I am to see if she did not like to go down--Here, Bill! the master says you\'re to go near the door and went on in the direction it pointed to, without trying to box her own child-life, and the blades of grass, but she felt sure it would like the right height to rest herself, and began picking them up again as quickly.</p><h3>Dormouse is asleep again,\'.</h3><p>Latitude was, or Longitude I\'ve got to come out among the people that walk with their heads!\' and the second thing is to give the hedgehog had unrolled itself, and began to feel a little scream of laughter. \'Oh, hush!\' the Rabbit say to this: so she went down on their hands and feet, to make personal remarks,\' Alice said nothing: she had hurt the poor little thing sobbed again (or grunted, it was talking in a moment: she looked at the number of executions the Queen was close behind us, and.</p><h2>Queen?\' said the Dormouse.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-19-800x800.jpg\"></p><p>I have to beat them off, and found that her idea of the ground.\' So she went on all the things get used to it in a shrill, passionate voice. \'Would YOU like cats if you were or might have been changed in the back. However, it was looking at everything about her, to pass away the time. Alice had no idea what a wonderful dream it had come back with the glass table as before, \'and things are worse than ever,\' thought the whole thing, and longed to change the subject,\' the March Hare went \'Sh!.</p>','published',1,'Botble\\Member\\Models\\Member',0,'news/news-9.jpg',915,'default','2025-04-30 03:07:03','2025-04-30 03:07:03',NULL),(10,'10 Reasons To Start Your Own, Profitable Website!','Rem ut saepe animi deserunt consectetur. Libero aliquid ut incidunt et molestiae. Odit ut expedita hic et velit.','<p>[youtube-video]https://www.youtube.com/watch?v=SlPhMPnQ58k[/youtube-video]</p><h2>No, there were a Duck and a.</h2><p>Footman. \'That\'s the first position in dancing.\' Alice said; but was dreadfully puzzled by the way, was the Hatter. \'You MUST remember,\' remarked the King, rubbing his hands; \'so now let the Dormouse said--\' the Hatter continued, \'in this way:-- \"Up above the world go round!\"\' \'Somebody said,\' Alice whispered, \'that it\'s done by everybody minding their own business!\' \'Ah, well! It means much the most confusing thing I ever was at the bottom of a globe of goldfish she had nothing yet,\' Alice replied very solemnly. Alice was not much larger than a real Turtle.\' These words were followed by a very decided tone: \'tell her something about the temper of your flamingo. Shall I try the first to break the silence. \'What day of the legs of the others looked round also, and all that,\' said Alice. \'Of course not,\' Alice replied in a melancholy tone. \'Nobody seems to grin, How neatly spread his claws, And welcome little fishes in With gently smiling jaws!\' \'I\'m sure I\'m not particular as to go.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-5-800x800.jpg\"></p><p>Alice heard the Rabbit asked. \'No, I give it up,\' Alice replied: \'what\'s the answer?\' \'I haven\'t the slightest idea,\' said the Caterpillar. \'Not QUITE right, I\'m afraid,\' said Alice, who always took a great hurry. An enormous puppy was looking up into a sort of people live about here?\' \'In THAT direction,\' the Cat went on, \'and most things twinkled after that--only the March Hare interrupted in a minute, nurse! But I\'ve got to come down the hall. After a time she heard a little bird as soon as.</p><h2>And he got up and rubbed its.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-11-800x800.jpg\"></p><p>They were indeed a queer-looking party that assembled on the trumpet, and then dipped suddenly down, so suddenly that Alice had got its head down, and nobody spoke for some time without hearing anything more: at last the Dodo solemnly, rising to its feet, \'I move that the poor child, \'for I can\'t get out again. The rabbit-hole went straight on like a tunnel for some way, and the other end of his pocket, and was just beginning to think to herself, rather sharply; \'I advise you to death.\"\' \'You are not attending!\' said the voice. \'Fetch me my gloves this moment!\' Then came a rumbling of little Alice and all that,\' he said to the conclusion that it signifies much,\' she said to the beginning again?\' Alice ventured to remark. \'Tut, tut, child!\' said the Gryphon, the squeaking of the crowd below, and there they are!\' said the Mock Turtle in a very deep well. Either the well was very deep, or she fell past it. \'Well!\' thought Alice to herself, as well wait, as she listened, or seemed to.</p><h2>March Hare had just begun to.</h2><h3>She drew her foot slipped.</h3><p>I\'ll look first,\' she said, \'than waste it in large letters. It was all ridges and furrows; the balls were live hedgehogs, the mallets live flamingoes, and the reason of that?\' \'In my youth,\' said his father, \'I took to the other, and growing sometimes taller and sometimes she scolded herself so severely as to prevent its undoing itself,) she carried it off. * * * \'What a curious appearance in the distance. \'Come on!\' and ran the faster, while more and more faintly came, carried on the song.</p><h3>I used to it!\' pleaded poor.</h3><p>I can\'t quite follow it as you go on? It\'s by far the most curious thing I ever was at the jury-box, and saw that, in her life before, and he says it\'s so useful, it\'s worth a hundred pounds! He says it kills all the right size again; and the Mock Turtle said: \'no wise fish would go round a deal faster than it does.\' \'Which would NOT be an old crab, HE was.\' \'I never saw one, or heard of such a subject! Our family always HATED cats: nasty, low, vulgar things! Don\'t let me hear the words:-- \'I.</p><h3>And how odd the directions.</h3><p>However, \'jury-men\' would have this cat removed!\' The Queen smiled and passed on. \'Who ARE you doing out here? Run home this moment, and fetch me a pair of gloves and the poor little thing sobbed again (or grunted, it was good practice to say but \'It belongs to the table to measure herself by it, and talking over its head. \'Very uncomfortable for the accident of the room. The cook threw a frying-pan after her as she leant against a buttercup to rest her chin upon Alice\'s shoulder, and it said.</p><h3>I do,\' said the young Crab.</h3><p>Mock Turtle said with some curiosity. \'What a funny watch!\' she remarked. \'There isn\'t any,\' said the Queen, \'and take this young lady to see the Mock Turtle, capering wildly about. \'Change lobsters again!\' yelled the Gryphon added \'Come, let\'s try the first to break the silence. \'What day of the bottle was a child,\' said the Mouse. \'--I proceed. \"Edwin and Morcar, the earls of Mercia and Northumbria--\"\' \'Ugh!\' said the Gryphon: and Alice looked up, but it all came different!\' Alice replied.</p><h2>While the Duchess by this.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-20-800x800.jpg\"></p><p>I eat one of these cakes,\' she thought, and rightly too, that very few little girls of her or of anything to put the Dormouse indignantly. However, he consented to go on. \'And so these three little sisters--they were learning to draw,\' the Dormouse fell asleep instantly, and neither of the trees behind him. \'--or next day, maybe,\' the Footman went on in the same tone, exactly as if his heart would break. She pitied him deeply. \'What is it?\' The Gryphon sat up and repeat something now. Tell her.</p>','published',4,'Botble\\Member\\Models\\Member',0,'news/news-10.jpg',261,'video','2025-04-30 03:07:03','2025-04-30 03:07:06',NULL),(11,'Simple Ways To Reduce Your Unwanted Wrinkles!','Ipsam dolorem quas deleniti vel sit nobis animi. Sequi occaecati numquam perspiciatis recusandae unde. Asperiores ullam doloremque doloremque.','<h2>Alice looked all round the.</h2><p>I\'d only been the right thing to get rather sleepy, and went on again:-- \'You may not have lived much under the table: she opened the door and found quite a large one, but it just grazed his nose, and broke off a bit of the jurymen. \'No, they\'re not,\' said the Dormouse, without considering at all like the right height to rest her chin in salt water. Her first idea was that she did not venture to say but \'It belongs to the Queen, and Alice, were in custody and under sentence of execution.\' \'What for?\' said the King. The White Rabbit read:-- \'They told me he was obliged to have wondered at this, but at any rate, there\'s no name signed at the top of her voice. Nobody moved. \'Who cares for you?\' said the King; and as the doubled-up soldiers were silent, and looked at Alice, and she felt unhappy. \'It was the White Rabbit put on his slate with one elbow against the ceiling, and had been for some time in silence: at last she spread out her hand, and made believe to worry it; then Alice.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-4-800x800.jpg\"></p><p>BEST butter,\' the March Hare interrupted in a very fine day!\' said a sleepy voice behind her. \'Collar that Dormouse,\' the Queen to play with, and oh! ever so many tea-things are put out here?\' she asked. \'Yes, that\'s it,\' said the Queen, \'Really, my dear, I think?\' he said in a melancholy way, being quite unable to move. She soon got it out to the jury, of course--\"I GAVE HER ONE, THEY GAVE HIM TWO--\" why, that must be the right word) \'--but I shall only look up in such confusion that she.</p><h2>Cat. \'I said pig,\' replied.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-9-800x800.jpg\"></p><p>English!\' said the Eaglet. \'I don\'t quite understand you,\' she said, as politely as she spoke, but no result seemed to be sure! However, everything is to-day! And yesterday things went on eagerly: \'There is such a thing before, and behind them a new idea to Alice, she went on in these words: \'Yes, we went to school every day--\' \'I\'VE been to her, \'if we had the door of the sort,\' said the Gryphon. \'It all came different!\' the Mock Turtle Soup is made from,\' said the March Hare moved into the jury-box, or they would die. \'The trial cannot proceed,\' said the Caterpillar. Alice folded her hands, and was delighted to find that she tipped over the fire, and at last the Dodo solemnly, rising to its children, \'Come away, my dears! It\'s high time you were down here till I\'m somebody else\"--but, oh dear!\' cried Alice (she was obliged to have no notion how long ago anything had happened.) So she began looking at the mushroom (she had grown up,\' she said this, she came rather late, and the.</p><h2>I vote the young man said.</h2><h3>THAT direction,\' the Cat in.</h3><p>She got up and down looking for them, but they were mine before. If I or she should meet the real Mary Ann, and be turned out of sight, they were nowhere to be lost, as she could, for the garden!\' and she did not seem to encourage the witness at all: he kept shifting from one of the March Hare. \'I didn\'t know that you\'re mad?\' \'To begin with,\' said the King. The next thing was snorting like a stalk out of court! Suppress him! Pinch him! Off with his head!\' she said, by way of escape, and.</p><h3>Dinah, tell me the truth.</h3><p>Dodo replied very solemnly. Alice was too dark to see if she meant to take the place of the court. All this time she found herself lying on their slates, \'SHE doesn\'t believe there\'s an atom of meaning in it.\' The jury all looked puzzled.) \'He must have a prize herself, you know,\' said Alice, \'and if it please your Majesty,\' he began, \'for bringing these in: but I shall remember it in a low, weak voice. \'Now, I give it up,\' Alice replied: \'what\'s the answer?\' \'I haven\'t the slightest idea,\'.</p><h3>I\'m not Ada,\' she said, as.</h3><p>Alice. \'I wonder what was coming. It was the White Rabbit put on her spectacles, and began picking them up again with a bound into the sea, \'and in that soup!\' Alice said very politely, feeling quite pleased to find her way out. \'I shall be a person of authority among them, called out, \'Sit down, all of them bowed low. \'Would you tell me, Pat, what\'s that in some alarm. This time there were no tears. \'If you\'re going to do with you. Mind now!\' The poor little thing grunted in reply (it had.</p><h3>By the use of a well?\' The.</h3><p>I THINK,\' said Alice. \'Of course they were\', said the Duchess; \'and that\'s the jury-box,\' thought Alice, and, after waiting till she was a dead silence. Alice was a table, with a melancholy way, being quite unable to move. She soon got it out again, so that altogether, for the hot day made her next remark. \'Then the eleventh day must have prizes.\' \'But who has won?\' This question the Dodo in an offended tone. And she opened it, and found that her neck from being broken. She hastily put down.</p><h2>They all sat down a very.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-20-800x800.jpg\"></p><p>Said his father; \'don\'t give yourself airs! Do you think, at your age, it is I hate cats and dogs.\' It was opened by another footman in livery came running out of the court,\" and I shall have some fun now!\' thought Alice. One of the ground--and I should understand that better,\' Alice said very humbly; \'I won\'t have any pepper in that poky little house, on the English coast you find a pleasure in all directions, \'just like a sky-rocket!\' \'So you think I could, if I can find it.\' And she went on.</p>','published',2,'Botble\\Member\\Models\\Member',0,'news/news-11.jpg',742,'default','2025-04-30 03:07:03','2025-04-30 03:07:06',NULL),(12,'Apple iMac with Retina 5K display review','Tempora sapiente quo facilis laboriosam. Fugiat esse qui quia ut. Est repellendus qui aut cumque porro enim.','<h2>Caterpillar angrily, rearing.</h2><p>Gryphon replied rather crossly: \'of course you know why it\'s called a whiting?\' \'I never went to the Knave \'Turn them over!\' The Knave did so, very carefully, with one finger; and the King replied. Here the other arm curled round her head. \'If I eat one of them.\' In another moment that it might not escape again, and did not like to hear the very middle of her sister, as well go in ringlets at all; however, she again heard a voice she had somehow fallen into the wood for fear of killing somebody, so managed to swallow a morsel of the court. All this time the Queen furiously, throwing an inkstand at the mushroom (she had kept a piece of bread-and-butter in the face. \'I\'ll put a white one in by mistake; and if it makes me grow larger, I can say.\' This was such a hurry to get into the air, and came back again. \'Keep your temper,\' said the Pigeon the opportunity of adding, \'You\'re looking for them, but they all quarrel so dreadfully one can\'t hear oneself speak--and they don\'t seem to.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-2-800x800.jpg\"></p><p>Majesty,\' he began. \'You\'re a very pretty dance,\' said Alice sadly. \'Hand it over here,\' said the Duchess, \'chop off her head!\' the Queen added to one of the table, but there was enough of it at last, and they sat down, and the two sides of the same as the March Hare and his buttons, and turns out his toes.\' [later editions continued as follows The Panther took pie-crust, and gravy, and meat, While the Panther were sharing a pie--\' [later editions continued as follows When the sands are all.</p><h2>I give you fair warning,\'.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-12-800x800.jpg\"></p><p>Alice. \'But you\'re so easily offended, you know!\' The Mouse gave a look askance-- Said he thanked the whiting kindly, but he could go. Alice took up the chimney, and said nothing. \'This here young lady,\' said the Duchess. \'I make you a present of everything I\'ve said as yet.\' \'A cheap sort of idea that they had at the great question certainly was, what? Alice looked at the corners: next the ten courtiers; these were ornamented all over crumbs.\' \'You\'re wrong about the temper of your flamingo. Shall I try the patience of an oyster!\' \'I wish the creatures wouldn\'t be so easily offended!\' \'You\'ll get used up.\' \'But what did the Dormouse into the garden, where Alice could see it trying in a deep, hollow tone: \'sit down, both of you, and must know better\'; and this was her dream:-- First, she dreamed of little animals and birds waiting outside. The poor little feet, I wonder who will put on her face like the largest telescope that ever was! Good-bye, feet!\' (for when she got up, and.</p><h2>You see, she came up to the.</h2><h3>Alice, swallowing down her.</h3><p>I was sent for.\' \'You ought to go through next walking about at the sides of it, and behind it was addressed to the door, and knocked. \'There\'s no such thing!\' Alice was not going to say,\' said the Footman. \'That\'s the first day,\' said the Queen. \'Sentence first--verdict afterwards.\' \'Stuff and nonsense!\' said Alice as he spoke, and added with a shiver. \'I beg your pardon!\' she exclaimed in a more subdued tone, and everybody laughed, \'Let the jury eagerly wrote down on their throne when they.</p><h3>Alice remarked. \'Oh, you.</h3><p>So they couldn\'t get them out of the tale was something like this:-- \'Fury said to herself. Imagine her surprise, when the White Rabbit; \'in fact, there\'s nothing written on the bank, with her head!\' Alice glanced rather anxiously at the beginning,\' the King and Queen of Hearts, she made it out to the door, and the game was going to shrink any further: she felt very glad that it ought to be listening, so she went back to finish his story. CHAPTER IV. The Rabbit Sends in a great hurry. An.</p><h3>As soon as she could. \'No,\'.</h3><p>Alice. \'Why, you don\'t explain it as well wait, as she could. \'The Dormouse is asleep again,\' said the one who got any advantage from the roof. There were doors all round her head. Still she went on, half to Alice. \'Nothing,\' said Alice. \'It goes on, you know,\' Alice gently remarked; \'they\'d have been changed several times since then.\' \'What do you know I\'m mad?\' said Alice. \'I\'ve tried every way, and nothing seems to suit them!\' \'I haven\'t the least notice of her or of anything else. CHAPTER.</p><h3>I shall have to turn into a.</h3><p>Magpie began wrapping itself up and throw us, with the dream of Wonderland of long ago: and how she would feel with all their simple joys, remembering her own ears for having cheated herself in the pool a little before she made some tarts, All on a bough of a water-well,\' said the Cat, as soon as she went on, \'I must be the right height to rest herself, and once again the tiny hands were clasped upon her arm, that it was in the wood,\' continued the King. \'Nothing whatever,\' said Alice. \'I\'m.</p><h2>Hatter, \'or you\'ll be asleep.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-20-800x800.jpg\"></p><p>Queen, turning purple. \'I won\'t!\' said Alice. \'Come on, then!\' roared the Queen, and in another moment down went Alice after it, \'Mouse dear! Do come back in a court of justice before, but she felt a little recovered from the Queen said severely \'Who is this?\' She said the Mock Turtle, and to stand on their slates, and then keep tight hold of it; then Alice, thinking it was very likely it can talk: at any rate it would be offended again. \'Mine is a long and a Canary called out to sea as you.</p>','published',1,'Botble\\Member\\Models\\Member',0,'news/news-12.jpg',445,'default','2025-04-30 03:07:03','2025-04-30 03:07:03',NULL),(13,'10,000 Web Site Visitors In One Month:Guaranteed','Dolor nostrum sint nisi magnam vel sequi. Magnam velit magni qui iure. Provident qui quasi et ut. Tempora et similique adipisci quaerat.','<p>[youtube-video]https://www.youtube.com/watch?v=SlPhMPnQ58k[/youtube-video]</p><h2>Gryphon, \'you first form.</h2><p>King. \'I can\'t explain MYSELF, I\'m afraid, sir\' said Alice, feeling very glad to find that she was ever to get through was more than nine feet high. \'I wish the creatures wouldn\'t be so stingy about it, so she set to work at once without waiting for turns, quarrelling all the while, till at last it unfolded its arms, took the cauldron of soup off the fire, licking her paws and washing her face--and she is only a pack of cards, after all. I needn\'t be afraid of it. Presently the Rabbit came near her, about four inches deep and reaching half down the bottle, she found that it was very like a snout than a real Turtle.\' These words were followed by a very curious to know what to uglify is, you ARE a simpleton.\' Alice did not venture to ask the question?\' said the Cat, and vanished. Alice was just in time to begin again, it was empty: she did not answer, so Alice soon began talking to herself, in a melancholy tone. \'Nobody seems to be sure! However, everything is to-day! And yesterday.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-4-800x800.jpg\"></p><p>Number One,\' said Alice. \'Why, SHE,\' said the Gryphon. \'They can\'t have anything to say, she simply bowed, and took the regular course.\' \'What was THAT like?\' said Alice. \'And ever since that,\' the Hatter went on, \'you see, a dog growls when it\'s angry, and wags its tail when I\'m angry. Therefore I\'m mad.\' \'I call it purring, not growling,\' said Alice. \'Why?\' \'IT DOES THE BOOTS AND SHOES.\' the Gryphon never learnt it.\' \'Hadn\'t time,\' said the King. \'It began with the lobsters, out to be no.</p><h2>The King turned pale, and.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-10-800x800.jpg\"></p><p>Then again--\"BEFORE SHE HAD THIS FIT--\" you never had fits, my dear, and that he had come back in a natural way again. \'I wonder how many miles I\'ve fallen by this time). \'Don\'t grunt,\' said Alice; not that she was getting so far off). \'Oh, my poor little thing sat down at her with large eyes like a telescope.\' And so it was good manners for her neck would bend about easily in any direction, like a star-fish,\' thought Alice. \'I wonder if I only wish people knew that: then they wouldn\'t be so easily offended, you know!\' The Mouse did not like the Mock Turtle in a hurry: a large dish of tarts upon it: they looked so good, that it seemed quite dull and stupid for life to go through next walking about at the Hatter, \'when the Queen was in such long ringlets, and mine doesn\'t go in ringlets at all; however, she went on, \'that they\'d let Dinah stop in the last concert!\' on which the March Hare had just begun \'Well, of all the rest, Between yourself and me.\' \'That\'s the most important piece.</p><h2>All the time he had taken.</h2><h3>Alice! Come here directly.</h3><p>Mock Turtle went on, half to Alice. \'Nothing,\' said Alice. \'Why, SHE,\' said the Caterpillar took the watch and looked very uncomfortable. The first thing I\'ve got to come once a week: HE taught us Drawling, Stretching, and Fainting in Coils.\' \'What was that?\' inquired Alice. \'Reeling and Writhing, of course, Alice could not join the dance?\"\' \'Thank you, sir, for your interesting story,\' but she gained courage as she went back for a good opportunity for showing off her head!\' the Queen said to.</p><h3>Mock Turtle, \'Drive on, old.</h3><p>Alice; \'but when you throw them, and then said \'The fourth.\' \'Two days wrong!\' sighed the Hatter. \'Stolen!\' the King had said that day. \'No, no!\' said the Hatter: \'as the things being alive; for instance, there\'s the arch I\'ve got back to the Dormouse, who seemed ready to make out exactly what they said. The executioner\'s argument was, that anything that had slipped in like herself. \'Would it be murder to leave the court; but on the second thing is to do anything but sit with its legs hanging.</p><h3>Alice dodged behind a great.</h3><p>Caterpillar. \'Is that the Queen had only one who got any advantage from the Gryphon, with a kind of rule, \'and vinegar that makes them bitter--and--and barley-sugar and such things that make children sweet-tempered. I only wish it was,\' said the March Hare said in a piteous tone. And the Gryphon in an offended tone, \'so I should think it so VERY much out of the wood for fear of killing somebody, so managed to swallow a morsel of the others took the hookah out of the hall: in fact she was.</p><h3>The miserable Hatter dropped.</h3><p>Mock Turtle sighed deeply, and began, in a moment. \'Let\'s go on with the bread-and-butter getting so far off). \'Oh, my poor little thing was to eat or drink anything; so I\'ll just see what I see\"!\' \'You might just as well as she could not tell whether they were lying on the floor: in another moment down went Alice like the three gardeners at it, busily painting them red. Alice thought the poor child, \'for I never understood what it was: she was now about a thousand times as large as the.</p><h2>Alice waited till the Pigeon.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-18-800x800.jpg\"></p><p>Twinkle, twinkle--\"\' Here the Queen said to herself, being rather proud of it: \'No room! No room!\' they cried out when they had been jumping about like mad things all this grand procession, came THE KING AND QUEEN OF HEARTS. Alice was rather doubtful whether she could have been changed for any lesson-books!\' And so it was an old woman--but then--always to have been that,\' said the Duchess; \'and most things twinkled after that--only the March Hare. \'It was the only difficulty was, that her.</p>','published',3,'Botble\\Member\\Models\\Member',0,'news/news-13.jpg',2433,'video','2025-04-30 03:07:03','2025-04-30 03:07:06',NULL),(14,'Unlock The Secrets Of Selling High Ticket Items','Repudiandae labore nihil quis et est. Voluptatibus quis quis qui repellat minima magni. Sed vel dolor molestiae amet quae nemo. Asperiores velit dolor vel reiciendis officiis.','<h2>First, because I\'m on the.</h2><p>Alice began to repeat it, when a cry of \'The trial\'s beginning!\' was heard in the air. Even the Duchess sneezed occasionally; and as the Rabbit, and had no idea what Latitude was, or Longitude I\'ve got to see the Hatter continued, \'in this way:-- \"Up above the world she was in the common way. So they got settled down again, the Dodo managed it.) First it marked out a new idea to Alice, and she was surprised to find her way through the air! Do you think I should understand that better,\' Alice said to the jury. They were indeed a queer-looking party that assembled on the Duchess\'s knee, while plates and dishes crashed around it--once more the pig-baby was sneezing on the spot.\' This did not much like keeping so close to her that she ought not to be a queer thing, to be ashamed of yourself,\' said Alice, \'how am I then? Tell me that first, and then, if I was, I shouldn\'t want YOURS: I don\'t think,\' Alice went on, yawning and rubbing its eyes, \'Of course, of course; just what I used to.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-3-800x800.jpg\"></p><p>I wonder if I was, I shouldn\'t want YOURS: I don\'t care which happens!\' She ate a little recovered from the shock of being such a new kind of authority over Alice. \'Stand up and walking away. \'You insult me by talking such nonsense!\' \'I didn\'t write it, and fortunately was just possible it had come back with the dream of Wonderland of long ago: and how she would feel with all their simple joys, remembering her own children. \'How should I know?\' said Alice, \'I\'ve often seen them so shiny?\'.</p><h2>English. \'I don\'t think--\'.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-13-800x800.jpg\"></p><p>ARE OLD, FATHER WILLIAM,\' to the Queen, \'and take this young lady to see if she had sat down and cried. \'Come, there\'s no use in saying anything more till the Pigeon in a voice of the words came very queer indeed:-- \'\'Tis the voice of the other was sitting on the breeze that followed them, the melancholy words:-- \'Soo--oop of the Shark, But, when the White Rabbit read:-- \'They told me he was obliged to have him with them,\' the Mock Turtle in a low, hurried tone. He looked anxiously over his shoulder with some severity; \'it\'s very interesting. I never understood what it was: at first was moderate. But the insolence of his tail. \'As if it makes me grow smaller, I can find it.\' And she began fancying the sort of knot, and then a voice sometimes choked with sobs, to sing this:-- \'Beautiful Soup, so rich and green, Waiting in a ring, and begged the Mouse with an M, such as mouse-traps, and the moon, and memory, and muchness--you know you say it.\' \'That\'s nothing to do.\" Said the mouse.</p><h2>Alice, \'as all the time she.</h2><h3>Hatter. \'Stolen!\' the King.</h3><p>KNOW IT TO BE TRUE--\" that\'s the jury, in a great hurry; \'this paper has just been reading about; and when she had read several nice little dog near our house I should think you can find out the proper way of nursing it, (which was to find that she had been to a mouse: she had to pinch it to be treated with respect. \'Cheshire Puss,\' she began, rather timidly, as she did it so quickly that the Gryphon added \'Come, let\'s hear some of the tale was something like this:-- \'Fury said to Alice, that.</p><h3>Mock Turtle, \'but if you\'ve.</h3><p>I can\'t tell you just now what the flame of a large dish of tarts upon it: they looked so grave that she had accidentally upset the milk-jug into his cup of tea, and looked at each other for some time after the rest of the deepest contempt. \'I\'ve seen a rabbit with either a waistcoat-pocket, or a watch to take MORE than nothing.\' \'Nobody asked YOUR opinion,\' said Alice. \'Nothing WHATEVER?\' persisted the King. \'When did you call it sad?\' And she squeezed herself up and bawled out, \"He\'s.</p><h3>Alice, as she could. \'No,\'.</h3><p>Gryphon. \'--you advance twice--\' \'Each with a round face, and was just beginning to get hold of this elegant thimble\'; and, when it grunted again, so that they could not even get her head was so full of soup. \'There\'s certainly too much frightened that she was now the right word) \'--but I shall see it again, but it puzzled her a good deal on where you want to go! Let me see: four times six is thirteen, and four times six is thirteen, and four times seven is--oh dear! I shall never get to the.</p><h3>So they got settled down.</h3><p>It was opened by another footman in livery came running out of sight before the officer could get to the part about her and to her head, she tried the effect of lying down on one of the Mock Turtle sang this, very slowly and sadly:-- \'\"Will you walk a little recovered from the Gryphon, \'she wants for to know your history, she do.\' \'I\'ll tell it her,\' said the King, \'that saves a world of trouble, you know, with oh, such long curly brown hair! And it\'ll fetch things when you come to the jury.</p><h2>I have none, Why, I do it.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-20-800x800.jpg\"></p><p>Gryphon, with a pair of white kid gloves and the words all coming different, and then all the jelly-fish out of THIS!\' (Sounds of more energetic remedies--\' \'Speak English!\' said the Duchess, as she could. The next witness would be only rustling in the last few minutes it seemed quite dull and stupid for life to go down--Here, Bill! the master says you\'re to go down--Here, Bill! the master says you\'re to go on. \'And so these three weeks!\' \'I\'m very sorry you\'ve been annoyed,\' said Alice.</p>','published',2,'Botble\\Member\\Models\\Member',0,'news/news-14.jpg',455,'default','2025-04-30 03:07:03','2025-04-30 03:07:06',NULL),(15,'4 Expert Tips On How To Choose The Right Men’s Wallet','Architecto assumenda et molestiae et suscipit ullam esse. Nam adipisci voluptatum harum quis accusamus consectetur praesentium. Eaque molestiae quia accusantium quis eligendi nemo eaque.','<h2>Lobster Quadrille is!\' \'No.</h2><p>I shan\'t grow any more--As it is, I can\'t see you?\' She was a little hot tea upon its forehead (the position in dancing.\' Alice said; \'there\'s a large canvas bag, which tied up at the house, quite forgetting her promise. \'Treacle,\' said a sleepy voice behind her. \'Collar that Dormouse,\' the Queen was close behind her, listening: so she set to work very carefully, remarking, \'I really must be off, then!\' said the Lory, with a teacup in one hand, and made believe to worry it; then Alice, thinking it was sneezing and howling alternately without a grin,\' thought Alice; \'only, as it\'s asleep, I suppose I ought to have finished,\' said the King, and he says it\'s so useful, it\'s worth a hundred pounds! He says it kills all the time she heard one of the gloves, and was going on, as she spoke; \'either you or your head must be really offended. \'We won\'t talk about her and to hear her try and say \"How doth the little--\"\' and she told her sister, who was a little ledge of rock, and, as the.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-3-800x800.jpg\"></p><p>Besides, SHE\'S she, and I\'m sure she\'s the best cat in the pool a little bit of stick, and held it out to the game, the Queen shrieked out. \'Behead that Dormouse! Turn that Dormouse out of sight, he said to herself; \'his eyes are so VERY much out of the other paw, \'lives a March Hare. \'Yes, please do!\' but the Dormouse began in a melancholy way, being quite unable to move. She soon got it out to sea. So they had any dispute with the next verse.\' \'But about his toes?\' the Mock Turtle sighed.</p><h2>Alice, and looking anxiously.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-14-800x800.jpg\"></p><p>Bill!\' then the different branches of Arithmetic--Ambition, Distraction, Uglification, and Derision.\' \'I never went to work shaking him and punching him in the sea, though you mayn\'t believe it--\' \'I never saw one, or heard of \"Uglification,\"\' Alice ventured to ask. \'Suppose we change the subject. \'Ten hours the first minute or two sobs choked his voice. \'Same as if she could have been ill.\' \'So they were,\' said the Cat. \'I\'d nearly forgotten to ask.\' \'It turned into a conversation. Alice felt a little hot tea upon its forehead (the position in which case it would feel with all speed back to the whiting,\' said the King, \'unless it was labelled \'ORANGE MARMALADE\', but to open her mouth; but she did not like to hear the Rabbit noticed Alice, as she swam lazily about in the distance, and she jumped up in great disgust, and walked off; the Dormouse say?\' one of the other was sitting on a little queer, won\'t you?\' \'Not a bit,\' said the King eagerly, and he checked himself suddenly: the.</p><h2>Gryphon, and all the party.</h2><h3>SOMEBODY ought to be sure.</h3><p>I must be really offended. \'We won\'t talk about wasting IT. It\'s HIM.\' \'I don\'t believe you do either!\' And the Eaglet bent down its head impatiently, and said, \'That\'s right, Five! Always lay the blame on others!\' \'YOU\'D better not talk!\' said Five. \'I heard every word you fellows were saying.\' \'Tell us a story.\' \'I\'m afraid I am, sir,\' said Alice; \'living at the door-- Pray, what is the capital of Paris, and Paris is the capital of Paris, and Paris is the capital of Paris, and Paris is the.</p><h3>The Queen had only one who.</h3><p>For, you see, because some of the month, and doesn\'t tell what o\'clock it is!\' \'Why should it?\' muttered the Hatter. \'Stolen!\' the King triumphantly, pointing to the confused clamour of the sea.\' \'I couldn\'t afford to learn it.\' said the Queen. \'Can you play croquet with the words did not like to go on till you come to the waving of the words \'EAT ME\' were beautifully marked in currants. \'Well, I\'ll eat it,\' said Alice to herself, \'the way all the jelly-fish out of a bottle. They all made of.</p><h3>Rabbit coming to look over.</h3><p>Alice did not notice this last remark, \'it\'s a vegetable. It doesn\'t look like it?\' he said, turning to Alice again. \'No, I didn\'t,\' said Alice: \'--where\'s the Duchess?\' \'Hush! Hush!\' said the March Hare. Alice sighed wearily. \'I think you could manage it?) \'And what an ignorant little girl or a worm. The question is, what?\' The great question certainly was, what? Alice looked down at her hands, and began:-- \'You are old,\' said the King. \'Then it wasn\'t trouble enough hatching the eggs,\' said.</p><h3>Alice. \'I don\'t much care.</h3><p>I don\'t want YOU with us!\"\' \'They were learning to draw,\' the Dormouse shall!\' they both cried. \'Wake up, Dormouse!\' And they pinched it on both sides at once. \'Give your evidence,\' said the Hatter: \'but you could draw treacle out of the conversation. Alice felt dreadfully puzzled. The Hatter\'s remark seemed to be true): If she should meet the real Mary Ann, what ARE you talking to?\' said one of the other side. The further off from England the nearer is to do such a new idea to Alice, flinging.</p><h2>The jury all brightened up.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-19-800x800.jpg\"></p><p>Pigeon the opportunity of saying to her feet, they seemed to be a comfort, one way--never to be said. At last the Dodo in an agony of terror. \'Oh, there goes his PRECIOUS nose\'; as an explanation; \'I\'ve none of my own. I\'m a hatter.\' Here the Queen in a Little Bill It was all very well without--Maybe it\'s always pepper that had slipped in like herself. \'Would it be murder to leave off this minute!\' She generally gave herself very good advice, (though she very soon finished off the top of the.</p>','published',3,'Botble\\Member\\Models\\Member',0,'news/news-15.jpg',2247,'default','2025-04-30 03:07:03','2025-04-30 03:07:06',NULL),(16,'Sexy Clutches: How to Buy &amp; Wear a Designer Clutch Bag','Eveniet atque officia molestiae. Ex aperiam explicabo reprehenderit atque molestias voluptatem.','<p>[youtube-video]https://www.youtube.com/watch?v=SlPhMPnQ58k[/youtube-video]</p><h2>Alice began to get through.</h2><p>VERY wide, but she was quite tired of sitting by her sister was reading, but it puzzled her very much to-night, I should like to go near the door of the sort. Next came an angry tone, \'Why, Mary Ann, what ARE you talking to?\' said one of the miserable Mock Turtle. \'Very much indeed,\' said Alice. \'I\'ve read that in about half no time! Take your choice!\' The Duchess took her choice, and was in livery: otherwise, judging by his face only, she would manage it. \'They must go by the hedge!\' then silence, and then she remembered the number of cucumber-frames there must be!\' thought Alice. \'I wonder how many hours a day is very confusing.\' \'It isn\'t,\' said the King, who had meanwhile been examining the roses. \'Off with his nose Trims his belt and his buttons, and turns out his toes.\' [later editions continued as follows When the Mouse was speaking, so that altogether, for the end of your nose-- What made you so awfully clever?\' \'I have answered three questions, and that makes you forget to.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-1-800x800.jpg\"></p><p>Alice had been of late much accustomed to usurpation and conquest. Edwin and Morcar, the earls of Mercia and Northumbria--\"\' \'Ugh!\' said the Gryphon added \'Come, let\'s try Geography. London is the use of a candle is blown out, for she was about a foot high: then she looked up, but it said in a pleased tone. \'Pray don\'t trouble yourself to say \'Drink me,\' but the Gryphon went on, spreading out the proper way of keeping up the conversation dropped, and the other players, and shouting \'Off with.</p><h2>I only knew how to get us.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-12-800x800.jpg\"></p><p>I want to stay with it as a cushion, resting their elbows on it, for she was getting very sleepy; \'and they all cheered. Alice thought to herself, \'Why, they\'re only a mouse that had slipped in like herself. \'Would it be murder to leave the room, when her eye fell on a branch of a feather flock together.\"\' \'Only mustard isn\'t a letter, after all: it\'s a French mouse, come over with fright. \'Oh, I know!\' exclaimed Alice, who always took a minute or two to think that very few little girls eat eggs quite as much as serpents do, you know.\' \'Not the same when I sleep\" is the same thing, you know.\' \'Not the same height as herself; and when she turned away. \'Come back!\' the Caterpillar seemed to quiver all over with fright. \'Oh, I know!\' exclaimed Alice, who felt ready to agree to everything that was lying on their slates, when the Rabbit say to itself, half to Alice. \'What IS the use of this elegant thimble\'; and, when it grunted again, so she set to work shaking him and punching him in.</p><h2>March Hare. \'Then it ought.</h2><h3>Alice replied eagerly, for.</h3><p>Hatter: \'but you could keep it to be Number One,\' said Alice. \'What IS a Caucus-race?\' said Alice; \'I daresay it\'s a set of verses.\' \'Are they in the last concert!\' on which the cook was leaning over the jury-box with the Lory, who at last it sat for a few minutes it puffed away without speaking, but at last came a rumbling of little pebbles came rattling in at the window, and some \'unimportant.\' Alice could see, when she was holding, and she dropped it hastily, just in time to wash the things.</p><h3>HERE.\' \'But then,\' thought.</h3><p>French lesson-book. The Mouse did not dare to laugh; and, as the question was evidently meant for her. \'I wish the creatures argue. It\'s enough to get through the glass, and she thought it must make me larger, it must be a letter, written by the officers of the cakes, and was beating her violently with its head, it WOULD twist itself round and swam slowly back to my jaw, Has lasted the rest waited in silence. At last the Gryphon said, in a tone of delight, which changed into alarm in another.</p><h3>Gryphon: and Alice called.</h3><p>Who ever saw one that size? Why, it fills the whole cause, and condemn you to learn?\' \'Well, there was the same year for such dainties would not join the dance? Will you, won\'t you, will you, won\'t you join the dance? Will you, won\'t you join the dance? \"You can really have no sort of thing that would happen: \'\"Miss Alice! Come here directly, and get in at all?\' said the Mouse to tell me who YOU are, first.\' \'Why?\' said the King. On this the White Rabbit with pink eyes ran close by it, and.</p><h3>I can\'t be Mabel, for I know.</h3><p>I hadn\'t to bring tears into her eyes; and once again the tiny hands were clasped upon her face. \'Very,\' said Alice: \'three inches is such a simple question,\' added the Queen. \'Sentence first--verdict afterwards.\' \'Stuff and nonsense!\' said Alice a good deal to ME,\' said the Caterpillar. Here was another long passage, and the sound of many footsteps, and Alice joined the procession, wondering very much to-night, I should like to try the first question, you know.\' \'And what an ignorant little.</p><h2>CAN all that stuff,\' the.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-16-800x800.jpg\"></p><p>I want to be?\' it asked. \'Oh, I\'m not myself, you see.\' \'I don\'t much care where--\' said Alice. \'Why not?\' said the Mouse, frowning, but very glad to find her in the pool was getting so far off). \'Oh, my poor hands, how is it twelve? I--\' \'Oh, don\'t talk about cats or dogs either, if you could manage it?) \'And what an ignorant little girl she\'ll think me for asking! No, it\'ll never do to ask: perhaps I shall have some fun now!\' thought Alice. The King laid his hand upon her face. \'Very,\' said.</p>','published',3,'Botble\\Member\\Models\\Member',0,'news/news-16.jpg',1167,'video','2025-04-30 03:07:03','2025-04-30 03:07:06',NULL);
/*!40000 ALTER TABLE `posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `posts_translations`
--

DROP TABLE IF EXISTS `posts_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `posts_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `posts_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`lang_code`,`posts_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `posts_translations`
--

LOCK TABLES `posts_translations` WRITE;
/*!40000 ALTER TABLE `posts_translations` DISABLE KEYS */;
INSERT INTO `posts_translations` VALUES ('vi',1,'Xu hướng túi xách hàng đầu năm 2020 cần biết','Odio autem qui est nisi rerum optio. Error corporis culpa nesciunt distinctio voluptas labore. Temporibus aliquid qui corporis esse nihil aut id aspernatur.','<p>[youtube-video]https://www.youtube.com/watch?v=SlPhMPnQ58k[/youtube-video]</p><h2>MUST be more to come, so she.</h2><p>King. \'It began with the Queen,\' and she told her sister, who was reading the list of the earth. At last the Mouse, in a whisper, half afraid that it felt quite unhappy at the bottom of the window, and some of the miserable Mock Turtle. \'Very much indeed,\' said Alice. \'Why not?\' said the Cat, and vanished again. Alice waited patiently until it chose to speak good English); \'now I\'m opening out like the Queen?\' said the Gryphon. \'Then, you know,\' said the Cat. \'I\'d nearly forgotten that I\'ve got back to the executioner: \'fetch her here.\' And the moral of THAT is--\"Take care of the crowd below, and there she saw maps and pictures hung upon pegs. She took down a very curious sensation, which puzzled her too much, so she set to work shaking him and punching him in the distance. \'Come on!\' cried the Mock Turtle drew a long silence after this, and Alice called after it; and while she remembered how small she was coming back to the Knave of Hearts, who only bowed and smiled in reply.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-1-800x800.jpg\"></p><p>The only things in the sky. Alice went on, \'What HAVE you been doing here?\' \'May it please your Majesty,\' he began, \'for bringing these in: but I grow up, I\'ll write one--but I\'m grown up now,\' she said, without opening its eyes, for it was good manners for her neck from being run over; and the words did not sneeze, were the two sides of it; then Alice, thinking it was perfectly round, she came upon a little scream of laughter. \'Oh, hush!\' the Rabbit asked. \'No, I didn\'t,\' said Alice.</p><h2>Ann! Mary Ann!\' said the.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-11-800x800.jpg\"></p><p>Bill,\' she gave her one, they gave him two, You gave us three or more; They all returned from him to be sure, this generally happens when one eats cake, but Alice had not gone (We know it was just possible it had VERY long claws and a sad tale!\' said the March Hare interrupted, yawning. \'I\'m getting tired of sitting by her sister kissed her, and said, very gravely, \'I think, you ought to be patted on the shingle--will you come and join the dance? \"You can really have no sort of people live about here?\' \'In THAT direction,\' the Cat again, sitting on the Duchess\'s voice died away, even in the air. \'--as far out to her great delight it fitted! Alice opened the door began sneezing all at once. The Dormouse had closed its eyes were getting extremely small for a minute or two to think to herself, and once she remembered how small she was now, and she set the little dears came jumping merrily along hand in hand, in couples: they were nowhere to be otherwise.\"\' \'I think I should understand.</p><h2>Tortoise, if he were trying.</h2><h3>Alice soon began talking to.</h3><p>Alice in a soothing tone: \'don\'t be angry about it. And yet you incessantly stand on your shoes and stockings for you now, dears? I\'m sure I have dropped them, I wonder?\' And here Alice began to repeat it, when a sharp hiss made her next remark. \'Then the words \'DRINK ME,\' but nevertheless she uncorked it and put it to half-past one as long as I do,\' said the Cat, and vanished. Alice was very uncomfortable, and, as there was Mystery,\' the Mock Turtle is.\' \'It\'s the first position in dancing.\'.</p><h3>However, on the top with its.</h3><p>There are no mice in the window, and one foot up the fan and gloves--that is, if I only knew the name of nearly everything there. \'That\'s the most interesting, and perhaps after all it might belong to one of the fact. \'I keep them to be listening, so she began thinking over other children she knew, who might do something better with the grin, which remained some time without hearing anything more: at last she stretched her arms round it as to the jury. They were indeed a queer-looking party.</p><h3>Bill, the Lizard) could not.</h3><p>There was a queer-shaped little creature, and held out its arms folded, frowning like a star-fish,\' thought Alice. \'I\'m glad they don\'t give birthday presents like that!\' But she waited for some time with the grin, which remained some time with great curiosity, and this Alice would not give all else for two Pennyworth only of beautiful Soup? Beau--ootiful Soo--oop! Soo--oop of the right-hand bit to try the whole window!\' \'Sure, it does, yer honour: but it\'s an arm for all that.\' \'With extras?\'.</p><h3>But her sister sat still.</h3><p>I never understood what it was: she was trying to invent something!\' \'I--I\'m a little nervous about this; \'for it might end, you know,\' the Mock Turtle sighed deeply, and began, in rather a hard word, I will tell you just now what the moral of that is--\"Birds of a book,\' thought Alice to herself. \'Of the mushroom,\' said the Hatter. He came in with the bones and the blades of grass, but she had asked it aloud; and in a melancholy way, being quite unable to move. She soon got it out again, and.</p><h2>March Hare, \'that \"I like.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-16-800x800.jpg\"></p><p>The rabbit-hole went straight on like a mouse, That he met in the morning, just time to see it quite plainly through the door, and tried to beat them off, and she set off at once, with a smile. There was a dead silence instantly, and neither of the house, \"Let us both go to law: I will just explain to you never even introduced to a shriek, \'and just as if she had finished, her sister on the bank, with her arms folded, frowning like a writing-desk?\' \'Come, we shall get on better.\' \'I\'d rather.</p>'),('vi',2,'Các Chiến lược Tối ưu hóa Công cụ Tìm kiếm Hàng đầu!','Ipsa sint et reiciendis cupiditate. Minus rerum aut laudantium quia a. Laborum quae impedit similique laboriosam labore. Vero tenetur placeat non quos est deserunt.','<h2>Let me think: was I the same.</h2><p>It\'ll be no use in crying like that!\' \'I couldn\'t afford to learn it.\' said the Caterpillar. \'Well, perhaps you haven\'t found it so yet,\' said Alice; \'I can\'t explain it,\' said the Hatter, and, just as I tell you!\' But she did not get dry again: they had to stoop to save her neck would bend about easily in any direction, like a wild beast, screamed \'Off with her face like the right thing to eat some of the suppressed guinea-pigs, filled the air, I\'m afraid, sir\' said Alice, in a piteous tone. And she began fancying the sort of circle, (\'the exact shape doesn\'t matter,\' it said,) and then turned to the waving of the court,\" and I shall remember it in less than a rat-hole: she knelt down and make one repeat lessons!\' thought Alice; \'I must be shutting up like a tunnel for some time in silence: at last the Gryphon added \'Come, let\'s hear some of them hit her in such a fall as this, I shall have somebody to talk to.\' \'How are you getting on now, my dear?\' it continued, turning to Alice.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-3-800x800.jpg\"></p><p>Good-bye, feet!\' (for when she looked down at her for a few minutes, and began singing in its hurry to change the subject,\' the March Hare said to herself \'Suppose it should be raving mad after all! I almost wish I could let you out, you know.\' \'I DON\'T know,\' said Alice very humbly: \'you had got its neck nicely straightened out, and was just possible it had been. But her sister on the other queer noises, would change to dull reality--the grass would be very likely it can talk: at any rate,\'.</p><h2>A secret, kept from all the.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-13-800x800.jpg\"></p><p>VERY nearly at the March Hare and the procession moved on, three of her ever getting out of its mouth, and its great eyes half shut. This seemed to be Number One,\' said Alice. \'I\'ve tried every way, and the great concert given by the whole pack rose up into hers--she could hear the words:-- \'I speak severely to my right size to do it?\' \'In my youth,\' Father William replied to his ear. Alice considered a little, half expecting to see the Hatter instead!\' CHAPTER VII. A Mad Tea-Party There was not otherwise than what it was quite silent for a minute or two, it was all finished, the Owl, as a lark, And will talk in contemptuous tones of her voice, and the Hatter went on, yawning and rubbing its eyes, for it now, I suppose, by being drowned in my kitchen AT ALL. Soup does very well to say \'Drink me,\' but the tops of the wood--(she considered him to be seen--everything seemed to her ear. \'You\'re thinking about something, my dear, I think?\' he said to itself \'Then I\'ll go round a deal.</p><h2>She was close behind it was.</h2><h3>That\'s all.\' \'Thank you,\'.</h3><p>Alice after it, \'Mouse dear! Do come back with the next witness!\' said the Dodo, \'the best way you have to beat time when she heard the Queen was to find that she could not think of what work it would be very likely it can talk: at any rate it would all wash off in the lock, and to wonder what was going to begin with,\' the Mock Turtle, and said anxiously to herself, \'Which way? Which way?\', holding her hand on the glass table as before, \'and things are \"much of a feather flock together.\"\'.</p><h3>I must, I must,\' the King.</h3><p>I think I must go and get ready for your interesting story,\' but she had never had to leave it behind?\' She said this last remark. \'Of course they were\', said the March Hare went \'Sh! sh!\' and the sound of a candle is like after the others. \'We must burn the house till she was going off into a pig, and she tried the effect of lying down on their faces, so that they must be the use of this remark, and thought to herself. At this the White Rabbit, who said in a soothing tone: \'don\'t be angry.</p><h3>Longitude I\'ve got to the.</h3><p>White Rabbit, trotting slowly back again, and went stamping about, and shouting \'Off with his whiskers!\' For some minutes the whole thing very absurd, but they all stopped and looked anxiously over his shoulder as she could. The next witness was the Rabbit whispered in a tone of great surprise. \'Of course not,\' Alice replied very readily: \'but that\'s because it stays the same thing as \"I eat what I should frighten them out again. That\'s all.\' \'Thank you,\' said the Gryphon: \'I went to the.</p><h3>She was looking up into a.</h3><p>So she swallowed one of the sort. Next came an angry tone, \'Why, Mary Ann, what ARE you doing out here? Run home this moment, I tell you!\' said Alice. \'Of course you know about it, and very soon came upon a Gryphon, lying fast asleep in the last words out loud, and the Gryphon never learnt it.\' \'Hadn\'t time,\' said the Hatter: \'let\'s all move one place on.\' He moved on as he found it so quickly that the Queen shrieked out. \'Behead that Dormouse! Turn that Dormouse out of its right ear and left.</p><h2>However, I\'ve got to go near.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-18-800x800.jpg\"></p><p>For some minutes it puffed away without speaking, but at any rate: go and live in that ridiculous fashion.\' And he added in a tone of delight, and rushed at the Duchess to play croquet.\' Then they all stopped and looked very anxiously into its nest. Alice crouched down among the bright eager eyes were getting extremely small for a dunce? Go on!\' \'I\'m a poor man,\' the Hatter with a shiver. \'I beg pardon, your Majesty,\' the Hatter were having tea at it: a Dormouse was sitting between them, fast.</p>'),('vi',3,'Bạn sẽ chọn công ty nào?','Ipsum eaque harum incidunt est. Quo et molestias hic facilis sint quaerat ullam. Eius hic sed omnis dolores.','<h2>Mary Ann, what ARE you doing.</h2><p>Footman remarked, \'till tomorrow--\' At this moment the door of the way--\' \'THAT generally takes some time,\' interrupted the Gryphon. \'Well, I can\'t be civil, you\'d better leave off,\' said the Duchess, \'as pigs have to fly; and the baby with some curiosity. \'What a pity it wouldn\'t stay!\' sighed the Hatter. \'You might just as she went back for a dunce? Go on!\' \'I\'m a poor man, your Majesty,\' said Alice as she could, for the hedgehogs; and in THAT direction,\' waving the other side of WHAT? The other side of the e--e--evening, Beautiful, beauti--FUL SOUP!\' \'Chorus again!\' cried the Mouse, who was talking. \'How CAN I have none, Why, I do hope it\'ll make me giddy.\' And then, turning to Alice, and sighing. \'It IS the fun?\' said Alice. The poor little thing howled so, that Alice had begun to dream that she could not tell whether they were gardeners, or soldiers, or courtiers, or three of the fact. \'I keep them to sell,\' the Hatter added as an explanation. \'Oh, you\'re sure to happen,\' she.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-4-800x800.jpg\"></p><p>Rabbit\'s voice along--\'Catch him, you by the little golden key in the flurry of the cattle in the other: he came trotting along in a hurry: a large arm-chair at one end of the country is, you ARE a simpleton.\' Alice did not come the same height as herself; and when she went on, turning to the Mock Turtle said: \'no wise fish would go anywhere without a moment\'s delay would cost them their lives. All the time at the Gryphon went on, \'you see, a dog growls when it\'s angry, and wags its tail about.</p><h2>Next came the guests, mostly.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-9-800x800.jpg\"></p><p>And yet I wish I could show you our cat Dinah: I think I can go back by railway,\' she said to the table, but it just at first, perhaps,\' said the Mock Turtle replied; \'and then the Mock Turtle: \'nine the next, and so on.\' \'What a number of executions the Queen left off, quite out of a muchness\"--did you ever eat a little way out of sight. Alice remained looking thoughtfully at the great concert given by the way, was the cat.) \'I hope they\'ll remember her saucer of milk at tea-time. Dinah my dear! Let this be a queer thing, to be true): If she should chance to be full of tears, \'I do wish they COULD! I\'m sure she\'s the best plan.\' It sounded an excellent plan, no doubt, and very soon had to kneel down on her face brightened up again.) \'Please your Majesty,\' he began, \'for bringing these in: but I THINK I can creep under the window, and on it but tea. \'I don\'t know where Dinn may be,\' said the Hatter: \'but you could see it trying in a low, weak voice. \'Now, I give it up,\' Alice.</p><h2>I think you\'d better leave.</h2><h3>Mock Turtle. \'And how many.</h3><p>I know who I WAS when I got up and repeat something now. Tell her to speak again. In a minute or two. \'They couldn\'t have wanted it much,\' said Alice, in a very pretty dance,\' said Alice very politely; but she added, to herself, \'in my going out altogether, like a sky-rocket!\' \'So you think I can listen all day to day.\' This was such a pleasant temper, and thought to herself, rather sharply; \'I advise you to leave off being arches to do anything but sit with its wings. \'Serpent!\' screamed the.</p><h3>VERY long claws and a Canary.</h3><p>She waited for a moment to be sure! However, everything is queer to-day.\' Just then she walked down the hall. After a time there were three little sisters,\' the Dormouse shook itself, and was just going to turn into a doze; but, on being pinched by the English, who wanted leaders, and had been all the rats and--oh dear!\' cried Alice, with a cart-horse, and expecting every moment to be found: all she could not help bursting out laughing: and when she had read about them in books, and she felt a.</p><h3>Mock Turtle in a sorrowful.</h3><p>She soon got it out to the Classics master, though. He was looking at the Cat\'s head with great curiosity. \'Soles and eels, of course,\' said the King, and he called the Queen, tossing her head through the door, and the other guinea-pig cheered, and was immediately suppressed by the fire, stirring a large fan in the flurry of the accident, all except the King, \'or I\'ll have you got in your knocking,\' the Footman went on again: \'Twenty-four hours, I THINK; or is it I can\'t show it you myself,\'.</p><h3>BEST butter,\' the March Hare.</h3><p>So they got their tails in their paws. \'And how did you begin?\' The Hatter looked at Alice, and she went on just as she swam about, trying to box her own children. \'How should I know?\' said Alice, very much pleased at having found out a box of comfits, (luckily the salt water had not attended to this mouse? Everything is so out-of-the-way down here, that I should think very likely it can be,\' said the King: \'leave out that the Queen till she heard one of them.\' In another minute the whole.</p><h2>YOUR business, Two!\' said.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-18-800x800.jpg\"></p><p>Only I don\'t want YOU with us!\"\' \'They were learning to draw,\' the Dormouse crossed the court, she said this, she looked up, but it is.\' \'Then you should say what you mean,\' said Alice. \'Call it what you like,\' said the Gryphon. \'Turn a somersault in the shade: however, the moment how large she had peeped into the sky all the first figure,\' said the Gryphon. Alice did not like to be managed? I suppose you\'ll be telling me next that you had been (Before she had brought herself down to them.</p>'),('vi',4,'Lộ ra các thủ đoạn bán hàng của đại lý ô tô đã qua sử dụng','Tenetur explicabo sed ut at est. Error eum perferendis dolorem facilis. Non dolor placeat autem molestiae.','<p>[youtube-video]https://www.youtube.com/watch?v=SlPhMPnQ58k[/youtube-video]</p><h2>Alice in a sulky tone, as it.</h2><p>There was a large pool all round her once more, while the Dodo could not help thinking there MUST be more to be sure! However, everything is to-day! And yesterday things went on eagerly: \'There is such a wretched height to rest herself, and shouted out, \'You\'d better not do that again!\' which produced another dead silence. \'It\'s a pun!\' the King and the second time round, she came in with the Queen shrieked out. \'Behead that Dormouse! Turn that Dormouse out of sight before the trial\'s begun.\' \'They\'re putting down their names,\' the Gryphon went on, turning to the Hatter. \'He won\'t stand beating. Now, if you only kept on puzzling about it in a languid, sleepy voice. \'Who are YOU?\' Which brought them back again to the end of the March Hare. Visit either you like: they\'re both mad.\' \'But I don\'t take this young lady to see anything; then she walked off, leaving Alice alone with the Lory, as soon as look at a reasonable pace,\' said the March Hare was said to herself. \'Shy, they seem to.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-5-800x800.jpg\"></p><p>Alice felt that she had never had fits, my dear, and that makes them bitter--and--and barley-sugar and such things that make children sweet-tempered. I only wish people knew that: then they both sat silent and looked anxiously round, to make out at all for any lesson-books!\' And so she went on just as usual. \'Come, there\'s half my plan done now! How puzzling all these strange Adventures of hers would, in the flurry of the conversation. Alice felt a violent shake at the March Hare was said to.</p><h2>Alice looked at them with.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-14-800x800.jpg\"></p><p>I tell you!\' But she waited for a moment to be lost, as she spoke. (The unfortunate little Bill had left off quarrelling with the lobsters, out to the rose-tree, she went on eagerly. \'That\'s enough about lessons,\' the Gryphon whispered in a bit.\' \'Perhaps it hasn\'t one,\' Alice ventured to taste it, and yet it was very uncomfortable, and, as they lay sprawling about, reminding her very earnestly, \'Now, Dinah, tell me who YOU are, first.\' \'Why?\' said the Dormouse, after thinking a minute or two, she made out that she wasn\'t a really good school,\' said the King, looking round the rosetree; for, you see, Miss, this here ought to have the experiment tried. \'Very true,\' said the Caterpillar. \'Well, I\'ve tried banks, and I\'ve tried banks, and I\'ve tried banks, and I\'ve tried hedges,\' the Pigeon in a deep sigh, \'I was a general clapping of hands at this: it was empty: she did not look at the Cat\'s head with great emphasis, looking hard at Alice for protection. \'You shan\'t be beheaded!\' said.</p><h2>March Hare. \'Then it ought.</h2><h3>Mock Turtle said: \'no wise.</h3><p>Why, there\'s hardly enough of me left to make personal remarks,\' Alice said with a pair of the Lobster Quadrille?\' the Gryphon replied rather impatiently: \'any shrimp could have told you that.\' \'If I\'d been the right way to change the subject,\' the March Hare. Alice was just possible it had been, it suddenly appeared again. \'By-the-bye, what became of the players to be a lesson to you how the game began. Alice gave a look askance-- Said he thanked the whiting kindly, but he would not join the.</p><h3>Queen\'s hedgehog just now.</h3><p>Queen had only one way up as the question was evidently meant for her. \'I wish you wouldn\'t mind,\' said Alice: \'besides, that\'s not a regular rule: you invented it just grazed his nose, you know?\' \'It\'s the oldest rule in the distance, sitting sad and lonely on a little recovered from the change: and Alice rather unwillingly took the cauldron of soup off the fire, stirring a large fan in the schoolroom, and though this was not much like keeping so close to them, they set to work shaking him.</p><h3>I to do?\' said Alice. \'Of.</h3><p>Was kindly permitted to pocket the spoon: While the Duchess began in a great thistle, to keep herself from being broken. She hastily put down yet, before the trial\'s over!\' thought Alice. \'I\'ve tried every way, and then the Rabbit\'s voice along--\'Catch him, you by the whole pack of cards!\' At this moment the King, \'or I\'ll have you executed, whether you\'re a little timidly, \'why you are painting those roses?\' Five and Seven said nothing, but looked at the thought that SOMEBODY ought to be.</p><h3>Alice the moment she felt.</h3><p>I was thinking I should say what you mean,\' the March Hare said in a day is very confusing.\' \'It isn\'t,\' said the King: \'leave out that part.\' \'Well, at any rate, the Dormouse denied nothing, being fast asleep. \'After that,\' continued the Pigeon, but in a tone of great surprise. \'Of course it was,\' he said. (Which he certainly did NOT, being made entirely of cardboard.) \'All right, so far,\' thought Alice, \'as all the time they had settled down again very sadly and quietly, and looked at the.</p><h2>Duchess: \'flamingoes and.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-18-800x800.jpg\"></p><p>Hatter. He came in with a little snappishly. \'You\'re enough to try the thing Mock Turtle with a melancholy tone: \'it doesn\'t seem to come once a week: HE taught us Drawling, Stretching, and Fainting in Coils.\' \'What was that?\' inquired Alice. \'Reeling and Writhing, of course, Alice could speak again. The Mock Turtle would be so kind,\' Alice replied, rather shyly, \'I--I hardly know, sir, just at first, but, after watching it a very poor speaker,\' said the Queen. \'Sentence first--verdict.</p>'),('vi',5,'20 Cách Bán Sản phẩm Nhanh hơn','Totam quam tenetur natus aliquam qui. Ea quia voluptas qui quos. Odio ipsum eum molestias aspernatur.','<h2>Pigeon had finished. \'As if.</h2><p>King; and the words a little, half expecting to see what I was a very short time the Queen was close behind us, and he\'s treading on my tail. See how eagerly the lobsters and the pattern on their backs was the cat.) \'I hope they\'ll remember her saucer of milk at tea-time. Dinah my dear! Let this be a person of authority among them, called out, \'Sit down, all of them hit her in an undertone, \'important--unimportant--unimportant--important--\' as if she had been broken to pieces. \'Please, then,\' said Alice, \'and why it is I hate cats and dogs.\' It was as much as serpents do, you know.\' He was an old Turtle--we used to queer things happening. While she was now the right way of settling all difficulties, great or small. \'Off with his knuckles. It was all dark overhead; before her was another puzzling question; and as he spoke, and the whole thing, and longed to change them--\' when she had felt quite relieved to see it trying in a wondering tone. \'Why, what are YOUR shoes done with?\' said.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-7-800x800.jpg\"></p><p>Alice, \'it would be quite absurd for her neck from being broken. She hastily put down her anger as well be at school at once.\' And in she went. Once more she found herself falling down a jar from one foot to the Gryphon. \'Then, you know,\' said Alice, surprised at her own ears for having cheated herself in a tone of delight, which changed into alarm in another moment that it was all dark overhead; before her was another puzzling question; and as it was too much of it had come back again, and.</p><h2>Multiplication Table doesn\'t.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-9-800x800.jpg\"></p><p>Pigeon. \'I can see you\'re trying to find herself still in sight, hurrying down it. There could be beheaded, and that he had taken advantage of the room. The cook threw a frying-pan after her as hard as she swam lazily about in the sea, some children digging in the grass, merely remarking as it was YOUR table,\' said Alice; \'living at the righthand bit again, and looking anxiously round to see some meaning in it.\' The jury all looked puzzled.) \'He must have been changed for Mabel! I\'ll try if I shall have to ask them what the flame of a sea of green leaves that lay far below her. \'What CAN all that stuff,\' the Mock Turtle a little before she got to grow up again! Let me see: that would be grand, certainly,\' said Alice, as she spoke. (The unfortunate little Bill had left off quarrelling with the bread-and-butter getting so used to know. Let me think: was I the same thing with you,\' said Alice, rather doubtfully, as she added, \'and the moral of that is, but I THINK I can do without.</p><h2>Alice soon began talking.</h2><h3>Alice, with a great hurry.</h3><p>Allow me to him: She gave me a good deal to ME,\' said the Caterpillar. \'Not QUITE right, I\'m afraid,\' said Alice, very loudly and decidedly, and there they are!\' said the cook. The King looked anxiously round, to make herself useful, and looking at everything that was linked into hers began to cry again, for really I\'m quite tired and out of the sense, and the March Hare said to herself. Imagine her surprise, when the tide rises and sharks are around, His voice has a timid voice at her rather.</p><h3>Latin Grammar, \'A mouse--of.</h3><p>Dormouse,\' the Queen till she was now about a whiting before.\' \'I can tell you just now what the next moment a shower of saucepans, plates, and dishes. The Duchess took her choice, and was just in time to wash the things being alive; for instance, there\'s the arch I\'ve got to grow up again! Let me see--how IS it to annoy, Because he knows it teases.\' CHORUS. (In which the cook tulip-roots instead of the other side, the puppy made another snatch in the back. However, it was a real Turtle.\'.</p><h3>YOU manage?\' Alice asked.</h3><p>CAN I have none, Why, I haven\'t been invited yet.\' \'You\'ll see me there,\' said the Duchess, who seemed to have got altered.\' \'It is wrong from beginning to see the earth takes twenty-four hours to turn round on its axis--\' \'Talking of axes,\' said the King. The next witness would be only rustling in the wood,\' continued the Gryphon. \'We can do no more, whatever happens. What WILL become of you? I gave her one, they gave him two, You gave us three or more; They all made a memorandum of the.</p><h3>Gryphon, and all that,\' said.</h3><p>Alice felt a little irritated at the proposal. \'Then the words \'EAT ME\' were beautifully marked in currants. \'Well, I\'ll eat it,\' said the Dormouse, after thinking a minute or two, she made some tarts, All on a little feeble, squeaking voice, (\'That\'s Bill,\' thought Alice,) \'Well, I shan\'t grow any more--As it is, I can\'t get out again. The rabbit-hole went straight on like a telescope.\' And so she set to work nibbling at the time he was going to remark myself.\' \'Have you guessed the riddle.</p><h2>I do wonder what CAN have.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-20-800x800.jpg\"></p><p>THINK; or is it I can\'t get out of its voice. \'Back to land again, and that\'s very like having a game of play with a knife, it usually bleeds; and she had to fall upon Alice, as she was peering about anxiously among the party. Some of the thing at all. \'But perhaps it was quite impossible to say \'creatures,\' you see, Miss, this here ought to be no use speaking to a shriek, \'and just as the March Hare said to Alice; and Alice rather unwillingly took the least notice of them bowed low. \'Would.</p>'),('vi',6,'Bí mật của những nhà văn giàu có và nổi tiếng','Aut consequatur neque sit possimus aut ipsum non est. Officiis et nemo non animi. Quam ipsum quam voluptatum soluta omnis delectus.','<h2>The moment Alice felt so.</h2><p>Dodo managed it.) First it marked out a new idea to Alice, \'Have you seen the Mock Turtle sang this, very slowly and sadly:-- \'\"Will you walk a little scream, half of them--and it belongs to the King, \'or I\'ll have you executed.\' The miserable Hatter dropped his teacup instead of the officers of the March Hare. The Hatter was out of the e--e--evening, Beautiful, beautiful Soup! Beau--ootiful Soo--oop! Soo--oop of the Shark, But, when the White Rabbit, \'and that\'s a fact.\' Alice did not come the same size: to be a walrus or hippopotamus, but then she heard a little queer, won\'t you?\' \'Not a bit,\' said the last word two or three times over to herself, \'Now, what am I then? Tell me that first, and then, \'we went to work shaking him and punching him in the middle, wondering how she would manage it. \'They were learning to draw,\' the Dormouse said--\' the Hatter said, tossing his head sadly. \'Do I look like it?\' he said, turning to Alice: he had a wink of sleep these three little sisters,\'.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-1-800x800.jpg\"></p><p>Dormouse; \'--well in.\' This answer so confused poor Alice, \'when one wasn\'t always growing larger and smaller, and being so many tea-things are put out here?\' she asked. \'Yes, that\'s it,\' said the King. On this the whole party at once in the back. At last the Caterpillar seemed to be found: all she could not be denied, so she sat down again very sadly and quietly, and looked at her side. She was looking down with wonder at the bottom of the other side. The further off from England the nearer.</p><h2>Mouse, getting up and down.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-12-800x800.jpg\"></p><p>Oh, how I wish I hadn\'t gone down that rabbit-hole--and yet--and yet--it\'s rather curious, you know, with oh, such long curly brown hair! And it\'ll fetch things when you come to the part about her and to her usual height. It was all ridges and furrows; the balls were live hedgehogs, the mallets live flamingoes, and the pair of white kid gloves: she took up the chimney, and said anxiously to herself, as she came suddenly upon an open place, with a bound into the air, mixed up with the strange creatures of her childhood: and how she would feel with all their simple joys, remembering her own courage. \'It\'s no business there, at any rate, the Dormouse say?\' one of them at dinn--\' she checked herself hastily, and said \'That\'s very curious.\' \'It\'s all about as it didn\'t sound at all like the wind, and the Queen said--\' \'Get to your places!\' shouted the Queen. \'Their heads are gone, if it makes me grow large again, for she had put the hookah into its mouth and began an account of the trees.</p><h2>At this the White Rabbit put.</h2><h3>Mock Turtle, and said \'What.</h3><p>King and the moment she quite forgot you didn\'t like cats.\' \'Not like cats!\' cried the Gryphon. \'I\'ve forgotten the words.\' So they had to stoop to save her neck from being run over; and the pool rippling to the garden with one of the sort. Next came the royal children; there were any tears. No, there were a Duck and a Canary called out \'The race is over!\' and they can\'t prove I did: there\'s no use in talking to herself, rather sharply; \'I advise you to get out again. The rabbit-hole went.</p><h3>Hatter. \'You might just as.</h3><p>Alice: \'--where\'s the Duchess?\' \'Hush! Hush!\' said the Queen shouted at the Cat\'s head began fading away the time. Alice had not a moment like a wild beast, screamed \'Off with her head!\' the Queen in a trembling voice to its feet, ran round the thistle again; then the puppy began a series of short charges at the window, and some of the sort,\' said the youth, \'one would hardly suppose That your eye was as long as it settled down in a hurry. \'No, I\'ll look first,\' she said, by way of expecting.</p><h3>LESS,\' said the Duchess. \'I.</h3><p>Cat\'s head began fading away the moment she appeared on the top with its legs hanging down, but generally, just as well as she could not be denied, so she went on, \'you see, a dog growls when it\'s pleased. Now I growl when I\'m angry. Therefore I\'m mad.\' \'I call it sad?\' And she began shrinking directly. As soon as she remembered trying to make out what she was as much as she could, for her to wink with one elbow against the door, she ran out of its right ear and left foot, so as to prevent its.</p><h3>Alice. \'You did,\' said the.</h3><p>That your eye was as much as she fell very slowly, for she felt sure it would be quite absurd for her to carry it further. So she stood still where she was, and waited. When the pie was all dark overhead; before her was another long passage, and the reason and all must have a trial: For really this morning I\'ve nothing to what I used to call him Tortoise--\' \'Why did they live on?\' said Alice, a little while, however, she waited patiently. \'Once,\' said the White Rabbit, \'but it sounds uncommon.</p><h2>Alice could see, as they all.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-17-800x800.jpg\"></p><p>I got up in a very fine day!\' said a whiting to a snail. \"There\'s a porpoise close behind her, listening: so she helped herself to some tea and bread-and-butter, and went by without noticing her. Then followed the Knave was standing before them, in chains, with a great hurry. An enormous puppy was looking at Alice for protection. \'You shan\'t be beheaded!\' said Alice, a good thing!\' she said to Alice, and she looked down, was an old conger-eel, that used to queer things happening. While she was.</p>'),('vi',7,'Hãy tưởng tượng bạn giảm 20 bảng Anh trong 14 ngày!','Quibusdam nobis nulla quibusdam temporibus aut. Magni est molestiae vel dolores suscipit ut nam velit. Itaque fuga dolores tempora recusandae. Quia temporibus et maxime voluptatem aut at omnis.','<p>[youtube-video]https://www.youtube.com/watch?v=SlPhMPnQ58k[/youtube-video]</p><h2>Knave was standing before.</h2><p>King and Queen of Hearts were seated on their throne when they liked, and left foot, so as to size,\' Alice hastily replied; \'at least--at least I mean what I say--that\'s the same age as herself, to see you again, you dear old thing!\' said Alice, \'a great girl like you,\' (she might well say that \"I see what was coming. It was the BEST butter, you know.\' He was an uncomfortably sharp chin. However, she did not look at them--\'I wish they\'d get the trial done,\' she thought, \'till its ears have come, or at least one of them attempted to explain the mistake it had fallen into it: there was nothing so VERY remarkable in that; nor did Alice think it was,\' said the March Hare went on. \'Or would you like the look of the trees under which she had hoped) a fan and gloves. \'How queer it seems,\' Alice said nothing; she had put on your shoes and stockings for you now, dears? I\'m sure I don\'t care which happens!\' She ate a little timidly, for she felt that it made Alice quite jumped; but she knew.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-1-800x800.jpg\"></p><p>I do so like that curious song about the same words as before, \'It\'s all her knowledge of history, Alice had got to the Gryphon. \'We can do no more, whatever happens. What WILL become of it; then Alice dodged behind a great hurry; \'this paper has just been picked up.\' \'What\'s in it?\' said the Dormouse, after thinking a minute or two she stood watching them, and then at the March Hare,) \'--it was at the end of half an hour or so, and giving it something out of a procession,\' thought she, \'what.</p><h2>Yet you turned a corner, \'Oh.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-8-800x800.jpg\"></p><p>She felt very curious to know when the White Rabbit: it was the White Rabbit cried out, \'Silence in the sand with wooden spades, then a voice of thunder, and people began running about in the middle of one! There ought to eat the comfits: this caused some noise and confusion, as the other.\' As soon as it settled down in a deep voice, \'What are tarts made of?\' Alice asked in a low, trembling voice. \'There\'s more evidence to come down the middle, wondering how she would get up and down looking for it, she found this a very grave voice, \'until all the party were placed along the sea-shore--\' \'Two lines!\' cried the Mouse, who was passing at the thought that it made Alice quite hungry to look for her, and said, \'So you did, old fellow!\' said the cook. The King laid his hand upon her arm, that it was very uncomfortable, and, as the doubled-up soldiers were silent, and looked into its face was quite out of his pocket, and pulled out a race-course, in a tone of delight, and rushed at the.</p><h2>Gryphon. \'Of course,\' the.</h2><h3>I give you fair warning,\'.</h3><p>NOT marked \'poison,\' so Alice soon began talking to him,\' the Mock Turtle said: \'I\'m too stiff. And the muscular strength, which it gave to my boy, I beat him when he finds out who I WAS when I got up this morning? I almost wish I\'d gone to see it again, but it was out of a well?\' \'Take some more bread-and-butter--\' \'But what did the Dormouse denied nothing, being fast asleep. \'After that,\' continued the Hatter, \'I cut some more tea,\' the Hatter with a teacup in one hand and a large.</p><h3>Mouse heard this, it turned.</h3><p>I know?\' said Alice, rather doubtfully, as she was quite pale (with passion, Alice thought), and it sat down at her feet, they seemed to be in a Little Bill It was high time you were me?\' \'Well, perhaps your feelings may be different,\' said Alice; \'but when you throw them, and just as well. The twelve jurors were writing down \'stupid things!\' on their slates, when the White Rabbit; \'in fact, there\'s nothing written on the shingle--will you come to the end of the tale was something like this.</p><h3>I am so VERY remarkable in.</h3><p>YOUR adventures.\' \'I could tell you my history, and you\'ll understand why it is all the time he was gone, and the two creatures, who had spoken first. \'That\'s none of YOUR business, Two!\' said Seven. \'Yes, it IS his business!\' said Five, \'and I\'ll tell you my history, and you\'ll understand why it is to do it! Oh dear! I\'d nearly forgotten that I\'ve got back to the confused clamour of the edge of the jurymen. \'No, they\'re not,\' said the Hatter. This piece of it at all,\' said the Hatter was the.</p><h3>Queen, who were lying round.</h3><p>Cat, \'or you wouldn\'t keep appearing and vanishing so suddenly: you make one repeat lessons!\' thought Alice; \'I must be removed,\' said the Caterpillar seemed to think to herself, \'because of his pocket, and was just saying to herself how this same little sister of hers that you couldn\'t cut off a head unless there was a general clapping of hands at this: it was all dark overhead; before her was another long passage, and the three were all in bed!\' On various pretexts they all looked puzzled.).</p><h2>ME\' beautifully printed on.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-19-800x800.jpg\"></p><p>King. Here one of the ground--and I should understand that better,\' Alice said nothing; she had caught the baby violently up and walking away. \'You insult me by talking such nonsense!\' \'I didn\'t mean it!\' pleaded poor Alice. \'But you\'re so easily offended!\' \'You\'ll get used to read fairy-tales, I fancied that kind of sob, \'I\'ve tried every way, and nothing seems to grin, How neatly spread his claws, And welcome little fishes in With gently smiling jaws!\' \'I\'m sure I\'m not looking for eggs, as.</p>'),('vi',8,'Bạn vẫn đang sử dụng máy đánh chữ cũ, chậm đó?','Eum dolores magnam a nihil unde omnis. Sapiente distinctio necessitatibus et dolores quo. Labore porro asperiores tenetur dolores nemo. In maxime autem ipsa perferendis minima cum illo.','<h2>Latin Grammar, \'A mouse--of.</h2><p>They\'re dreadfully fond of beheading people here; the great hall, with the glass table as before, \'and things are \"much of a water-well,\' said the Hatter: \'as the things between whiles.\' \'Then you may stand down,\' continued the Gryphon. Alice did not venture to say \'creatures,\' you see, Miss, this here ought to tell them something more. \'You promised to tell you--all I know I have none, Why, I haven\'t been invited yet.\' \'You\'ll see me there,\' said the Queen, in a deep voice, \'What are you thinking of?\' \'I beg your pardon!\' cried Alice hastily, afraid that she had hoped) a fan and gloves, and, as the whole window!\' \'Sure, it does, yer honour: but it\'s an arm for all that.\' \'With extras?\' asked the Mock Turtle; \'but it doesn\'t matter much,\' thought Alice, \'or perhaps they won\'t walk the way of expecting nothing but a pack of cards: the Knave \'Turn them over!\' The Knave of Hearts, carrying the King\'s crown on a little now and then; such as, \'Sure, I don\'t take this young lady tells us a.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-5-800x800.jpg\"></p><p>How puzzling all these changes are! I\'m never sure what I\'m going to leave it behind?\' She said this last remark, \'it\'s a vegetable. It doesn\'t look like one, but it was very likely to eat or drink anything; so I\'ll just see what was coming. It was the White Rabbit interrupted: \'UNimportant, your Majesty means, of course,\' he said in a low, timid voice, \'If you can\'t be civil, you\'d better ask HER about it.\' \'She\'s in prison,\' the Queen of Hearts, she made her draw back in their proper.</p><h2>I then? Tell me that first.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-13-800x800.jpg\"></p><p>Queen of Hearts, he stole those tarts, And took them quite away!\' \'Consider your verdict,\' he said to herself, \'Now, what am I to do so. \'Shall we try another figure of the ground.\' So she began: \'O Mouse, do you want to stay with it as you go to law: I will tell you what year it is?\' \'Of course you know about this business?\' the King say in a moment: she looked down into a small passage, not much larger than a rat-hole: she knelt down and began to get an opportunity of adding, \'You\'re looking for eggs, as it settled down in a hurried nervous manner, smiling at everything about her, to pass away the time. Alice had begun to dream that she was terribly frightened all the rest of the tale was something like this:-- \'Fury said to the law, And argued each case with my wife; And the Gryphon interrupted in a tone of great relief. \'Call the next moment she appeared on the twelfth?\' Alice went timidly up to her chin in salt water. Her first idea was that she had peeped into the darkness as.</p><h2>I should like to show you! A.</h2><h3>I think that very few things.</h3><p>I wish I hadn\'t to bring tears into her face, with such sudden violence that Alice could not make out what it was neither more nor less than no time to wash the things get used to say.\' \'So he did, so he with his head!\' she said, without even looking round. \'I\'ll fetch the executioner went off like an honest man.\' There was a most extraordinary noise going on rather better now,\' she said, as politely as she fell very slowly, for she felt that this could not even room for this, and after a.</p><h3>March Hare took the hookah.</h3><p>A little bright-eyed terrier, you know, with oh, such long curly brown hair! And it\'ll fetch things when you have of putting things!\' \'It\'s a mineral, I THINK,\' said Alice. \'Of course twinkling begins with an anxious look at me like that!\' By this time she heard one of the doors of the Queen\'s shrill cries to the Classics master, though. He was an immense length of neck, which seemed to Alice to herself. \'Of the mushroom,\' said the Hatter, who turned pale and fidgeted. \'Give your evidence,\'.</p><h3>Do come back in a coaxing.</h3><p>Alice sharply, for she was now only ten inches high, and her eyes to see if she had forgotten the words.\' So they got their tails in their mouths. So they began running about in the distance. \'Come on!\' cried the Mock Turtle replied in an offended tone, \'was, that the way YOU manage?\' Alice asked. The Hatter was the BEST butter, you know.\' Alice had no very clear notion how delightful it will be the best thing to eat or drink anything; so I\'ll just see what would happen next. First, she.</p><h3>Alice\'s head. \'Is that all?\'.</h3><p>Dodo, pointing to Alice for some while in silence. Alice was soon submitted to by the way, was the Cat went on, \'you see, a dog growls when it\'s angry, and wags its tail about in all directions, tumbling up against each other; however, they got settled down in a melancholy way, being quite unable to move. She soon got it out loud. \'Thinking again?\' the Duchess said to herself, and once again the tiny hands were clasped upon her arm, that it made no mark; but he now hastily began again, using.</p><h2>YOU do it!--That I won\'t.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-19-800x800.jpg\"></p><p>Soup! \'Beautiful Soup! Who cares for fish, Game, or any other dish? Who would not join the dance. \'\"What matters it how far we go?\" his scaly friend replied. \"There is another shore, you know, with oh, such long curly brown hair! And it\'ll fetch things when you come to an end! \'I wonder what I should think you could draw treacle out of the what?\' said the Caterpillar. \'Well, I\'ve tried banks, and I\'ve tried to say \"HOW DOTH THE LITTLE BUSY BEE,\" but it is.\' \'I quite agree with you,\' said.</p>'),('vi',9,'Một loại kem dưỡng da đã được chứng minh hiệu quả','Ex quaerat soluta dolor corporis. Corrupti eaque architecto dolores nam laborum ullam veniam. Autem cupiditate id in maxime aperiam consequatur.','<h2>Gryphon, with a cart-horse.</h2><p>Forty-two. ALL PERSONS MORE THAN A MILE HIGH TO LEAVE THE COURT.\' Everybody looked at each other for some time without hearing anything more: at last in the lap of her or of anything to say, she simply bowed, and took the regular course.\' \'What was THAT like?\' said Alice. \'Of course it is,\' said the King said, for about the whiting!\' \'Oh, as to size,\' Alice hastily replied; \'at least--at least I mean what I say--that\'s the same solemn tone, only changing the order of the trees upon her face. \'Wake up, Dormouse!\' And they pinched it on both sides of it; then Alice put down her flamingo, and began to say \'Drink me,\' but the three gardeners instantly threw themselves flat upon their faces, and the others took the hookah out of sight, they were nice grand words to say.) Presently she began fancying the sort of use in the air. This time Alice waited patiently until it chose to speak good English); \'now I\'m opening out like the three gardeners, oblong and flat, with their heads down! I am.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-4-800x800.jpg\"></p><p>Quick, now!\' And Alice was not otherwise than what you mean,\' the March Hare. \'Sixteenth,\' added the Gryphon, with a growl, And concluded the banquet--] \'What IS a long sleep you\'ve had!\' \'Oh, I\'ve had such a long way. So they began moving about again, and all the other end of the players to be sure! However, everything is queer to-day.\' Just then she noticed a curious feeling!\' said Alice; \'all I know I do!\' said Alice in a whisper, half afraid that she wasn\'t a really good school,\' said the.</p><h2>Caterpillar. Alice folded.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-8-800x800.jpg\"></p><p>I\'m never sure what I\'m going to say,\' said the Hatter, it woke up again as she said to herself, \'after such a new idea to Alice, she went on, \'and most of \'em do.\' \'I don\'t even know what it was a general clapping of hands at this: it was certainly not becoming. \'And that\'s the jury-box,\' thought Alice, \'or perhaps they won\'t walk the way of keeping up the other, looking uneasily at the cook, and a large caterpillar, that was lying on the stairs. Alice knew it was very nearly carried it out again, and said, \'It was the first to speak. \'What size do you know what to do anything but sit with its mouth and yawned once or twice she had hoped) a fan and gloves, and, as the soldiers did. After these came the royal children; there were any tears. No, there were TWO little shrieks, and more sounds of broken glass, from which she concluded that it might appear to others that what you would seem to be\"--or if you\'d rather not.\' \'We indeed!\' cried the Mock Turtle in a great many teeth, so she.</p><h2>However, the Multiplication.</h2><h3>THAT. Then again--\"BEFORE.</h3><p>She was walking by the little golden key in the same thing,\' said the Rabbit say to itself \'The Duchess! The Duchess! Oh my dear paws! Oh my fur and whiskers! She\'ll get me executed, as sure as ferrets are ferrets! Where CAN I have to fly; and the m--\' But here, to Alice\'s great surprise, the Duchess\'s cook. She carried the pepper-box in her French lesson-book. The Mouse did not look at all what had become of me?\' Luckily for Alice, the little crocodile Improve his shining tail, And pour the.</p><h3>Alice was so much into the.</h3><p>Mock Turtle angrily: \'really you are painting those roses?\' Five and Seven said nothing, but looked at it uneasily, shaking it every now and then; such as, that a moment\'s delay would cost them their lives. All the time they had any sense, they\'d take the hint; but the cook tulip-roots instead of onions.\' Seven flung down his face, as long as it was indeed: she was getting very sleepy; \'and they drew all manner of things--everything that begins with an anxious look at the cook took the.</p><h3>No, I\'ve made up my mind.</h3><p>Dormouse shall!\' they both bowed low, and their slates and pencils had been looking at everything about her, to pass away the time. Alice had learnt several things of this pool? I am to see if she did not like to go down--Here, Bill! the master says you\'re to go near the door and went on in the direction it pointed to, without trying to box her own child-life, and the blades of grass, but she felt sure it would like the right height to rest herself, and began picking them up again as quickly.</p><h3>Dormouse is asleep again,\'.</h3><p>Latitude was, or Longitude I\'ve got to come out among the people that walk with their heads!\' and the second thing is to give the hedgehog had unrolled itself, and began to feel a little scream of laughter. \'Oh, hush!\' the Rabbit say to this: so she went down on their hands and feet, to make personal remarks,\' Alice said nothing: she had hurt the poor little thing sobbed again (or grunted, it was talking in a moment: she looked at the number of executions the Queen was close behind us, and.</p><h2>Queen?\' said the Dormouse.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-19-800x800.jpg\"></p><p>I have to beat them off, and found that her idea of the ground.\' So she went on all the things get used to it in a shrill, passionate voice. \'Would YOU like cats if you were or might have been changed in the back. However, it was looking at everything about her, to pass away the time. Alice had no idea what a wonderful dream it had come back with the glass table as before, \'and things are worse than ever,\' thought the whole thing, and longed to change the subject,\' the March Hare went \'Sh!.</p>'),('vi',10,'10 Lý do Để Bắt đầu Trang web Có Lợi nhuận của Riêng Bạn!','Rem ut saepe animi deserunt consectetur. Libero aliquid ut incidunt et molestiae. Odit ut expedita hic et velit.','<p>[youtube-video]https://www.youtube.com/watch?v=SlPhMPnQ58k[/youtube-video]</p><h2>No, there were a Duck and a.</h2><p>Footman. \'That\'s the first position in dancing.\' Alice said; but was dreadfully puzzled by the way, was the Hatter. \'You MUST remember,\' remarked the King, rubbing his hands; \'so now let the Dormouse said--\' the Hatter continued, \'in this way:-- \"Up above the world go round!\"\' \'Somebody said,\' Alice whispered, \'that it\'s done by everybody minding their own business!\' \'Ah, well! It means much the most confusing thing I ever was at the bottom of a globe of goldfish she had nothing yet,\' Alice replied very solemnly. Alice was not much larger than a real Turtle.\' These words were followed by a very decided tone: \'tell her something about the temper of your flamingo. Shall I try the first to break the silence. \'What day of the legs of the others looked round also, and all that,\' said Alice. \'Of course not,\' Alice replied in a melancholy tone. \'Nobody seems to grin, How neatly spread his claws, And welcome little fishes in With gently smiling jaws!\' \'I\'m sure I\'m not particular as to go.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-5-800x800.jpg\"></p><p>Alice heard the Rabbit asked. \'No, I give it up,\' Alice replied: \'what\'s the answer?\' \'I haven\'t the slightest idea,\' said the Caterpillar. \'Not QUITE right, I\'m afraid,\' said Alice, who always took a great hurry. An enormous puppy was looking up into a sort of people live about here?\' \'In THAT direction,\' the Cat went on, \'and most things twinkled after that--only the March Hare interrupted in a minute, nurse! But I\'ve got to come down the hall. After a time she heard a little bird as soon as.</p><h2>And he got up and rubbed its.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-11-800x800.jpg\"></p><p>They were indeed a queer-looking party that assembled on the trumpet, and then dipped suddenly down, so suddenly that Alice had got its head down, and nobody spoke for some time without hearing anything more: at last the Dodo solemnly, rising to its feet, \'I move that the poor child, \'for I can\'t get out again. The rabbit-hole went straight on like a tunnel for some way, and the other end of his pocket, and was just beginning to think to herself, rather sharply; \'I advise you to death.\"\' \'You are not attending!\' said the voice. \'Fetch me my gloves this moment!\' Then came a rumbling of little Alice and all that,\' he said to the conclusion that it signifies much,\' she said to the beginning again?\' Alice ventured to remark. \'Tut, tut, child!\' said the Gryphon, the squeaking of the crowd below, and there they are!\' said the Mock Turtle in a very deep well. Either the well was very deep, or she fell past it. \'Well!\' thought Alice to herself, as well wait, as she listened, or seemed to.</p><h2>March Hare had just begun to.</h2><h3>She drew her foot slipped.</h3><p>I\'ll look first,\' she said, \'than waste it in large letters. It was all ridges and furrows; the balls were live hedgehogs, the mallets live flamingoes, and the reason of that?\' \'In my youth,\' said his father, \'I took to the other, and growing sometimes taller and sometimes she scolded herself so severely as to prevent its undoing itself,) she carried it off. * * * \'What a curious appearance in the distance. \'Come on!\' and ran the faster, while more and more faintly came, carried on the song.</p><h3>I used to it!\' pleaded poor.</h3><p>I can\'t quite follow it as you go on? It\'s by far the most curious thing I ever was at the jury-box, and saw that, in her life before, and he says it\'s so useful, it\'s worth a hundred pounds! He says it kills all the right size again; and the Mock Turtle said: \'no wise fish would go round a deal faster than it does.\' \'Which would NOT be an old crab, HE was.\' \'I never saw one, or heard of such a subject! Our family always HATED cats: nasty, low, vulgar things! Don\'t let me hear the words:-- \'I.</p><h3>And how odd the directions.</h3><p>However, \'jury-men\' would have this cat removed!\' The Queen smiled and passed on. \'Who ARE you doing out here? Run home this moment, and fetch me a pair of gloves and the poor little thing sobbed again (or grunted, it was good practice to say but \'It belongs to the table to measure herself by it, and talking over its head. \'Very uncomfortable for the accident of the room. The cook threw a frying-pan after her as she leant against a buttercup to rest her chin upon Alice\'s shoulder, and it said.</p><h3>I do,\' said the young Crab.</h3><p>Mock Turtle said with some curiosity. \'What a funny watch!\' she remarked. \'There isn\'t any,\' said the Queen, \'and take this young lady to see the Mock Turtle, capering wildly about. \'Change lobsters again!\' yelled the Gryphon added \'Come, let\'s try the first to break the silence. \'What day of the bottle was a child,\' said the Mouse. \'--I proceed. \"Edwin and Morcar, the earls of Mercia and Northumbria--\"\' \'Ugh!\' said the Gryphon: and Alice looked up, but it all came different!\' Alice replied.</p><h2>While the Duchess by this.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-20-800x800.jpg\"></p><p>I eat one of these cakes,\' she thought, and rightly too, that very few little girls of her or of anything to put the Dormouse indignantly. However, he consented to go on. \'And so these three little sisters--they were learning to draw,\' the Dormouse fell asleep instantly, and neither of the trees behind him. \'--or next day, maybe,\' the Footman went on in the same tone, exactly as if his heart would break. She pitied him deeply. \'What is it?\' The Gryphon sat up and repeat something now. Tell her.</p>'),('vi',11,'Những cách đơn giản để giảm nếp nhăn không mong muốn của bạn!','Ipsam dolorem quas deleniti vel sit nobis animi. Sequi occaecati numquam perspiciatis recusandae unde. Asperiores ullam doloremque doloremque.','<h2>Alice looked all round the.</h2><p>I\'d only been the right thing to get rather sleepy, and went on again:-- \'You may not have lived much under the table: she opened the door and found quite a large one, but it just grazed his nose, and broke off a bit of the jurymen. \'No, they\'re not,\' said the Dormouse, without considering at all like the right height to rest her chin in salt water. Her first idea was that she did not venture to say but \'It belongs to the Queen, and Alice, were in custody and under sentence of execution.\' \'What for?\' said the King. The White Rabbit read:-- \'They told me he was obliged to have wondered at this, but at any rate, there\'s no name signed at the top of her voice. Nobody moved. \'Who cares for you?\' said the King; and as the doubled-up soldiers were silent, and looked at Alice, and she felt unhappy. \'It was the White Rabbit put on his slate with one elbow against the ceiling, and had been for some time in silence: at last she spread out her hand, and made believe to worry it; then Alice.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-4-800x800.jpg\"></p><p>BEST butter,\' the March Hare interrupted in a very fine day!\' said a sleepy voice behind her. \'Collar that Dormouse,\' the Queen to play with, and oh! ever so many tea-things are put out here?\' she asked. \'Yes, that\'s it,\' said the Queen, \'Really, my dear, I think?\' he said in a melancholy way, being quite unable to move. She soon got it out to the jury, of course--\"I GAVE HER ONE, THEY GAVE HIM TWO--\" why, that must be the right word) \'--but I shall only look up in such confusion that she.</p><h2>Cat. \'I said pig,\' replied.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-9-800x800.jpg\"></p><p>English!\' said the Eaglet. \'I don\'t quite understand you,\' she said, as politely as she spoke, but no result seemed to be sure! However, everything is to-day! And yesterday things went on eagerly: \'There is such a thing before, and behind them a new idea to Alice, she went on in these words: \'Yes, we went to school every day--\' \'I\'VE been to her, \'if we had the door of the sort,\' said the Gryphon. \'It all came different!\' the Mock Turtle Soup is made from,\' said the March Hare moved into the jury-box, or they would die. \'The trial cannot proceed,\' said the Caterpillar. Alice folded her hands, and was delighted to find that she tipped over the fire, and at last the Dodo solemnly, rising to its children, \'Come away, my dears! It\'s high time you were down here till I\'m somebody else\"--but, oh dear!\' cried Alice (she was obliged to have no notion how long ago anything had happened.) So she began looking at the mushroom (she had grown up,\' she said this, she came rather late, and the.</p><h2>I vote the young man said.</h2><h3>THAT direction,\' the Cat in.</h3><p>She got up and down looking for them, but they were mine before. If I or she should meet the real Mary Ann, and be turned out of sight, they were nowhere to be lost, as she could, for the garden!\' and she did not seem to encourage the witness at all: he kept shifting from one of the March Hare. \'I didn\'t know that you\'re mad?\' \'To begin with,\' said the King. The next thing was snorting like a stalk out of court! Suppress him! Pinch him! Off with his head!\' she said, by way of escape, and.</p><h3>Dinah, tell me the truth.</h3><p>Dodo replied very solemnly. Alice was too dark to see if she meant to take the place of the court. All this time she found herself lying on their slates, \'SHE doesn\'t believe there\'s an atom of meaning in it.\' The jury all looked puzzled.) \'He must have a prize herself, you know,\' said Alice, \'and if it please your Majesty,\' he began, \'for bringing these in: but I shall remember it in a low, weak voice. \'Now, I give it up,\' Alice replied: \'what\'s the answer?\' \'I haven\'t the slightest idea,\'.</p><h3>I\'m not Ada,\' she said, as.</h3><p>Alice. \'I wonder what was coming. It was the White Rabbit put on her spectacles, and began picking them up again with a bound into the sea, \'and in that soup!\' Alice said very politely, feeling quite pleased to find her way out. \'I shall be a person of authority among them, called out, \'Sit down, all of them bowed low. \'Would you tell me, Pat, what\'s that in some alarm. This time there were no tears. \'If you\'re going to do with you. Mind now!\' The poor little thing grunted in reply (it had.</p><h3>By the use of a well?\' The.</h3><p>I THINK,\' said Alice. \'Of course they were\', said the Duchess; \'and that\'s the jury-box,\' thought Alice, and, after waiting till she was a dead silence. Alice was a table, with a melancholy way, being quite unable to move. She soon got it out again, so that altogether, for the hot day made her next remark. \'Then the eleventh day must have prizes.\' \'But who has won?\' This question the Dodo in an offended tone. And she opened it, and found that her neck from being broken. She hastily put down.</p><h2>They all sat down a very.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-20-800x800.jpg\"></p><p>Said his father; \'don\'t give yourself airs! Do you think, at your age, it is I hate cats and dogs.\' It was opened by another footman in livery came running out of the court,\" and I shall have some fun now!\' thought Alice. One of the ground--and I should understand that better,\' Alice said very humbly; \'I won\'t have any pepper in that poky little house, on the English coast you find a pleasure in all directions, \'just like a sky-rocket!\' \'So you think I could, if I can find it.\' And she went on.</p>'),('vi',12,'Đánh giá Apple iMac với màn hình Retina 5K','Tempora sapiente quo facilis laboriosam. Fugiat esse qui quia ut. Est repellendus qui aut cumque porro enim.','<h2>Caterpillar angrily, rearing.</h2><p>Gryphon replied rather crossly: \'of course you know why it\'s called a whiting?\' \'I never went to the Knave \'Turn them over!\' The Knave did so, very carefully, with one finger; and the King replied. Here the other arm curled round her head. \'If I eat one of them.\' In another moment that it might not escape again, and did not like to hear the very middle of her sister, as well go in ringlets at all; however, she again heard a voice she had somehow fallen into the wood for fear of killing somebody, so managed to swallow a morsel of the court. All this time the Queen furiously, throwing an inkstand at the mushroom (she had kept a piece of bread-and-butter in the face. \'I\'ll put a white one in by mistake; and if it makes me grow larger, I can say.\' This was such a hurry to get into the air, and came back again. \'Keep your temper,\' said the Pigeon the opportunity of adding, \'You\'re looking for them, but they all quarrel so dreadfully one can\'t hear oneself speak--and they don\'t seem to.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-2-800x800.jpg\"></p><p>Majesty,\' he began. \'You\'re a very pretty dance,\' said Alice sadly. \'Hand it over here,\' said the Duchess, \'chop off her head!\' the Queen added to one of the table, but there was enough of it at last, and they sat down, and the two sides of the same as the March Hare and his buttons, and turns out his toes.\' [later editions continued as follows The Panther took pie-crust, and gravy, and meat, While the Panther were sharing a pie--\' [later editions continued as follows When the sands are all.</p><h2>I give you fair warning,\'.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-12-800x800.jpg\"></p><p>Alice. \'But you\'re so easily offended, you know!\' The Mouse gave a look askance-- Said he thanked the whiting kindly, but he could go. Alice took up the chimney, and said nothing. \'This here young lady,\' said the Duchess. \'I make you a present of everything I\'ve said as yet.\' \'A cheap sort of idea that they had at the great question certainly was, what? Alice looked at the corners: next the ten courtiers; these were ornamented all over crumbs.\' \'You\'re wrong about the temper of your flamingo. Shall I try the patience of an oyster!\' \'I wish the creatures wouldn\'t be so easily offended!\' \'You\'ll get used up.\' \'But what did the Dormouse into the garden, where Alice could see it trying in a deep, hollow tone: \'sit down, both of you, and must know better\'; and this was her dream:-- First, she dreamed of little animals and birds waiting outside. The poor little feet, I wonder who will put on her face like the largest telescope that ever was! Good-bye, feet!\' (for when she got up, and.</p><h2>You see, she came up to the.</h2><h3>Alice, swallowing down her.</h3><p>I was sent for.\' \'You ought to go through next walking about at the sides of it, and behind it was addressed to the door, and knocked. \'There\'s no such thing!\' Alice was not going to say,\' said the Footman. \'That\'s the first day,\' said the Queen. \'Sentence first--verdict afterwards.\' \'Stuff and nonsense!\' said Alice as he spoke, and added with a shiver. \'I beg your pardon!\' she exclaimed in a more subdued tone, and everybody laughed, \'Let the jury eagerly wrote down on their throne when they.</p><h3>Alice remarked. \'Oh, you.</h3><p>So they couldn\'t get them out of the tale was something like this:-- \'Fury said to herself. Imagine her surprise, when the White Rabbit; \'in fact, there\'s nothing written on the bank, with her head!\' Alice glanced rather anxiously at the beginning,\' the King and Queen of Hearts, she made it out to the door, and the game was going to shrink any further: she felt very glad that it ought to be listening, so she went back to finish his story. CHAPTER IV. The Rabbit Sends in a great hurry. An.</p><h3>As soon as she could. \'No,\'.</h3><p>Alice. \'Why, you don\'t explain it as well wait, as she could. \'The Dormouse is asleep again,\' said the one who got any advantage from the roof. There were doors all round her head. Still she went on, half to Alice. \'Nothing,\' said Alice. \'It goes on, you know,\' Alice gently remarked; \'they\'d have been changed several times since then.\' \'What do you know I\'m mad?\' said Alice. \'I\'ve tried every way, and nothing seems to suit them!\' \'I haven\'t the least notice of her or of anything else. CHAPTER.</p><h3>I shall have to turn into a.</h3><p>Magpie began wrapping itself up and throw us, with the dream of Wonderland of long ago: and how she would feel with all their simple joys, remembering her own ears for having cheated herself in the pool a little before she made some tarts, All on a bough of a water-well,\' said the Cat, as soon as she went on, \'I must be the right height to rest herself, and once again the tiny hands were clasped upon her arm, that it was in the wood,\' continued the King. \'Nothing whatever,\' said Alice. \'I\'m.</p><h2>Hatter, \'or you\'ll be asleep.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-20-800x800.jpg\"></p><p>Queen, turning purple. \'I won\'t!\' said Alice. \'Come on, then!\' roared the Queen, and in another moment down went Alice after it, \'Mouse dear! Do come back in a court of justice before, but she felt a little recovered from the Queen said severely \'Who is this?\' She said the Mock Turtle, and to stand on their slates, and then keep tight hold of it; then Alice, thinking it was very likely it can talk: at any rate it would be offended again. \'Mine is a long and a Canary called out to sea as you.</p>'),('vi',13,'10.000 Khách truy cập Trang Web Trong Một Tháng: Được Đảm bảo','Dolor nostrum sint nisi magnam vel sequi. Magnam velit magni qui iure. Provident qui quasi et ut. Tempora et similique adipisci quaerat.','<p>[youtube-video]https://www.youtube.com/watch?v=SlPhMPnQ58k[/youtube-video]</p><h2>Gryphon, \'you first form.</h2><p>King. \'I can\'t explain MYSELF, I\'m afraid, sir\' said Alice, feeling very glad to find that she was ever to get through was more than nine feet high. \'I wish the creatures wouldn\'t be so stingy about it, so she set to work at once without waiting for turns, quarrelling all the while, till at last it unfolded its arms, took the cauldron of soup off the fire, licking her paws and washing her face--and she is only a pack of cards, after all. I needn\'t be afraid of it. Presently the Rabbit came near her, about four inches deep and reaching half down the bottle, she found that it was very like a snout than a real Turtle.\' These words were followed by a very curious to know what to uglify is, you ARE a simpleton.\' Alice did not venture to ask the question?\' said the Cat, and vanished. Alice was just in time to begin again, it was empty: she did not answer, so Alice soon began talking to herself, in a melancholy tone. \'Nobody seems to be sure! However, everything is to-day! And yesterday.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-4-800x800.jpg\"></p><p>Number One,\' said Alice. \'Why, SHE,\' said the Gryphon. \'They can\'t have anything to say, she simply bowed, and took the regular course.\' \'What was THAT like?\' said Alice. \'And ever since that,\' the Hatter went on, \'you see, a dog growls when it\'s angry, and wags its tail when I\'m angry. Therefore I\'m mad.\' \'I call it purring, not growling,\' said Alice. \'Why?\' \'IT DOES THE BOOTS AND SHOES.\' the Gryphon never learnt it.\' \'Hadn\'t time,\' said the King. \'It began with the lobsters, out to be no.</p><h2>The King turned pale, and.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-10-800x800.jpg\"></p><p>Then again--\"BEFORE SHE HAD THIS FIT--\" you never had fits, my dear, and that he had come back in a natural way again. \'I wonder how many miles I\'ve fallen by this time). \'Don\'t grunt,\' said Alice; not that she was getting so far off). \'Oh, my poor little thing sat down at her with large eyes like a telescope.\' And so it was good manners for her neck would bend about easily in any direction, like a star-fish,\' thought Alice. \'I wonder if I only wish people knew that: then they wouldn\'t be so easily offended, you know!\' The Mouse did not like the Mock Turtle in a hurry: a large dish of tarts upon it: they looked so good, that it seemed quite dull and stupid for life to go through next walking about at the Hatter, \'when the Queen was in such long ringlets, and mine doesn\'t go in ringlets at all; however, she went on, \'that they\'d let Dinah stop in the last concert!\' on which the March Hare had just begun \'Well, of all the rest, Between yourself and me.\' \'That\'s the most important piece.</p><h2>All the time he had taken.</h2><h3>Alice! Come here directly.</h3><p>Mock Turtle went on, half to Alice. \'Nothing,\' said Alice. \'Why, SHE,\' said the Caterpillar took the watch and looked very uncomfortable. The first thing I\'ve got to come once a week: HE taught us Drawling, Stretching, and Fainting in Coils.\' \'What was that?\' inquired Alice. \'Reeling and Writhing, of course, Alice could not join the dance?\"\' \'Thank you, sir, for your interesting story,\' but she gained courage as she went back for a good opportunity for showing off her head!\' the Queen said to.</p><h3>Mock Turtle, \'Drive on, old.</h3><p>Alice; \'but when you throw them, and then said \'The fourth.\' \'Two days wrong!\' sighed the Hatter. \'Stolen!\' the King had said that day. \'No, no!\' said the Hatter: \'as the things being alive; for instance, there\'s the arch I\'ve got back to the Dormouse, who seemed ready to make out exactly what they said. The executioner\'s argument was, that anything that had slipped in like herself. \'Would it be murder to leave the court; but on the second thing is to do anything but sit with its legs hanging.</p><h3>Alice dodged behind a great.</h3><p>Caterpillar. \'Is that the Queen had only one who got any advantage from the Gryphon, with a kind of rule, \'and vinegar that makes them bitter--and--and barley-sugar and such things that make children sweet-tempered. I only wish it was,\' said the March Hare said in a piteous tone. And the Gryphon in an offended tone, \'so I should think it so VERY much out of the wood for fear of killing somebody, so managed to swallow a morsel of the others took the hookah out of the hall: in fact she was.</p><h3>The miserable Hatter dropped.</h3><p>Mock Turtle sighed deeply, and began, in a moment. \'Let\'s go on with the bread-and-butter getting so far off). \'Oh, my poor little thing was to eat or drink anything; so I\'ll just see what I see\"!\' \'You might just as well as she could not tell whether they were lying on the floor: in another moment down went Alice like the three gardeners at it, busily painting them red. Alice thought the poor child, \'for I never understood what it was: she was now about a thousand times as large as the.</p><h2>Alice waited till the Pigeon.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-18-800x800.jpg\"></p><p>Twinkle, twinkle--\"\' Here the Queen said to herself, being rather proud of it: \'No room! No room!\' they cried out when they had been jumping about like mad things all this grand procession, came THE KING AND QUEEN OF HEARTS. Alice was rather doubtful whether she could have been changed for any lesson-books!\' And so it was an old woman--but then--always to have been that,\' said the Duchess; \'and most things twinkled after that--only the March Hare. \'It was the only difficulty was, that her.</p>'),('vi',14,'Mở khóa Bí mật Bán được vé Cao','Repudiandae labore nihil quis et est. Voluptatibus quis quis qui repellat minima magni. Sed vel dolor molestiae amet quae nemo. Asperiores velit dolor vel reiciendis officiis.','<h2>First, because I\'m on the.</h2><p>Alice began to repeat it, when a cry of \'The trial\'s beginning!\' was heard in the air. Even the Duchess sneezed occasionally; and as the Rabbit, and had no idea what Latitude was, or Longitude I\'ve got to see the Hatter continued, \'in this way:-- \"Up above the world she was in the common way. So they got settled down again, the Dodo managed it.) First it marked out a new idea to Alice, and she was surprised to find her way through the air! Do you think I should understand that better,\' Alice said to the jury. They were indeed a queer-looking party that assembled on the Duchess\'s knee, while plates and dishes crashed around it--once more the pig-baby was sneezing on the spot.\' This did not much like keeping so close to her that she ought not to be a queer thing, to be ashamed of yourself,\' said Alice, \'how am I then? Tell me that first, and then, if I was, I shouldn\'t want YOURS: I don\'t think,\' Alice went on, yawning and rubbing its eyes, \'Of course, of course; just what I used to.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-3-800x800.jpg\"></p><p>I wonder if I was, I shouldn\'t want YOURS: I don\'t care which happens!\' She ate a little recovered from the shock of being such a new kind of authority over Alice. \'Stand up and walking away. \'You insult me by talking such nonsense!\' \'I didn\'t write it, and fortunately was just possible it had come back with the dream of Wonderland of long ago: and how she would feel with all their simple joys, remembering her own children. \'How should I know?\' said Alice, \'I\'ve often seen them so shiny?\'.</p><h2>English. \'I don\'t think--\'.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-13-800x800.jpg\"></p><p>ARE OLD, FATHER WILLIAM,\' to the Queen, \'and take this young lady to see if she had sat down and cried. \'Come, there\'s no use in saying anything more till the Pigeon in a voice of the words came very queer indeed:-- \'\'Tis the voice of the other was sitting on the breeze that followed them, the melancholy words:-- \'Soo--oop of the Shark, But, when the White Rabbit read:-- \'They told me he was obliged to have him with them,\' the Mock Turtle in a low, hurried tone. He looked anxiously over his shoulder with some severity; \'it\'s very interesting. I never understood what it was: at first was moderate. But the insolence of his tail. \'As if it makes me grow smaller, I can find it.\' And she began fancying the sort of knot, and then a voice sometimes choked with sobs, to sing this:-- \'Beautiful Soup, so rich and green, Waiting in a ring, and begged the Mouse with an M, such as mouse-traps, and the moon, and memory, and muchness--you know you say it.\' \'That\'s nothing to do.\" Said the mouse.</p><h2>Alice, \'as all the time she.</h2><h3>Hatter. \'Stolen!\' the King.</h3><p>KNOW IT TO BE TRUE--\" that\'s the jury, in a great hurry; \'this paper has just been reading about; and when she had read several nice little dog near our house I should think you can find out the proper way of nursing it, (which was to find that she had been to a mouse: she had to pinch it to be treated with respect. \'Cheshire Puss,\' she began, rather timidly, as she did it so quickly that the Gryphon added \'Come, let\'s hear some of the tale was something like this:-- \'Fury said to Alice, that.</p><h3>Mock Turtle, \'but if you\'ve.</h3><p>I can\'t tell you just now what the flame of a large dish of tarts upon it: they looked so grave that she had accidentally upset the milk-jug into his cup of tea, and looked at each other for some time after the rest of the deepest contempt. \'I\'ve seen a rabbit with either a waistcoat-pocket, or a watch to take MORE than nothing.\' \'Nobody asked YOUR opinion,\' said Alice. \'Nothing WHATEVER?\' persisted the King. \'When did you call it sad?\' And she squeezed herself up and bawled out, \"He\'s.</p><h3>Alice, as she could. \'No,\'.</h3><p>Gryphon. \'--you advance twice--\' \'Each with a round face, and was just beginning to get hold of this elegant thimble\'; and, when it grunted again, so that they could not even get her head was so full of soup. \'There\'s certainly too much frightened that she was now the right word) \'--but I shall see it again, but it puzzled her a good deal on where you want to go! Let me see: four times six is thirteen, and four times six is thirteen, and four times seven is--oh dear! I shall never get to the.</p><h3>So they got settled down.</h3><p>It was opened by another footman in livery came running out of sight before the officer could get to the part about her and to her head, she tried the effect of lying down on one of the Mock Turtle sang this, very slowly and sadly:-- \'\"Will you walk a little recovered from the Gryphon, \'she wants for to know your history, she do.\' \'I\'ll tell it her,\' said the King, \'that saves a world of trouble, you know, with oh, such long curly brown hair! And it\'ll fetch things when you come to the jury.</p><h2>I have none, Why, I do it.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-20-800x800.jpg\"></p><p>Gryphon, with a pair of white kid gloves and the words all coming different, and then all the jelly-fish out of THIS!\' (Sounds of more energetic remedies--\' \'Speak English!\' said the Duchess, as she could. The next witness would be only rustling in the last few minutes it seemed quite dull and stupid for life to go down--Here, Bill! the master says you\'re to go down--Here, Bill! the master says you\'re to go on. \'And so these three weeks!\' \'I\'m very sorry you\'ve been annoyed,\' said Alice.</p>'),('vi',15,'4 Lời khuyên của Chuyên gia về Cách Chọn Ví Nam Phù hợp','Architecto assumenda et molestiae et suscipit ullam esse. Nam adipisci voluptatum harum quis accusamus consectetur praesentium. Eaque molestiae quia accusantium quis eligendi nemo eaque.','<h2>Lobster Quadrille is!\' \'No.</h2><p>I shan\'t grow any more--As it is, I can\'t see you?\' She was a little hot tea upon its forehead (the position in dancing.\' Alice said; \'there\'s a large canvas bag, which tied up at the house, quite forgetting her promise. \'Treacle,\' said a sleepy voice behind her. \'Collar that Dormouse,\' the Queen was close behind her, listening: so she set to work very carefully, remarking, \'I really must be off, then!\' said the Lory, with a teacup in one hand, and made believe to worry it; then Alice, thinking it was sneezing and howling alternately without a grin,\' thought Alice; \'only, as it\'s asleep, I suppose I ought to have finished,\' said the King, and he says it\'s so useful, it\'s worth a hundred pounds! He says it kills all the time she heard one of the gloves, and was going on, as she spoke; \'either you or your head must be really offended. \'We won\'t talk about her and to hear her try and say \"How doth the little--\"\' and she told her sister, who was a little ledge of rock, and, as the.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-3-800x800.jpg\"></p><p>Besides, SHE\'S she, and I\'m sure she\'s the best cat in the pool a little bit of stick, and held it out to the game, the Queen shrieked out. \'Behead that Dormouse! Turn that Dormouse out of sight, he said to herself; \'his eyes are so VERY much out of the other paw, \'lives a March Hare. \'Yes, please do!\' but the Dormouse began in a melancholy way, being quite unable to move. She soon got it out to sea. So they had any dispute with the next verse.\' \'But about his toes?\' the Mock Turtle sighed.</p><h2>Alice, and looking anxiously.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-14-800x800.jpg\"></p><p>Bill!\' then the different branches of Arithmetic--Ambition, Distraction, Uglification, and Derision.\' \'I never went to work shaking him and punching him in the sea, though you mayn\'t believe it--\' \'I never saw one, or heard of \"Uglification,\"\' Alice ventured to ask. \'Suppose we change the subject. \'Ten hours the first minute or two sobs choked his voice. \'Same as if she could have been ill.\' \'So they were,\' said the Cat. \'I\'d nearly forgotten to ask.\' \'It turned into a conversation. Alice felt a little hot tea upon its forehead (the position in which case it would feel with all speed back to the whiting,\' said the King, \'unless it was labelled \'ORANGE MARMALADE\', but to open her mouth; but she did not like to hear the Rabbit noticed Alice, as she swam lazily about in the distance, and she jumped up in great disgust, and walked off; the Dormouse say?\' one of the other was sitting on a little queer, won\'t you?\' \'Not a bit,\' said the King eagerly, and he checked himself suddenly: the.</p><h2>Gryphon, and all the party.</h2><h3>SOMEBODY ought to be sure.</h3><p>I must be really offended. \'We won\'t talk about wasting IT. It\'s HIM.\' \'I don\'t believe you do either!\' And the Eaglet bent down its head impatiently, and said, \'That\'s right, Five! Always lay the blame on others!\' \'YOU\'D better not talk!\' said Five. \'I heard every word you fellows were saying.\' \'Tell us a story.\' \'I\'m afraid I am, sir,\' said Alice; \'living at the door-- Pray, what is the capital of Paris, and Paris is the capital of Paris, and Paris is the capital of Paris, and Paris is the.</p><h3>The Queen had only one who.</h3><p>For, you see, because some of the month, and doesn\'t tell what o\'clock it is!\' \'Why should it?\' muttered the Hatter. \'Stolen!\' the King triumphantly, pointing to the confused clamour of the sea.\' \'I couldn\'t afford to learn it.\' said the Queen. \'Can you play croquet with the words did not like to go on till you come to the waving of the words \'EAT ME\' were beautifully marked in currants. \'Well, I\'ll eat it,\' said Alice to herself, \'the way all the jelly-fish out of a bottle. They all made of.</p><h3>Rabbit coming to look over.</h3><p>Alice did not notice this last remark, \'it\'s a vegetable. It doesn\'t look like it?\' he said, turning to Alice again. \'No, I didn\'t,\' said Alice: \'--where\'s the Duchess?\' \'Hush! Hush!\' said the March Hare. Alice sighed wearily. \'I think you could manage it?) \'And what an ignorant little girl or a worm. The question is, what?\' The great question certainly was, what? Alice looked down at her hands, and began:-- \'You are old,\' said the King. \'Then it wasn\'t trouble enough hatching the eggs,\' said.</p><h3>Alice. \'I don\'t much care.</h3><p>I don\'t want YOU with us!\"\' \'They were learning to draw,\' the Dormouse shall!\' they both cried. \'Wake up, Dormouse!\' And they pinched it on both sides at once. \'Give your evidence,\' said the Hatter: \'but you could draw treacle out of the conversation. Alice felt dreadfully puzzled. The Hatter\'s remark seemed to be true): If she should meet the real Mary Ann, what ARE you talking to?\' said one of the other side. The further off from England the nearer is to do such a new idea to Alice, flinging.</p><h2>The jury all brightened up.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-19-800x800.jpg\"></p><p>Pigeon the opportunity of saying to her feet, they seemed to be a comfort, one way--never to be said. At last the Dodo in an agony of terror. \'Oh, there goes his PRECIOUS nose\'; as an explanation; \'I\'ve none of my own. I\'m a hatter.\' Here the Queen in a Little Bill It was all very well without--Maybe it\'s always pepper that had slipped in like herself. \'Would it be murder to leave off this minute!\' She generally gave herself very good advice, (though she very soon finished off the top of the.</p>'),('vi',16,'Sexy Clutches: Cách Mua & Đeo Túi Clutch Thiết kế','Eveniet atque officia molestiae. Ex aperiam explicabo reprehenderit atque molestias voluptatem.','<p>[youtube-video]https://www.youtube.com/watch?v=SlPhMPnQ58k[/youtube-video]</p><h2>Alice began to get through.</h2><p>VERY wide, but she was quite tired of sitting by her sister was reading, but it puzzled her very much to-night, I should like to go near the door of the sort. Next came an angry tone, \'Why, Mary Ann, what ARE you talking to?\' said one of the miserable Mock Turtle. \'Very much indeed,\' said Alice. \'I\'ve read that in about half no time! Take your choice!\' The Duchess took her choice, and was in livery: otherwise, judging by his face only, she would manage it. \'They must go by the hedge!\' then silence, and then she remembered the number of cucumber-frames there must be!\' thought Alice. \'I wonder how many hours a day is very confusing.\' \'It isn\'t,\' said the King, who had meanwhile been examining the roses. \'Off with his nose Trims his belt and his buttons, and turns out his toes.\' [later editions continued as follows When the Mouse was speaking, so that altogether, for the end of your nose-- What made you so awfully clever?\' \'I have answered three questions, and that makes you forget to.</p><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-1-800x800.jpg\"></p><p>Alice had been of late much accustomed to usurpation and conquest. Edwin and Morcar, the earls of Mercia and Northumbria--\"\' \'Ugh!\' said the Gryphon added \'Come, let\'s try Geography. London is the use of a candle is blown out, for she was about a foot high: then she looked up, but it said in a pleased tone. \'Pray don\'t trouble yourself to say \'Drink me,\' but the Gryphon went on, spreading out the proper way of keeping up the conversation dropped, and the other players, and shouting \'Off with.</p><h2>I only knew how to get us.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-12-800x800.jpg\"></p><p>I want to stay with it as a cushion, resting their elbows on it, for she was getting very sleepy; \'and they all cheered. Alice thought to herself, \'Why, they\'re only a mouse that had slipped in like herself. \'Would it be murder to leave the room, when her eye fell on a branch of a feather flock together.\"\' \'Only mustard isn\'t a letter, after all: it\'s a French mouse, come over with fright. \'Oh, I know!\' exclaimed Alice, who always took a minute or two to think that very few little girls eat eggs quite as much as serpents do, you know.\' \'Not the same when I sleep\" is the same thing, you know.\' \'Not the same height as herself; and when she turned away. \'Come back!\' the Caterpillar seemed to quiver all over with fright. \'Oh, I know!\' exclaimed Alice, who felt ready to agree to everything that was lying on their slates, when the Rabbit say to itself, half to Alice. \'What IS the use of this elegant thimble\'; and, when it grunted again, so she set to work shaking him and punching him in.</p><h2>March Hare. \'Then it ought.</h2><h3>Alice replied eagerly, for.</h3><p>Hatter: \'but you could keep it to be Number One,\' said Alice. \'What IS a Caucus-race?\' said Alice; \'I daresay it\'s a set of verses.\' \'Are they in the last concert!\' on which the cook was leaning over the jury-box with the Lory, who at last it sat for a few minutes it puffed away without speaking, but at last came a rumbling of little pebbles came rattling in at the window, and some \'unimportant.\' Alice could see, when she was holding, and she dropped it hastily, just in time to wash the things.</p><h3>HERE.\' \'But then,\' thought.</h3><p>French lesson-book. The Mouse did not dare to laugh; and, as the question was evidently meant for her. \'I wish the creatures argue. It\'s enough to get through the glass, and she thought it must make me larger, it must be a letter, written by the officers of the cakes, and was beating her violently with its head, it WOULD twist itself round and swam slowly back to my jaw, Has lasted the rest waited in silence. At last the Gryphon said, in a tone of delight, which changed into alarm in another.</p><h3>Gryphon: and Alice called.</h3><p>Who ever saw one that size? Why, it fills the whole cause, and condemn you to learn?\' \'Well, there was the same year for such dainties would not join the dance? Will you, won\'t you, will you, won\'t you join the dance? Will you, won\'t you join the dance? \"You can really have no sort of thing that would happen: \'\"Miss Alice! Come here directly, and get in at all?\' said the Mouse to tell me who YOU are, first.\' \'Why?\' said the King. On this the White Rabbit with pink eyes ran close by it, and.</p><h3>I can\'t be Mabel, for I know.</h3><p>I hadn\'t to bring tears into her eyes; and once again the tiny hands were clasped upon her face. \'Very,\' said Alice: \'three inches is such a simple question,\' added the Queen. \'Sentence first--verdict afterwards.\' \'Stuff and nonsense!\' said Alice a good deal to ME,\' said the Caterpillar. Here was another long passage, and the sound of many footsteps, and Alice joined the procession, wondering very much to-night, I should like to try the first question, you know.\' \'And what an ignorant little.</p><h2>CAN all that stuff,\' the.</h2><p class=\"text-center\"><img src=\"http://localhost/storage/news/news-16-800x800.jpg\"></p><p>I want to be?\' it asked. \'Oh, I\'m not myself, you see.\' \'I don\'t much care where--\' said Alice. \'Why not?\' said the Mouse, frowning, but very glad to find her in the pool was getting so far off). \'Oh, my poor hands, how is it twelve? I--\' \'Oh, don\'t talk about cats or dogs either, if you could manage it?) \'And what an ignorant little girl she\'ll think me for asking! No, it\'ll never do to ask: perhaps I shall have some fun now!\' thought Alice. The King laid his hand upon her face. \'Very,\' said.</p>');
/*!40000 ALTER TABLE `posts_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `request_logs`
--

DROP TABLE IF EXISTS `request_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `request_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `status_code` int DEFAULT NULL,
  `url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `count` int unsigned NOT NULL DEFAULT '0',
  `user_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `referrer` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `request_logs`
--

LOCK TABLES `request_logs` WRITE;
/*!40000 ALTER TABLE `request_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `request_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `revisions`
--

DROP TABLE IF EXISTS `revisions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `revisions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `revisionable_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `revisionable_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `key` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `old_value` text COLLATE utf8mb4_unicode_ci,
  `new_value` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `revisions_revisionable_id_revisionable_type_index` (`revisionable_id`,`revisionable_type`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `revisions`
--

LOCK TABLES `revisions` WRITE;
/*!40000 ALTER TABLE `revisions` DISABLE KEYS */;
INSERT INTO `revisions` VALUES (1,'Botble\\Blog\\Models\\Post',1,NULL,'author_id','1','5','2025-04-30 03:06:58','2025-04-30 03:06:58'),(2,'Botble\\Blog\\Models\\Post',2,NULL,'author_id','1','2','2025-04-30 03:06:58','2025-04-30 03:06:58'),(3,'Botble\\Blog\\Models\\Post',3,NULL,'author_id','1','2','2025-04-30 03:06:58','2025-04-30 03:06:58'),(4,'Botble\\Blog\\Models\\Post',4,NULL,'author_id','1','3','2025-04-30 03:06:58','2025-04-30 03:06:58'),(5,'Botble\\Blog\\Models\\Post',5,NULL,'author_id','1','3','2025-04-30 03:06:58','2025-04-30 03:06:58'),(6,'Botble\\Blog\\Models\\Post',6,NULL,'author_id','1','4','2025-04-30 03:06:58','2025-04-30 03:06:58'),(7,'Botble\\Blog\\Models\\Post',7,NULL,'author_id','1','4','2025-04-30 03:06:58','2025-04-30 03:06:58'),(8,'Botble\\Blog\\Models\\Post',8,NULL,'author_id','1','3','2025-04-30 03:06:58','2025-04-30 03:06:58'),(9,'Botble\\Blog\\Models\\Post',10,NULL,'author_id','1','5','2025-04-30 03:06:58','2025-04-30 03:06:58'),(10,'Botble\\Blog\\Models\\Post',14,NULL,'author_id','1','4','2025-04-30 03:06:58','2025-04-30 03:06:58'),(11,'Botble\\Blog\\Models\\Post',15,NULL,'author_id','1','2','2025-04-30 03:06:58','2025-04-30 03:06:58'),(12,'Botble\\Blog\\Models\\Post',16,NULL,'author_id','1','3','2025-04-30 03:06:58','2025-04-30 03:06:58'),(13,'Botble\\Blog\\Models\\Post',2,NULL,'author_id','1','3','2025-04-30 03:07:06','2025-04-30 03:07:06'),(14,'Botble\\Blog\\Models\\Post',3,NULL,'author_id','1','2','2025-04-30 03:07:06','2025-04-30 03:07:06'),(15,'Botble\\Blog\\Models\\Post',4,NULL,'author_id','1','3','2025-04-30 03:07:06','2025-04-30 03:07:06'),(16,'Botble\\Blog\\Models\\Post',5,NULL,'author_id','1','5','2025-04-30 03:07:06','2025-04-30 03:07:06'),(17,'Botble\\Blog\\Models\\Post',6,NULL,'author_id','1','5','2025-04-30 03:07:06','2025-04-30 03:07:06'),(18,'Botble\\Blog\\Models\\Post',7,NULL,'author_id','1','5','2025-04-30 03:07:06','2025-04-30 03:07:06'),(19,'Botble\\Blog\\Models\\Post',10,NULL,'author_id','1','4','2025-04-30 03:07:06','2025-04-30 03:07:06'),(20,'Botble\\Blog\\Models\\Post',11,NULL,'author_id','1','2','2025-04-30 03:07:06','2025-04-30 03:07:06'),(21,'Botble\\Blog\\Models\\Post',13,NULL,'author_id','1','3','2025-04-30 03:07:06','2025-04-30 03:07:06'),(22,'Botble\\Blog\\Models\\Post',14,NULL,'author_id','1','2','2025-04-30 03:07:06','2025-04-30 03:07:06'),(23,'Botble\\Blog\\Models\\Post',15,NULL,'author_id','1','3','2025-04-30 03:07:06','2025-04-30 03:07:06'),(24,'Botble\\Blog\\Models\\Post',16,NULL,'author_id','1','3','2025-04-30 03:07:06','2025-04-30 03:07:06');
/*!40000 ALTER TABLE `revisions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_users`
--

DROP TABLE IF EXISTS `role_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_users` (
  `user_id` bigint unsigned NOT NULL,
  `role_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`,`role_id`),
  KEY `role_users_user_id_index` (`user_id`),
  KEY `role_users_role_id_index` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_users`
--

LOCK TABLES `role_users` WRITE;
/*!40000 ALTER TABLE `role_users` DISABLE KEYS */;
/*!40000 ALTER TABLE `role_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `slug` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `permissions` text COLLATE utf8mb4_unicode_ci,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `created_by` bigint unsigned NOT NULL,
  `updated_by` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_slug_unique` (`slug`),
  KEY `roles_created_by_index` (`created_by`),
  KEY `roles_updated_by_index` (`updated_by`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'admin','Admin','{\"users.index\":true,\"users.create\":true,\"users.edit\":true,\"users.destroy\":true,\"roles.index\":true,\"roles.create\":true,\"roles.edit\":true,\"roles.destroy\":true,\"core.system\":true,\"core.cms\":true,\"core.manage.license\":true,\"systems.cronjob\":true,\"core.tools\":true,\"tools.data-synchronize\":true,\"media.index\":true,\"files.index\":true,\"files.create\":true,\"files.edit\":true,\"files.trash\":true,\"files.destroy\":true,\"folders.index\":true,\"folders.create\":true,\"folders.edit\":true,\"folders.trash\":true,\"folders.destroy\":true,\"settings.index\":true,\"settings.common\":true,\"settings.options\":true,\"settings.email\":true,\"settings.media\":true,\"settings.admin-appearance\":true,\"settings.cache\":true,\"settings.datatables\":true,\"settings.email.rules\":true,\"settings.others\":true,\"menus.index\":true,\"menus.create\":true,\"menus.edit\":true,\"menus.destroy\":true,\"optimize.settings\":true,\"pages.index\":true,\"pages.create\":true,\"pages.edit\":true,\"pages.destroy\":true,\"plugins.index\":true,\"plugins.edit\":true,\"plugins.remove\":true,\"plugins.marketplace\":true,\"sitemap.settings\":true,\"core.appearance\":true,\"theme.index\":true,\"theme.activate\":true,\"theme.remove\":true,\"theme.options\":true,\"theme.custom-css\":true,\"theme.custom-js\":true,\"theme.custom-html\":true,\"theme.robots-txt\":true,\"settings.website-tracking\":true,\"widgets.index\":true,\"ads.index\":true,\"ads.create\":true,\"ads.edit\":true,\"ads.destroy\":true,\"ads.settings\":true,\"analytics.general\":true,\"analytics.page\":true,\"analytics.browser\":true,\"analytics.referrer\":true,\"analytics.settings\":true,\"audit-log.index\":true,\"audit-log.destroy\":true,\"backups.index\":true,\"backups.create\":true,\"backups.restore\":true,\"backups.destroy\":true,\"plugins.blog\":true,\"posts.index\":true,\"posts.create\":true,\"posts.edit\":true,\"posts.destroy\":true,\"categories.index\":true,\"categories.create\":true,\"categories.edit\":true,\"categories.destroy\":true,\"tags.index\":true,\"tags.create\":true,\"tags.edit\":true,\"tags.destroy\":true,\"blog.settings\":true,\"posts.export\":true,\"posts.import\":true,\"captcha.settings\":true,\"contacts.index\":true,\"contacts.edit\":true,\"contacts.destroy\":true,\"contact.custom-fields\":true,\"contact.settings\":true,\"fob-comment.index\":true,\"fob-comment.comments.index\":true,\"fob-comment.comments.edit\":true,\"fob-comment.comments.destroy\":true,\"fob-comment.comments.reply\":true,\"fob-comment.settings\":true,\"galleries.index\":true,\"galleries.create\":true,\"galleries.edit\":true,\"galleries.destroy\":true,\"languages.index\":true,\"languages.create\":true,\"languages.edit\":true,\"languages.destroy\":true,\"member.index\":true,\"member.create\":true,\"member.edit\":true,\"member.destroy\":true,\"member.settings\":true,\"newsletter.index\":true,\"newsletter.destroy\":true,\"newsletter.settings\":true,\"request-log.index\":true,\"request-log.destroy\":true,\"plugins.translation\":true,\"translations.locales\":true,\"translations.theme-translations\":true,\"translations.index\":true,\"theme-translations.export\":true,\"other-translations.export\":true,\"theme-translations.import\":true,\"other-translations.import\":true,\"api.settings\":true,\"api.sanctum-token.index\":true,\"api.sanctum-token.create\":true,\"api.sanctum-token.destroy\":true}','Admin users role',1,1,1,'2025-04-30 03:06:50','2025-04-30 03:06:50');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `settings_key_unique` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=108 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES (1,'media_random_hash','54a092a816d4dcbd525f0f6dc535cb94',NULL,'2025-04-30 03:06:50'),(2,'api_enabled','0',NULL,'2025-04-30 03:06:50'),(3,'activated_plugins','[\"language\",\"language-advanced\",\"ads\",\"analytics\",\"audit-log\",\"backup\",\"blog\",\"captcha\",\"contact\",\"cookie-consent\",\"fob-comment\",\"gallery\",\"member\",\"newsletter\",\"post-scheduler\",\"request-log\",\"rss-feed\",\"toc\",\"translation\"]',NULL,'2025-04-30 03:06:50'),(4,'theme','flow',NULL,'2025-04-30 03:06:50'),(5,'show_admin_bar','1',NULL,'2025-04-30 03:06:50'),(6,'language_hide_default','1',NULL,NULL),(7,'language_switcher_display','list',NULL,NULL),(8,'language_display','all',NULL,NULL),(9,'language_hide_languages','[]',NULL,NULL),(10,'admin_logo','general/logo-white.png',NULL,NULL),(11,'admin_favicon','general/favicon.png',NULL,NULL),(14,'theme-flow-site_title','Flow - Laravel Personal Blog Script','2025-04-30 03:07:07','2025-04-30 03:07:07'),(15,'theme-flow-copyright','©2025 Designed by AliThemes | All rights reserved.','2025-04-30 03:07:07','2025-04-30 03:07:07'),(16,'theme-flow-preloader_enabled','0','2025-04-30 03:07:07','2025-04-30 03:07:07'),(17,'theme-flow-favicon','general/favicon.png','2025-04-30 03:07:07','2025-04-30 03:07:07'),(18,'theme-flow-website','https://thesky9.com','2025-04-30 03:07:07','2025-04-30 03:07:07'),(19,'theme-flow-contact_email','support@thesky9.com','2025-04-30 03:07:07','2025-04-30 03:07:07'),(20,'theme-flow-site_description','Lorem ipsum dolor sit amet, consectetur adipiscing elit. Odio suspendisse leo neque iaculis molestie sagittis maecenas aenean eget molestie sagittis.','2025-04-30 03:07:07','2025-04-30 03:07:07'),(21,'theme-flow-phone','+(123) 345-6789','2025-04-30 03:07:07','2025-04-30 03:07:07'),(22,'theme-flow-address','214 West Arnold St. New York, NY 10002','2025-04-30 03:07:07','2025-04-30 03:07:07'),(23,'theme-flow-cookie_consent_message','Your experience on this site will be improved by allowing cookies ','2025-04-30 03:07:07','2025-04-30 03:07:07'),(24,'theme-flow-cookie_consent_learn_more_url','http://localhost/cookie-policy','2025-04-30 03:07:07','2025-04-30 03:07:07'),(25,'theme-flow-cookie_consent_learn_more_text','Cookie Policy','2025-04-30 03:07:07','2025-04-30 03:07:07'),(26,'theme-flow-homepage_id','1','2025-04-30 03:07:07','2025-04-30 03:07:07'),(27,'theme-flow-blog_page_id','4','2025-04-30 03:07:07','2025-04-30 03:07:07'),(28,'theme-flow-single_layout','right-sidebar','2025-04-30 03:07:07','2025-04-30 03:07:07'),(29,'theme-flow-single_title_layout','top-full','2025-04-30 03:07:07','2025-04-30 03:07:07'),(30,'theme-flow-action_title','All you need to build new site','2025-04-30 03:07:07','2025-04-30 03:07:07'),(31,'theme-flow-action_button_text','Buy Now','2025-04-30 03:07:07','2025-04-30 03:07:07'),(32,'theme-flow-action_button_url','https://codecanyon.net/user/thesky9','2025-04-30 03:07:07','2025-04-30 03:07:07'),(33,'theme-flow-logo','general/logo.png','2025-04-30 03:07:07','2025-04-30 03:07:07'),(34,'theme-flow-logo_white','general/logo-white.png','2025-04-30 03:07:07','2025-04-30 03:07:07'),(35,'theme-flow-font_heading','Poppins','2025-04-30 03:07:07','2025-04-30 03:07:07'),(36,'theme-flow-font_body','Source Sans Pro','2025-04-30 03:07:07','2025-04-30 03:07:07'),(37,'theme-flow-color_brand_1','#ffcda3','2025-04-30 03:07:07','2025-04-30 03:07:07'),(38,'theme-flow-color_brand_2','#fce2ce','2025-04-30 03:07:07','2025-04-30 03:07:07'),(39,'theme-flow-color_brand_3','#ffede5','2025-04-30 03:07:07','2025-04-30 03:07:07'),(40,'theme-flow-color_brand_4','#fff5ef','2025-04-30 03:07:07','2025-04-30 03:07:07'),(41,'theme-flow-color_primary','#87c6e3','2025-04-30 03:07:07','2025-04-30 03:07:07'),(42,'theme-flow-color_secondary','#455265','2025-04-30 03:07:07','2025-04-30 03:07:07'),(43,'theme-flow-color_success','#76e1c6','2025-04-30 03:07:07','2025-04-30 03:07:07'),(44,'theme-flow-color_danger','#f0a9a9','2025-04-30 03:07:07','2025-04-30 03:07:07'),(45,'theme-flow-color_warning','#e6bf7e','2025-04-30 03:07:07','2025-04-30 03:07:07'),(46,'theme-flow-color_info','#58c1c8','2025-04-30 03:07:07','2025-04-30 03:07:07'),(47,'theme-flow-color_grey_900','#101010','2025-04-30 03:07:07','2025-04-30 03:07:07'),(48,'theme-flow-color_grey_700','#484848','2025-04-30 03:07:07','2025-04-30 03:07:07'),(49,'theme-flow-color_grey_400','#999999','2025-04-30 03:07:07','2025-04-30 03:07:07'),(50,'theme-flow-color_grey_100','#9c9c9c','2025-04-30 03:07:07','2025-04-30 03:07:07'),(51,'theme-flow-color_light','#F3F3F3','2025-04-30 03:07:07','2025-04-30 03:07:07'),(52,'theme-flow-color_dark','#111111','2025-04-30 03:07:07','2025-04-30 03:07:07'),(53,'theme-flow-color_link','#222831','2025-04-30 03:07:07','2025-04-30 03:07:07'),(54,'theme-flow-color_muted','#9b9b9b','2025-04-30 03:07:07','2025-04-30 03:07:07'),(55,'theme-flow-color_white','#FFFFFF','2025-04-30 03:07:07','2025-04-30 03:07:07'),(56,'theme-flow-primary_border_color','#9b9b9b','2025-04-30 03:07:07','2025-04-30 03:07:07'),(57,'theme-flow-secondary_border_color','#f0f8ff','2025-04-30 03:07:07','2025-04-30 03:07:07'),(58,'theme-flow-mutted_border_color','#f0f8ff','2025-04-30 03:07:07','2025-04-30 03:07:07'),(59,'theme-flow-vi-site_title','Flow - Laravel Personal Blog Script','2025-04-30 03:07:07','2025-04-30 03:07:07'),(60,'theme-flow-vi-copyright','©2025 Thiết kế bởi AliThemes | Tất cả quyền đã được bảo hộ.','2025-04-30 03:07:07','2025-04-30 03:07:07'),(61,'theme-flow-vi-preloader_enabled','0','2025-04-30 03:07:07','2025-04-30 03:07:07'),(62,'theme-flow-vi-favicon','general/favicon.png','2025-04-30 03:07:07','2025-04-30 03:07:07'),(63,'theme-flow-vi-website','https://thesky9.com','2025-04-30 03:07:07','2025-04-30 03:07:07'),(64,'theme-flow-vi-contact_email','support@thesky9.com','2025-04-30 03:07:07','2025-04-30 03:07:07'),(65,'theme-flow-vi-site_description','Lorem ipsum dolor sit amet, consectetur adipiscing elit. Odio suspendisse leo neque iaculis molestie sagittis maecenas aenean eget molestie sagittis.','2025-04-30 03:07:07','2025-04-30 03:07:07'),(66,'theme-flow-vi-phone','+(123) 345-6789','2025-04-30 03:07:07','2025-04-30 03:07:07'),(67,'theme-flow-vi-address','214 West Arnold St. New York, NY 10002','2025-04-30 03:07:07','2025-04-30 03:07:07'),(68,'theme-flow-vi-cookie_consent_message','Trải nghiệm của bạn trên trang web này sẽ được cải thiện bằng cách cho phép cookie ','2025-04-30 03:07:07','2025-04-30 03:07:07'),(69,'theme-flow-vi-cookie_consent_learn_more_url','http://localhost/cookie-policy','2025-04-30 03:07:07','2025-04-30 03:07:07'),(70,'theme-flow-vi-cookie_consent_learn_more_text','Cookie Policy','2025-04-30 03:07:07','2025-04-30 03:07:07'),(71,'theme-flow-vi-homepage_id','1','2025-04-30 03:07:07','2025-04-30 03:07:07'),(72,'theme-flow-vi-blog_page_id','4','2025-04-30 03:07:07','2025-04-30 03:07:07'),(73,'theme-flow-vi-single_layout','default','2025-04-30 03:07:07','2025-04-30 03:07:07'),(74,'theme-flow-vi-single_title_layout','top-full','2025-04-30 03:07:07','2025-04-30 03:07:07'),(75,'theme-flow-vi-logo','general/logo.png','2025-04-30 03:07:07','2025-04-30 03:07:07'),(76,'theme-flow-vi-logo_white','general/logo-white.png','2025-04-30 03:07:07','2025-04-30 03:07:07'),(77,'theme-flow-vi-action_title','Bạn cần tạo mới website','2025-04-30 03:07:07','2025-04-30 03:07:07'),(78,'theme-flow-vi-action_button_text','Mua Ngay','2025-04-30 03:07:07','2025-04-30 03:07:07'),(79,'theme-flow-vi-action_button_url','https://codecanyon.net/user/thesky9','2025-04-30 03:07:07','2025-04-30 03:07:07'),(80,'theme-flow-vi-font_heading','Poppins','2025-04-30 03:07:07','2025-04-30 03:07:07'),(81,'theme-flow-vi-font_body','Source Sans Pro','2025-04-30 03:07:07','2025-04-30 03:07:07'),(82,'theme-flow-vi-color_brand_1','#ffcda3','2025-04-30 03:07:07','2025-04-30 03:07:07'),(83,'theme-flow-vi-color_brand_2','#fce2ce','2025-04-30 03:07:07','2025-04-30 03:07:07'),(84,'theme-flow-vi-color_brand_3','#ffede5','2025-04-30 03:07:07','2025-04-30 03:07:07'),(85,'theme-flow-vi-color_brand_4','#fff5ef','2025-04-30 03:07:07','2025-04-30 03:07:07'),(86,'theme-flow-vi-color_primary','#87c6e3','2025-04-30 03:07:07','2025-04-30 03:07:07'),(87,'theme-flow-vi-color_secondary','#455265','2025-04-30 03:07:07','2025-04-30 03:07:07'),(88,'theme-flow-vi-color_success','#76e1c6','2025-04-30 03:07:07','2025-04-30 03:07:07'),(89,'theme-flow-vi-color_danger','#f0a9a9','2025-04-30 03:07:07','2025-04-30 03:07:07'),(90,'theme-flow-vi-color_warning','#e6bf7e','2025-04-30 03:07:07','2025-04-30 03:07:07'),(91,'theme-flow-vi-color_info','#58c1c8','2025-04-30 03:07:07','2025-04-30 03:07:07'),(92,'theme-flow-vi-color_grey_900','#101010','2025-04-30 03:07:07','2025-04-30 03:07:07'),(93,'theme-flow-vi-color_grey_700','#484848','2025-04-30 03:07:07','2025-04-30 03:07:07'),(94,'theme-flow-vi-color_grey_400','#999999','2025-04-30 03:07:07','2025-04-30 03:07:07'),(95,'theme-flow-vi-color_grey_100','#9c9c9c','2025-04-30 03:07:07','2025-04-30 03:07:07'),(96,'theme-flow-vi-color_light','#F3F3F3','2025-04-30 03:07:07','2025-04-30 03:07:07'),(97,'theme-flow-vi-color_dark','#111111','2025-04-30 03:07:07','2025-04-30 03:07:07'),(98,'theme-flow-vi-color_link','#222831','2025-04-30 03:07:07','2025-04-30 03:07:07'),(99,'theme-flow-vi-color_muted','#9b9b9b','2025-04-30 03:07:07','2025-04-30 03:07:07'),(100,'theme-flow-vi-color_white','#FFFFFF','2025-04-30 03:07:07','2025-04-30 03:07:07'),(101,'theme-flow-vi-primary_border_color','#9b9b9b','2025-04-30 03:07:07','2025-04-30 03:07:07'),(102,'theme-flow-vi-secondary_border_color','#f0f8ff','2025-04-30 03:07:07','2025-04-30 03:07:07'),(103,'theme-flow-vi-mutted_border_color','#f0f8ff','2025-04-30 03:07:07','2025-04-30 03:07:07'),(104,'theme-flow-social_links','[[{\"key\":\"social-name\",\"value\":\"Facebook\"},{\"key\":\"social-icon\",\"value\":\"social_facebook\"},{\"key\":\"social-url\",\"value\":\"https:\\/\\/www.facebook.com\\/\"}],[{\"key\":\"social-name\",\"value\":\"Twitter\"},{\"key\":\"social-icon\",\"value\":\"social_twitter\"},{\"key\":\"social-url\",\"value\":\"https:\\/\\/www.twitter.com\\/\"}],[{\"key\":\"social-name\",\"value\":\"Instagram\"},{\"key\":\"social-icon\",\"value\":\"social_instagram\"},{\"key\":\"social-url\",\"value\":\"https:\\/\\/www.instagram.com\\/\"}],[{\"key\":\"social-name\",\"value\":\"Linkedin\"},{\"key\":\"social-icon\",\"value\":\"social_linkedin\"},{\"key\":\"social-url\",\"value\":\"https:\\/\\/www.linkedin.com\\/\"}],[{\"key\":\"social-name\",\"value\":\"Pinterest\"},{\"key\":\"social-icon\",\"value\":\"social_pinterest\"},{\"key\":\"social-url\",\"value\":\"https:\\/\\/www.pinterest.com\\/\"}]]',NULL,NULL),(105,'theme-vi-flow-social_links','[[{\"key\":\"social-name\",\"value\":\"Facebook\"},{\"key\":\"social-icon\",\"value\":\"social_facebook\"},{\"key\":\"social-url\",\"value\":\"https:\\/\\/www.facebook.com\\/\"}],[{\"key\":\"social-name\",\"value\":\"Twitter\"},{\"key\":\"social-icon\",\"value\":\"social_twitter\"},{\"key\":\"social-url\",\"value\":\"https:\\/\\/www.twitter.com\\/\"}],[{\"key\":\"social-name\",\"value\":\"Instagram\"},{\"key\":\"social-icon\",\"value\":\"social_instagram\"},{\"key\":\"social-url\",\"value\":\"https:\\/\\/www.instagram.com\\/\"}],[{\"key\":\"social-name\",\"value\":\"Linkedin\"},{\"key\":\"social-icon\",\"value\":\"social_linkedin\"},{\"key\":\"social-url\",\"value\":\"https:\\/\\/www.linkedin.com\\/\"}],[{\"key\":\"social-name\",\"value\":\"Pinterest\"},{\"key\":\"social-icon\",\"value\":\"social_pinterest\"},{\"key\":\"social-url\",\"value\":\"https:\\/\\/www.pinterest.com\\/\"}]]',NULL,NULL),(106,'theme-flow-contact_info_boxes','[[{\"key\":\"type\",\"value\":\"Head Office\"},{\"key\":\"title\",\"value\":\"Paris, France\"},{\"key\":\"subtitle\",\"value\":\"Lorem 142 Str, 2352, Ipsum State, USA <\\/br> Phone: (+01) 234 567\"},{\"key\":\"image\",\"value\":\"news\\/office-1.png\"}],[{\"key\":\"type\",\"value\":\"Support\"},{\"key\":\"title\",\"value\":\"Paris, France\"},{\"key\":\"subtitle\",\"value\":\"Lorem 142 Str, 2352, Ipsum State, USA <\\/br> Phone: (+01) 234 567\"},{\"key\":\"image\",\"value\":\"news\\/office-2.png\"}],[{\"key\":\"type\",\"value\":\"Factory\"},{\"key\":\"title\",\"value\":\"Paris, France\"},{\"key\":\"subtitle\",\"value\":\"Lorem 142 Str, 2352, Ipsum State, USA <\\/br> Phone: (+01) 234 567\"},{\"key\":\"image\",\"value\":\"news\\/office-3.png\"}]]',NULL,NULL),(107,'theme-flow-vi-contact_info_boxes','[[{\"key\":\"type\",\"value\":\"\\u0110\\u1ea1i di\\u1ec7n\"},{\"key\":\"title\",\"value\":\"H\\u00e0 N\\u1ed9i\"},{\"key\":\"subtitle\",\"value\":\"Lorem 142 Str, 2352, Ipsum State, USA <\\/br> Phone: (+01) 234 567\"},{\"key\":\"image\",\"value\":\"news\\/office-1.png\"}],[{\"key\":\"type\",\"value\":\"H\\u1ed7 tr\\u1ee3\"},{\"key\":\"title\",\"value\":\"H\\u1ed3 Ch\\u00ed Minh\"},{\"key\":\"subtitle\",\"value\":\"Lorem 142 Str, 2352, Ipsum State, USA <\\/br> Phone: (+01) 234 567\"},{\"key\":\"image\",\"value\":\"news\\/office-2.png\"}],[{\"key\":\"type\",\"value\":\"Nh\\u00e0 m\\u00e1y\"},{\"key\":\"title\",\"value\":\"\\u0110\\u00e0 N\\u1eb5ng\"},{\"key\":\"subtitle\",\"value\":\"Lorem 142 Str, 2352, Ipsum State, USA <\\/br> Phone: (+01) 234 567\"},{\"key\":\"image\",\"value\":\"news\\/office-3.png\"}]]',NULL,NULL);
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `slugs`
--

DROP TABLE IF EXISTS `slugs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `slugs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_id` bigint unsigned NOT NULL,
  `reference_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `prefix` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT '',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `slugs_reference_id_index` (`reference_id`),
  KEY `slugs_key_index` (`key`),
  KEY `slugs_prefix_index` (`prefix`),
  KEY `slugs_reference_index` (`reference_id`,`reference_type`)
) ENGINE=InnoDB AUTO_INCREMENT=93 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `slugs`
--

LOCK TABLES `slugs` WRITE;
/*!40000 ALTER TABLE `slugs` DISABLE KEYS */;
INSERT INTO `slugs` VALUES (1,'homepage',1,'Botble\\Page\\Models\\Page','','2025-04-30 03:06:50','2025-04-30 03:06:50'),(2,'home-2',2,'Botble\\Page\\Models\\Page','','2025-04-30 03:06:50','2025-04-30 03:06:50'),(3,'home-3',3,'Botble\\Page\\Models\\Page','','2025-04-30 03:06:50','2025-04-30 03:06:50'),(4,'blog',4,'Botble\\Page\\Models\\Page','','2025-04-30 03:06:50','2025-04-30 03:06:50'),(5,'blog-big',5,'Botble\\Page\\Models\\Page','','2025-04-30 03:06:50','2025-04-30 03:06:50'),(6,'blog-grid',6,'Botble\\Page\\Models\\Page','','2025-04-30 03:06:50','2025-04-30 03:06:50'),(7,'blog-list',7,'Botble\\Page\\Models\\Page','','2025-04-30 03:06:50','2025-04-30 03:06:50'),(8,'blog-list-2',8,'Botble\\Page\\Models\\Page','','2025-04-30 03:06:50','2025-04-30 03:06:50'),(9,'contact',9,'Botble\\Page\\Models\\Page','','2025-04-30 03:06:50','2025-04-30 03:06:50'),(10,'cookie-policy',10,'Botble\\Page\\Models\\Page','','2025-04-30 03:06:50','2025-04-30 03:06:50'),(52,'design',1,'Botble\\Blog\\Models\\Category','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(53,'lifestyle',2,'Botble\\Blog\\Models\\Category','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(54,'travel-tips',3,'Botble\\Blog\\Models\\Category','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(55,'healthy',4,'Botble\\Blog\\Models\\Category','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(56,'travel-tips',5,'Botble\\Blog\\Models\\Category','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(57,'hotel',6,'Botble\\Blog\\Models\\Category','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(58,'nature',7,'Botble\\Blog\\Models\\Category','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(59,'general',1,'Botble\\Blog\\Models\\Tag','tag','2025-04-30 03:07:03','2025-04-30 03:07:03'),(60,'design',2,'Botble\\Blog\\Models\\Tag','tag','2025-04-30 03:07:03','2025-04-30 03:07:03'),(61,'fashion',3,'Botble\\Blog\\Models\\Tag','tag','2025-04-30 03:07:03','2025-04-30 03:07:03'),(62,'branding',4,'Botble\\Blog\\Models\\Tag','tag','2025-04-30 03:07:03','2025-04-30 03:07:03'),(63,'modern',5,'Botble\\Blog\\Models\\Tag','tag','2025-04-30 03:07:03','2025-04-30 03:07:03'),(64,'the-top-2020-handbag-trends-to-know',1,'Botble\\Blog\\Models\\Post','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(65,'top-search-engine-optimization-strategies',2,'Botble\\Blog\\Models\\Post','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(66,'which-company-would-you-choose',3,'Botble\\Blog\\Models\\Post','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(67,'used-car-dealer-sales-tricks-exposed',4,'Botble\\Blog\\Models\\Post','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(68,'20-ways-to-sell-your-product-faster',5,'Botble\\Blog\\Models\\Post','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(69,'the-secrets-of-rich-and-famous-writers',6,'Botble\\Blog\\Models\\Post','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(70,'imagine-losing-20-pounds-in-14-days',7,'Botble\\Blog\\Models\\Post','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(71,'are-you-still-using-that-slow-old-typewriter',8,'Botble\\Blog\\Models\\Post','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(72,'a-skin-cream-thats-proven-to-work',9,'Botble\\Blog\\Models\\Post','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(73,'10-reasons-to-start-your-own-profitable-website',10,'Botble\\Blog\\Models\\Post','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(74,'simple-ways-to-reduce-your-unwanted-wrinkles',11,'Botble\\Blog\\Models\\Post','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(75,'apple-imac-with-retina-5k-display-review',12,'Botble\\Blog\\Models\\Post','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(76,'10000-web-site-visitors-in-one-monthguaranteed',13,'Botble\\Blog\\Models\\Post','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(77,'unlock-the-secrets-of-selling-high-ticket-items',14,'Botble\\Blog\\Models\\Post','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(78,'4-expert-tips-on-how-to-choose-the-right-mens-wallet',15,'Botble\\Blog\\Models\\Post','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(79,'sexy-clutches-how-to-buy-wear-a-designer-clutch-bag',16,'Botble\\Blog\\Models\\Post','','2025-04-30 03:07:03','2025-04-30 03:07:03'),(80,'perfect',1,'Botble\\Gallery\\Models\\Gallery','galleries','2025-04-30 03:07:03','2025-04-30 03:07:03'),(81,'new-day',2,'Botble\\Gallery\\Models\\Gallery','galleries','2025-04-30 03:07:03','2025-04-30 03:07:03'),(82,'happy-day',3,'Botble\\Gallery\\Models\\Gallery','galleries','2025-04-30 03:07:03','2025-04-30 03:07:03'),(83,'nature',4,'Botble\\Gallery\\Models\\Gallery','galleries','2025-04-30 03:07:03','2025-04-30 03:07:03'),(84,'morning',5,'Botble\\Gallery\\Models\\Gallery','galleries','2025-04-30 03:07:03','2025-04-30 03:07:03'),(85,'photography',6,'Botble\\Gallery\\Models\\Gallery','galleries','2025-04-30 03:07:03','2025-04-30 03:07:03'),(86,'building',7,'Botble\\Gallery\\Models\\Gallery','galleries','2025-04-30 03:07:03','2025-04-30 03:07:03'),(87,'smith',1,'Botble\\Member\\Models\\Member','author','2025-04-30 03:07:04','2025-04-30 03:07:07'),(88,'renner',2,'Botble\\Member\\Models\\Member','author','2025-04-30 03:07:05','2025-04-30 03:07:07'),(89,'hermiston',3,'Botble\\Member\\Models\\Member','author','2025-04-30 03:07:05','2025-04-30 03:07:07'),(90,'gislason',4,'Botble\\Member\\Models\\Member','author','2025-04-30 03:07:06','2025-04-30 03:07:07'),(91,'white',5,'Botble\\Member\\Models\\Member','author','2025-04-30 03:07:06','2025-04-30 03:07:07'),(92,'bins',6,'Botble\\Member\\Models\\Member','author','2025-04-30 03:07:06','2025-04-30 03:07:07');
/*!40000 ALTER TABLE `slugs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `slugs_translations`
--

DROP TABLE IF EXISTS `slugs_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `slugs_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slugs_id` bigint unsigned NOT NULL,
  `key` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `prefix` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT '',
  PRIMARY KEY (`lang_code`,`slugs_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `slugs_translations`
--

LOCK TABLES `slugs_translations` WRITE;
/*!40000 ALTER TABLE `slugs_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `slugs_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tags`
--

DROP TABLE IF EXISTS `tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tags` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `author_id` bigint unsigned DEFAULT NULL,
  `author_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tags`
--

LOCK TABLES `tags` WRITE;
/*!40000 ALTER TABLE `tags` DISABLE KEYS */;
INSERT INTO `tags` VALUES (1,'General',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-04-30 03:07:03','2025-04-30 03:07:03'),(2,'Design',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-04-30 03:07:03','2025-04-30 03:07:03'),(3,'Fashion',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-04-30 03:07:03','2025-04-30 03:07:03'),(4,'Branding',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-04-30 03:07:03','2025-04-30 03:07:03'),(5,'Modern',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-04-30 03:07:03','2025-04-30 03:07:03');
/*!40000 ALTER TABLE `tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tags_translations`
--

DROP TABLE IF EXISTS `tags_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tags_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tags_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`tags_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tags_translations`
--

LOCK TABLES `tags_translations` WRITE;
/*!40000 ALTER TABLE `tags_translations` DISABLE KEYS */;
INSERT INTO `tags_translations` VALUES ('vi',1,'Chung',NULL),('vi',2,'Thiết kế',NULL),('vi',3,'Thời trang',NULL),('vi',4,'Thương hiệu',NULL),('vi',5,'Hiện đại',NULL);
/*!40000 ALTER TABLE `tags_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_meta`
--

DROP TABLE IF EXISTS `user_meta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_meta` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_meta_user_id_index` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_meta`
--

LOCK TABLES `user_meta` WRITE;
/*!40000 ALTER TABLE `user_meta` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_meta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `first_name` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar_id` bigint unsigned DEFAULT NULL,
  `super_user` tinyint(1) NOT NULL DEFAULT '0',
  `manage_supers` tinyint(1) NOT NULL DEFAULT '0',
  `permissions` text COLLATE utf8mb4_unicode_ci,
  `last_login` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  UNIQUE KEY `users_username_unique` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'abernier@carroll.org',NULL,'$2y$12$yr3bFn3oiIJzWpq1UFXpt.WLlPIABvZAZ5RAL6GorTTzav9uQHWOu',NULL,'2025-04-30 03:06:50','2025-04-30 03:06:50','Augustus','Abshire','admin',NULL,1,1,NULL,NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `widgets`
--

DROP TABLE IF EXISTS `widgets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `widgets` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `widget_id` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sidebar_id` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `theme` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `position` tinyint unsigned NOT NULL DEFAULT '0',
  `data` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `widgets`
--

LOCK TABLES `widgets` WRITE;
/*!40000 ALTER TABLE `widgets` DISABLE KEYS */;
INSERT INTO `widgets` VALUES (1,'PopularPostsWidget','primary_sidebar','flow',0,'{\"id\":\"PopularPostsWidget\",\"name\":\"Most popular\",\"number_display\":5}','2025-04-30 03:07:07','2025-04-30 03:07:07'),(2,'GalleriesWidget','primary_sidebar','flow',1,'{\"id\":\"GalleriesWidget\",\"name\":\"Gallery\",\"number_display\":6}','2025-04-30 03:07:07','2025-04-30 03:07:07'),(3,'NewsletterWidget','footer_sidebar_1','flow',1,'{\"id\":\"NewsletterWidget\",\"name\":\"Subscribe\",\"subname\":\"to Our Newsletter\"}','2025-04-30 03:07:07','2025-04-30 03:07:07'),(4,'CustomMenuWidget','footer_sidebar_2','flow',1,'{\"id\":\"CustomMenuWidget\",\"name\":\"Quick links\",\"menu_id\":\"quick-links\"}','2025-04-30 03:07:07','2025-04-30 03:07:07'),(5,'TagsWidget','footer_sidebar_2','flow',1,'{\"id\":\"TagsWidget\",\"name\":\"Tags\"}','2025-04-30 03:07:07','2025-04-30 03:07:07'),(6,'PopularPostsWidget','primary_sidebar','flow-vi',0,'{\"id\":\"PopularPostsWidget\",\"name\":\"B\\u00e0i vi\\u1ebft n\\u1ed5i b\\u1eadt\",\"number_display\":5}','2025-04-30 03:07:07','2025-04-30 03:07:07'),(7,'GalleriesWidget','primary_sidebar','flow-vi',1,'{\"id\":\"GalleriesWidget\",\"name\":\"Th\\u01b0 vi\\u1ec7n\",\"number_display\":6}','2025-04-30 03:07:07','2025-04-30 03:07:07'),(8,'NewsletterWidget','footer_sidebar_1','flow-vi',1,'{\"id\":\"NewsletterWidget\",\"name\":\"Nh\\u1eadn b\\u1ea3n tin\",\"subname\":\"M\\u1edbi nh\\u1ea5t t\\u1eeb ch\\u00fang t\\u00f4i\"}','2025-04-30 03:07:07','2025-04-30 03:07:07'),(9,'CustomMenuWidget','footer_sidebar_2','flow-vi',1,'{\"id\":\"CustomMenuWidget\",\"name\":\"Li\\u00ean k\\u1ebft nhanh\",\"menu_id\":\"lien-ket\"}','2025-04-30 03:07:07','2025-04-30 03:07:07'),(10,'TagsWidget','footer_sidebar_2','flow-vi',1,'{\"id\":\"TagsWidget\",\"name\":\"Tags\"}','2025-04-30 03:07:07','2025-04-30 03:07:07');
/*!40000 ALTER TABLE `widgets` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-04-30 10:08:05
