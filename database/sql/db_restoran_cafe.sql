-- Unified Database Schema & Initial Seed
-- Project: WAD_FACP_SISTEM-RESTORAN-CAFE_SI4906 (Kelompok 10)
-- Compatible with MySQL / MariaDB (XAMPP / phpMyAdmin) & Laravel Migrations

CREATE DATABASE IF NOT EXISTS `db_restoran_cafe`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `db_restoran_cafe`;

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS `menu`;
DROP TABLE IF EXISTS `pegawai`;
DROP TABLE IF EXISTS `supplier`;
DROP TABLE IF EXISTS `meja`;
DROP TABLE IF EXISTS `failed_jobs`;
DROP TABLE IF EXISTS `job_batches`;
DROP TABLE IF EXISTS `jobs`;
DROP TABLE IF EXISTS `cache_locks`;
DROP TABLE IF EXISTS `cache`;
DROP TABLE IF EXISTS `sessions`;
DROP TABLE IF EXISTS `password_reset_tokens`;
DROP TABLE IF EXISTS `users`;
DROP TABLE IF EXISTS `migrations`;

CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'kasir',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_username_unique` (`username`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text,
  `payload` longtext NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `meja` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nomor_meja` varchar(255) NOT NULL,
  `kapasitas` int NOT NULL,
  `zona` enum('Indoor','VIP') NOT NULL,
  `status` enum('Tersedia','Terisi') NOT NULL DEFAULT 'Tersedia',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `supplier` (
  `id_supplier` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama_supplier` varchar(255) NOT NULL,
  `alamat` text NOT NULL,
  `jenis_pasokan` varchar(100) NOT NULL,
  `nomor_kontak` varchar(25) NOT NULL,
  `catatan` text,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_supplier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `pegawai` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) NOT NULL,
  `jabatan` varchar(50) NOT NULL,
  `nomor` varchar(25) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `menu` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama_menu` varchar(100) NOT NULL,
  `kategori` enum('Makanan','Minuman','Dessert') NOT NULL,
  `deskripsi` text NOT NULL,
  `harga` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `migrations` (`migration`, `batch`) VALUES
  ('0001_01_01_000000_create_users_table', 1),
  ('0001_01_01_000001_create_cache_table', 1),
  ('0001_01_01_000002_create_jobs_table', 1),
  ('2026_10_23_000001_create_meja_table', 1),
  ('2026_10_23_000002_create_supplier_table', 1),
  ('2026_10_23_000003_create_pegawai_table', 1),
  ('2026_10_23_000004_create_menu_table', 1);

INSERT INTO `users` (`name`, `username`, `email`, `email_verified_at`, `password`, `role`, `created_at`, `updated_at`) VALUES
  ('Administrator', 'admin', 'admin@gmail.com', '2026-11-28 10:44:58', '$2y$12$lRFMnB7YZu4R.9XxcNHKsOOaMtxc0uWQwAuIGyUB8vSiPwHIN2Ole', 'admin', '2026-11-28 10:44:58', '2026-11-28 10:44:58'),
  ('Kasir Rasa Kita', 'kasir', 'kasir@gmail.com', '2026-11-28 10:44:58', '$2y$12$WEp5/Vj4wwL2OIqIo.HS8e6L1ICn2wUinLiEht9lre4/nSwbSwXIO', 'kasir', '2026-11-28 10:44:58', '2026-11-28 10:44:58'),
  ('Petugas Meja', 'petugas', 'petugas@gmail.com', '2026-11-28 10:44:58', '$2y$12$ag00VBw/mod714GEZ3bVHerCilK8OqTSuPcBWZlQuyfWXJ.buFmMu', 'petugas', '2026-11-28 10:44:58', '2026-11-28 10:44:58'),
  ('Staff Gudang', 'staff', 'staff@gmail.com', '2026-11-28 10:44:58', '$2y$12$NtsE1zU1aJAXZkLSIsVGFuZrWgbiszoMjQeAPxEEQpV/A6Me3E/HC', 'staff', '2026-11-28 10:44:58', '2026-11-28 10:44:58');

INSERT INTO `meja` (`nomor_meja`, `kapasitas`, `zona`, `status`, `created_at`, `updated_at`) VALUES
  ('M01', 2, 'Indoor', 'Tersedia', '2026-11-28 10:44:58', '2026-11-28 10:44:58'),
  ('M02', 4, 'Indoor', 'Terisi', '2026-11-28 10:44:58', '2026-11-28 10:44:58'),
  ('V01', 6, 'VIP', 'Tersedia', '2026-11-28 10:44:58', '2026-11-28 10:44:58');

INSERT INTO `supplier` (`nama_supplier`, `alamat`, `jenis_pasokan`, `nomor_kontak`, `catatan`, `created_at`, `updated_at`) VALUES
  ('CV Segar Nusantara', 'Jl. Pasar Induk No. 12, Bandung', 'Sayur & Buah', '081234567890', 'Pengiriman setiap pagi pukul 06.00', '2026-11-28 10:44:58', '2026-11-28 10:44:58'),
  ('PT Prima Daging', 'Jl. Raya Cibiru No. 45, Bandung', 'Daging & Unggas', '082198765432', 'Kirim dalam kemasan chilled', '2026-11-28 10:44:58', '2026-11-28 10:44:58');

INSERT INTO `pegawai` (`nama`, `jabatan`, `nomor`, `created_at`, `updated_at`) VALUES
  ('Budi Santoso', 'chef', '081311223344', '2026-11-28 10:44:58', '2026-11-28 10:44:58'),
  ('Siti Aminah', 'Waiter', '081355667788', '2026-11-28 10:44:58', '2026-11-28 10:44:58'),
  ('Andi Wijaya', 'Kasir', '081399001122', '2026-11-28 10:44:58', '2026-11-28 10:44:58');

INSERT INTO `menu` (`nama_menu`, `kategori`, `deskripsi`, `harga`, `created_at`, `updated_at`) VALUES
  ('Nasi Goreng Spesial', 'Makanan', 'Nasi goreng bumbu rempah dengan ayam suwir, telur mata sapi, dan kerupuk.', 28000, '2026-11-28 10:44:58', '2026-11-28 10:44:58'),
  ('Es Kopi Susu Gula Aren', 'Minuman', 'Perpaduan espresso house blend, susu segar, dan gula aren organik.', 22000, '2026-11-28 10:44:58', '2026-11-28 10:44:58'),
  ('Pudding Cokelat Vla', 'Dessert', 'Pudding cokelat lembut disajikan dengan saus vla vanila dingin.', 18000, '2026-11-28 10:44:58', '2026-11-28 10:44:58');

SET FOREIGN_KEY_CHECKS = 1;
