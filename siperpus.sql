-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.30 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for siperpus
CREATE DATABASE IF NOT EXISTS `siperpus` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `siperpus`;

-- Dumping structure for table siperpus.books
CREATE TABLE IF NOT EXISTS `books` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `author` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `year` year NOT NULL,
  `publisher` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cover` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bookshelf_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `books_bookshelf_id_foreign` (`bookshelf_id`),
  CONSTRAINT `books_bookshelf_id_foreign` FOREIGN KEY (`bookshelf_id`) REFERENCES `bookshelves` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table siperpus.books: ~11 rows (approximately)
INSERT INTO `books` (`id`, `title`, `author`, `year`, `publisher`, `city`, `cover`, `bookshelf_id`, `created_at`, `updated_at`) VALUES
	(1, 'Bumi Manusia', 'Pramoedya Ananta Toer', '1980', 'Hasta Mitra', 'Jakarta', NULL, 1, '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	(2, 'Laskar Pelangi', 'Andrea Hirata', '2005', 'Bentang Pustaka', 'Yogyakarta', NULL, 1, '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	(3, 'Pulang', 'Leila S. Chudori', '2012', 'Kepustakaan Populer Gramedia', 'Jakarta', NULL, 1, '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	(4, 'Cantik Itu Luka', 'Eka Kurniawan', '2002', 'Gramedia Pustaka Utama', 'Jakarta', NULL, 1, '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	(5, 'Perahu Kertas', 'Dee Lestari', '2009', 'Bentang Pustaka', 'Yogyakarta', NULL, 1, '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	(6, 'Negeri 5 Menara', 'Ahmad Fuadi', '2009', 'Gramedia Pustaka Utama', 'Jakarta', NULL, 1, '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	(7, 'Ronggeng Dukuh Paruk', 'Ahmad Tohari', '1982', 'Gramedia Pustaka Utama', 'Jakarta', NULL, 1, '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	(8, 'Ayat-Ayat Cinta', 'Habiburrahman El Shirazy', '2004', 'Republika', 'Jakarta', NULL, 1, '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	(9, 'Dilan 1990', 'Pidi Baiq', '2014', 'Pastel Books', 'Bandung', NULL, 1, '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	(10, 'Filosofi Kopi', 'Dee Lestari', '2006', 'Bentang Pustaka', 'Yogyakarta', NULL, 1, '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	(11, 'antaresta', 'Kevin', '2012', 'vintara', 'Bandung', 'cover_buku_1778163788.jpg', 1, '2026-05-07 07:23:08', '2026-05-07 07:23:08');

-- Dumping structure for table siperpus.bookshelves
CREATE TABLE IF NOT EXISTS `bookshelves` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` char(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `bookshelves_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table siperpus.bookshelves: ~10 rows (approximately)
INSERT INTO `bookshelves` (`id`, `code`, `name`, `created_at`, `updated_at`) VALUES
	(1, 'BS01', 'Novel', '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	(2, 'BS02', 'Komik', '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	(3, 'BS03', 'Pendidikan', '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	(4, 'BS04', 'Agama', '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	(5, 'BS05', 'Teknologi', '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	(6, 'BS06', 'Sejarah', '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	(7, 'BS07', 'Biografi', '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	(8, 'BS08', 'Filsafat', '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	(9, 'BS09', 'Psikologi', '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	(10, 'BS10', 'Kesehatan', '2026-05-07 07:17:20', '2026-05-07 07:17:20');

-- Dumping structure for table siperpus.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table siperpus.cache: ~0 rows (approximately)

-- Dumping structure for table siperpus.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table siperpus.cache_locks: ~0 rows (approximately)

-- Dumping structure for table siperpus.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table siperpus.failed_jobs: ~0 rows (approximately)

-- Dumping structure for table siperpus.jobs
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table siperpus.jobs: ~0 rows (approximately)

-- Dumping structure for table siperpus.job_batches
CREATE TABLE IF NOT EXISTS `job_batches` (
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

-- Dumping data for table siperpus.job_batches: ~0 rows (approximately)

-- Dumping structure for table siperpus.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table siperpus.migrations: ~0 rows (approximately)
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '0001_01_01_000000_create_users_table', 1),
	(2, '0001_01_01_000001_create_cache_table', 1),
	(3, '0001_01_01_000002_create_jobs_table', 1),
	(4, '2026_03_30_090323_create_bookshelves_table', 1),
	(5, '2026_04_13_020658_create_books_table', 1),
	(6, '2026_04_27_015302_create_permission_tables', 1),
	(7, '2026_05_07_141134_fix_sessions_table', 1),
	(8, '2026_05_07_141623_make_cover_nullable_in_books_table', 1);

-- Dumping structure for table siperpus.model_has_permissions
CREATE TABLE IF NOT EXISTS `model_has_permissions` (
  `permission_id` bigint unsigned NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table siperpus.model_has_permissions: ~0 rows (approximately)

-- Dumping structure for table siperpus.model_has_roles
CREATE TABLE IF NOT EXISTS `model_has_roles` (
  `role_id` bigint unsigned NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table siperpus.model_has_roles: ~13 rows (approximately)
INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
	(1, 'App\\Models\\User', 1),
	(2, 'App\\Models\\User', 855873871),
	(2, 'App\\Models\\User', 1477614001),
	(2, 'App\\Models\\User', 3253149769),
	(2, 'App\\Models\\User', 3369418962),
	(2, 'App\\Models\\User', 4650064222),
	(2, 'App\\Models\\User', 5201997304),
	(2, 'App\\Models\\User', 5520123024),
	(2, 'App\\Models\\User', 5520123025),
	(2, 'App\\Models\\User', 8758275912),
	(2, 'App\\Models\\User', 8761464441),
	(2, 'App\\Models\\User', 8794078486),
	(2, 'App\\Models\\User', 9512886392);

-- Dumping structure for table siperpus.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table siperpus.password_reset_tokens: ~0 rows (approximately)

-- Dumping structure for table siperpus.permissions
CREATE TABLE IF NOT EXISTS `permissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table siperpus.permissions: ~0 rows (approximately)

-- Dumping structure for table siperpus.roles
CREATE TABLE IF NOT EXISTS `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table siperpus.roles: ~2 rows (approximately)
INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
	(1, 'pustakawan', 'web', '2026-05-07 07:17:18', '2026-05-07 07:17:18'),
	(2, 'mahasiswa', 'web', '2026-05-07 07:17:18', '2026-05-07 07:17:18');

-- Dumping structure for table siperpus.role_has_permissions
CREATE TABLE IF NOT EXISTS `role_has_permissions` (
  `permission_id` bigint unsigned NOT NULL,
  `role_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `role_has_permissions_role_id_foreign` (`role_id`),
  CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table siperpus.role_has_permissions: ~0 rows (approximately)

-- Dumping structure for table siperpus.sessions
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table siperpus.sessions: ~1 rows (approximately)
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
	('Lw4gSH2sEGdJISOVZjdDPkFndsGlSzDKfV1pRbW2', '001', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiUWplUjBnOU5QbHdhWVZHRFh1aDFqTWVIWUE2WEJIaWcxU1laWEhmRyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjY6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9ib29rIjtzOjU6InJvdXRlIjtzOjEwOiJib29rLmluZGV4Ijt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO3M6MzoiMDAxIjt9', 1778163788);

-- Dumping structure for table siperpus.users
CREATE TABLE IF NOT EXISTS `users` (
  `npm` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`npm`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table siperpus.users: ~13 rows (approximately)
INSERT INTO `users` (`npm`, `username`, `first_name`, `last_name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
	('001', 'Pustakawan', 'Pustakawan', 'Satu', 'pustakawan@gmail.com', NULL, '$2y$12$hf99UtB8HbbLoGMs4UslgOcbjUosoPayVq6vuXo11cqyNMYLVugRO', 'VFHosnb8xdrW7f3qA1VybO7oUNAVPzePV35H50wkomAIESNPVvdKARLQuUq6', '2026-05-07 07:17:19', '2026-05-07 07:17:19'),
	('0855873871', 'raden.zulaika', 'Zamira', 'Wijaya', 'agus52@example.org', '2026-05-07 07:17:20', '$2y$12$bfMU.AF5iWOJsS2qx2VIkOm79JeNHwMGOQ9NDN7vD3fIobv1JgvqS', 'rWfdymuop3', '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	('1477614001', 'cahyanto.wahyuni', 'Julia', 'Winarsih', 'sitompul.mariadi@example.net', '2026-05-07 07:17:20', '$2y$12$bfMU.AF5iWOJsS2qx2VIkOm79JeNHwMGOQ9NDN7vD3fIobv1JgvqS', 'lSa0fpAIvb', '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	('3253149769', 'opung61', 'Titin', 'Purwanti', 'luluh23@example.net', '2026-05-07 07:17:20', '$2y$12$bfMU.AF5iWOJsS2qx2VIkOm79JeNHwMGOQ9NDN7vD3fIobv1JgvqS', 'pQnl5ZBcKC', '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	('3369418962', 'puji.lailasari', 'Salwa', 'Padmasari', 'rmustofa@example.com', '2026-05-07 07:17:20', '$2y$12$bfMU.AF5iWOJsS2qx2VIkOm79JeNHwMGOQ9NDN7vD3fIobv1JgvqS', 'eUQpFCofaC', '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	('4650064222', 'padma85', 'Puput', 'Kusumo', 'samsul.saputra@example.org', '2026-05-07 07:17:20', '$2y$12$bfMU.AF5iWOJsS2qx2VIkOm79JeNHwMGOQ9NDN7vD3fIobv1JgvqS', 'RcbxAgItEY', '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	('5201997304', 'ella.tarihoran', 'Prabu', 'Astuti', 'natsir.titin@example.org', '2026-05-07 07:17:20', '$2y$12$bfMU.AF5iWOJsS2qx2VIkOm79JeNHwMGOQ9NDN7vD3fIobv1JgvqS', 'g9eHj9e7u3', '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	('5520123024', 'Mahasiswa1', 'Mahasiswa', 'Satu', 'mhs1@gmail.com', NULL, '$2y$12$k1Ns2.5YdvI2/A69rT3sk.ca/SUwZC7hE0dbXgCHS9aGCXGXheuyi', NULL, '2026-05-07 07:17:19', '2026-05-07 07:17:19'),
	('5520123025', 'Mahasiswa2', 'Mahasiswa', 'Dua', 'mhs2@gmail.com', NULL, '$2y$12$r5T0zcf5o8/2KmI8uL6AI.du3x7mT2sFwvxL2Mj7Of.STnVb4m8IO', NULL, '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	('8758275912', 'martana.andriani', 'Hafshah', 'Sirait', 'salsabila.situmorang@example.com', '2026-05-07 07:17:20', '$2y$12$bfMU.AF5iWOJsS2qx2VIkOm79JeNHwMGOQ9NDN7vD3fIobv1JgvqS', 'nnrhMK2F85', '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	('8761464441', 'alika45', 'Gina', 'Marpaung', 'agnes.palastri@example.com', '2026-05-07 07:17:20', '$2y$12$bfMU.AF5iWOJsS2qx2VIkOm79JeNHwMGOQ9NDN7vD3fIobv1JgvqS', 'Jz9JaiHX4A', '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	('8794078486', 'raharja.agustina', 'Raden', 'Puspasari', 'tsiregar@example.net', '2026-05-07 07:17:20', '$2y$12$bfMU.AF5iWOJsS2qx2VIkOm79JeNHwMGOQ9NDN7vD3fIobv1JgvqS', 'EllfFZjEme', '2026-05-07 07:17:20', '2026-05-07 07:17:20'),
	('9512886392', 'handayani.among', 'Melinda', 'Nuraini', 'hartaka.purwanti@example.com', '2026-05-07 07:17:20', '$2y$12$bfMU.AF5iWOJsS2qx2VIkOm79JeNHwMGOQ9NDN7vD3fIobv1JgvqS', 'iRRjQm5COF', '2026-05-07 07:17:20', '2026-05-07 07:17:20');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
