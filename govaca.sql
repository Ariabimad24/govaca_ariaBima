-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 04, 2025 at 06:59 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `govaca`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cities`
--

CREATE TABLE `cities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `city_name` varchar(255) NOT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cities`
--

INSERT INTO `cities` (`id`, `city_name`, `latitude`, `longitude`, `created_at`, `updated_at`) VALUES
(1, 'Jakarta', -6.2088000, 106.8456000, '2025-11-03 20:39:50', '2025-11-03 20:39:50'),
(2, 'Bandung', -6.9175000, 107.6191000, '2025-11-03 20:41:42', '2025-11-03 20:41:42'),
(3, 'Surabaya', -7.2575000, 112.7521000, '2025-11-03 20:41:53', '2025-11-03 20:41:53'),
(4, 'Bogor', 3.5952000, 98.6722000, '2025-11-03 20:42:07', '2025-11-03 20:42:07'),
(5, 'Yogyakarta', -7.7956000, 110.3695000, '2025-11-03 20:42:22', '2025-11-03 20:42:22');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `favorites`
--

CREATE TABLE `favorites` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `place_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `favorites`
--

INSERT INTO `favorites` (`id`, `user_id`, `place_id`, `created_at`, `updated_at`) VALUES
(1, 3, 1, '2025-11-03 21:29:07', '2025-11-03 21:29:07'),
(2, 3, 2, '2025-11-03 21:29:09', '2025-11-03 21:29:09'),
(3, 3, 5, '2025-11-03 21:29:18', '2025-11-03 21:29:18'),
(4, 3, 13, '2025-11-03 22:30:34', '2025-11-03 22:30:34');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_11_04_021457_create_cities_table', 1),
(5, '2025_11_04_021513_create_places_table', 1),
(6, '2025_11_04_021519_create_favorites_table', 1),
(7, '2025_11_04_023155_create_personal_access_tokens_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 2, 'auth_token', '159a13d540578f33f9e23dd62b6279b3d1666517bc9a71d9f61c9e814365c0a5', '[\"*\"]', NULL, NULL, '2025-11-03 19:55:56', '2025-11-03 19:55:56'),
(2, 'App\\Models\\User', 2, 'auth_token', '64945027d6cc8a3d46ae2ad1bf2c94931763733b865395e75c9882b8ceeaf89c', '[\"*\"]', NULL, NULL, '2025-11-03 19:56:09', '2025-11-03 19:56:09'),
(3, 'App\\Models\\User', 3, 'auth_token', '787c65ad731e4fd448a9dd83a205481ebb244f97eac78726c3abee3dd0d8be46', '[\"*\"]', NULL, NULL, '2025-11-03 19:56:51', '2025-11-03 19:56:51'),
(4, 'App\\Models\\User', 3, 'auth_token', 'f33e415c64b0958f38759c470134a3a4360925a947de2bcea86151dd16b94f81', '[\"*\"]', NULL, NULL, '2025-11-03 21:20:04', '2025-11-03 21:20:04'),
(5, 'App\\Models\\User', 3, 'auth_token', '783c34b13a6fbb84c191ace0571358f37b9ec01589183b03e8a1afc570ea7aca', '[\"*\"]', '2025-11-03 21:27:29', NULL, '2025-11-03 21:24:56', '2025-11-03 21:27:29'),
(6, 'App\\Models\\User', 3, 'auth_token', '483f7050c65cdf0e6f228957243b2d1effc93b2c3975b7aa9d60a204e6c5fc1e', '[\"*\"]', '2025-11-03 21:33:48', NULL, '2025-11-03 21:27:50', '2025-11-03 21:33:48'),
(7, 'App\\Models\\User', 3, 'auth_token', '86cf5af22d863b529a5f9bfbefd83dab63bc647b977888d62ad927cfbcea14aa', '[\"*\"]', '2025-11-03 21:48:41', NULL, '2025-11-03 21:48:28', '2025-11-03 21:48:41'),
(8, 'App\\Models\\User', 3, 'auth_token', '769e7bf0a0f88fbe5fdbbc32bee2ae0cf98455b09d4b11d8515c5bca8d5ef735', '[\"*\"]', '2025-11-03 21:55:51', NULL, '2025-11-03 21:55:48', '2025-11-03 21:55:51'),
(9, 'App\\Models\\User', 3, 'auth_token', '941792f1b4f2e8757b12693c00ad475ca1ccddb759593f24cad7a6a7a0aaad10', '[\"*\"]', '2025-11-03 22:03:10', NULL, '2025-11-03 22:03:07', '2025-11-03 22:03:10'),
(10, 'App\\Models\\User', 3, 'auth_token', 'b8935cc8164a2bcabdbaa9296cbdb8bb7f990d29732acf840420ef2c0f97ad19', '[\"*\"]', '2025-11-03 22:11:59', NULL, '2025-11-03 22:11:57', '2025-11-03 22:11:59'),
(11, 'App\\Models\\User', 3, 'auth_token', '90e0dddefce2b2694465aecb70721cc0cc4ab119964b20dc3357b28c1cc94ffb', '[\"*\"]', '2025-11-03 22:14:30', NULL, '2025-11-03 22:14:28', '2025-11-03 22:14:30'),
(12, 'App\\Models\\User', 3, 'auth_token', '5f6b44f7da32adae71c6066c4811eca488e17feed9eb2e3317d98d317239ae22', '[\"*\"]', '2025-11-03 22:15:36', NULL, '2025-11-03 22:15:34', '2025-11-03 22:15:36'),
(14, 'App\\Models\\User', 3, 'auth_token', 'bf0c3efbb3c150d52c990d3c12418f70d49c440ef59f92f954fa10278a16da2c', '[\"*\"]', '2025-11-03 22:17:58', NULL, '2025-11-03 22:17:56', '2025-11-03 22:17:58'),
(20, 'App\\Models\\User', 3, 'auth_token', '6786831940ad033e7f55a52f246dcecb13fe8f39fbe28fa99469b29ec69d1d9e', '[\"*\"]', '2025-11-03 22:57:30', NULL, '2025-11-03 22:57:08', '2025-11-03 22:57:30');

-- --------------------------------------------------------

--
-- Table structure for table `places`
--

CREATE TABLE `places` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `city_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `places`
--

INSERT INTO `places` (`id`, `city_id`, `name`, `description`, `image_url`, `latitude`, `longitude`, `created_at`, `updated_at`) VALUES
(1, 1, 'Monas', 'Monumen Nasional ikonik di pusat Jakarta.', 'https://kemenpar.go.id/_next/image?url=https%3A%2F%2Fapi.kemenpar.go.id%2Fstorage%2Fapp%2Fuploads%2Fpublic%2F672%2Fb14%2Fd5d%2F672b14d5d8104145390769.jpg&w=3840&q=75', -6.1754000, 106.8272000, '2025-11-03 20:47:40', '2025-11-03 20:47:40'),
(2, 1, 'Taman Mini Indonesia Indah', 'Taman budaya yang menampilkan miniatur Indonesia.', 'https://akcdn.detik.net.id/visual/2021/04/08/wisata-tmii_169.jpeg?w=1200', -6.3027000, 106.8950000, '2025-11-03 20:48:26', '2025-11-03 20:48:26'),
(3, 1, 'Kota Tua Jakarta', 'Kawasan bersejarah dengan bangunan kolonial Belanda.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSYIMDVgBDorD6pss7tXyG85ekH4hR0P4OCGg&s', -6.1349000, 106.8133000, '2025-11-03 20:48:31', '2025-11-03 20:48:31'),
(4, 2, 'Gedung Sate', 'Gedung ikonik dengan arsitektur unik di pusat Bandung.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSKehnYBKZointurg_XpXgxWkUqI_RkUN30eQ&s', -6.9025000, 107.6187000, '2025-11-03 20:48:36', '2025-11-03 20:48:36'),
(5, 2, 'Farmhouse Lembang', 'Tempat wisata bergaya Eropa di kawasan Lembang.', 'https://bolulembang.co.id/wp-content/uploads/2020/07/farm-house-lembang-1067x800.jpg', -6.8320000, 107.6046000, '2025-11-03 20:48:42', '2025-11-03 20:48:42'),
(6, 2, 'Dusun Bambu', 'Wisata alam dengan restoran dan spot foto indah.', 'https://assets.telkomsel.com/public/2025-03/Liburan-Seru-di-Dusun-Bambu-Panduan-Lengkap-untuk-Kamu.jpg?VersionId=RuFV_axi.4xpR__YBw7pgAUvOe0u8xdu', -6.7853000, 107.5797000, '2025-11-03 20:48:49', '2025-11-03 20:48:49'),
(7, 3, 'Tugu Pahlawan', 'Monumen bersejarah untuk mengenang perjuangan rakyat Surabaya.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSapBoETYwXCpghYx7bAc_YVodYnx64WLRMSA&s', -7.2458000, 112.7378000, '2025-11-03 20:48:54', '2025-11-03 20:48:54'),
(8, 3, 'Kebun Binatang Surabaya', 'Salah satu kebun binatang tertua di Indonesia.', 'https://awsimages.detik.net.id/community/media/visual/2022/12/26/kebun-binatang-surabaya_169.jpeg?w=650', -7.2903000, 112.7364000, '2025-11-03 20:48:59', '2025-11-03 20:48:59'),
(9, 3, 'House of Sampoerna', 'Museum rokok legendaris dengan arsitektur kolonial.', 'https://sidita.disbudpar.jatimprov.go.id/storage/foto-dtw/bc145_1669967892.jpg', -7.2321000, 112.7379000, '2025-11-03 20:49:05', '2025-11-03 20:49:05'),
(10, 4, 'Kebun Raya Bogor', 'Taman botani luas dengan berbagai spesies tanaman.', 'https://skycitytrans.com/wp-content/uploads/2024/06/Pelestarian.webp', -6.5971000, 106.7994000, '2025-11-03 20:49:12', '2025-11-03 20:49:12'),
(11, 4, 'The Jungle Water Adventure', 'Taman air keluarga di kota Bogor.', 'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/0b/55/4d/62/wahana-air-the-jungle.jpg?w=1200&h=-1&s=1', -6.6484000, 106.8175000, '2025-11-03 20:49:19', '2025-11-03 20:49:19'),
(12, 4, 'Curug Nangka', 'Air terjun indah di kaki Gunung Salak.', 'https://travelspromo.com/wp-content/uploads/2019/05/Wisata-air-terjun-Curug-Nangka-Bogor-Rizal-Fathurahman-e1559566696401.jpg', -6.6779000, 106.7493000, '2025-11-03 20:49:45', '2025-11-03 20:49:45'),
(13, 5, 'Candi Prambanan', 'Kompleks candi Hindu terbesar di Indonesia.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQgGu7OTC7IAaJWkvojLG52Jd2hBtVIIzstsw&s', -7.7519000, 110.4918000, '2025-11-03 20:49:50', '2025-11-03 20:49:50'),
(14, 5, 'Malioboro', 'Jalan terkenal di Yogyakarta dengan suasana khas.', 'https://static.promediateknologi.id/crop/0x0:0x0/0x0/webp/photo/p2/11/2023/12/22/Malioboro-Jogja-1024x683-2862696376.jpg', -7.7936000, 110.3658000, '2025-11-03 20:49:54', '2025-11-03 20:49:54'),
(15, 5, 'Pantai Parangtritis', 'Pantai legendaris di selatan Yogyakarta.', 'https://assets.telkomsel.com/public/2024-11/Pantai-Parangtritis-Surga-Tersembunyi-di-Yogyakarta.png', -8.0223000, 110.3317000, '2025-11-03 20:49:59', '2025-11-03 20:49:59');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('eWKOk2V98BqKLKpiiqqKZzPtxq3KOvieDyh4p5iP', NULL, '127.0.0.1', 'PostmanRuntime/7.39.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR0pJUEhJSFlaTWV2bVFvazBhemM3V0t6clBlUVVMdE55TVFaN1ZlbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1762228020);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(2, 'Bima', 'bima@gmail.com', NULL, '$2y$12$5eU36GuP1bJOa6b4JN5.I.8iPRnbtVOGCWau0f8MrXNaaYZ6kUowe', NULL, '2025-11-03 19:55:53', '2025-11-03 19:55:53'),
(3, 'Ayam', 'ayamqu369@gmail.com', '2025-11-03 20:00:23', '$2y$12$txjehnj28xqvaV2MVjbv7u9mm5D9hYQVa.z5KbDn7N/mYa.gmfs4m', NULL, '2025-11-03 19:56:48', '2025-11-03 20:00:23');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cities`
--
ALTER TABLE `cities`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `favorites`
--
ALTER TABLE `favorites`
  ADD PRIMARY KEY (`id`),
  ADD KEY `favorites_user_id_foreign` (`user_id`),
  ADD KEY `favorites_place_id_foreign` (`place_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `places`
--
ALTER TABLE `places`
  ADD PRIMARY KEY (`id`),
  ADD KEY `places_city_id_foreign` (`city_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cities`
--
ALTER TABLE `cities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `favorites`
--
ALTER TABLE `favorites`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `places`
--
ALTER TABLE `places`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `favorites`
--
ALTER TABLE `favorites`
  ADD CONSTRAINT `favorites_place_id_foreign` FOREIGN KEY (`place_id`) REFERENCES `places` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `favorites_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `places`
--
ALTER TABLE `places`
  ADD CONSTRAINT `places_city_id_foreign` FOREIGN KEY (`city_id`) REFERENCES `cities` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
