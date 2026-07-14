-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 14, 2026 at 10:38 AM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 8.2.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `laravel`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `model_type` varchar(255) DEFAULT NULL,
  `model_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` text DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `ip_address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `facebook_pages`
--

CREATE TABLE `facebook_pages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `social_account_id` bigint(20) UNSIGNED DEFAULT NULL,
  `page_id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `category` varchar(255) DEFAULT NULL,
  `access_token` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `instagram_accounts`
--

CREATE TABLE `instagram_accounts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `social_account_id` bigint(20) UNSIGNED DEFAULT NULL,
  `account_id` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'info',
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`data`)),
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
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
(1, 'App\\Models\\User', 1, 'crm-token', '3b82f457d44b8e36f70674772bb9aeaf46fc848be5d1cbc8dec1b4bab1d53a86', '[\"*\"]', NULL, NULL, '2026-07-13 04:01:36', '2026-07-13 04:01:36'),
(2, 'App\\Models\\User', 1, 'crm-token', '7d21931e0bd8fe1dc3c72f2d5257e451925d3df5d2d9c7b5496fe14048e145f8', '[\"*\"]', NULL, NULL, '2026-07-13 04:02:32', '2026-07-13 04:02:32'),
(3, 'App\\Models\\User', 1, 'crm-token', '02d6d3c79f59b79b555273c0d82a40c8a271aac86ae12878ff3fc0650879b246', '[\"*\"]', NULL, NULL, '2026-07-13 04:02:34', '2026-07-13 04:02:34'),
(4, 'App\\Models\\User', 1, 'crm-token', '12c54084dbee3ae9aa5187c7f22a6c8b58cce395b403cf4ebd89df8c1dec8aac', '[\"*\"]', NULL, NULL, '2026-07-13 04:02:38', '2026-07-13 04:02:38'),
(5, 'App\\Models\\User', 1, 'crm-token', '2714e88808028b95db6eb8baef80491cfc90a5a0a47c3d27effe1a9f6ccdcc5e', '[\"*\"]', NULL, NULL, '2026-07-13 04:03:47', '2026-07-13 04:03:47'),
(6, 'App\\Models\\User', 1, 'crm-token', 'f5625cc9e39507b163a0381cfa1306832bc7c673c814c49195cb45136ec231f1', '[\"*\"]', NULL, NULL, '2026-07-13 04:03:54', '2026-07-13 04:03:54'),
(7, 'App\\Models\\User', 1, 'crm-token', '1a71a4ecf4dabffe5d17821f6973711acb88bbec58ac1fab7f39a9b05c8044cf', '[\"*\"]', NULL, NULL, '2026-07-13 04:33:42', '2026-07-13 04:33:42'),
(8, 'App\\Models\\User', 1, 'crm-token', '89b7d89a9659841f61b16ca9be08324156202b9567760bb3de4c3bcfb63cdc30', '[\"*\"]', NULL, NULL, '2026-07-13 04:42:01', '2026-07-13 04:42:01'),
(9, 'App\\Models\\User', 1, 'crm-token', '1162713870b47b4e5d0ba19bba00b0975da91001f7b1010ce14ed8f61bf576a7', '[\"*\"]', NULL, NULL, '2026-07-13 04:42:32', '2026-07-13 04:42:32'),
(10, 'App\\Models\\User', 1, 'crm-token', '9e7d6d08e5193acea2102454b38eed3772333d4a49b669f4e62fb88fea7c8d86', '[\"*\"]', NULL, NULL, '2026-07-14 01:42:48', '2026-07-14 01:42:48'),
(11, 'App\\Models\\User', 1, 'crm-token', '5d091e9f7c275f91dcbd0ed54fc6f65e95846e06c1c45a4543b2c695317b2111', '[\"*\"]', NULL, NULL, '2026-07-14 01:43:07', '2026-07-14 01:43:07'),
(12, 'App\\Models\\User', 1, 'crm-token', '7aaec14a7ff70ae2571b2e5abf7670189f5416480bcff4033bb9d32b160efe64', '[\"*\"]', NULL, NULL, '2026-07-14 01:43:16', '2026-07-14 01:43:16'),
(13, 'App\\Models\\User', 1, 'crm-token', '72adcc2d3fb92d9d7ce3f25410d12058263f0d8636cab52d2208f9c95192692d', '[\"*\"]', NULL, NULL, '2026-07-14 01:43:25', '2026-07-14 01:43:25'),
(14, 'App\\Models\\User', 1, 'crm-token', '66821c7641efa5ef0ffffe54f5f215230ba7a7d376ef6ac3653eda4ff752bfba', '[\"*\"]', NULL, NULL, '2026-07-14 01:44:48', '2026-07-14 01:44:48'),
(15, 'App\\Models\\User', 1, 'crm-token', '1720b8b2f39437c99cb8e758b4282773123d74689f44c59bdb0d1289bd318d14', '[\"*\"]', NULL, NULL, '2026-07-14 01:45:15', '2026-07-14 01:45:15'),
(16, 'App\\Models\\User', 1, 'crm-token', '6e501d7ade8dd68899e3b1fca116f664389621f3399b45b94b4c0565a5117465', '[\"*\"]', NULL, NULL, '2026-07-14 01:45:29', '2026-07-14 01:45:29'),
(17, 'App\\Models\\User', 1, 'crm-token', '81820eaaba3dd3bab34b733df26ef9c27146a085a95af9b144cf1dd808f61779', '[\"*\"]', NULL, NULL, '2026-07-14 01:45:43', '2026-07-14 01:45:43'),
(18, 'App\\Models\\User', 1, 'crm-token', 'c1b1d6ea162a34d29502e6b1defbb86d797e38cfc9d9c42bfd46963bd81313fb', '[\"*\"]', NULL, NULL, '2026-07-14 02:16:44', '2026-07-14 02:16:44'),
(19, 'App\\Models\\User', 1, 'crm-token', '32feb175ef91c05d39f0b0eddc3486ec7b24c0f91fa35b1b39a57f73a0692a84', '[\"*\"]', NULL, NULL, '2026-07-14 02:16:57', '2026-07-14 02:16:57'),
(20, 'App\\Models\\User', 1, 'crm-token', '365fb2fd5b9ec5affb26c94206f334bab45cf693d322e5947094d52e4784686b', '[\"*\"]', NULL, NULL, '2026-07-14 02:18:12', '2026-07-14 02:18:12'),
(21, 'App\\Models\\User', 1, 'crm-token', '4d460d19a1d26d86c793d87d1b2d870dc8eb4a9daf944b939eee0a6eeb0b3d6c', '[\"*\"]', NULL, NULL, '2026-07-14 02:22:19', '2026-07-14 02:22:19'),
(22, 'App\\Models\\User', 1, 'crm-token', 'e5287730232ea1e7f450a63a88852c490175b217c52a19628a3752e3758c5413', '[\"*\"]', NULL, NULL, '2026-07-14 02:22:24', '2026-07-14 02:22:24'),
(23, 'App\\Models\\User', 1, 'crm-token', 'f312ab9d209cda8978a85410464565fe3d63aaf3872625758bff6f25401abd67', '[\"*\"]', '2026-07-14 02:27:02', NULL, '2026-07-14 02:26:58', '2026-07-14 02:27:02'),
(24, 'App\\Models\\User', 1, 'crm-token', '5e5c4aaa73f7b74d7f2bb1144e99ca680c1f5d638fc22214a4b6688ca174be0b', '[\"*\"]', '2026-07-14 02:28:15', NULL, '2026-07-14 02:28:12', '2026-07-14 02:28:15'),
(25, 'App\\Models\\User', 1, 'crm-token', '552a63ed8ab7214c0d52f5b5ec27f8491055c93da312740059a4c444e37b3259', '[\"*\"]', '2026-07-14 02:29:09', NULL, '2026-07-14 02:29:06', '2026-07-14 02:29:09'),
(26, 'App\\Models\\User', 1, 'crm-token', '4b71a55855a575027bc85307e5ea719e180480ddad01582217694e30570a642c', '[\"*\"]', '2026-07-14 02:34:59', NULL, '2026-07-14 02:34:56', '2026-07-14 02:34:59'),
(27, 'App\\Models\\User', 1, 'crm-token', 'f2b1a4f351c9a165cf45bf9e30df02caf08003de3255720fc84dcd2ac36220a1', '[\"*\"]', '2026-07-14 02:43:14', NULL, '2026-07-14 02:41:47', '2026-07-14 02:43:14'),
(28, 'App\\Models\\User', 1, 'crm-token', '17405f7156cc6f9c31709b478390f4635fbd45d83b81b8afd2d84078f024618b', '[\"*\"]', '2026-07-14 02:43:59', NULL, '2026-07-14 02:43:28', '2026-07-14 02:43:59'),
(29, 'App\\Models\\User', 1, 'crm-token', '1faf5b9588a99bf2e3c0cfc56252c74402a8a3e07720ff5c573caec8388486d5', '[\"*\"]', '2026-07-14 02:54:31', NULL, '2026-07-14 02:54:23', '2026-07-14 02:54:31'),
(30, 'App\\Models\\User', 1, 'crm-token', '1485458aab42c79be9f193105829b93408d0453a24bc34d99013271ac2f6a3e9', '[\"*\"]', '2026-07-14 02:58:14', NULL, '2026-07-14 02:55:00', '2026-07-14 02:58:14');

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `caption` text DEFAULT NULL,
  `hashtags` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`hashtags`)),
  `media_urls` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`media_urls`)),
  `platforms` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`platforms`)),
  `scheduled_at` timestamp NULL DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'draft',
  `is_published` tinyint(1) NOT NULL DEFAULT 0,
  `published_at` timestamp NULL DEFAULT NULL,
  `provider_post_id` varchar(255) DEFAULT NULL,
  `analytics_summary` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`analytics_summary`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `post_analytics`
