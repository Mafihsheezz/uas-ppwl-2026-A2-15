I-- Database Mobilku (struktur + data contoh), untuk hosting tanpa SSH.
-- Cara pakai: buat database MySQL kosong, buka phpMyAdmin > Import > pilih file ini.
-- Akun contoh: admin@mobilku.test & buyer@mobilku.test (password sama dengan seeder).
-- Gambar mobil: jika `php artisan storage:link` tidak bisa dijalankan, buat folder
-- public/storage/cars dan public/storage/galeri, lalu salin gambar dari database/seeders/images
-- (file tanpa akhiran -2/-3 ke folder cars, file berakhiran -2/-3 ke folder galeri).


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
DROP TABLE IF EXISTS `brands`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `brands` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `brands_name_unique` (`name`),
  UNIQUE KEY `brands_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `brands` DISABLE KEYS */;
INSERT INTO `brands` VALUES (1,'Toyota','toyota','2026-12-07 10:33:14','2026-12-07 10:33:14'),(2,'Honda','honda','2026-12-07 10:33:14','2026-12-07 10:33:14'),(3,'Suzuki','suzuki','2026-12-07 10:33:14','2026-12-07 10:33:14'),(4,'Daihatsu','daihatsu','2026-12-07 10:33:14','2026-12-07 10:33:14'),(5,'Mitsubishi','mitsubishi','2026-12-07 10:33:14','2026-12-07 10:33:14'),(6,'Hyundai','hyundai','2026-12-07 10:33:14','2026-12-07 10:33:14');
/*!40000 ALTER TABLE `brands` ENABLE KEYS */;
DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
DROP TABLE IF EXISTS `car_photos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `car_photos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `car_id` bigint unsigned NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `caption` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `car_photos_car_id_foreign` (`car_id`),
  CONSTRAINT `car_photos_car_id_foreign` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `car_photos` DISABLE KEYS */;
INSERT INTO `car_photos` VALUES (1,1,'galeri/toyota-avanza-2.jpg','Tampak samping','2026-12-07 10:33:14','2026-12-07 10:33:14'),(2,1,'galeri/toyota-avanza-3.jpg','Interior','2026-12-07 10:33:14','2026-12-07 10:33:14'),(3,2,'galeri/toyota-fortuner-2.jpg','Tampak samping','2026-12-07 10:33:14','2026-12-07 10:33:14'),(4,2,'galeri/toyota-fortuner-3.jpg','Interior','2026-12-07 10:33:14','2026-12-07 10:33:14'),(5,3,'galeri/honda-brio-2.jpg','Tampak samping','2026-12-07 10:33:14','2026-12-07 10:33:14'),(6,3,'galeri/honda-brio-3.jpg','Interior','2026-12-07 10:33:14','2026-12-07 10:33:14'),(7,4,'galeri/honda-hrv-2.jpg','Tampak samping','2026-12-07 10:33:14','2026-12-07 10:33:14'),(8,4,'galeri/honda-hrv-3.jpg','Interior','2026-12-07 10:33:14','2026-12-07 10:33:14'),(9,5,'galeri/suzuki-ertiga-2.jpg','Tampak samping','2026-12-07 10:33:14','2026-12-07 10:33:14'),(10,5,'galeri/suzuki-ertiga-3.jpg','Interior','2026-12-07 10:33:14','2026-12-07 10:33:14'),(11,6,'galeri/suzuki-jimny-2.jpg','Tampak samping','2026-12-07 10:33:14','2026-12-07 10:33:14'),(12,6,'galeri/suzuki-jimny-3.jpg','Interior','2026-12-07 10:33:14','2026-12-07 10:33:14'),(13,7,'galeri/daihatsu-xenia-2.jpg','Tampak samping','2026-12-07 10:33:14','2026-12-07 10:33:14'),(14,7,'galeri/daihatsu-xenia-3.jpg','Interior','2026-12-07 10:33:14','2026-12-07 10:33:14'),(15,8,'galeri/daihatsu-terios-2.jpg','Tampak samping','2026-12-07 10:33:14','2026-12-07 10:33:14'),(16,8,'galeri/daihatsu-terios-3.jpg','Interior','2026-12-07 10:33:14','2026-12-07 10:33:14'),(17,9,'galeri/mitsubishi-xpander-2.jpg','Tampak samping','2026-12-07 10:33:14','2026-12-07 10:33:14'),(18,9,'galeri/mitsubishi-xpander-3.jpg','Interior','2026-12-07 10:33:14','2026-12-07 10:33:14'),(19,10,'galeri/mitsubishi-pajero-2.jpg','Tampak samping','2026-12-07 10:33:14','2026-12-07 10:33:14'),(20,10,'galeri/mitsubishi-pajero-3.jpg','Interior','2026-12-07 10:33:14','2026-12-07 10:33:14'),(21,11,'galeri/hyundai-creta-2.jpg','Tampak samping','2026-12-07 10:33:14','2026-12-07 10:33:14'),(22,11,'galeri/hyundai-creta-3.jpg','Interior','2026-12-07 10:33:14','2026-12-07 10:33:14'),(23,12,'galeri/hyundai-ioniq5-2.jpg','Tampak samping','2026-12-07 10:33:15','2026-12-07 10:33:15'),(24,12,'galeri/hyundai-ioniq5-3.jpg','Interior','2026-12-07 10:33:15','2026-12-07 10:33:15');
/*!40000 ALTER TABLE `car_photos` ENABLE KEYS */;
DROP TABLE IF EXISTS `cars`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cars` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `brand_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `year` smallint unsigned NOT NULL,
  `price` bigint unsigned NOT NULL,
  `mileage` int unsigned NOT NULL DEFAULT '0',
  `transmission` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fuel` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `color` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'tersedia',
  `listed_at` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cars_slug_unique` (`slug`),
  KEY `cars_brand_id_foreign` (`brand_id`),
  CONSTRAINT `cars_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `cars` DISABLE KEYS */;
