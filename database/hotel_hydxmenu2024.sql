-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 26, 2025 at 10:18 AM
-- Server version: 8.3.0
-- PHP Version: 8.2.18

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `hotel_hydxmenu2024`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
CREATE TABLE IF NOT EXISTS `categories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `desc` varchar(250) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `position` int NOT NULL DEFAULT '0',
  `total_subcat` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `category`, `desc`, `position`, `total_subcat`, `created_at`, `updated_at`) VALUES
(1, 'Starter', 'Available From 10 AM to 10 PM', 0, 2, '2024-10-13 23:44:07', '2024-10-13 23:45:00'),
(2, 'Main Course', 'Available From 10 AM to 10 PM', 0, 2, '2024-10-13 23:44:30', '2024-10-13 23:45:18'),
(3, 'Sweet', 'Available From 10 AM to 10 PM', 0, 2, '2024-10-13 23:44:43', '2024-10-15 07:01:02');

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
CREATE TABLE IF NOT EXISTS `category` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `company_profiles`
--

DROP TABLE IF EXISTS `company_profiles`;
CREATE TABLE IF NOT EXISTS `company_profiles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `primary_color` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `color_position` int DEFAULT '0',
  `company_logo` varchar(50) DEFAULT NULL,
  `company_name` varchar(100) DEFAULT NULL,
  `company_name_status` int NOT NULL DEFAULT '0',
  `company_name_color` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `company_address` varchar(250) NOT NULL DEFAULT '',
  `address_status` int NOT NULL DEFAULT '0',
  `company_email` varchar(50) NOT NULL DEFAULT '',
  `email_status` int NOT NULL DEFAULT '0',
  `company_mobile` varchar(15) NOT NULL DEFAULT '',
  `mobile_status` int NOT NULL DEFAULT '0',
  `company_name_color_history` varchar(100) DEFAULT NULL,
  `primary_color_history` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `company_profiles`
--

INSERT INTO `company_profiles` (`id`, `primary_color`, `color_position`, `company_logo`, `company_name`, `company_name_status`, `company_name_color`, `company_address`, `address_status`, `company_email`, `email_status`, `company_mobile`, `mobile_status`, `company_name_color_history`, `primary_color_history`, `created_at`, `updated_at`) VALUES
(1, '#07a7cf', 5, '1729148064.webp', 'HOTEL YUVRAJ DX', 1, '#690707', 'Gola Road, Danapur, Patna', 1, 'techiesquad@gmail.com', 0, '9876543210', 0, '[\"#690707\",\"#690707\",\"#076959\",\"#695c07\",\"#08069d\"]', '[\"#07a7cf\",\"#000000\"]', '2024-09-22 00:19:37', '2024-10-21 10:32:40');

-- --------------------------------------------------------

--
-- Table structure for table `dietary_prefences`
--

DROP TABLE IF EXISTS `dietary_prefences`;
CREATE TABLE IF NOT EXISTS `dietary_prefences` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `dietary_prefences` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dietary_prefences`
--

INSERT INTO `dietary_prefences` (`id`, `dietary_prefences`, `created_at`, `updated_at`) VALUES
(1, 'Kid\'s Choice', '2024-08-21 12:33:09', '2024-08-21 12:33:09'),
(2, 'Spicy', '2024-08-21 12:33:37', '2024-08-21 12:33:37'),
(3, 'No Onion or Garlic', '2024-08-21 12:33:56', '2024-08-21 12:33:56'),
(4, 'None', '2024-08-21 12:34:23', '2024-08-21 12:34:23');

-- --------------------------------------------------------

--
-- Table structure for table `email_otps`
--

DROP TABLE IF EXISTS `email_otps`;
CREATE TABLE IF NOT EXISTS `email_otps` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `otp` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `created_at` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `updated_at` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `email_otps`
--

INSERT INTO `email_otps` (`id`, `email`, `otp`, `created_at`, `updated_at`) VALUES
(2, 'kundan.techiesquad@gmail.com', '7175991', '2024-08-05 10:02:04', '2024-09-02 17:53:55'),
(3, 'admin@techiesquad.in', '3401830', '2024-08-06 07:29:07', '2024-09-03 10:25:07');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `food_categories`
--

DROP TABLE IF EXISTS `food_categories`;
CREATE TABLE IF NOT EXISTS `food_categories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `food_categories`
--

