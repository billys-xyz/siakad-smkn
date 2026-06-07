-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 07, 2026 at 07:28 AM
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
-- Database: `siakad`
--

-- --------------------------------------------------------

--
-- Table structure for table `absensis`
--

CREATE TABLE `absensis` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `siswa_id` bigint(20) UNSIGNED NOT NULL,
  `tanggal` date NOT NULL,
  `status` enum('hadir','izin','sakit','alpa') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `absensis`
--

INSERT INTO `absensis` (`id`, `siswa_id`, `tanggal`, `status`, `created_at`, `updated_at`) VALUES
(13, 6, '2026-05-18', 'hadir', '2026-05-20 23:41:05', '2026-05-20 23:41:05'),
(14, 8, '2026-05-18', 'hadir', '2026-05-20 23:41:50', '2026-05-20 23:41:50'),
(15, 6, '2026-05-31', 'hadir', '2026-05-31 04:03:14', '2026-05-31 04:03:14'),
(16, 7, '2026-05-31', 'hadir', '2026-05-31 04:03:26', '2026-05-31 04:03:26'),
(17, 8, '2026-05-31', 'hadir', '2026-05-31 04:03:39', '2026-05-31 04:03:39'),
(18, 8, '2026-05-31', 'hadir', '2026-05-31 04:03:51', '2026-05-31 04:03:51'),
(19, 9, '2026-05-31', 'hadir', '2026-05-31 04:04:03', '2026-05-31 04:04:03'),
(20, 6, '2026-05-01', 'sakit', '2026-06-05 08:48:47', '2026-06-05 08:48:47'),
(21, 6, '2026-05-04', 'hadir', '2026-06-05 08:49:07', '2026-06-05 08:49:07'),
(22, 6, '2026-05-05', 'hadir', '2026-06-05 08:59:04', '2026-06-05 08:59:04'),
(23, 6, '2026-05-06', 'hadir', '2026-06-05 08:59:19', '2026-06-05 08:59:19'),
(24, 6, '2026-05-07', 'hadir', '2026-06-05 08:59:45', '2026-06-05 08:59:45'),
(25, 6, '2026-05-07', 'hadir', '2026-06-05 09:00:54', '2026-06-05 09:00:54'),
(26, 6, '2026-05-08', 'hadir', '2026-06-05 09:01:41', '2026-06-05 09:01:41'),
(27, 8, '2026-05-01', 'hadir', '2026-06-05 09:02:02', '2026-06-05 09:02:02');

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
-- Table structure for table `gurus`
--

CREATE TABLE `gurus` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `nip` varchar(255) NOT NULL,
  `mapel` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `gurus`
--

INSERT INTO `gurus` (`id`, `nama`, `nip`, `mapel`, `created_at`, `updated_at`, `user_id`) VALUES
(3, 'Saju Dwi Ardiyan S.pd', '349845', 'Matematika', '2026-05-04 08:31:29', '2026-05-31 06:46:08', 4),
(4, 'Sugianto S.pd', '349012', 'Pendidikan Pancasila', '2026-05-04 20:37:13', '2026-05-31 06:44:00', 8),
(5, 'Mas\'ud Jauhari, S.Pd', '348721', 'Pendidikan Agama dan Budi Pekerti', '2026-05-31 06:48:17', '2026-05-31 06:48:17', 23),
(6, 'Elkana Hardini, S.Pd', '345689', 'Bahasa Indonesia', '2026-05-31 06:50:12', '2026-05-31 06:50:12', 24),
(7, 'Yusi Prasetyo, S.Pd', '356786', 'Pendidikan Jasmani, Olah Raga & Kesehatan', '2026-05-31 06:52:57', '2026-05-31 06:52:57', 25),
(8, 'Faris Sandi Puspito, S.Pd', '367452', 'Sejarah', '2026-05-31 06:54:57', '2026-05-31 06:54:57', 26),
(9, 'Ratna L Widyawati, S.Pd', '342319', 'Seni Rupa', '2026-05-31 06:56:28', '2026-05-31 06:56:28', 27);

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
-- Table structure for table `kelas`
--