INSERT INTO `cars` VALUES (1,1,'Avanza 1.3 G','toyota-avanza-1-3-g-2021',2021,195000000,35000,'Manual','Bensin','Silver','Toyota Avanza 1.3 G tahun 2021, warna Silver, transmisi Manual.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.','cars/toyota-avanza.jpg','tersedia','2026-10-28','2026-12-07 10:33:14','2026-12-07 10:33:14'),(2,1,'Fortuner 2.4 VRZ','toyota-fortuner-2-4-vrz-2019',2019,425000000,68000,'Otomatis','Diesel','Hitam','Toyota Fortuner 2.4 VRZ tahun 2019, warna Hitam, transmisi Otomatis.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.','cars/toyota-fortuner.jpg','tersedia','2026-10-31','2026-12-07 10:33:14','2026-12-07 10:33:14'),(3,2,'Brio Satya E','honda-brio-satya-e-2022',2022,148000000,18000,'Manual','Bensin','Merah','Honda Brio Satya E tahun 2022, warna Merah, transmisi Manual.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.','cars/honda-brio.jpg','tersedia','2026-11-03','2026-12-07 10:33:14','2026-12-07 10:33:14'),(4,2,'HR-V 1.5 SE','honda-hr-v-1-5-se-2020',2020,289000000,41000,'Otomatis','Bensin','Biru','Honda HR-V 1.5 SE tahun 2020, warna Biru, transmisi Otomatis.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.','cars/honda-hrv.jpg','dipesan','2026-11-06','2026-12-07 10:33:14','2026-12-07 10:33:14'),(5,3,'Ertiga GX','suzuki-ertiga-gx-2021',2021,199000000,30000,'Otomatis','Bensin','Abu-abu','Suzuki Ertiga GX tahun 2021, warna Abu-abu, transmisi Otomatis.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.','cars/suzuki-ertiga.jpg','tersedia','2026-11-09','2026-12-07 10:33:14','2026-12-07 10:33:14'),(6,3,'Jimny 1.5','suzuki-jimny-1-5-2023',2023,455000000,9000,'Manual','Bensin','Hijau','Suzuki Jimny 1.5 tahun 2023, warna Hijau, transmisi Manual.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.','cars/suzuki-jimny.jpg','tersedia','2026-11-12','2026-12-07 10:33:14','2026-12-07 10:33:14'),(7,4,'Xenia 1.3 R','daihatsu-xenia-1-3-r-2020',2020,165000000,52000,'Manual','Bensin','Putih','Daihatsu Xenia 1.3 R tahun 2020, warna Putih, transmisi Manual.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.','cars/daihatsu-xenia.jpg','terjual','2026-11-15','2026-12-07 10:33:14','2026-12-07 10:33:14'),(8,4,'Terios X','daihatsu-terios-x-2018',2018,158000000,87000,'Manual','Bensin','Cokelat','Daihatsu Terios X tahun 2018, warna Cokelat, transmisi Manual.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.','cars/daihatsu-terios.jpg','tersedia','2026-11-18','2026-12-07 10:33:14','2026-12-07 10:33:14'),(9,5,'Xpander Ultimate','mitsubishi-xpander-ultimate-2022',2022,268000000,22000,'Otomatis','Bensin','Abu-abu','Mitsubishi Xpander Ultimate tahun 2022, warna Abu-abu, transmisi Otomatis.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.','cars/mitsubishi-xpander.jpg','tersedia','2026-11-21','2026-12-07 10:33:14','2026-12-07 10:33:14'),(10,5,'Pajero Sport Dakar','mitsubishi-pajero-sport-dakar-2019',2019,435000000,74000,'Otomatis','Diesel','Putih','Mitsubishi Pajero Sport Dakar tahun 2019, warna Putih, transmisi Otomatis.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.','cars/mitsubishi-pajero.jpg','tersedia','2026-11-24','2026-12-07 10:33:14','2026-12-07 10:33:14'),(11,6,'Creta Prime','hyundai-creta-prime-2023',2023,345000000,12000,'Otomatis','Bensin','Oranye','Hyundai Creta Prime tahun 2023, warna Oranye, transmisi Otomatis.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.','cars/hyundai-creta.jpg','tersedia','2026-11-27','2026-12-07 10:33:14','2026-12-07 10:33:14'),(12,6,'Ioniq 5 Signature','hyundai-ioniq-5-signature-2024',2024,735000000,6000,'Otomatis','Listrik','Biru muda','Hyundai Ioniq 5 Signature tahun 2024, warna Biru muda, transmisi Otomatis.\nKondisi terawat, servis rutin di bengkel resmi, pajak hidup, surat-surat lengkap.\nHarga masih bisa dinegosiasikan. Silakan pesan untuk jadwal survei.','cars/hyundai-ioniq5.jpg','tersedia','2026-11-30','2026-12-07 10:33:15','2026-12-07 10:33:15');
/*!40000 ALTER TABLE `cars` ENABLE KEYS */;
DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_11_22_175949_tambah_kolom_google_ke_users_table',1),(5,'2026_11_22_175950_create_notifications_table',1),(6,'2026_11_30_000001_ubah_kolom_avatar_jadi_text',1),(7,'2026_12_08_000001_ubah_role_user_jadi_buyer',1),(8,'2026_12_08_000002_create_brands_table',1),(9,'2026_12_08_000003_create_cars_table',1),(10,'2026_12_08_000004_create_car_photos_table',1),(11,'2026_12_08_000005_create_orders_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_id` bigint unsigned NOT NULL,
  `data` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `car_id` bigint unsigned NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `document` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `orders_user_id_foreign` (`user_id`),
  KEY `orders_car_id_foreign` (`car_id`),
  CONSTRAINT `orders_car_id_foreign` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE,
  CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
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

/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `google_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar` text COLLATE utf8mb4_unicode_ci,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'buyer',
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  UNIQUE KEY `users_google_id_unique` (`google_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Admin Mobilku','admin@mobilku.test',NULL,NULL,'admin',NULL,NULL,'$2y$12$M6BfUctd3TS3mK.w6hci6.xjtAnNcgYblnwonZsKqdfxW3GHLsvZ2',NULL,'2026-12-07 10:33:14','2026-12-07 10:33:14'),(2,'Budi Pembeli','buyer@mobilku.test',NULL,NULL,'buyer','081234567890',NULL,'$2y$12$EmIogTKfEhFOddYVZmjUKu2GkqlElTEh2g1OQtYwrC7Xmu583k9ra',NULL,'2026-12-07 10:33:14','2026-12-07 10:33:14');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