INSERT INTO `food_categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Veg', '2024-08-20 13:47:53', '2024-08-20 13:47:53'),
(2, 'Non Veg', '2024-08-20 13:48:07', '2024-08-20 13:48:07');

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
CREATE TABLE IF NOT EXISTS `items` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `categoryid` int DEFAULT NULL,
  `subcategoryid` int DEFAULT NULL,
  `item_name` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `labels` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `f_category` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `top_pics` varchar(21) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dietary_prefences` varchar(31) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `mrp` double DEFAULT NULL,
  `offer_price` double DEFAULT NULL,
  `desc` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item_image` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `position` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `items`
--

INSERT INTO `items` (`id`, `categoryid`, `subcategoryid`, `item_name`, `labels`, `f_category`, `top_pics`, `dietary_prefences`, `quantity`, `mrp`, `offer_price`, `desc`, `item_image`, `status`, `position`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Alloo Tikki', '3', '1', NULL, NULL, NULL, 50, 44, 'A fragrant and flavorful rice dish cooked with tender green peas, offering a delightful culinary experience.', '1728882993.jfif', 'Active', 0, '2024-10-13 23:46:33', '2024-10-18 07:04:08'),
(2, 1, 2, 'French Fry', '4,6', '1', NULL, NULL, NULL, 200, 190, 'Crispy, golden-fried papad with a delightful crunch, a must-try delicacy that will leave your taste buds wanting more.', '1728883456.jfif', 'Active', 0, '2024-10-13 23:54:16', '2025-04-04 04:29:42'),
(3, 2, 3, 'Palak Paneer', '5,7', '1', NULL, NULL, NULL, 250, 180, 'good taste', '1728883499.jpg', 'Active', 0, '2024-10-13 23:54:59', '2025-04-04 04:29:49'),
(4, 2, 4, 'Chicken Tanduri', '6,3', '2', NULL, NULL, NULL, 400, 300, 'good taste', '1728883538.jpg', 'Active', 0, '2024-10-13 23:55:38', '2024-10-18 07:04:10'),
(5, 2, 3, 'Karahi Paneer', '4,6', '1', NULL, NULL, NULL, 500, 500, 'gfgfdgfdgfdg', '1728994161.jpg', 'Active', 0, '2024-10-15 06:39:21', '2024-10-18 00:52:06');

-- --------------------------------------------------------

--
-- Table structure for table `item_labels`
--

DROP TABLE IF EXISTS `item_labels`;
CREATE TABLE IF NOT EXISTS `item_labels` (
  `id` int NOT NULL AUTO_INCREMENT,
  `items_id` int DEFAULT NULL,
  `item_name` varchar(80) DEFAULT NULL,
  `label_id` int DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `item_labels`
--

INSERT INTO `item_labels` (`id`, `items_id`, `item_name`, `label_id`, `created_at`, `updated_at`) VALUES
(1, 1, 'Alloo Tikki', 3, '2024-10-14 05:16:33', '2024-10-14 05:16:33'),
(2, 2, 'French Fry', 4, '2024-10-14 05:24:16', '2024-10-14 05:24:16'),
(3, 2, 'French Fry', 6, '2024-10-14 05:24:16', '2024-10-14 05:24:16'),
(4, 3, 'Palak Paneer', 5, '2024-10-14 05:24:59', '2024-10-14 05:24:59'),
(5, 3, 'Palak Paneer', 7, '2024-10-14 05:24:59', '2024-10-14 05:24:59'),
(6, 4, 'Chicken Tanduri', 6, '2024-10-14 05:25:38', '2024-10-14 05:25:38'),
(7, 4, 'Chicken Tanduri', 3, '2024-10-14 05:25:38', '2024-10-14 05:25:38'),
(8, 5, 'Karahi Paneer', 4, '2024-10-15 12:09:21', '2024-10-15 12:09:21'),
(9, 5, 'Karahi Paneer', 6, '2024-10-15 12:09:21', '2024-10-15 12:09:21');

-- --------------------------------------------------------

--
-- Table structure for table `label_settings`
--

DROP TABLE IF EXISTS `label_settings`;
CREATE TABLE IF NOT EXISTS `label_settings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL DEFAULT '',
  `label_icon` varchar(50) NOT NULL DEFAULT '',
  `status` varchar(10) NOT NULL DEFAULT '',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `label_settings`
--