--

CREATE TABLE `post_analytics` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `post_id` bigint(20) UNSIGNED NOT NULL,
  `platform` varchar(255) NOT NULL,
  `analytics_date` date NOT NULL,
  `views` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `likes` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `comments` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `shares` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `reach` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `saves` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `impressions` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `engagement_rate` decimal(8,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `post_media`
--

CREATE TABLE `post_media` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `post_id` bigint(20) UNSIGNED NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `media_type` varchar(255) NOT NULL DEFAULT 'image',
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `permissions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`permissions`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scheduled_posts`
--

CREATE TABLE `scheduled_posts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `post_id` bigint(20) UNSIGNED NOT NULL,
  `provider` varchar(255) NOT NULL,
  `scheduled_for` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` varchar(255) NOT NULL DEFAULT 'scheduled',
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`payload`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(255) NOT NULL,
  `value` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `social_accounts`
--

CREATE TABLE `social_accounts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `provider` varchar(255) NOT NULL,
  `provider_user_id` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `access_token` text DEFAULT NULL,
  `refresh_token` text DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'connected',
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
  `updated_at` timestamp NULL DEFAULT NULL,
  `role_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `phone` varchar(255) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `timezone` varchar(255) DEFAULT NULL,
  `last_login_at` timestamp NULL DEFAULT NULL,
  `refresh_token` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role_id`, `status`, `phone`, `avatar`, `timezone`, `last_login_at`, `refresh_token`) VALUES
(1, 'Sujith P', 'sujithebinesar1997@gmail.com', NULL, '$2y$12$hOJaB6us4hWIdLyvS8PXnewK0rgiS/TaZJ1aEmV5gFtLYiKR69RoG', NULL, '2026-07-13 04:01:02', '2026-07-14 02:55:00', NULL, 'active', NULL, NULL, NULL, NULL, '5c10137c45e570ccaec815def3de79d349614464620c9a3b140a32acd39188a9');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activity_logs_user_id_index` (`user_id`);

--
-- Indexes for table `facebook_pages`
--
ALTER TABLE `facebook_pages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `facebook_pages_user_id_index` (`user_id`),
  ADD KEY `facebook_pages_social_account_id_index` (`social_account_id`);

--
-- Indexes for table `instagram_accounts`
--
ALTER TABLE `instagram_accounts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `instagram_accounts_user_id_index` (`user_id`),
  ADD KEY `instagram_accounts_social_account_id_index` (`social_account_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_user_id_index` (`user_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `posts_user_id_index` (`user_id`);

--
-- Indexes for table `post_analytics`
--
ALTER TABLE `post_analytics`
  ADD PRIMARY KEY (`id`),
  ADD KEY `post_analytics_post_id_index` (`post_id`);

--
-- Indexes for table `post_media`
--
ALTER TABLE `post_media`
  ADD PRIMARY KEY (`id`),
  ADD KEY `post_media_post_id_index` (`post_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `scheduled_posts`
--
ALTER TABLE `scheduled_posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `scheduled_posts_post_id_index` (`post_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `key` (`key`);

--
-- Indexes for table `social_accounts`
--
ALTER TABLE `social_accounts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `social_accounts_user_id_index` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `users_role_id_index` (`role_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `facebook_pages`
--
ALTER TABLE `facebook_pages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `instagram_accounts`
--
ALTER TABLE `instagram_accounts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `post_analytics`
--
ALTER TABLE `post_analytics`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `post_media`
--
ALTER TABLE `post_media`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `scheduled_posts`
--
ALTER TABLE `scheduled_posts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `social_accounts`
--
ALTER TABLE `social_accounts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `facebook_pages`
--
ALTER TABLE `facebook_pages`
  ADD CONSTRAINT `facebook_pages_social_account_id_foreign` FOREIGN KEY (`social_account_id`) REFERENCES `social_accounts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `facebook_pages_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `instagram_accounts`
--
ALTER TABLE `instagram_accounts`
  ADD CONSTRAINT `instagram_accounts_social_account_id_foreign` FOREIGN KEY (`social_account_id`) REFERENCES `social_accounts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `instagram_accounts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `post_analytics`
--
ALTER TABLE `post_analytics`
  ADD CONSTRAINT `post_analytics_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `post_media`
--
ALTER TABLE `post_media`
  ADD CONSTRAINT `post_media_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `scheduled_posts`
--
ALTER TABLE `scheduled_posts`
  ADD CONSTRAINT `scheduled_posts_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `social_accounts`
--
ALTER TABLE `social_accounts`
  ADD CONSTRAINT `social_accounts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