CREATE TABLE `kelas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_kelas` varchar(255) NOT NULL,
  `jurusan` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kelas`
--

INSERT INTO `kelas` (`id`, `nama_kelas`, `jurusan`, `created_at`, `updated_at`) VALUES
(1, 'X RPL 1', 'RPL', '2026-04-28 03:00:39', '2026-04-28 03:00:39'),
(2, 'X RPL 2', 'RPL', '2026-05-05 07:32:18', '2026-05-05 07:32:18');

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
(4, '2026_04_23_041009_create_siswas_table', 2),
(5, '2026_04_23_061325_create_nilais_table', 3),
(6, '2026_04_23_062311_create_absensis_table', 4),
(7, '2026_04_23_063256_create_gurus_table', 5),
(8, '2026_04_23_063830_create_kelas_table', 6),
(9, '2026_05_04_075923_add_user_id_to_siswas_table', 7),
(10, '2026_05_04_145505_add_user_id_to_gurus_table', 8),
(11, '2026_05_06_081030_create_walis_table', 9);

-- --------------------------------------------------------

--
-- Table structure for table `nilais`
--

CREATE TABLE `nilais` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `siswa_id` bigint(20) UNSIGNED NOT NULL,
  `mapel` varchar(255) NOT NULL,
  `nilai` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `nilais`
--

INSERT INTO `nilais` (`id`, `siswa_id`, `mapel`, `nilai`, `created_at`, `updated_at`) VALUES
(7, 6, 'Matematika', 75, '2026-05-20 23:49:12', '2026-05-20 23:49:12'),
(8, 8, 'Matematika', 85, '2026-05-20 23:49:59', '2026-05-20 23:49:59'),
(9, 6, 'Pendidikan Agama Islam dan Budi Pekerti', 90, '2026-05-21 00:07:14', '2026-05-31 07:01:14'),
(10, 6, 'Pendidikan Pancasila', 80, '2026-05-31 07:04:53', '2026-05-31 07:04:53'),
(11, 6, 'Dasar-dasar Program Keahlian RPL', 85, '2026-05-31 07:05:57', '2026-05-31 07:05:57'),
(12, 6, 'Pendidikan Jasmani, Olah Raga dan Kesehatan', 90, '2026-05-31 07:08:06', '2026-05-31 07:08:06'),
(13, 6, 'Bahasa Jawa', 75, '2026-05-31 07:09:44', '2026-05-31 07:09:44'),
(14, 6, 'Seni Rupa', 87, '2026-05-31 07:10:22', '2026-05-31 07:10:22'),
(15, 6, 'Informatika dan Koding dan Kecerdasan Artifisial', 78, '2026-05-31 07:11:03', '2026-05-31 07:11:03'),
(16, 6, 'Sejarah', 95, '2026-05-31 07:11:21', '2026-05-31 07:11:21'),
(17, 6, 'Bahasa Indonesia', 100, '2026-05-31 07:11:56', '2026-05-31 07:11:56'),
(18, 6, 'Bahasa Inggris', 83, '2026-05-31 07:12:16', '2026-05-31 07:12:16'),
(19, 6, 'Projek Ilmu Pengetahuan Alam dan Sosial', 78, '2026-05-31 07:12:56', '2026-05-31 07:12:56');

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
('LpXXOiacr4iDtJgfEaM9akPrKjFe6fxR6yyj6LZ6', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoib1hVNWxiVjhnYWdLYkxtQkU0OXFFRVM5Z1dMVmNwNlUwYlRrQXhRZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9jaGFydC1hYnNlbnNpIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aTo0O30=', 1780679873);

-- --------------------------------------------------------

--
-- Table structure for table `siswas`
--

CREATE TABLE `siswas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nis` varchar(255) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `kelas` varchar(255) NOT NULL,
  `jurusan` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `siswas`
--

INSERT INTO `siswas` (`id`, `nis`, `nama`, `kelas`, `jurusan`, `created_at`, `updated_at`, `user_id`) VALUES
(6, '00201', 'Abd Rohim', 'X-RPL-1', 'RPL', '2026-05-20 23:21:21', '2026-05-20 23:21:21', 12),
(7, '00202', 'Adistia Risa Pratiwi', 'X-RPL-2', 'RPL', '2026-05-20 23:22:36', '2026-05-20 23:22:36', 13),
(8, '00203', 'Alvina Alfasari', 'X-RPL-1', 'RPL', '2026-05-20 23:25:26', '2026-05-20 23:25:26', 14),
(9, '00204', 'Ameliya', 'X-RPL-2', 'RPL', '2026-05-20 23:26:17', '2026-05-20 23:26:17', 15),
(10, '00205', 'Arifa Nur Hasanah', 'X-RPL-1', 'RPL', '2026-05-20 23:27:10', '2026-05-20 23:27:10', 16),
(11, '00206', 'Ashila Nazarina Habiba', 'X-RPL-2', 'RPL', '2026-05-20 23:28:09', '2026-05-20 23:28:09', 17),
(12, '00207', 'Ayu Vina Rahmawati', 'X-RPL-1', 'RPL', '2026-05-20 23:29:34', '2026-05-20 23:29:34', 18),
(13, '00208', 'Bernis Olena Putri Sakina', 'X-RPL-2', 'RPL', '2026-05-20 23:30:30', '2026-05-20 23:30:30', 19),
(14, '00209', 'Bunga Filosofi Ranai Fahlefi', 'X-RPL-1', 'RPL', '2026-05-20 23:31:58', '2026-05-20 23:31:58', 20),
(15, '00210', 'Citra Nabilah Puspaningrum', 'X-RPL-2', 'RPL', '2026-05-20 23:33:56', '2026-05-20 23:33:56', 21);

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
  `role` enum('admin','guru','wali','siswa') DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@gmail.com', NULL, '$2y$12$3Y2lmydCwGzUUHSVRk2P2.j8531Us8WBxsAvmZCrwLB1DZr8Aur2C', 'admin', 'ugBwVutKXV7V2OVg92tSiES2m24nEVxQC2ReXEX4Dhu2m5Nfi50wmHKT2vEM', '2026-04-22 20:41:43', '2026-04-22 20:41:43'),
(2, 'Guru', 'guru@gmail.com', NULL, '$2y$12$zae0kt93bpehqCTf/HdmpO/UYx7B4hRaFf4/8KgWqnGJYVzCwzPui', 'guru', 'yJPpmEJ5LXpdEcP42KFM0B2HzrwiIEvAsU8bsnrDjY2iRDrjwZqulWF69Wif', '2026-04-22 20:41:43', '2026-04-22 20:41:43'),
(3, 'Wali', 'wali@gmail.com', NULL, '$2y$12$qIbXG6q48E3oP9YphnkUDeJyLlLg/I3c7auJrinDioblGey/q9GVi', 'wali', NULL, '2026-04-22 20:41:44', '2026-04-22 20:41:44'),
(4, 'Saju Dwi Ardiyan S.pd', 'sajudwi@gmail.com', NULL, '$2y$12$5mebDCeCM0eZ8SuMhJBlU.LFvmAOu17vWnMCkNZlrNEcpefgafuGK', 'guru', NULL, '2026-05-04 08:13:20', '2026-05-31 06:46:08'),
(8, 'Sugianto S.pd', 'sugianto@gmail.com', NULL, '$2y$12$DzajH7jwg7KzAfW6SiLgDOrIX99cUV8WckOsXSPlMNTMK8dUOn41a', 'guru', 'H2Icnqoku5K8Tom2DBF1UmOEic80fNTArwFokMgz0Q8H9X7PtgHGdPUBXasc', '2026-05-04 20:37:13', '2026-05-31 06:44:00'),
(12, 'Abd Rohim', 'abdrohim@gmail.com', NULL, '$2y$12$f8sgqXpQnuZoJvrkVQtOj.FIlVECKmPNvsfvPf6Nx6MORKUAjUuhu', 'siswa', NULL, '2026-05-20 23:21:21', '2026-05-20 23:21:21'),
(13, 'Adistia Risa Pratiwi', 'adistiarisa@gmail.com', NULL, '$2y$12$VltS2bJs0pwEvnNmEOizKeQykKwzat66dJTmIXsk8OGYJGeP6A7aK', 'siswa', NULL, '2026-05-20 23:22:36', '2026-05-20 23:22:36'),
(14, 'Alvina Alfasari', 'alfina@gmail.com', NULL, '$2y$12$VOXzGoyjPQMUQdrEG8GNl.BpUb271wjetUWthqp4.5Y4R.sNqpjMC', 'siswa', NULL, '2026-05-20 23:25:26', '2026-05-20 23:25:26'),
(15, 'Ameliya', 'ameliya@gmail.com', NULL, '$2y$12$yIikT0aBxxHDdVl0RxTy1OgwmHlu5I8ae4IgUSeHmCnIzhbRLD9eq', 'siswa', NULL, '2026-05-20 23:26:17', '2026-05-20 23:26:17'),
(16, 'Arifa Nur Hasanah', 'arifanur@gmail.com', NULL, '$2y$12$kpg492Qs5ltNksXVLfZXyOp/.i29Tc8JYuDBRHMH/KkwIMY3sVioG', 'siswa', NULL, '2026-05-20 23:27:10', '2026-05-20 23:27:10'),
(17, 'Ashila Nazarina Habiba', 'ashila@gmail.com', NULL, '$2y$12$FpUVdYEtUILbO4Mr6g3ui.QTAgxVZTi1ICzRDPG3jiuaO8z9PGj2K', 'siswa', NULL, '2026-05-20 23:28:09', '2026-05-20 23:28:09'),
(18, 'Ayu Vina Rahmawati', 'ayuvina@gmail.com', NULL, '$2y$12$gCkPOrDio0PYj6o7r9xDdufD5Y5lfCW7tT6.JKDGFSIyx6X.bQp1S', 'siswa', NULL, '2026-05-20 23:29:34', '2026-05-20 23:29:34'),
(19, 'Bernis Olena Putri Sakina', 'bernisolena@gmail.com', NULL, '$2y$12$TqmsmLz01OSHPtM8trTySu1tTAr.mc7ADi4UJ1xXJgMbkOk3XHpFK', 'siswa', NULL, '2026-05-20 23:30:30', '2026-05-20 23:30:30'),
(20, 'Bunga Filosofi Ranai Fahlefi', 'bungafrf@gmail.com', NULL, '$2y$12$6h1/aLCYoXgjQWU6rMEtfeiZV3SjP7iF13UArmX7UzwRCfW43cppK', 'siswa', NULL, '2026-05-20 23:31:58', '2026-05-20 23:31:58'),
(21, 'Citra Nabilah Puspaningrum', 'citranabilah@gmail.com', NULL, '$2y$12$8DM9d4q/bpHou.TXDRyTlelXzsqchf9kM9WfZc5P5Iov/B1dXl5vW', 'siswa', NULL, '2026-05-20 23:33:56', '2026-05-20 23:33:56'),
(22, 'Suyatno', 'suyatno@gmail.com', NULL, '$2y$12$BzW.wUzj/gjdE7HxkoCaYOe.UiLsV9NX3vLxuYCc7e2XXoTpK3Aba', 'wali', NULL, '2026-05-20 23:36:04', '2026-05-20 23:36:04'),
(23, 'Mas\'ud Jauhari, S.Pd', 'masud@gmail.com', NULL, '$2y$12$y9D0ZvGY6.3AvzM7a5zKiOGPBDSIl.u/wNPsmLbnExcR9HKIDfXSq', 'guru', NULL, '2026-05-31 06:48:17', '2026-05-31 06:48:17'),
(24, 'Elkana Hardini, S.Pd', 'elkana@gmail.com', NULL, '$2y$12$2yjPgZIycqwTSLXU3EruqOAb.KE4iY9FiHQsI1czlTtQIJQSAhGNK', 'guru', NULL, '2026-05-31 06:50:12', '2026-05-31 06:50:12'),
(25, 'Yusi Prasetyo, S.Pd', 'yusip@gmail.com', NULL, '$2y$12$hYAwtajgP4/SSqvcR1eD8OMMSR.jFOEFQU.3TsXpxYgyjLAV6LIKG', 'guru', NULL, '2026-05-31 06:52:57', '2026-05-31 06:52:57'),
(26, 'Faris Sandi Puspito, S.Pd', 'farissandi@gmail.com', NULL, '$2y$12$MPr5AjJPehYJsaB/dN.I8O98E3cqeU4ykQfphMYj2mZ6Jc4hDlSka', 'guru', NULL, '2026-05-31 06:54:57', '2026-05-31 06:54:57'),
(27, 'Ratna L Widyawati, S.Pd', 'ratnalw@gmail.com', NULL, '$2y$12$sz.J1REAoZH72uB51sHcX.qbdi7lL6opYr8oOBaioHMtHFHN2ijAW', 'guru', NULL, '2026-05-31 06:56:28', '2026-05-31 06:56:28'),
(28, 'Hendri', 'hendri@gmail.com', NULL, '$2y$12$NDV2lZkCd37fJ5Nqc8zuWOMWd.QUNkcDZuk.6oat.xN7VwP2r7yzG', 'wali', NULL, '2026-05-31 06:57:54', '2026-05-31 06:57:54');

-- --------------------------------------------------------

--
-- Table structure for table `walis`
--

CREATE TABLE `walis` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `telepon` varchar(255) DEFAULT NULL,
  `siswa_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `walis`