INSERT INTO `label_settings` (`id`, `name`, `label_icon`, `status`, `created_at`, `updated_at`) VALUES
(3, 'Best Seller', '1728883362.png', '', '2024-09-06 09:38:37', '2024-10-14 05:22:42'),
(4, 'Top Rated', '1725615528.png', '', '2024-09-06 09:38:48', '2024-09-06 09:38:48'),
(5, 'Kid\'s Choice', '1725615572.png', '', '2024-09-06 09:39:32', '2024-09-06 09:39:32'),
(6, 'Spicy', '1728883395.png', '', '2024-09-06 09:39:40', '2024-10-14 05:23:15'),
(7, 'No Garlic or Onion', '1728883379.png', '', '2024-09-06 09:39:56', '2024-10-14 05:22:59');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2024_07_24_064936_create_category_table', 1),
(6, '2024_07_26_092528_create_users_verify_table', 1),
(7, '2024_08_07_045317_create_categories_table', 2),
(8, '2024_08_07_054456_create_subcaregories_table', 3),
(9, '2024_08_07_063705_create_sub_categories_table', 4),
(10, '2024_08_09_094501_create_items_table', 5),
(11, '2024_08_12_115832_create_vendors_table', 6);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
CREATE TABLE IF NOT EXISTS `orders` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `orderid` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `itemid` int DEFAULT NULL,
  `item_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `price` double DEFAULT NULL,
  `total_price` double DEFAULT NULL,
  `status` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `orderid`, `itemid`, `item_name`, `quantity`, `price`, `total_price`, `status`, `created_at`, `updated_at`) VALUES
(1, 'HY29011', 1, 'Tamato Soup', 1, 150, 150, 'Pending', '2024-09-03 17:17:15', '2024-09-03 17:17:15'),
(2, 'HY15102', 2, 'Chicken Tikka', 1, 340, 340, 'Pending', '2024-09-10 06:52:22', '2024-09-10 06:52:22'),
(3, 'HY63737', 1, 'French Fry', 1, 501, 501, 'Pending', '2024-09-23 06:41:53', '2024-09-23 06:41:53'),
(4, 'HY62524', 1, 'French Fry', 1, 501, 501, 'Pending', '2024-09-23 07:20:49', '2024-09-23 07:20:49');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `primary_colors`
--

DROP TABLE IF EXISTS `primary_colors`;
CREATE TABLE IF NOT EXISTS `primary_colors` (
  `id` int NOT NULL AUTO_INCREMENT,
  `primary_color` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `position` int NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `primary_colors`
--

INSERT INTO `primary_colors` (`id`, `primary_color`, `position`, `created_at`, `updated_at`) VALUES
(1, '#07b3b6', 0, '2024-09-30 10:25:36', '2024-10-07 11:19:32'),
(2, '#0e8486', 0, '2024-09-30 10:25:45', '2024-10-07 11:21:26'),
(3, '#1e0ca7', 0, '2024-09-30 10:25:49', '2024-10-07 11:48:14'),
(4, '#0e8486', 0, '2024-09-30 10:25:49', '2024-10-08 06:43:22'),
(5, '#056f71', 0, '2024-09-30 10:25:49', '2024-10-04 11:08:53');

-- --------------------------------------------------------

--
-- Table structure for table `sub_categories`
--

DROP TABLE IF EXISTS `sub_categories`;
CREATE TABLE IF NOT EXISTS `sub_categories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `categoryid` int DEFAULT NULL,
  `category_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subcategory` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `position` int NOT NULL DEFAULT '0',
  `total_items` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sub_categories`
--

INSERT INTO `sub_categories` (`id`, `categoryid`, `category_name`, `subcategory`, `position`, `total_items`, `created_at`, `updated_at`) VALUES
(1, 1, 'Starter', 'Tikka', 0, 0, '2024-10-13 23:44:51', '2024-10-13 23:44:51'),
(2, 1, 'Starter', 'Fries', 0, 0, '2024-10-13 23:45:00', '2024-10-13 23:45:00'),
(3, 2, 'Main Course', 'Paneer', 0, 0, '2024-10-13 23:45:09', '2024-10-13 23:45:09'),
(4, 2, 'Main Course', 'Chicken', 0, 0, '2024-10-13 23:45:18', '2024-10-13 23:45:18'),
(5, 3, 'Sweet', 'IceCrean', 0, 0, '2024-10-13 23:45:27', '2024-10-15 07:01:02');

-- --------------------------------------------------------

--
-- Table structure for table `top_pics`
--

DROP TABLE IF EXISTS `top_pics`;
CREATE TABLE IF NOT EXISTS `top_pics` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `top_pics` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Kundan', 'kundan.techiesquad@gmail.com', NULL, '$2y$10$zJ2EIWOrTNnfprZa2SyDmO3KSlG/HS1d/31zDHAXohNgWvCjPAEhu', 'DQIWECoVCwZjutQ3tZvPMxWjxnkELtSYmBv0gShMYfIWyLODG9Fnb3A546oW', '2024-07-24 07:02:38', '2024-09-03 00:55:51'),
(2, 'Admin', 'admin@techiesquad.in', NULL, '$2y$10$uN4i3XCJfF0kt0dqK5io4uSxC8i722d6YSRnVZCdpBJdA5hLZO/o.', 'sgU7nYkLoiRSHEcXNQ7SxiQ5QvjIA9hvWtCSQDUeNl2Wh3h569EFmy3sLTIr', '2024-08-06 06:22:44', '2024-09-03 17:25:40');

-- --------------------------------------------------------

--
-- Table structure for table `users_verify`
--

DROP TABLE IF EXISTS `users_verify`;
CREATE TABLE IF NOT EXISTS `users_verify` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vendors`
--

DROP TABLE IF EXISTS `vendors`;
CREATE TABLE IF NOT EXISTS `vendors` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vendors`
--

INSERT INTO `vendors` (`id`, `name`, `address`, `mobile`, `email`, `created_at`, `updated_at`) VALUES
(1, 'kundan', 'Patna', '1234567890', 'kundan@gmail.com', '2024-08-12 14:12:17', '2024-08-12 14:12:17'),
(2, 'Mohit', 'ara', '5555444433', 'dfssdf@as.fff', '2024-08-13 07:07:29', '2024-08-13 07:07:29'),
(3, 'Ramesh', 'Zilla', '8787878787', 'Romhj@gmail.com', '2024-08-13 07:09:17', '2024-08-13 07:09:17'),
(4, 'Ramakant Shah', 'Nepal', '8787878787', 'ajkshd@as.sss', '2024-08-13 07:12:53', '2024-08-13 07:12:53');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
