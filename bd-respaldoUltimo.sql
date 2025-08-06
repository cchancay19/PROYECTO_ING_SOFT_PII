-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         8.4.3 - MySQL Community Server - GPL
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Volcando estructura de base de datos para c-reserva
CREATE DATABASE IF NOT EXISTS `c-reserva` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `c-reserva`;

-- Volcando estructura para tabla c-reserva.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla c-reserva.cache: ~0 rows (aproximadamente)
INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
	('laravel-cache-paco123@gmail.com|127.0.0.1', 'i:1;', 1754511320),
	('laravel-cache-paco123@gmail.com|127.0.0.1:timer', 'i:1754511320;', 1754511320);

-- Volcando estructura para tabla c-reserva.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla c-reserva.cache_locks: ~0 rows (aproximadamente)

-- Volcando estructura para tabla c-reserva.failed_jobs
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

-- Volcando datos para la tabla c-reserva.failed_jobs: ~0 rows (aproximadamente)

-- Volcando estructura para tabla c-reserva.jobs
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

-- Volcando datos para la tabla c-reserva.jobs: ~0 rows (aproximadamente)

-- Volcando estructura para tabla c-reserva.job_batches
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

-- Volcando datos para la tabla c-reserva.job_batches: ~0 rows (aproximadamente)

-- Volcando estructura para tabla c-reserva.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla c-reserva.migrations: ~11 rows (aproximadamente)
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '0001_01_01_000000_create_users_table', 1),
	(2, '0001_01_01_000001_create_cache_table', 1),
	(3, '0001_01_01_000002_create_jobs_table', 1),
	(4, '2025_07_20_041045_create_roles_table', 1),
	(5, '2025_07_20_143654_add_rol_id_users_table', 1),
	(6, '2025_07_20_160742_add_fields_to_users_table', 1),
	(7, '2025_07_20_220245_remove_name_from_users_table', 1),
	(8, '2025_07_21_034730_add_delete_at_to__users_table', 1),
	(9, '2025_07_21_044514_create_reservations_table', 1),
	(10, '2025_07_21_050033_rename_status_in_reservations_table', 1),
	(11, '2025_07_21_055259_create_reservations_details_table', 1);

-- Volcando estructura para tabla c-reserva.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla c-reserva.password_reset_tokens: ~0 rows (aproximadamente)