--

INSERT INTO `walis` (`id`, `nama`, `telepon`, `siswa_id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'Suyatno', '082134567887', 6, 22, '2026-05-20 23:36:04', '2026-05-20 23:36:04'),
(2, 'Hendri', '083146780743', 7, 28, '2026-05-31 06:57:54', '2026-05-31 06:57:54');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `absensis`
--
ALTER TABLE `absensis`
  ADD PRIMARY KEY (`id`),
  ADD KEY `absensis_siswa_id_foreign` (`siswa_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `gurus`
--
ALTER TABLE `gurus`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `gurus_nip_unique` (`nip`),
  ADD KEY `gurus_user_id_foreign` (`user_id`);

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
-- Indexes for table `kelas`
--
ALTER TABLE `kelas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `nilais`
--
ALTER TABLE `nilais`
  ADD PRIMARY KEY (`id`),
  ADD KEY `nilais_siswa_id_foreign` (`siswa_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `siswas`
--
ALTER TABLE `siswas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `siswas_nis_unique` (`nis`),
  ADD KEY `siswas_user_id_foreign` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `walis`
--
ALTER TABLE `walis`
  ADD PRIMARY KEY (`id`),
  ADD KEY `walis_siswa_id_foreign` (`siswa_id`),
  ADD KEY `walis_user_id_foreign` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `absensis`
--
ALTER TABLE `absensis`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `gurus`
--
ALTER TABLE `gurus`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kelas`
--
ALTER TABLE `kelas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `nilais`
--
ALTER TABLE `nilais`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `siswas`
--
ALTER TABLE `siswas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `walis`
--
ALTER TABLE `walis`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `absensis`
--
ALTER TABLE `absensis`
  ADD CONSTRAINT `absensis_siswa_id_foreign` FOREIGN KEY (`siswa_id`) REFERENCES `siswas` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `gurus`
--
ALTER TABLE `gurus`
  ADD CONSTRAINT `gurus_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `nilais`
--
ALTER TABLE `nilais`
  ADD CONSTRAINT `nilais_siswa_id_foreign` FOREIGN KEY (`siswa_id`) REFERENCES `siswas` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `siswas`
--
ALTER TABLE `siswas`
  ADD CONSTRAINT `siswas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `walis`
--
ALTER TABLE `walis`
  ADD CONSTRAINT `walis_siswa_id_foreign` FOREIGN KEY (`siswa_id`) REFERENCES `siswas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `walis_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