-- Volcando estructura para tabla c-reserva.reservations
CREATE TABLE IF NOT EXISTS `reservations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `consultand_id` bigint unsigned NOT NULL,
  `reservation_date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `reservation_status` enum('pendiente','confirmada','cancelada') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pendiente',
  `total_amount` decimal(8,2) NOT NULL,
  `payment_status` enum('pendiente','pagado','fallido') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pendiente',
  `cancellation_reason` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `reservations_user_id_foreign` (`user_id`),
  KEY `reservations_consultand_id_foreign` (`consultand_id`),
  CONSTRAINT `reservations_consultand_id_foreign` FOREIGN KEY (`consultand_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `reservations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla c-reserva.reservations: ~22 rows (aproximadamente)
INSERT INTO `reservations` (`id`, `user_id`, `consultand_id`, `reservation_date`, `start_time`, `end_time`, `reservation_status`, `total_amount`, `payment_status`, `cancellation_reason`, `created_at`, `updated_at`) VALUES
	(1, 12, 3, '2025-08-20', '11:00:00', '12:00:00', 'confirmada', 831897.39, 'fallido', NULL, '2025-08-05 09:37:13', '2025-08-05 09:37:13'),
	(2, 7, 4, '2025-08-21', '11:00:00', '12:00:00', 'cancelada', 0.22, 'fallido', NULL, '2025-08-05 09:37:13', '2025-08-05 09:37:13'),
	(3, 23, 4, '2025-08-22', '12:00:00', '13:00:00', 'confirmada', 50.00, 'fallido', NULL, '2025-08-05 09:38:09', '2025-08-05 09:38:09'),
	(4, 21, 2, '2025-08-24', '10:00:00', '11:00:00', 'cancelada', 50.00, 'pendiente', NULL, '2025-08-05 09:38:09', '2025-08-05 09:38:09'),
	(5, 5, 2, '2025-08-12', '12:00:00', '13:00:00', 'pendiente', 50.00, 'pagado', NULL, '2025-08-05 09:38:09', '2025-08-05 09:38:09'),
	(6, 14, 4, '2025-08-09', '13:00:00', '14:00:00', 'confirmada', 50.00, 'pendiente', NULL, '2025-08-05 09:38:09', '2025-08-05 09:38:09'),
	(7, 8, 4, '2025-08-08', '11:00:00', '12:00:00', 'pendiente', 50.00, 'pendiente', NULL, '2025-08-05 09:38:09', '2025-08-05 09:38:09'),
	(8, 16, 2, '2025-08-28', '11:00:00', '12:00:00', 'pendiente', 50.00, 'fallido', NULL, '2025-08-05 09:38:09', '2025-08-05 09:38:09'),
	(9, 8, 2, '2025-08-17', '15:00:00', '16:00:00', 'confirmada', 50.00, 'pendiente', NULL, '2025-08-05 09:38:09', '2025-08-05 09:38:09'),
	(10, 21, 3, '2025-08-27', '14:00:00', '15:00:00', 'confirmada', 50.00, 'pagado', NULL, '2025-08-05 09:38:09', '2025-08-05 09:38:09'),
	(11, 7, 4, '2025-08-23', '09:00:00', '10:00:00', 'confirmada', 50.00, 'pagado', NULL, '2025-08-05 09:38:09', '2025-08-05 09:38:09'),
	(12, 24, 4, '2025-08-29', '12:00:00', '13:00:00', 'confirmada', 50.00, 'pagado', NULL, '2025-08-05 09:38:09', '2025-08-05 09:38:09'),
	(13, 11, 3, '2025-08-17', '15:00:00', '16:00:00', 'cancelada', 50.00, 'pagado', NULL, '2025-08-05 09:38:09', '2025-08-05 09:38:09'),
	(14, 6, 2, '2025-08-14', '09:00:00', '10:00:00', 'pendiente', 50.00, 'pendiente', NULL, '2025-08-05 09:38:09', '2025-08-05 09:38:09'),
	(15, 14, 4, '2025-08-19', '14:00:00', '15:00:00', 'cancelada', 50.00, 'pagado', NULL, '2025-08-05 09:38:09', '2025-08-05 09:38:09'),
	(16, 15, 3, '2025-08-25', '13:00:00', '14:00:00', 'confirmada', 50.00, 'pendiente', NULL, '2025-08-05 09:38:09', '2025-08-05 09:38:09'),
	(17, 16, 3, '2025-08-05', '13:00:00', '14:00:00', 'cancelada', 50.00, 'fallido', NULL, '2025-08-05 09:38:09', '2025-08-05 09:38:09'),
	(18, 6, 2, '2025-08-20', '11:00:00', '12:00:00', 'cancelada', 50.00, 'fallido', NULL, '2025-08-05 09:38:09', '2025-08-05 09:38:09'),
	(19, 13, 4, '2025-09-03', '11:00:00', '12:00:00', 'confirmada', 50.00, 'pagado', NULL, '2025-08-05 09:38:09', '2025-08-05 09:38:09'),
	(20, 14, 4, '2025-08-17', '12:00:00', '13:00:00', 'confirmada', 50.00, 'pendiente', NULL, '2025-08-05 09:38:09', '2025-08-05 09:38:09'),
	(21, 14, 4, '2025-08-28', '11:00:00', '12:00:00', 'confirmada', 50.00, 'fallido', NULL, '2025-08-05 09:38:09', '2025-08-05 09:38:09'),
	(22, 24, 3, '2025-08-28', '11:00:00', '12:00:00', 'pendiente', 50.00, 'pagado', NULL, '2025-08-05 09:38:09', '2025-08-05 09:38:09');

-- Volcando estructura para tabla c-reserva.reservations_details
CREATE TABLE IF NOT EXISTS `reservations_details` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `reservation_id` bigint unsigned NOT NULL,
  `transaction_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payer_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payer_email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `response_json` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `reservations_details_reservation_id_foreign` (`reservation_id`),
  CONSTRAINT `reservations_details_reservation_id_foreign` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla c-reserva.reservations_details: ~0 rows (aproximadamente)

-- Volcando estructura para tabla c-reserva.roles
CREATE TABLE IF NOT EXISTS `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla c-reserva.roles: ~3 rows (aproximadamente)
INSERT INTO `roles` (`id`, `name`, `created_at`, `updated_at`) VALUES
	(1, 'Administrador', '2025-07-26 05:38:42', '2025-07-26 05:38:42'),
	(2, 'Asesor', '2025-07-26 05:38:42', '2025-07-26 05:38:42'),
	(3, 'Usuario', '2025-07-26 05:38:42', '2025-07-26 05:38:42');

-- Volcando estructura para tabla c-reserva.sessions
CREATE TABLE IF NOT EXISTS `sessions` (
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

-- Volcando datos para la tabla c-reserva.sessions: ~4 rows (aproximadamente)
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
	('P4GnTZKfyaisLiY8aTPVgDILOEMmOu4gSRU0KW6I', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiTVVHVWFHeWFWbzlTMWRZSzJ3Y05mZUUzOUx4YTRsdU1UR29mdWpNdSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC91c3Vhcmlvcy9jcmVhdGUiO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1754503577),
	('uxPUpHMBkQTJHATR1d38eBmoVanU9mURph0GyBI9', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiM1ZhMXhEcHFuOWJlYlZJMnEwT0RGNllGQWRCWUJqNnJkUHFIcnZDeiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC91c3VhcmlvcyI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7fQ==', 1754511292);

-- Volcando estructura para tabla c-reserva.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombres` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `apellidos` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefono` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rol_id` bigint unsigned NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `foto` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  KEY `users_rol_id_foreign` (`rol_id`),
  CONSTRAINT `users_rol_id_foreign` FOREIGN KEY (`rol_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla c-reserva.users: ~28 rows (aproximadamente)
INSERT INTO `users` (`id`, `nombres`, `apellidos`, `telefono`, `rol_id`, `email`, `foto`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, 'Admin', 'Principal', '999999999', 1, 'admin@example.com', 'fotos/y2YWf2s8TGbvf1qCp5VcJQ0llQTNYRkjNagvZpPk.jpg', NULL, '$2y$12$IGTUymDTBUZ91ICKheqOk.rk..w.e7caJIjMoX1jTRUswmQvDxIKe', NULL, '2025-07-26 10:39:37', '2025-08-06 22:36:06', NULL),
	(2, 'Moises', 'Okuneva', '(301) 354-1119', 2, 'sheridan.little@example.org', NULL, '2025-07-26 10:39:38', '$2y$12$LM1NmAY69f5yjjoZeyV44uiI6lC98hv7FGs43S4hw1osKPUmozrnG', 'BI6AIKjaDr', '2025-07-26 10:39:39', '2025-07-26 10:39:39', NULL),
	(3, 'Zoey', 'Morar', '+14354200764', 2, 'feil.eva@example.com', NULL, '2025-07-26 10:39:39', '$2y$12$ggPO2rY67YFcYG2Bkxj3a.V0HP35iSudN1B97fw8PBL9LYqf73sNO', 'G06PfK5kKS', '2025-07-26 10:39:39', '2025-07-26 10:39:39', NULL),
	(4, 'Jarrell', 'Nienow', '(732) 441-9718', 2, 'erdman.tabitha@example.net', NULL, '2025-07-26 10:39:39', '$2y$12$NsIpMD8sOD/bk7s9xMpv1eSm6BLIX77TlbOn/jz1cBDLfmTXWJeKq', 'nEmzYR4OFI', '2025-07-26 10:39:39', '2025-07-26 10:39:39', NULL),
	(5, 'Josh', 'Rutherford', '(559) 571-6128', 3, 'rice.bell@example.com', NULL, '2025-07-26 10:39:39', '$2y$12$3Hu7mALgffe7Y5D1kZoyY.9RPodhIT5PMxWSkVSXBUS0cKDHHdFhG', '9B6Wr4vU40', '2025-07-26 10:39:41', '2025-07-26 10:39:41', NULL),
	(6, 'Charles', 'Witting', '989.343.7155', 3, 'gfadel@example.org', NULL, '2025-07-26 10:39:39', '$2y$12$gIefb4muYU8A214G0krxYORqVKKwbdBNavO6tH4MjKYIZKFCbB6hG', 'Lpf0Py4WwX', '2025-07-26 10:39:41', '2025-07-26 10:39:41', NULL),
	(7, 'Rahsaan', 'Bechtelar', '+1-985-707-7715', 3, 'qlangworth@example.org', NULL, '2025-07-26 10:39:39', '$2y$12$ar3JO.RsBR2m.rMvJ098d.IzLAKLzKFjVRqYIMJVH4fjGKxqI/aXm', 'mGGsQaFwk3', '2025-07-26 10:39:41', '2025-07-26 10:39:41', NULL),
	(8, 'Tatum', 'Ledner', '279.670.1442', 3, 'ogleichner@example.com', NULL, '2025-07-26 10:39:40', '$2y$12$DH5JM/gVYXN56IGGZagKsuazscZHZ49dCzLJKUljKYQNVU2zkuGEi', '0KcXE0ZW30', '2025-07-26 10:39:41', '2025-07-26 10:39:41', NULL),
	(9, 'Jocelyn', 'Towne', '(360) 760-9278', 3, 'aurelie.schaden@example.org', NULL, '2025-07-26 10:39:40', '$2y$12$mI/4h.PolctWTYSBw6f3rOatP24HqjGhgquLvTjY1fRQawO5KZULi', 'NcJ9VMd477', '2025-07-26 10:39:41', '2025-07-26 10:39:41', NULL),
	(10, 'Maximo', 'Pfeffer', '(617) 858-0146', 3, 'imoen@example.org', NULL, '2025-07-26 10:39:40', '$2y$12$.He05pgZUBw8Xf5wDxD4M.UfD.HDH6iBfG1QG4ONwqrAR3Xrl2LJm', 'DNaB6GwzsK', '2025-07-26 10:39:41', '2025-07-26 10:39:41', NULL),
	(11, 'Clint', 'Fadel', '+1 (689) 269-6150', 3, 'odooley@example.com', NULL, '2025-07-26 10:39:40', '$2y$12$RRyXFMJor3jlPugnUg8Uv.9sbeiqAF6PHD7kvyn5ngMCHBNehNwpe', 'TXIQwJGoak', '2025-07-26 10:39:41', '2025-07-26 10:39:41', NULL),
	(12, 'Madaline', 'Jakubowski', '+1-910-809-8793', 3, 'claudia18@example.org', NULL, '2025-07-26 10:39:41', '$2y$12$PnOTGMjcw.EINye5ORfwi.toBR9fDA3Z8HSIiaTA/pENMdWitT.8e', 'uRyX1Ygudj', '2025-07-26 10:39:41', '2025-07-26 10:39:41', NULL),
	(13, 'Newell', 'Gorczany', '+1-520-931-6598', 3, 'fkemmer@example.net', NULL, '2025-07-26 10:39:41', '$2y$12$NModzfrfll9xZDTNkkjFYeHkYkAyp.FfsVkYIBhqEKV.dPiFo5cKy', 's46V7TuBCS', '2025-07-26 10:39:41', '2025-07-26 10:39:41', NULL),
	(14, 'Thora', 'Oberbrunner', '(937) 424-8518', 3, 'amira.rowe@example.org', NULL, '2025-07-26 10:39:41', '$2y$12$ZBBuC3RCcwQLYfbrjf1FDO2tHFd33nz7qctRhQ6bnE0rO9M7ymBJi', 'LRuqFX29N5', '2025-07-26 10:39:41', '2025-07-26 10:39:41', NULL),
	(15, 'Test', 'Usuario', '0999999999', 3, 'test@example.com', NULL, NULL, '$2y$12$KLhB7Y2LG4/FxWN7K693CusjmY9i4lw2AHhV/UTr8MmD12D04cBfW', NULL, '2025-07-26 10:57:58', '2025-07-26 10:57:58', NULL),
	(16, 'Christian', 'Test', '0990000000', 3, 'christian@test.com', NULL, NULL, '$2y$12$cOCcggEdJjQS7in.Tr/xKewf2KeukLCZ8Ss.vksC12djbzpSYVDvu', NULL, '2025-07-26 11:10:38', '2025-07-26 11:10:38', NULL),
	(18, 'Admin05', 'Principal', '999999999', 3, 'ad@example.com', NULL, NULL, '$2y$12$zRlVMrWUvgOohxg06CBUquAh3Oct4.mLD/StI1l6Qx1qCd1H0zuC.', NULL, '2025-07-26 12:17:43', '2025-07-26 12:17:43', NULL),
	(19, 'alex', 'alexa', '0999999999', 3, 'christian_chancay@hotmail.com', NULL, NULL, '$2y$12$kXaZFyDMq1EHqudLm2.xBO3m4TjAxCgJ4TdGjtMBZ6N8PoVMRph1a', NULL, '2025-07-26 19:42:28', '2025-07-26 19:42:28', NULL),
	(20, 'alex', 'alexa', '0999999999', 3, 'cc@gmail.com', NULL, NULL, '$2y$12$nympa2AC61GFVOcVoffC4uH2ZYpAHZxvVl9rx4RJdIqYD8OPBfb1u', NULL, '2025-07-26 19:47:45', '2025-07-26 19:47:45', NULL),
	(21, 'luis', 'luisa', '098745210', 3, 'luisac@gmail.com', NULL, NULL, '$2y$12$MFxwE57pnEBcmZmRSmiU9esF0TwlXcEcyd9HZ88KloimwHB5Qw2pi', NULL, '2025-07-26 19:55:18', '2025-07-26 19:55:18', NULL),
	(22, 'pedro', 'pedrito', '08745210', 3, 'pedro@gmail.com', NULL, NULL, '$2y$12$0ymzcbTLEoHgGDJ0yOHAYOac1dpT0LvIJbU/gsfGwchLLdQVES0ue', NULL, '2025-07-26 19:56:34', '2025-07-26 19:56:34', NULL),
	(23, 'samuel', 'sam', '098741259', 3, 'samuel@gmail.com', NULL, NULL, '$2y$12$gb9k9F07ZfZz1hMjixkTk.ZUt18uDhnkOLr8WcIucu2hkAquMsbKm', NULL, '2025-07-26 19:59:29', '2025-07-26 19:59:29', NULL),
	(24, 'juan', 'perez', '0874125981', 3, 'juan@hotmail.com', NULL, NULL, '$2y$12$EcA6/SNDR16d3MqoFFav8.0SYV9e3U.znMTXRzlJMRNh23GKQ2g/G', NULL, '2025-07-26 20:10:12', '2025-07-26 20:10:12', NULL),
	(25, 'Test1001', 'Test100e', '555555552', 3, 'test1001@admin.com', 'fotos/bsAAPOprK8GtHqESYdXOKTO3YiZGSU5hWG8s7nap.jpg', NULL, '$2y$12$0o0FgkiC60mFiaj5kMzacec7q45qBTIZHd99TIyOrrWox3DCRykrm', NULL, '2025-08-03 20:44:33', '2025-08-03 22:29:18', '2025-08-03 22:29:18'),
	(26, 'Seiya', 'Saint', '999999999', 1, 'saints25@gmail.com', 'fotos/4x7qkslPOqfm029od4Th7sIKb9MfGOgvl0TJAKjg.jpg', NULL, '$2y$12$p0hQvnUu3LNMG.ExSANvM.0NvuEHURlVFbEfKhDYfIlckUZni/c52', NULL, '2025-08-03 21:15:17', '2025-08-03 21:15:17', NULL),
	(27, 'Pepes', 'Perez', '8888888888', 2, 'pepepe@gmail.com', 'fotos/DLZ868KBj6kgB4RqsDJe5MZ8GU3WgTCRFvgGiKIz.jpg', NULL, '$2y$12$K6pE.aP2tdTPRFvOutgl1.I2HtMyLWema/8aCW724GchVrRuuiq9y', NULL, '2025-08-06 06:23:34', '2025-08-06 06:24:01', '2025-08-06 06:24:01'),
	(28, 'Pepe', 'samanes', '777777777', 3, 'asashg@gmail.com', 'fotos/eCNQ1UBaB1vM3op9qeIzShUHY9GWA5gpR2d8a9NB.jpg', NULL, '$2y$12$8EhKrgKwTYfPeaVfA0munuFDITHerU1hC.ZEUI3Txz7SnBgAs7KUS', NULL, '2025-08-06 07:02:35', '2025-08-06 07:04:39', '2025-08-06 07:04:39'),
	(29, 'Paco', 'Paquito', '025874120', 3, 'paco123@gmail.com', NULL, NULL, '$2y$12$NuFVEiSdgk0QWUtefs6.gO3h3lCJ.Q5NYjLka0D2CXNUrumKOjxR6', NULL, '2025-08-07 01:13:01', '2025-08-07 01:13:01', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
