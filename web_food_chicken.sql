-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Dec 03, 2026 at 08:19 AM
-- Server version: 9.7.0
-- PHP Version: 8.4.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `web_food_chicken`
--

-- --------------------------------------------------------

--
-- Table structure for table `benefits`
--

CREATE TABLE `benefits` (
  `id` bigint UNSIGNED NOT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '⏱️',
  `color_class` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'bg-red-50 text-red-600',
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `order` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `benefits`
--

INSERT INTO `benefits` (`id`, `icon`, `color_class`, `title`, `description`, `is_active`, `order`, `created_at`, `updated_at`) VALUES
(1, '⏱️', 'bg-red-50 text-red-600', '25–40 phút', 'Giao nhanh nóng hổi nội thành Hà Nội', 1, 1, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(2, '🔥', 'bg-amber-50 text-amber-600', 'Làm mới mỗi ngày', 'Gà tươi chiên giòn, sốt nấu mới mỗi ngày', 1, 2, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(3, '🛵', 'bg-emerald-50 text-emerald-600', 'Freeship 3km', 'Áp dụng cho đơn từ 100k trở lên', 1, 3, '2026-09-10 00:37:43', '2026-09-10 00:37:43');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-356a192b7913b04c54574d18c28d46e6395428ab', 'i:2;', 1789026003),
('laravel-cache-356a192b7913b04c54574d18c28d46e6395428ab:timer', 'i:1789026003;', 1789026003),
('laravel-cache-5c785c036466adea360111aa28563bfd556b5fba', 'i:1;', 1788463219),
('laravel-cache-5c785c036466adea360111aa28563bfd556b5fba:timer', 'i:1788463219;', 1788463219),
('laravel-cache-site_settings_all_keyed', 'a:47:{s:9:\"site_name\";s:3:\"GAO\";s:12:\"site_tagline\";s:16:\"GÀ SỐT & CƠM\";s:14:\"location_short\";s:9:\"Hà Nội\";s:14:\"location_badge\";s:19:\"Hà Nội (3–5km)\";s:7:\"hotline\";s:12:\"0988.868.GAO\";s:16:\"top_notification\";s:70:\"Ưu đãi hôm nay: Freeship bán kính 3km cho đơn hàng từ 100k!\";s:15:\"header_cta_text\";s:11:\"Đặt món\";s:14:\"header_cta_url\";s:5:\"/menu\";s:20:\"shipping_fee_default\";s:5:\"15000\";s:18:\"freeship_threshold\";s:6:\"100000\";s:23:\"delivery_estimated_time\";s:15:\"25 – 40 phút\";s:19:\"payment_cod_enabled\";s:1:\"1\";s:20:\"payment_bank_enabled\";s:1:\"1\";s:20:\"payment_momo_enabled\";s:1:\"1\";s:9:\"bank_code\";s:2:\"MB\";s:9:\"bank_name\";s:22:\"MB Bank (Quân Đội)\";s:19:\"bank_account_number\";s:10:\"0988888888\";s:19:\"bank_account_holder\";s:18:\"GAO CHICKEN HA NOI\";s:20:\"bank_transfer_prefix\";s:5:\"HUBBY\";s:13:\"popup_enabled\";s:1:\"0\";s:11:\"popup_title\";s:38:\"🎉 Ưu Đãi Đặc Biệt Hôm Nay!\";s:17:\"popup_description\";s:130:\"Tặng ngay 01 hũ sốt đặc trưng hoặc Freeship 3km cho đơn hàng từ 100k hôm nay. Đặt ngay để nhận ưu đãi!\";s:14:\"popup_cta_text\";s:32:\"Xem Thực Đơn Đặt Ngay →\";s:13:\"popup_cta_url\";s:5:\"/menu\";s:18:\"popup_banner_image\";s:0:\"\";s:18:\"footer_description\";s:178:\"Thương hiệu Gà Sốt & Cơm chuẩn vị tại Hà Nội. Gà giòn rụm, đẫm sốt đậm đà, phục vụ nóng hổi tận tay khách hàng trong bán kính 3–5km.\";s:13:\"store_address\";s:91:\"Hà Nội: Đống Đa, Cầu Giấy, Hoàn Kiếm, Hai Bà Trưng, Ba Đình, Thanh Xuân.\";s:13:\"opening_hours\";s:47:\"Giờ nhận đơn: 09:30 – 22:00 hàng ngày\";s:15:\"social_facebook\";s:20:\"https://facebook.com\";s:16:\"social_instagram\";s:21:\"https://instagram.com\";s:13:\"social_tiktok\";s:18:\"https://tiktok.com\";s:9:\"copyright\";s:62:\"© 2026 GAO - Gà Sốt & Cơm Hà Nội. All rights reserved.\";s:13:\"footer_slogan\";s:52:\"Thực đơn gà sốt đậm vị chuẩn Hà Nội\";s:12:\"contact_zalo\";s:10:\"0973797151\";s:16:\"contact_zalo_url\";s:26:\"https://zalo.me/0973797151\";s:21:\"contact_messenger_url\";s:24:\"https://m.me/luuhoang.it\";s:20:\"contact_facebook_url\";s:32:\"https://facebook.com/luuhoang.it\";s:10:\"meta_title\";s:62:\"GAO - Gà Sốt & Cơm Hà Nội | Gà Giòn Sốt Đậm Vị\";s:16:\"meta_description\";s:175:\"Thương hiệu Gà Sốt & Cơm Hà Nội chuyên các món gà rán giòn rụm kết hợp cùng 4 vị sốt độc quyền chuẩn vị Hà Nội. Giao nhanh 25-40 phút.\";s:13:\"meta_keywords\";s:59:\"gà sốt, gà rán hà nội, cơm gà sốt, gao gà rán\";s:8:\"og_image\";s:0:\"\";s:11:\"favicon_url\";s:0:\"\";s:19:\"google_analytics_id\";s:0:\"\";s:17:\"facebook_pixel_id\";s:0:\"\";s:18:\"telegram_bot_token\";s:0:\"\";s:16:\"telegram_chat_id\";s:0:\"\";s:30:\"telegram_notifications_enabled\";s:1:\"1\";}', 2104385893);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order` int NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `icon`, `order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Cơm Gà', 'rice', '🍚', 1, 1, '2026-09-03 12:18:25', '2026-09-03 12:18:25'),
(2, 'Gà', 'chicken', '🍗', 2, 1, '2026-09-03 12:18:25', '2026-09-03 12:18:25'),
(3, 'Combo', 'combo', '🍱', 3, 1, '2026-09-03 12:18:25', '2026-09-03 12:18:25'),
(4, 'Ăn Kèm', 'side', '🍟', 4, 1, '2026-09-03 12:18:25', '2026-09-03 12:18:25'),
(5, 'Đồ Uống', 'drink', '🥤', 5, 1, '2026-09-03 12:18:25', '2026-09-03 12:18:25');

-- --------------------------------------------------------

--
-- Table structure for table `combos`
--

CREATE TABLE `combos` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subtag` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `price` decimal(12,0) NOT NULL DEFAULT '0',
  `original_price` decimal(12,0) DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tag` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rating` decimal(2,1) NOT NULL DEFAULT '5.0',
  `review_count` int NOT NULL DEFAULT '0',
  `is_hot` tinyint(1) NOT NULL DEFAULT '1',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `order` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `combos`
--

INSERT INTO `combos` (`id`, `name`, `slug`, `subtag`, `description`, `price`, `original_price`, `image`, `tag`, `rating`, `review_count`, `is_hot`, `is_active`, `order`, `created_at`, `updated_at`) VALUES
(1, 'Combo 1 Người', 'combo-1-nguoi', '🍱 Dành cho 1 người', '1 Cơm gà sốt tuỳ chọn + 1 Nước ngọt có gas.', 69000, 79000, 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=700&q=80', 'TIẾT KIỆM', 4.9, 150, 1, 1, 1, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(2, 'Combo 2 Người', 'combo-2-nguoi', '🍱 Ăn no gà — 2 người', '2 Cơm gà sốt tuỳ chọn + 2 Nước ngọt + 1 Khoai tây lắc.', 99000, 149000, 'https://images.unsplash.com/photo-1512058564366-18510be2db19?auto=format&fit=crop&w=700&q=80', 'BEST SELLER', 5.0, 280, 1, 1, 2, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(3, 'Combo Nhóm (3-4 Người)', 'combo-nhom-3-4-nguoi', '🍱 Party ngập tràn — 3-4 người', '1 Mẹt gà sốt 8 miếng (tuỳ chọn vị) + 1 Gà popcorn + 1 Khoai chiên + 3 Nước ngọt.', 149000, 262000, 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=700&q=80', 'TIẾT KIỆM', 4.9, 190, 1, 1, 3, '2026-09-10 00:37:43', '2026-09-10 00:37:43');

-- --------------------------------------------------------

--
-- Table structure for table `combo_items`
--

CREATE TABLE `combo_items` (
  `id` bigint UNSIGNED NOT NULL,
  `combo_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED DEFAULT NULL,
  `item_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `combo_items`
--

INSERT INTO `combo_items` (`id`, `combo_id`, `product_id`, `item_name`, `quantity`, `note`, `order`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Cơm Gà Sốt (Tuỳ chọn vị)', 1, NULL, 1, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(2, 1, 16, 'Nước ngọt có gas', 1, NULL, 2, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(3, 2, 1, '2 Cơm Gà Sốt (Tuỳ chọn vị)', 2, NULL, 1, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(4, 2, 16, '2 Nước ngọt có gas', 2, NULL, 2, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(5, 2, 14, '1 Khoai tây lắc phô mai', 1, NULL, 3, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(6, 3, 1, '1 Mẹt Gà Sốt 8 Miếng (Tuỳ chọn vị)', 1, NULL, 1, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(7, 3, 12, '1 Gà Popcorn lắc giòn', 1, NULL, 2, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(8, 3, 14, '1 Khoai tây chiên giòn', 1, NULL, 3, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(9, 3, 16, '3 Nước ngọt có gas', 3, NULL, 4, '2026-09-10 00:37:43', '2026-09-10 00:37:43');

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` bigint UNSIGNED NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'fixed',
  `value` decimal(12,0) NOT NULL,
  `min_order_amount` decimal(12,0) NOT NULL DEFAULT '0',
  `max_discount` decimal(12,0) DEFAULT NULL,
  `usage_limit` int DEFAULT NULL,
  `used_count` int NOT NULL DEFAULT '0',
  `expires_at` timestamp NULL DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `coupons`
--

INSERT INTO `coupons` (`id`, `code`, `name`, `type`, `value`, `min_order_amount`, `max_discount`, `usage_limit`, `used_count`, `expires_at`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'GAO15K', 'Ưu đãi bạn mới giảm 15.000đ', 'fixed', 15000, 80000, NULL, 1000, 12, '2026-12-10 00:37:44', 1, '2026-09-03 12:18:26', '2026-09-10 00:38:52'),
(2, 'FREESHIP50', 'Giảm 10% tối đa 30k đơn từ 120k', 'percent', 10, 120000, 30000, 500, 45, '2026-11-10 00:37:44', 1, '2026-09-03 12:18:26', '2026-09-10 00:38:53');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `heroes`
--

CREATE TABLE `heroes` (
  `id` bigint UNSIGNED NOT NULL,
  `badge` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '✦ GÀ CHIÊN + SỐT ĐẬM VỊ',
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'GÀ GIÒN.',
  `title_highlight` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'SỐT ĐẬM.',
  `subtitle` text COLLATE utf8mb4_unicode_ci,
  `cta_primary_text` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 0xF09F8D9720C490E1BAB654204DC3934E204E474159,
  `cta_primary_url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '/menu',
  `cta_secondary_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 0xF09F94A52058454D20342056E1BB8A2053E1BB9054,
  `cta_secondary_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '/menu',
  `delivery_time` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'Giao 25–40p',
  `hot_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'Luôn nóng giòn',
  `rating` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'Đánh giá 4.9/5',
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` decimal(12,0) NOT NULL DEFAULT '49000',
  `floating_badge` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 0xF09F94A5204DC3934E204DE1BB9A49205241204DE1BAAE5420E280A220C490E1BAB654204E474159,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `order` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `heroes`
--

INSERT INTO `heroes` (`id`, `badge`, `title`, `title_highlight`, `subtitle`, `cta_primary_text`, `cta_primary_url`, `cta_secondary_text`, `cta_secondary_url`, `delivery_time`, `hot_status`, `rating`, `image`, `price`, `floating_badge`, `is_active`, `order`, `created_at`, `updated_at`) VALUES
(1, '✦ GÀ CHIÊN + SỐT ĐẬM VỊ', 'GÀ GIÒN.', 'SỐT ĐẬM.', 'Gà nóng giòn, phủ sốt nguyên bản. Giao tận nơi tại Hà Nội trong 25–40 phút.', '🍗 ĐẶT MÓN NGAY', '/menu', '🔥 XEM 4 VỊ SỐT', '/menu', 'Giao 25–40p', 'Luôn nóng giòn', 'Đánh giá 4.9/5', 'https://images.unsplash.com/photo-1626645738196-c2a7c87a8f58?auto=format&fit=crop&w=1000&q=85', 49000, '🔥 MÓN MỚI RA MẮT • ĐẶT NGAY', 1, 1, '2026-09-10 00:37:43', '2026-09-10 00:37:43');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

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
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_08_23_000001_create_categories_table', 1),
(5, '2026_08_23_000002_create_sauces_table', 1),
(6, '2026_08_23_000003_create_spice_levels_table', 1),
(7, '2026_08_23_000004_create_toppings_table', 1),
(8, '2026_08_23_000005_create_products_table', 1),
(9, '2026_08_23_000006_create_orders_table', 1),
(10, '2026_08_23_000007_create_order_items_table', 1),
(11, '2026_08_23_000008_add_sauce_selection_and_product_sauces_table', 1),
(12, '2026_08_23_000009_create_combos_and_combo_items_tables', 1),
(13, '2026_08_23_000010_create_heroes_table', 1),
(14, '2026_08_23_000011_create_benefits_table', 1),
(15, '2026_08_23_000012_create_testimonials_table', 1),
(16, '2026_08_23_000013_create_site_settings_table', 1),
(17, '2026_08_24_000001_create_coupons_table', 1),
(18, '2026_09_07_030034_add_cancellation_reason_to_orders_table', 2),
(19, '2026_09_10_000001_add_is_upsell_to_products_table', 3);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint UNSIGNED NOT NULL,
  `order_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `district` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `driver_note` text COLLATE utf8mb4_unicode_ci,
  `payment_method` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'cod',
  `payment_status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `order_status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `cancellation_reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subtotal` decimal(12,0) NOT NULL DEFAULT '0',
  `shipping_fee` decimal(12,0) NOT NULL DEFAULT '0',
  `discount` decimal(12,0) NOT NULL DEFAULT '0',
  `total_amount` decimal(12,0) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `order_code`, `customer_name`, `customer_phone`, `district`, `address`, `driver_note`, `payment_method`, `payment_status`, `order_status`, `cancellation_reason`, `subtotal`, `shipping_fee`, `discount`, `total_amount`, `created_at`, `updated_at`) VALUES
(1, 'GAO-902B18', 'Bùi Phương Linh', '0923456789', 'Thủ Đức', 'Khu đô thị Sala, Mai Chí Thọ', 'Để ở bàn lễ tân, khách tự xuống lấy', 'cod', 'paid', 'completed', NULL, 172000, 15000, 0, 187000, '2026-09-10 00:34:45', '2026-09-10 00:50:02'),
(2, 'GAO-909BBC', 'Trịnh Công Sơn', '0981122334', 'Ba Đình', '15 Kim Mã, Ba Đình', 'Giao hàng tận phòng, phòng 402', 'momo', 'paid', 'completed', NULL, 216000, 15000, 0, 231000, '2026-09-10 00:19:45', '2026-09-10 00:50:01'),
(3, 'GAO-91025A', 'Phạm Minh Tuấn', '0934567890', 'Cầu Giấy', 'Số 5 ngõ 165 Cầu Giấy', NULL, 'vnpay', 'paid', 'completed', NULL, 134000, 15000, 0, 149000, '2026-09-10 00:09:45', '2026-09-10 00:50:00'),
(4, 'GAO-91516F', 'Nguyễn Văn Nam', '0901234567', 'Quận 1', 'Số 12 Lê Lợi, Bến Nghé', 'Giao cẩn thận tránh làm tràn nước ngọt', 'cod', 'paid', 'completed', NULL, 61000, 0, 0, 61000, '2026-09-10 00:02:45', '2026-09-10 00:49:58'),
(5, 'GAO-918926', 'Hoàng Thu Thảo', '0978901234', 'Đống Đa', '45 Chùa Bộc, Quang Trung', NULL, 'bank_transfer', 'paid', 'completed', NULL, 120000, 0, 0, 120000, '2026-09-09 23:55:45', '2026-09-10 00:50:11'),
(6, 'GAO-91E79C', 'Phạm Minh Tuấn', '0934567890', 'Cầu Giấy', 'Số 5 ngõ 165 Cầu Giấy', 'Bấm chuông tầng 2', 'cod', 'paid', 'completed', NULL, 158000, 15000, 0, 173000, '2026-09-09 23:47:45', '2026-09-10 00:50:07'),
(7, 'GAO-922651', 'Lý Gia Hân', '0908889999', 'Phú Nhuận', '54 Phan Xích Long, P.2', NULL, 'cod', 'paid', 'completed', NULL, 102000, 15000, 0, 117000, '2026-09-09 23:32:45', '2026-09-10 00:50:05'),
(8, 'GAO-928DDF', 'Ngô Bảo Trâm', '0933445566', 'Thanh Xuân', '204 Nguyễn Trãi', NULL, 'zalopay', 'paid', 'completed', NULL, 146000, 0, 15000, 131000, '2026-09-09 23:17:45', '2026-09-10 00:50:04'),
(9, 'GAO-92E33C', 'Đặng Quốc Hưng', '0965432109', 'Quận 7', 'Chung cư Sunrise City, 27 Nguyễn Hữu Thọ', 'Giao cẩn thận tránh làm tràn nước ngọt', 'cod', 'paid', 'completed', NULL, 191000, 15000, 0, 206000, '2026-09-10 01:30:00', '2026-09-10 00:37:45'),
(10, 'GAO-93470E', 'Đặng Quốc Hưng', '0965432109', 'Quận 7', 'Chung cư Sunrise City, 27 Nguyễn Hữu Thọ', 'Để ở bàn lễ tân, khách tự xuống lấy', 'momo', 'paid', 'completed', NULL, 274000, 15000, 0, 289000, '2026-09-10 03:15:00', '2026-09-10 00:37:45'),
(11, 'GAO-93A362', 'Nguyễn Văn Nam', '0901234567', 'Quận 1', 'Số 12 Lê Lợi, Bến Nghé', 'Giao hàng tận phòng, phòng 402', 'vnpay', 'paid', 'completed', NULL, 341000, 15000, 15000, 341000, '2026-09-10 04:45:00', '2026-09-10 00:37:45'),
(12, 'GAO-94025F', 'Bùi Phương Linh', '0923456789', 'Thủ Đức', 'Khu đô thị Sala, Mai Chí Thọ', 'Để ở bàn lễ tân, khách tự xuống lấy', 'cod', 'paid', 'completed', NULL, 90000, 15000, 15000, 90000, '2026-09-10 05:20:00', '2026-09-10 00:37:45'),
(13, 'GAO-9448FB', 'Nguyễn Văn Nam', '0901234567', 'Quận 1', 'Số 12 Lê Lợi, Bến Nghé', NULL, 'bank_transfer', 'paid', 'completed', NULL, 109000, 15000, 15000, 109000, '2026-09-10 05:50:00', '2026-09-10 00:37:45'),
(14, 'GAO-949879', 'Hoàng Thu Thảo', '0978901234', 'Đống Đa', '45 Chùa Bộc, Quang Trung', 'Giao hàng tận phòng, phòng 402', 'cod', 'failed', 'cancelled', 'Khách đổi ý muốn đặt combo khác cho nhóm bạn', 180000, 15000, 0, 195000, '2026-09-10 02:10:00', '2026-09-10 00:37:45'),
(15, 'GAO-94D8BB', 'Đỗ Hữu Nghĩa', '0911223344', 'Hai Bà Trưng', '102 Bạch Mai', 'Bấm chuông tầng 2', 'cod', 'paid', 'completed', NULL, 136000, 15000, 15000, 136000, '2026-09-09 01:32:45', '2026-09-10 00:37:45'),
(16, 'GAO-9507F7', 'Trần Thị Mai', '0987654321', 'Bình Thạnh', '120/45 Phan Văn Trị, P.12', 'Giao cẩn thận tránh làm tràn nước ngọt', 'momo', 'failed', 'cancelled', 'Quán hết nguyên liệu gà không xương', 134000, 15000, 0, 149000, '2026-09-09 02:48:45', '2026-09-10 00:37:45'),
(17, 'GAO-956731', 'Bùi Phương Linh', '0923456789', 'Thủ Đức', 'Khu đô thị Sala, Mai Chí Thọ', 'Để ở bàn lễ tân, khách tự xuống lấy', 'momo', 'paid', 'completed', NULL, 49000, 15000, 15000, 49000, '2026-09-09 04:50:45', '2026-09-10 00:37:45'),
(18, 'GAO-959C54', 'Lý Gia Hân', '0908889999', 'Phú Nhuận', '54 Phan Xích Long, P.2', 'Bấm chuông tầng 2', 'cod', 'paid', 'completed', NULL, 224000, 0, 0, 224000, '2026-09-09 05:10:45', '2026-09-10 00:37:45'),
(19, 'GAO-95FA4E', 'Bùi Phương Linh', '0923456789', 'Thủ Đức', 'Khu đô thị Sala, Mai Chí Thọ', 'Bấm chuông tầng 2', 'zalopay', 'paid', 'completed', NULL, 52000, 15000, 15000, 52000, '2026-09-09 06:47:45', '2026-09-10 00:37:45'),
(20, 'GAO-965273', 'Bùi Phương Linh', '0923456789', 'Thủ Đức', 'Khu đô thị Sala, Mai Chí Thọ', NULL, 'zalopay', 'paid', 'completed', NULL, 157000, 15000, 0, 172000, '2026-09-09 10:28:45', '2026-09-10 00:37:45'),
(21, 'GAO-96998E', 'Đỗ Hữu Nghĩa', '0911223344', 'Hai Bà Trưng', '102 Bạch Mai', NULL, 'zalopay', 'paid', 'completed', NULL, 327000, 15000, 0, 342000, '2026-09-09 11:23:45', '2026-09-10 00:37:45'),
(22, 'GAO-9700DF', 'Trần Thị Mai', '0987654321', 'Bình Thạnh', '120/45 Phan Văn Trị, P.12', 'Gửi bảo vệ sảnh B giúp em', 'bank_transfer', 'paid', 'completed', NULL, 175000, 0, 0, 175000, '2026-09-09 12:46:45', '2026-09-10 00:37:45'),
(23, 'GAO-976B40', 'Trần Thị Mai', '0987654321', 'Bình Thạnh', '120/45 Phan Văn Trị, P.12', NULL, 'bank_transfer', 'paid', 'completed', NULL, 212000, 0, 15000, 197000, '2026-09-08 10:22:45', '2026-09-10 00:37:45'),
(24, 'GAO-97B488', 'Đặng Quốc Hưng', '0965432109', 'Quận 7', 'Chung cư Sunrise City, 27 Nguyễn Hữu Thọ', NULL, 'vnpay', 'paid', 'completed', NULL, 35000, 15000, 15000, 35000, '2026-09-08 07:58:45', '2026-09-10 00:37:45'),
(25, 'GAO-97E1E2', 'Đặng Quốc Hưng', '0965432109', 'Quận 7', 'Chung cư Sunrise City, 27 Nguyễn Hữu Thọ', 'Giao cẩn thận tránh làm tràn nước ngọt', 'cod', 'paid', 'completed', NULL, 99000, 15000, 15000, 99000, '2026-09-08 09:34:45', '2026-09-10 00:37:45'),
(26, 'GAO-981191', 'Lê Hoàng Phúc', '0912345678', 'Quận 3', '88 Nguyễn Thị Minh Khai, P.6', NULL, 'bank_transfer', 'paid', 'completed', NULL, 279000, 0, 0, 279000, '2026-09-08 04:41:45', '2026-09-10 00:37:45'),
(27, 'GAO-988641', 'Lê Hoàng Phúc', '0912345678', 'Quận 3', '88 Nguyễn Thị Minh Khai, P.6', 'Giao cẩn thận tránh làm tràn nước ngọt', 'bank_transfer', 'paid', 'completed', NULL, 28000, 0, 0, 28000, '2026-09-07 07:24:45', '2026-09-10 00:37:45'),
(28, 'GAO-98C530', 'Lê Hoàng Phúc', '0912345678', 'Quận 3', '88 Nguyễn Thị Minh Khai, P.6', 'Gửi bảo vệ sảnh B giúp em', 'momo', 'paid', 'completed', NULL, 109000, 0, 0, 109000, '2026-09-07 12:21:45', '2026-09-10 00:37:45'),
(29, 'GAO-99017B', 'Trịnh Công Sơn', '0981122334', 'Ba Đình', '15 Kim Mã, Ba Đình', 'Giao trước sảnh toà nhà, gọi trước khi đến 5 phút', 'zalopay', 'paid', 'completed', NULL, 144000, 0, 15000, 129000, '2026-09-06 13:46:45', '2026-09-10 00:37:45'),
(30, 'GAO-9943B0', 'Hoàng Thu Thảo', '0978901234', 'Đống Đa', '45 Chùa Bộc, Quang Trung', 'Giao hàng tận phòng, phòng 402', 'cod', 'paid', 'completed', NULL, 232000, 0, 15000, 217000, '2026-09-06 11:18:45', '2026-09-10 00:37:45'),
(31, 'GAO-99AFE0', 'Trịnh Công Sơn', '0981122334', 'Ba Đình', '15 Kim Mã, Ba Đình', 'Giao cẩn thận tránh làm tràn nước ngọt', 'vnpay', 'paid', 'completed', NULL, 49000, 15000, 15000, 49000, '2026-09-06 09:01:45', '2026-09-10 00:37:45'),
(32, 'GAO-99DE81', 'Nguyễn Văn Nam', '0901234567', 'Quận 1', 'Số 12 Lê Lợi, Bến Nghé', 'Giao hàng tận phòng, phòng 402', 'vnpay', 'paid', 'completed', NULL, 335000, 15000, 0, 350000, '2026-09-06 03:43:45', '2026-09-10 00:37:45'),
(33, 'GAO-9A3415', 'Phạm Minh Tuấn', '0934567890', 'Cầu Giấy', 'Số 5 ngõ 165 Cầu Giấy', 'Bấm chuông tầng 2', 'cod', 'failed', 'cancelled', 'Khách hàng đặt nhầm địa chỉ giao hàng', 88000, 15000, 15000, 88000, '2026-09-06 06:56:45', '2026-09-10 00:37:45'),
(34, 'GAO-9A7C99', 'Ngô Bảo Trâm', '0933445566', 'Thanh Xuân', '204 Nguyễn Trãi', 'Bấm chuông tầng 2', 'momo', 'paid', 'completed', NULL, 171000, 15000, 0, 186000, '2026-09-06 02:16:45', '2026-09-10 00:37:45'),
(35, 'GAO-9AE61F', 'Vũ Hải Đăng', '0945678901', 'Tân Bình', '36 Phổ Quang, Phường 2', 'Giao cẩn thận tránh làm tràn nước ngọt', 'vnpay', 'paid', 'completed', NULL, 37000, 15000, 15000, 37000, '2026-09-06 09:35:45', '2026-09-10 00:37:45'),
(36, 'GAO-9B1F94', 'Đặng Quốc Hưng', '0965432109', 'Quận 7', 'Chung cư Sunrise City, 27 Nguyễn Hữu Thọ', 'Để ở bàn lễ tân, khách tự xuống lấy', 'vnpay', 'paid', 'completed', NULL, 187000, 15000, 0, 202000, '2026-09-05 10:20:45', '2026-09-10 00:37:45'),
(37, 'GAO-9B641A', 'Ngô Bảo Trâm', '0933445566', 'Thanh Xuân', '204 Nguyễn Trãi', NULL, 'cod', 'paid', 'completed', NULL, 20000, 15000, 0, 35000, '2026-09-05 14:40:45', '2026-09-10 00:37:45'),
(38, 'GAO-9B9A8D', 'Lý Gia Hân', '0908889999', 'Phú Nhuận', '54 Phan Xích Long, P.2', 'Để ở bàn lễ tân, khách tự xuống lấy', 'momo', 'paid', 'completed', NULL, 30000, 15000, 15000, 30000, '2026-09-05 14:17:45', '2026-09-10 00:37:45'),
(39, 'GAO-9BD325', 'Vũ Hải Đăng', '0945678901', 'Tân Bình', '36 Phổ Quang, Phường 2', 'Giao cẩn thận tránh làm tràn nước ngọt', 'momo', 'paid', 'completed', NULL, 340000, 0, 0, 340000, '2026-09-05 12:11:45', '2026-09-10 00:37:45'),
(40, 'GAO-9C27F8', 'Lý Gia Hân', '0908889999', 'Phú Nhuận', '54 Phan Xích Long, P.2', 'Để ở bàn lễ tân, khách tự xuống lấy', 'bank_transfer', 'paid', 'completed', NULL, 122000, 0, 15000, 107000, '2026-09-05 05:04:45', '2026-09-10 00:37:45'),
(41, 'GAO-9C69B0', 'Nguyễn Văn Nam', '0901234567', 'Quận 1', 'Số 12 Lê Lợi, Bến Nghé', 'Giao hàng tận phòng, phòng 402', 'bank_transfer', 'paid', 'completed', NULL, 198000, 15000, 0, 213000, '2026-09-04 14:43:45', '2026-09-10 00:37:45'),
(42, 'GAO-9C913B', 'Lê Hoàng Phúc', '0912345678', 'Quận 3', '88 Nguyễn Thị Minh Khai, P.6', 'Bấm chuông tầng 2', 'bank_transfer', 'paid', 'completed', NULL, 131000, 15000, 0, 146000, '2026-09-04 02:52:45', '2026-09-10 00:37:45'),
(43, 'GAO-9CDDAF', 'Ngô Bảo Trâm', '0933445566', 'Thanh Xuân', '204 Nguyễn Trãi', 'Để ở bàn lễ tân, khách tự xuống lấy', 'momo', 'paid', 'completed', NULL, 113000, 15000, 0, 128000, '2026-09-03 04:44:45', '2026-09-10 00:37:45'),
(44, 'GAO-9D226D', 'Trần Thị Mai', '0987654321', 'Bình Thạnh', '120/45 Phan Văn Trị, P.12', 'Giao cẩn thận tránh làm tràn nước ngọt', 'bank_transfer', 'paid', 'completed', NULL, 343000, 15000, 0, 358000, '2026-09-03 05:27:45', '2026-09-10 00:37:45'),
(45, 'GAO-9D69FA', 'Bùi Phương Linh', '0923456789', 'Thủ Đức', 'Khu đô thị Sala, Mai Chí Thọ', 'Giao trước sảnh toà nhà, gọi trước khi đến 5 phút', 'bank_transfer', 'paid', 'completed', NULL, 179000, 15000, 0, 194000, '2026-09-03 11:53:45', '2026-09-10 00:37:45'),
(46, 'GAO-9D9F35', 'Đặng Quốc Hưng', '0965432109', 'Quận 7', 'Chung cư Sunrise City, 27 Nguyễn Hữu Thọ', NULL, 'vnpay', 'paid', 'completed', NULL, 12000, 0, 0, 12000, '2026-09-02 05:58:45', '2026-09-10 00:37:45'),
(47, 'GAO-9DCBA1', 'Trịnh Công Sơn', '0981122334', 'Ba Đình', '15 Kim Mã, Ba Đình', 'Để ở bàn lễ tân, khách tự xuống lấy', 'momo', 'paid', 'completed', NULL, 57000, 15000, 15000, 57000, '2026-09-02 08:50:45', '2026-09-10 00:37:45'),
(48, 'GAO-9DF313', 'Đỗ Hữu Nghĩa', '0911223344', 'Hai Bà Trưng', '102 Bạch Mai', NULL, 'zalopay', 'paid', 'completed', NULL, 125000, 15000, 0, 140000, '2026-09-01 11:04:45', '2026-09-10 00:37:45'),
(49, 'GAO-9E2513', 'Trịnh Công Sơn', '0981122334', 'Ba Đình', '15 Kim Mã, Ba Đình', 'Giao trước sảnh toà nhà, gọi trước khi đến 5 phút', 'cod', 'paid', 'completed', NULL, 90000, 15000, 0, 105000, '2026-09-01 13:11:45', '2026-09-10 00:37:45'),
(50, 'GAO-9E4BBA', 'Ngô Bảo Trâm', '0933445566', 'Thanh Xuân', '204 Nguyễn Trãi', 'Để ở bàn lễ tân, khách tự xuống lấy', 'vnpay', 'paid', 'completed', NULL, 220000, 15000, 0, 235000, '2026-09-01 04:30:45', '2026-09-10 00:37:45'),
(51, 'GAO-9E8ECE', 'Đặng Quốc Hưng', '0965432109', 'Quận 7', 'Chung cư Sunrise City, 27 Nguyễn Hữu Thọ', 'Để ở bàn lễ tân, khách tự xuống lấy', 'bank_transfer', 'paid', 'completed', NULL, 196000, 0, 0, 196000, '2026-09-01 01:01:45', '2026-09-10 00:37:45'),
(52, 'GAO-9ECA79', 'Đỗ Hữu Nghĩa', '0911223344', 'Hai Bà Trưng', '102 Bạch Mai', 'Giao trước sảnh toà nhà, gọi trước khi đến 5 phút', 'vnpay', 'paid', 'completed', NULL, 264000, 15000, 0, 279000, '2026-08-31 07:33:45', '2026-09-10 00:37:45'),
(53, 'GAO-9EFBE0', 'Hoàng Thu Thảo', '0978901234', 'Đống Đa', '45 Chùa Bộc, Quang Trung', 'Bấm chuông tầng 2', 'momo', 'paid', 'completed', NULL, 122000, 0, 0, 122000, '2026-08-31 10:41:45', '2026-09-10 00:37:45'),
(54, 'GAO-9F3DD7', 'Bùi Phương Linh', '0923456789', 'Thủ Đức', 'Khu đô thị Sala, Mai Chí Thọ', 'Gửi bảo vệ sảnh B giúp em', 'momo', 'paid', 'completed', NULL, 74000, 15000, 0, 89000, '2026-08-31 04:58:45', '2026-09-10 00:37:46'),
(55, 'GAO-A03A67', 'Bùi Phương Linh', '0923456789', 'Thủ Đức', 'Khu đô thị Sala, Mai Chí Thọ', NULL, 'momo', 'paid', 'completed', NULL, 396000, 15000, 0, 411000, '2026-08-31 04:52:45', '2026-09-10 00:37:46'),
(56, 'GAO-A099EF', 'Lý Gia Hân', '0908889999', 'Phú Nhuận', '54 Phan Xích Long, P.2', NULL, 'zalopay', 'paid', 'completed', NULL, 40000, 0, 0, 40000, '2026-08-30 06:48:45', '2026-09-10 00:37:46'),
(57, 'GAO-A0CD5E', 'Lê Hoàng Phúc', '0912345678', 'Quận 3', '88 Nguyễn Thị Minh Khai, P.6', 'Bấm chuông tầng 2', 'zalopay', 'paid', 'completed', NULL, 353000, 15000, 15000, 353000, '2026-08-30 07:49:45', '2026-09-10 00:37:46'),
(58, 'GAO-A11D98', 'Trần Thị Mai', '0987654321', 'Bình Thạnh', '120/45 Phan Văn Trị, P.12', 'Bấm chuông tầng 2', 'bank_transfer', 'failed', 'cancelled', 'Khách hàng đặt nhầm địa chỉ giao hàng', 338000, 0, 0, 338000, '2026-08-30 07:59:45', '2026-09-10 00:37:46'),
(59, 'GAO-A17677', 'Lê Hoàng Phúc', '0912345678', 'Quận 3', '88 Nguyễn Thị Minh Khai, P.6', 'Bấm chuông tầng 2', 'cod', 'paid', 'completed', NULL, 282000, 0, 0, 282000, '2026-08-30 01:15:45', '2026-09-10 00:37:46'),
(60, 'GAO-A1DC66', 'Đỗ Hữu Nghĩa', '0911223344', 'Hai Bà Trưng', '102 Bạch Mai', 'Giao cẩn thận tránh làm tràn nước ngọt', 'momo', 'paid', 'completed', NULL, 160000, 0, 15000, 145000, '2026-08-29 14:23:45', '2026-09-10 00:37:46'),
(61, 'GAO-A24EAF', 'Đỗ Hữu Nghĩa', '0911223344', 'Hai Bà Trưng', '102 Bạch Mai', 'Giao trước sảnh toà nhà, gọi trước khi đến 5 phút', 'cod', 'paid', 'completed', NULL, 120000, 15000, 0, 135000, '2026-08-29 05:47:45', '2026-09-10 00:37:46'),
(62, 'GAO-A29F08', 'Nguyễn Văn Nam', '0901234567', 'Quận 1', 'Số 12 Lê Lợi, Bến Nghé', 'Giao hàng tận phòng, phòng 402', 'bank_transfer', 'failed', 'cancelled', 'Khách hàng đặt nhầm địa chỉ giao hàng', 90000, 15000, 15000, 90000, '2026-08-29 04:47:45', '2026-09-10 00:37:46'),
(63, 'GAO-A2D473', 'Trần Thị Mai', '0987654321', 'Bình Thạnh', '120/45 Phan Văn Trị, P.12', 'Để ở bàn lễ tân, khách tự xuống lấy', 'cod', 'paid', 'completed', NULL, 262000, 0, 0, 262000, '2026-08-29 12:17:45', '2026-09-10 00:37:46'),
(64, 'GAO-A3178F', 'Lê Hoàng Phúc', '0912345678', 'Quận 3', '88 Nguyễn Thị Minh Khai, P.6', 'Giao trước sảnh toà nhà, gọi trước khi đến 5 phút', 'cod', 'paid', 'completed', NULL, 24000, 0, 15000, 9000, '2026-08-29 10:02:45', '2026-09-10 00:37:46'),
(65, 'GAO-A3464D', 'Vũ Hải Đăng', '0945678901', 'Tân Bình', '36 Phổ Quang, Phường 2', NULL, 'zalopay', 'paid', 'completed', NULL, 28000, 15000, 15000, 28000, '2026-08-29 02:34:45', '2026-09-10 00:37:46'),
(66, 'GAO-A37DAA', 'Lý Gia Hân', '0908889999', 'Phú Nhuận', '54 Phan Xích Long, P.2', 'Để ở bàn lễ tân, khách tự xuống lấy', 'zalopay', 'failed', 'cancelled', 'Khách hàng đặt nhầm địa chỉ giao hàng', 194000, 15000, 15000, 194000, '2026-08-28 12:00:45', '2026-09-10 00:37:46'),
(67, 'GAO-A3BE8B', 'Lý Gia Hân', '0908889999', 'Phú Nhuận', '54 Phan Xích Long, P.2', 'Gửi bảo vệ sảnh B giúp em', 'bank_transfer', 'paid', 'completed', NULL, 137000, 15000, 15000, 137000, '2026-08-28 02:14:45', '2026-09-10 00:37:46'),
(68, 'GAO-A40580', 'Đỗ Hữu Nghĩa', '0911223344', 'Hai Bà Trưng', '102 Bạch Mai', 'Giao cẩn thận tránh làm tràn nước ngọt', 'vnpay', 'paid', 'completed', NULL, 194000, 0, 0, 194000, '2026-08-28 05:57:45', '2026-09-10 00:37:46'),
(69, 'GAO-A456C6', 'Bùi Phương Linh', '0923456789', 'Thủ Đức', 'Khu đô thị Sala, Mai Chí Thọ', 'Giao trước sảnh toà nhà, gọi trước khi đến 5 phút', 'bank_transfer', 'paid', 'completed', NULL, 99000, 15000, 15000, 99000, '2026-08-28 01:38:45', '2026-09-10 00:37:46'),
(70, 'GAO-A47F7A', 'Đỗ Hữu Nghĩa', '0911223344', 'Hai Bà Trưng', '102 Bạch Mai', 'Để ở bàn lễ tân, khách tự xuống lấy', 'bank_transfer', 'paid', 'completed', NULL, 34000, 15000, 15000, 34000, '2026-08-27 13:06:45', '2026-09-10 00:37:46'),
(71, 'GAO-A4B014', 'Vũ Hải Đăng', '0945678901', 'Tân Bình', '36 Phổ Quang, Phường 2', 'Gửi bảo vệ sảnh B giúp em', 'vnpay', 'paid', 'completed', NULL, 197000, 15000, 15000, 197000, '2026-08-27 11:21:45', '2026-09-10 00:37:46'),
(72, 'GAO-A4EF6D', 'Lý Gia Hân', '0908889999', 'Phú Nhuận', '54 Phan Xích Long, P.2', 'Giao cẩn thận tránh làm tràn nước ngọt', 'zalopay', 'paid', 'completed', NULL, 86000, 15000, 0, 101000, '2026-08-26 02:56:45', '2026-09-10 00:37:46'),
(73, 'GAO-A52BFB', 'Trịnh Công Sơn', '0981122334', 'Ba Đình', '15 Kim Mã, Ba Đình', 'Bấm chuông tầng 2', 'bank_transfer', 'paid', 'completed', NULL, 189000, 15000, 0, 204000, '2026-08-26 08:54:45', '2026-09-10 00:37:46'),
(74, 'GAO-A58569', 'Lý Gia Hân', '0908889999', 'Phú Nhuận', '54 Phan Xích Long, P.2', NULL, 'bank_transfer', 'paid', 'completed', NULL, 74000, 15000, 0, 89000, '2026-08-26 14:32:45', '2026-09-10 00:37:46'),
(75, 'GAO-A5BAF0', 'Trịnh Công Sơn', '0981122334', 'Ba Đình', '15 Kim Mã, Ba Đình', NULL, 'cod', 'paid', 'completed', NULL, 33000, 15000, 0, 48000, '2026-08-26 11:38:45', '2026-09-10 00:37:46'),
(76, 'GAO-A5E8A0', 'Nguyễn Văn Nam', '0901234567', 'Quận 1', 'Số 12 Lê Lợi, Bến Nghé', NULL, 'zalopay', 'failed', 'cancelled', 'Khách hàng đặt nhầm địa chỉ giao hàng', 45000, 15000, 0, 60000, '2026-08-25 04:49:45', '2026-09-10 00:37:46'),
(77, 'GAO-A6101D', 'Đỗ Hữu Nghĩa', '0911223344', 'Hai Bà Trưng', '102 Bạch Mai', 'Giao cẩn thận tránh làm tràn nước ngọt', 'bank_transfer', 'paid', 'completed', NULL, 78000, 15000, 0, 93000, '2026-08-25 02:42:45', '2026-09-10 00:37:46'),
(78, 'GAO-A65197', 'Đỗ Hữu Nghĩa', '0911223344', 'Hai Bà Trưng', '102 Bạch Mai', 'Giao trước sảnh toà nhà, gọi trước khi đến 5 phút', 'vnpay', 'paid', 'completed', NULL, 179000, 15000, 15000, 179000, '2026-08-25 01:32:45', '2026-09-10 00:37:46'),
(79, 'GAO-A6962F', 'Hoàng Thu Thảo', '0978901234', 'Đống Đa', '45 Chùa Bộc, Quang Trung', 'Giao trước sảnh toà nhà, gọi trước khi đến 5 phút', 'bank_transfer', 'paid', 'completed', NULL, 376000, 0, 0, 376000, '2026-08-24 01:00:45', '2026-09-10 00:37:46'),
(80, 'GAO-A6DCF4', 'Lý Gia Hân', '0908889999', 'Phú Nhuận', '54 Phan Xích Long, P.2', 'Giao trước sảnh toà nhà, gọi trước khi đến 5 phút', 'cod', 'paid', 'completed', NULL, 292000, 15000, 0, 307000, '2026-08-24 03:35:45', '2026-09-10 00:37:46'),
(81, 'GAO-A71E01', 'Vũ Hải Đăng', '0945678901', 'Tân Bình', '36 Phổ Quang, Phường 2', 'Gửi bảo vệ sảnh B giúp em', 'vnpay', 'paid', 'completed', NULL, 90000, 0, 15000, 75000, '2026-08-23 01:58:45', '2026-09-10 00:37:46'),
(82, 'GAO-A749A5', 'Nguyễn Văn Nam', '0901234567', 'Quận 1', 'Số 12 Lê Lợi, Bến Nghé', NULL, 'cod', 'paid', 'completed', NULL, 72000, 15000, 0, 87000, '2026-08-23 09:39:45', '2026-09-10 00:37:46'),
(83, 'GAO-A7B03C', 'Lê Hoàng Phúc', '0912345678', 'Quận 3', '88 Nguyễn Thị Minh Khai, P.6', 'Giao trước sảnh toà nhà, gọi trước khi đến 5 phút', 'zalopay', 'paid', 'completed', NULL, 341000, 15000, 15000, 341000, '2026-08-23 13:31:45', '2026-09-10 00:37:46'),
(84, 'GAO-A7F443', 'Vũ Hải Đăng', '0945678901', 'Tân Bình', '36 Phổ Quang, Phường 2', NULL, 'zalopay', 'paid', 'completed', NULL, 138000, 0, 15000, 123000, '2026-08-23 14:19:45', '2026-09-10 00:37:46'),
(85, 'GAO-A8365A', 'Nguyễn Văn Nam', '0901234567', 'Quận 1', 'Số 12 Lê Lợi, Bến Nghé', 'Giao trước sảnh toà nhà, gọi trước khi đến 5 phút', 'zalopay', 'failed', 'cancelled', 'Khách hàng đặt nhầm địa chỉ giao hàng', 85000, 0, 0, 85000, '2026-08-23 02:16:45', '2026-09-10 00:37:46'),
(86, 'GAO-A87998', 'Lý Gia Hân', '0908889999', 'Phú Nhuận', '54 Phan Xích Long, P.2', 'Gửi bảo vệ sảnh B giúp em', 'bank_transfer', 'paid', 'completed', NULL, 173000, 15000, 15000, 173000, '2026-08-23 12:03:45', '2026-09-10 00:37:46'),
(87, 'GAO-A8B253', 'Phạm Minh Tuấn', '0934567890', 'Cầu Giấy', 'Số 5 ngõ 165 Cầu Giấy', 'Gửi bảo vệ sảnh B giúp em', 'cod', 'failed', 'cancelled', 'Khách hàng đặt nhầm địa chỉ giao hàng', 159000, 15000, 15000, 159000, '2026-08-22 05:38:45', '2026-09-10 00:37:46'),
(88, 'GAO-A8E2B8', 'Đỗ Hữu Nghĩa', '0911223344', 'Hai Bà Trưng', '102 Bạch Mai', 'Giao trước sảnh toà nhà, gọi trước khi đến 5 phút', 'zalopay', 'paid', 'completed', NULL, 203000, 15000, 15000, 203000, '2026-08-22 02:27:45', '2026-09-10 00:37:46'),
(89, 'GAO-A926B0', 'Hoàng Thu Thảo', '0978901234', 'Đống Đa', '45 Chùa Bộc, Quang Trung', 'Giao hàng tận phòng, phòng 402', 'zalopay', 'paid', 'completed', NULL, 126000, 15000, 0, 141000, '2026-08-22 10:01:45', '2026-09-10 00:37:46'),
(90, 'GAO-A961BC', 'Ngô Bảo Trâm', '0933445566', 'Thanh Xuân', '204 Nguyễn Trãi', 'Gửi bảo vệ sảnh B giúp em', 'vnpay', 'paid', 'completed', NULL, 298000, 15000, 0, 313000, '2026-08-22 03:23:45', '2026-09-10 00:37:46'),
(91, 'GAO-A98EF7', 'Lý Gia Hân', '0908889999', 'Phú Nhuận', '54 Phan Xích Long, P.2', 'Giao trước sảnh toà nhà, gọi trước khi đến 5 phút', 'zalopay', 'paid', 'completed', NULL, 158000, 15000, 0, 173000, '2026-08-22 12:50:45', '2026-09-10 00:37:46'),
(92, 'GAO-A9DC43', 'Trần Thị Mai', '0987654321', 'Bình Thạnh', '120/45 Phan Văn Trị, P.12', NULL, 'vnpay', 'paid', 'completed', NULL, 130000, 15000, 15000, 130000, '2026-08-22 11:40:45', '2026-09-10 00:37:46'),
(93, 'GAO-AA2462', 'Ngô Bảo Trâm', '0933445566', 'Thanh Xuân', '204 Nguyễn Trãi', 'Gửi bảo vệ sảnh B giúp em', 'zalopay', 'paid', 'completed', NULL, 114000, 15000, 15000, 114000, '2026-08-22 13:29:45', '2026-09-10 00:37:46'),
(94, 'GAO-AA6667', 'Phạm Minh Tuấn', '0934567890', 'Cầu Giấy', 'Số 5 ngõ 165 Cầu Giấy', NULL, 'bank_transfer', 'paid', 'completed', NULL, 48000, 15000, 0, 63000, '2026-08-21 10:14:45', '2026-09-10 00:37:46'),
(95, 'GAO-AAA5BA', 'Đỗ Hữu Nghĩa', '0911223344', 'Hai Bà Trưng', '102 Bạch Mai', NULL, 'cod', 'paid', 'completed', NULL, 102000, 15000, 15000, 102000, '2026-08-21 13:11:45', '2026-09-10 00:37:46'),
(96, 'GAO-AAF15C', 'Lý Gia Hân', '0908889999', 'Phú Nhuận', '54 Phan Xích Long, P.2', NULL, 'vnpay', 'paid', 'completed', NULL, 149000, 15000, 0, 164000, '2026-08-20 07:09:45', '2026-09-10 00:37:46'),
(97, 'GAO-AB2CB7', 'Đỗ Hữu Nghĩa', '0911223344', 'Hai Bà Trưng', '102 Bạch Mai', NULL, 'vnpay', 'failed', 'cancelled', 'Khách hàng đặt nhầm địa chỉ giao hàng', 134000, 15000, 0, 149000, '2026-08-20 03:33:45', '2026-09-10 00:37:46'),
(98, 'GAO-AB5787', 'Nguyễn Văn Nam', '0901234567', 'Quận 1', 'Số 12 Lê Lợi, Bến Nghé', NULL, 'momo', 'paid', 'completed', NULL, 188000, 15000, 15000, 188000, '2026-08-20 02:30:45', '2026-09-10 00:37:46'),
(99, 'GAO-ABA71F', 'Vũ Hải Đăng', '0945678901', 'Tân Bình', '36 Phổ Quang, Phường 2', 'Để ở bàn lễ tân, khách tự xuống lấy', 'vnpay', 'paid', 'completed', NULL, 199000, 15000, 0, 214000, '2026-08-20 03:11:45', '2026-09-10 00:37:46'),
(100, 'GAO-ABE40D', 'Trần Thị Mai', '0987654321', 'Bình Thạnh', '120/45 Phan Văn Trị, P.12', 'Bấm chuông tầng 2', 'bank_transfer', 'paid', 'completed', NULL, 45000, 15000, 0, 60000, '2026-08-19 10:27:45', '2026-09-10 00:37:46'),
(101, 'GAO-AC0D53', 'Trịnh Công Sơn', '0981122334', 'Ba Đình', '15 Kim Mã, Ba Đình', NULL, 'zalopay', 'paid', 'completed', NULL, 98000, 0, 0, 98000, '2026-08-19 06:03:45', '2026-09-10 00:37:46'),
(102, 'GAO-AC3C2E', 'Lý Gia Hân', '0908889999', 'Phú Nhuận', '54 Phan Xích Long, P.2', 'Giao hàng tận phòng, phòng 402', 'zalopay', 'paid', 'completed', NULL, 281000, 15000, 15000, 281000, '2026-08-18 05:54:45', '2026-09-10 00:37:46'),
(103, 'GAO-AC8A9B', 'Trịnh Công Sơn', '0981122334', 'Ba Đình', '15 Kim Mã, Ba Đình', NULL, 'momo', 'paid', 'completed', NULL, 407000, 15000, 0, 422000, '2026-08-18 02:23:45', '2026-09-10 00:37:46'),
(104, 'GAO-ACF559', 'Bùi Phương Linh', '0923456789', 'Thủ Đức', 'Khu đô thị Sala, Mai Chí Thọ', NULL, 'vnpay', 'paid', 'completed', NULL, 79000, 15000, 15000, 79000, '2026-08-18 02:05:45', '2026-09-10 00:37:46'),
(105, 'GAO-AD3FE6', 'Trịnh Công Sơn', '0981122334', 'Ba Đình', '15 Kim Mã, Ba Đình', 'Giao hàng tận phòng, phòng 402', 'cod', 'paid', 'completed', NULL, 247000, 15000, 15000, 247000, '2026-08-17 03:30:45', '2026-09-10 00:37:46'),
(106, 'GAO-AD7A95', 'Trần Thị Mai', '0987654321', 'Bình Thạnh', '120/45 Phan Văn Trị, P.12', 'Giao trước sảnh toà nhà, gọi trước khi đến 5 phút', 'zalopay', 'paid', 'completed', NULL, 287000, 15000, 15000, 287000, '2026-08-17 06:31:45', '2026-09-10 00:37:46'),
(107, 'GAO-ADB838', 'Trịnh Công Sơn', '0981122334', 'Ba Đình', '15 Kim Mã, Ba Đình', 'Giao trước sảnh toà nhà, gọi trước khi đến 5 phút', 'momo', 'failed', 'cancelled', 'Khách hàng đặt nhầm địa chỉ giao hàng', 88000, 15000, 0, 103000, '2026-08-16 13:34:45', '2026-09-10 00:37:46'),
(108, 'GAO-AE0AC7', 'Ngô Bảo Trâm', '0933445566', 'Thanh Xuân', '204 Nguyễn Trãi', NULL, 'vnpay', 'paid', 'completed', NULL, 15000, 0, 0, 15000, '2026-08-16 01:50:45', '2026-09-10 00:37:46'),
(109, 'GAO-AE39B2', 'Phạm Minh Tuấn', '0934567890', 'Cầu Giấy', 'Số 5 ngõ 165 Cầu Giấy', 'Để ở bàn lễ tân, khách tự xuống lấy', 'vnpay', 'paid', 'completed', NULL, 70000, 15000, 0, 85000, '2026-08-16 07:49:45', '2026-09-10 00:37:46'),
(110, 'GAO-AE66FE', 'Vũ Hải Đăng', '0945678901', 'Tân Bình', '36 Phổ Quang, Phường 2', 'Để ở bàn lễ tân, khách tự xuống lấy', 'cod', 'paid', 'completed', NULL, 15000, 0, 15000, 0, '2026-08-16 06:41:45', '2026-09-10 00:37:46'),
(111, 'GAO-AE9028', 'Nguyễn Văn Nam', '0901234567', 'Quận 1', 'Số 12 Lê Lợi, Bến Nghé', 'Bấm chuông tầng 2', 'bank_transfer', 'paid', 'completed', NULL, 180000, 15000, 0, 195000, '2026-08-15 01:39:45', '2026-09-10 00:37:46'),
(112, 'GAO-AEF028', 'Vũ Hải Đăng', '0945678901', 'Tân Bình', '36 Phổ Quang, Phường 2', 'Giao cẩn thận tránh làm tràn nước ngọt', 'vnpay', 'paid', 'completed', NULL, 138000, 15000, 0, 153000, '2026-08-15 09:27:45', '2026-09-10 00:37:46'),
(113, 'GAO-AF17BB', 'Đặng Quốc Hưng', '0965432109', 'Quận 7', 'Chung cư Sunrise City, 27 Nguyễn Hữu Thọ', 'Giao hàng tận phòng, phòng 402', 'zalopay', 'paid', 'completed', NULL, 144000, 0, 15000, 129000, '2026-08-15 13:56:45', '2026-09-10 00:37:46'),
(114, 'GAO-AF3F7F', 'Đặng Quốc Hưng', '0965432109', 'Quận 7', 'Chung cư Sunrise City, 27 Nguyễn Hữu Thọ', 'Bấm chuông tầng 2', 'momo', 'paid', 'completed', NULL, 76000, 15000, 0, 91000, '2026-08-15 02:31:45', '2026-09-10 00:37:47'),
(115, 'GAO-B03A76', 'Hoàng Thu Thảo', '0978901234', 'Đống Đa', '45 Chùa Bộc, Quang Trung', 'Giao hàng tận phòng, phòng 402', 'bank_transfer', 'paid', 'completed', NULL, 362000, 15000, 15000, 362000, '2026-08-14 06:02:45', '2026-09-10 00:37:47'),
(116, 'GAO-B098EA', 'Lê Hoàng Phúc', '0912345678', 'Quận 3', '88 Nguyễn Thị Minh Khai, P.6', 'Giao cẩn thận tránh làm tràn nước ngọt', 'cod', 'failed', 'cancelled', 'Khách hàng đặt nhầm địa chỉ giao hàng', 450000, 15000, 15000, 450000, '2026-08-14 05:33:45', '2026-09-10 00:37:47'),
(117, 'GAO-B106B3', 'Trịnh Công Sơn', '0981122334', 'Ba Đình', '15 Kim Mã, Ba Đình', 'Để ở bàn lễ tân, khách tự xuống lấy', 'vnpay', 'paid', 'completed', NULL, 70000, 15000, 15000, 70000, '2026-08-14 09:38:45', '2026-09-10 00:37:47'),
(118, 'GAO-B1488A', 'Phạm Minh Tuấn', '0934567890', 'Cầu Giấy', 'Số 5 ngõ 165 Cầu Giấy', 'Giao trước sảnh toà nhà, gọi trước khi đến 5 phút', 'momo', 'paid', 'completed', NULL, 178000, 15000, 0, 193000, '2026-08-13 03:13:45', '2026-09-10 00:37:47'),
(119, 'GAO-B195F5', 'Đặng Quốc Hưng', '0965432109', 'Quận 7', 'Chung cư Sunrise City, 27 Nguyễn Hữu Thọ', 'Giao hàng tận phòng, phòng 402', 'zalopay', 'paid', 'completed', NULL, 210000, 15000, 0, 225000, '2026-08-13 09:50:45', '2026-09-10 00:37:47'),
(120, 'GAO-B1EBF2', 'Bùi Phương Linh', '0923456789', 'Thủ Đức', 'Khu đô thị Sala, Mai Chí Thọ', 'Giao hàng tận phòng, phòng 402', 'bank_transfer', 'paid', 'completed', NULL, 298000, 15000, 0, 313000, '2026-08-13 01:07:45', '2026-09-10 00:37:47'),
(121, 'GAO-B2388A', 'Hoàng Thu Thảo', '0978901234', 'Đống Đa', '45 Chùa Bộc, Quang Trung', 'Giao trước sảnh toà nhà, gọi trước khi đến 5 phút', 'momo', 'paid', 'completed', NULL, 241000, 0, 0, 241000, '2026-08-12 05:16:45', '2026-09-10 00:37:47'),
(122, 'GAO-B28514', 'Đặng Quốc Hưng', '0965432109', 'Quận 7', 'Chung cư Sunrise City, 27 Nguyễn Hữu Thọ', 'Giao hàng tận phòng, phòng 402', 'zalopay', 'paid', 'completed', NULL, 212000, 0, 0, 212000, '2026-08-12 10:02:45', '2026-09-10 00:37:47'),
(123, 'GAO-B2D5A6', 'Nguyễn Văn Nam', '0901234567', 'Quận 1', 'Số 12 Lê Lợi, Bến Nghé', 'Giao trước sảnh toà nhà, gọi trước khi đến 5 phút', 'momo', 'paid', 'completed', NULL, 167000, 15000, 0, 182000, '2026-08-12 09:43:45', '2026-09-10 00:37:47'),
(124, 'GAO-B328CF', 'Trịnh Công Sơn', '0981122334', 'Ba Đình', '15 Kim Mã, Ba Đình', 'Gửi bảo vệ sảnh B giúp em', 'vnpay', 'failed', 'cancelled', 'Khách hàng đặt nhầm địa chỉ giao hàng', 138000, 0, 0, 138000, '2026-08-11 05:07:45', '2026-09-10 00:37:47'),
(125, 'GAO-B35ADC', 'Đặng Quốc Hưng', '0965432109', 'Quận 7', 'Chung cư Sunrise City, 27 Nguyễn Hữu Thọ', 'Gửi bảo vệ sảnh B giúp em', 'momo', 'failed', 'cancelled', 'Khách hàng đặt nhầm địa chỉ giao hàng', 30000, 15000, 15000, 30000, '2026-08-11 10:49:45', '2026-09-10 00:37:47'),
(126, 'GAO-B38609', 'Trần Thị Mai', '0987654321', 'Bình Thạnh', '120/45 Phan Văn Trị, P.12', 'Giao cẩn thận tránh làm tràn nước ngọt', 'bank_transfer', 'paid', 'completed', NULL, 142000, 0, 15000, 127000, '2026-08-11 14:22:45', '2026-09-10 00:37:47');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `item_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'product',
  `product_id` bigint UNSIGNED DEFAULT NULL,
  `sauce_id` bigint UNSIGNED DEFAULT NULL,
  `product_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(12,0) NOT NULL DEFAULT '0',
  `quantity` int NOT NULL DEFAULT '1',
  `sauce` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `spice_level` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `toppings` json DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `total_item_price` decimal(12,0) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `item_type`, `product_id`, `sauce_id`, `product_name`, `price`, `quantity`, `sauce`, `spice_level`, `toppings`, `note`, `total_item_price`, `created_at`, `updated_at`) VALUES
(1, 1, 'product', 6, 3, 'Gà Sốt Mật Ong', 63000, 1, 'Sốt Bơ Tỏi', 'Cay nhiều 🔥', '[\"Trứng Ốp La Lòng Đào\", \"Cốc Sốt Chua Ngọt (Chấm thêm)\"]', 'Gà chiên giòn rụm giúp mình nhé', 63000, '2026-09-10 00:34:45', '2026-09-10 00:34:45'),
(2, 1, 'product', 10, 3, 'Combo 2 Người', 109000, 1, 'Sốt Bơ Tỏi', 'Không cay', '[\"Kim Chi Hàn Quốc Thanh Mát\"]', 'Gà chiên giòn rụm giúp mình nhé', 109000, '2026-09-10 00:34:45', '2026-09-10 00:34:45'),
(3, 2, 'product', 8, 1, 'Gà Sốt Chua Ngọt', 45000, 1, 'Sốt Cay Hàn', 'Không cay', NULL, 'Cho nhiều sốt một chút ạ', 45000, '2026-09-10 00:19:45', '2026-09-10 00:19:45'),
(4, 2, 'product', 5, 4, 'Gà Sốt Cay Hàn', 53000, 1, 'Sốt Chua Ngọt', 'Không cay', '[\"Cốc Sốt Bơ Tỏi (Chấm thêm)\"]', NULL, 53000, '2026-09-10 00:19:45', '2026-09-10 00:19:45'),
(5, 2, 'product', 1, 4, 'Cơm Gà Sốt Cay Hàn', 59000, 2, 'Sốt Chua Ngọt', 'Cay vừa', '[\"Kim Chi Hàn Quốc Thanh Mát\"]', 'Cho nhiều sốt một chút ạ', 118000, '2026-09-10 00:19:45', '2026-09-10 00:19:45'),
(6, 3, 'product', 4, 2, 'Cơm Gà Sốt Chua Ngọt', 57000, 2, 'Sốt Mật Ong', 'Cay vừa', '[\"Cốc Sốt Cay Hàn (Chấm thêm)\"]', NULL, 114000, '2026-09-10 00:09:45', '2026-09-10 00:09:45'),
(7, 3, 'product', 15, 2, 'Trứng Ốp La Lòng Đào', 10000, 2, 'Sốt Mật Ong', 'Không cay', NULL, NULL, 20000, '2026-09-10 00:09:45', '2026-09-10 00:09:45'),
(8, 4, 'product', 6, 3, 'Gà Sốt Mật Ong', 61000, 1, 'Sốt Bơ Tỏi', 'Cay vừa', '[\"Cốc Sốt Cay Hàn (Chấm thêm)\", \"Cốc Sốt Mật Ong (Chấm thêm)\"]', 'Cho thêm tương ớt và khăn ướt', 61000, '2026-09-10 00:02:45', '2026-09-10 00:02:45'),
(9, 5, 'product', 14, 4, 'Khoai Tây Chiên Giòn', 30000, 1, 'Sốt Chua Ngọt', 'Cay nhiều 🔥', '[\"Kim Chi Hàn Quốc Thanh Mát\"]', 'Cho thêm tương ớt và khăn ướt', 30000, '2026-09-09 23:55:45', '2026-09-09 23:55:45'),
(10, 5, 'product', 7, 1, 'Gà Sốt Bơ Tỏi', 45000, 1, 'Sốt Cay Hàn', 'Cay vừa', NULL, 'Cho nhiều đá vào cốc nước ngọt', 45000, '2026-09-09 23:55:45', '2026-09-09 23:55:45'),
(11, 5, 'product', 6, 4, 'Gà Sốt Mật Ong', 45000, 1, 'Sốt Chua Ngọt', 'Cay nhiều 🔥', NULL, 'Cho nhiều sốt một chút ạ', 45000, '2026-09-09 23:55:45', '2026-09-09 23:55:45'),
(12, 6, 'product', 9, 4, 'Combo 1 Người', 79000, 2, 'Sốt Chua Ngọt', 'Cay nhẹ (Chuẩn vị)', '[\"Trứng Ốp La Lòng Đào\"]', 'Cho nhiều đá vào cốc nước ngọt', 158000, '2026-09-09 23:47:45', '2026-09-09 23:47:45'),
(13, 7, 'product', 16, 4, 'Coca Cola (Lon 320ml)', 12000, 1, 'Sốt Chua Ngọt', 'Cay nhẹ (Chuẩn vị)', NULL, 'Ít cay, không lấy hành tây', 12000, '2026-09-09 23:32:45', '2026-09-09 23:32:45'),
(14, 7, 'product', 7, 2, 'Gà Sốt Bơ Tỏi', 45000, 2, 'Sốt Mật Ong', 'Không cay', NULL, 'Cho nhiều đá vào cốc nước ngọt', 90000, '2026-09-09 23:32:45', '2026-09-09 23:32:45'),
(15, 8, 'product', 6, 3, 'Gà Sốt Mật Ong', 58000, 2, 'Sốt Bơ Tỏi', 'Cay vừa', '[\"Thêm Cơm Dẻo Nóng\", \"Cốc Sốt Bơ Tỏi (Chấm thêm)\"]', 'Cho thêm tương ớt và khăn ướt', 116000, '2026-09-09 23:17:45', '2026-09-09 23:17:45'),
(16, 8, 'product', 14, 1, 'Khoai Tây Chiên Giòn', 30000, 1, 'Sốt Cay Hàn', 'Không cay', '[\"Kim Chi Hàn Quốc Thanh Mát\"]', 'Cho thêm tương ớt và khăn ướt', 30000, '2026-09-09 23:17:45', '2026-09-09 23:17:45'),
(17, 9, 'product', 16, 1, 'Coca Cola (Lon 320ml)', 35000, 1, 'Sốt Cay Hàn', 'Không cay', '[\"Phô Mai Mozzarella Kéo Sợi\", \"Cốc Sốt Bơ Tỏi (Chấm thêm)\"]', 'Cho nhiều sốt một chút ạ', 35000, '2026-09-10 01:30:00', '2026-09-10 01:30:00'),
(18, 9, 'product', 13, 4, 'Gà Rán Giòn (1 Miếng)', 23000, 2, 'Sốt Chua Ngọt', 'Cay nhẹ (Chuẩn vị)', '[\"Cốc Sốt Cay Hàn (Chấm thêm)\"]', 'Cho nhiều sốt một chút ạ', 46000, '2026-09-10 01:30:00', '2026-09-10 01:30:00'),
(19, 9, 'product', 5, 4, 'Gà Sốt Cay Hàn', 55000, 2, 'Sốt Chua Ngọt', 'Cay vừa', '[\"Kim Chi Hàn Quốc Thanh Mát\"]', 'Cho nhiều đá vào cốc nước ngọt', 110000, '2026-09-10 01:30:00', '2026-09-10 01:30:00'),
(20, 10, 'product', 8, 2, 'Gà Sốt Chua Ngọt', 60000, 1, 'Sốt Mật Ong', 'Cay vừa', '[\"Thêm Cơm Dẻo Nóng\", \"Thêm Gà Giòn (1 miếng)\"]', NULL, 60000, '2026-09-10 03:15:00', '2026-09-10 03:15:00'),
(21, 10, 'product', 1, 1, 'Cơm Gà Sốt Cay Hàn', 64000, 2, 'Sốt Cay Hàn', 'Không cay', '[\"Phô Mai Mozzarella Kéo Sợi\"]', 'Gà chiên giòn rụm giúp mình nhé', 128000, '2026-09-10 03:15:00', '2026-09-10 03:15:00'),
(22, 10, 'product', 12, 1, 'Gà Popcorn Lắc Giòn', 43000, 2, 'Sốt Cay Hàn', 'Cay nhiều 🔥', '[\"Cốc Sốt Cay Hàn (Chấm thêm)\"]', 'Cho nhiều đá vào cốc nước ngọt', 86000, '2026-09-10 03:15:00', '2026-09-10 03:15:00'),
(23, 11, 'product', 14, 1, 'Khoai Tây Chiên Giòn', 20000, 2, 'Sốt Cay Hàn', 'Cay nhiều 🔥', NULL, 'Cho nhiều đá vào cốc nước ngọt', 40000, '2026-09-10 04:45:00', '2026-09-10 04:45:00'),
(24, 11, 'product', 11, 3, 'Combo Nhóm (3-4 Người)', 167000, 1, 'Sốt Bơ Tỏi', 'Cay nhiều 🔥', '[\"Kim Chi Hàn Quốc Thanh Mát\", \"Cốc Sốt Bơ Tỏi (Chấm thêm)\"]', NULL, 167000, '2026-09-10 04:45:00', '2026-09-10 04:45:00'),
(25, 11, 'product', 1, 1, 'Cơm Gà Sốt Cay Hàn', 67000, 2, 'Sốt Cay Hàn', 'Cay nhẹ (Chuẩn vị)', '[\"Thêm Gà Giòn (1 miếng)\", \"Cốc Sốt Chua Ngọt (Chấm thêm)\"]', NULL, 134000, '2026-09-10 04:45:00', '2026-09-10 04:45:00'),
(26, 12, 'product', 17, 3, 'Pepsi (Lon 320ml)', 20000, 1, 'Sốt Bơ Tỏi', 'Cay nhẹ (Chuẩn vị)', '[\"Cốc Sốt Mật Ong (Chấm thêm)\"]', 'Cho thêm tương ớt và khăn ướt', 20000, '2026-09-10 05:20:00', '2026-09-10 05:20:00'),
(27, 12, 'product', 15, 2, 'Trứng Ốp La Lòng Đào', 35000, 2, 'Sốt Mật Ong', 'Cay nhiều 🔥', '[\"Trứng Ốp La Lòng Đào\", \"Phô Mai Mozzarella Kéo Sợi\"]', 'Ít cay, không lấy hành tây', 70000, '2026-09-10 05:20:00', '2026-09-10 05:20:00'),
(28, 13, 'product', 2, 2, 'Cơm Gà Sốt Mật Ong', 49000, 1, 'Sốt Mật Ong', 'Cay vừa', NULL, 'Cho thêm tương ớt và khăn ướt', 49000, '2026-09-10 05:50:00', '2026-09-10 05:50:00'),
(29, 13, 'product', 15, 3, 'Trứng Ốp La Lòng Đào', 30000, 2, 'Sốt Bơ Tỏi', 'Cay vừa', '[\"Thêm Gà Giòn (1 miếng)\", \"Kim Chi Hàn Quốc Thanh Mát\"]', 'Ít cay, không lấy hành tây', 60000, '2026-09-10 05:50:00', '2026-09-10 05:50:00'),
(30, 14, 'product', 13, 4, 'Gà Rán Giòn (1 Miếng)', 31000, 1, 'Sốt Chua Ngọt', 'Không cay', '[\"Cốc Sốt Cay Hàn (Chấm thêm)\", \"Cốc Sốt Chua Ngọt (Chấm thêm)\"]', 'Cho nhiều đá vào cốc nước ngọt', 31000, '2026-09-10 02:10:00', '2026-09-10 02:10:00'),
(31, 14, 'product', 11, 2, 'Combo Nhóm (3-4 Người)', 149000, 1, 'Sốt Mật Ong', 'Không cay', NULL, 'Gà chiên giòn rụm giúp mình nhé', 149000, '2026-09-10 02:10:00', '2026-09-10 02:10:00'),
(32, 15, 'product', 8, 4, 'Gà Sốt Chua Ngọt', 68000, 2, 'Sốt Chua Ngọt', 'Cay nhiều 🔥', '[\"Phô Mai Mozzarella Kéo Sợi\", \"Cốc Sốt Mật Ong (Chấm thêm)\"]', NULL, 136000, '2026-09-09 01:32:45', '2026-09-09 01:32:45'),
(33, 16, 'product', 7, 3, 'Gà Sốt Bơ Tỏi', 45000, 2, 'Sốt Bơ Tỏi', 'Cay vừa', NULL, NULL, 90000, '2026-09-09 02:48:45', '2026-09-09 02:48:45'),
(34, 16, 'product', 15, 2, 'Trứng Ốp La Lòng Đào', 10000, 2, 'Sốt Mật Ong', 'Cay vừa', NULL, NULL, 20000, '2026-09-09 02:48:45', '2026-09-09 02:48:45'),
(35, 16, 'product', 16, 2, 'Coca Cola (Lon 320ml)', 12000, 2, 'Sốt Mật Ong', 'Cay nhiều 🔥', NULL, NULL, 24000, '2026-09-09 02:48:45', '2026-09-09 02:48:45'),
(36, 17, 'product', 2, 2, 'Cơm Gà Sốt Mật Ong', 49000, 1, 'Sốt Mật Ong', 'Cay nhiều 🔥', NULL, 'Cho nhiều sốt một chút ạ', 49000, '2026-09-09 04:50:45', '2026-09-09 04:50:45'),
(37, 18, 'product', 12, 3, 'Gà Popcorn Lắc Giòn', 51000, 1, 'Sốt Bơ Tỏi', 'Cay nhiều 🔥', '[\"Cốc Sốt Cay Hàn (Chấm thêm)\", \"Cốc Sốt Chua Ngọt (Chấm thêm)\"]', NULL, 51000, '2026-09-09 05:10:45', '2026-09-09 05:10:45'),
(38, 18, 'product', 4, 3, 'Cơm Gà Sốt Chua Ngọt', 49000, 1, 'Sốt Bơ Tỏi', 'Cay vừa', NULL, NULL, 49000, '2026-09-09 05:10:45', '2026-09-09 05:10:45'),
(39, 18, 'product', 10, 2, 'Combo 2 Người', 124000, 1, 'Sốt Mật Ong', 'Cay nhẹ (Chuẩn vị)', '[\"Trứng Ốp La Lòng Đào\", \"Phô Mai Mozzarella Kéo Sợi\"]', 'Ít cay, không lấy hành tây', 124000, '2026-09-09 05:10:45', '2026-09-09 05:10:45'),
(40, 19, 'product', 17, 1, 'Pepsi (Lon 320ml)', 12000, 1, 'Sốt Cay Hàn', 'Không cay', NULL, NULL, 12000, '2026-09-09 06:47:45', '2026-09-09 06:47:45'),
(41, 19, 'product', 14, 4, 'Khoai Tây Chiên Giòn', 20000, 2, 'Sốt Chua Ngọt', 'Cay nhẹ (Chuẩn vị)', NULL, 'Ít cay, không lấy hành tây', 40000, '2026-09-09 06:47:45', '2026-09-09 06:47:45'),
(42, 20, 'product', 14, 3, 'Khoai Tây Chiên Giòn', 43000, 1, 'Sốt Bơ Tỏi', 'Cay nhiều 🔥', '[\"Phô Mai Mozzarella Kéo Sợi\", \"Cốc Sốt Chua Ngọt (Chấm thêm)\"]', 'Gà chiên giòn rụm giúp mình nhé', 43000, '2026-09-09 10:28:45', '2026-09-09 10:28:45'),
(43, 20, 'product', 1, 3, 'Cơm Gà Sốt Cay Hàn', 57000, 2, 'Sốt Bơ Tỏi', 'Không cay', '[\"Cốc Sốt Bơ Tỏi (Chấm thêm)\"]', 'Ít cay, không lấy hành tây', 114000, '2026-09-09 10:28:45', '2026-09-09 10:28:45'),
(44, 21, 'product', 4, 4, 'Cơm Gà Sốt Chua Ngọt', 57000, 1, 'Sốt Chua Ngọt', 'Không cay', '[\"Cốc Sốt Bơ Tỏi (Chấm thêm)\"]', NULL, 57000, '2026-09-09 11:23:45', '2026-09-09 11:23:45'),
(45, 21, 'product', 5, 3, 'Gà Sốt Cay Hàn', 63000, 2, 'Sốt Bơ Tỏi', 'Không cay', '[\"Trứng Ốp La Lòng Đào\", \"Cốc Sốt Cay Hàn (Chấm thêm)\"]', 'Cho nhiều đá vào cốc nước ngọt', 126000, '2026-09-09 11:23:45', '2026-09-09 11:23:45'),
(46, 21, 'product', 4, 3, 'Cơm Gà Sốt Chua Ngọt', 72000, 2, 'Sốt Bơ Tỏi', 'Cay nhiều 🔥', '[\"Phô Mai Mozzarella Kéo Sợi\", \"Cốc Sốt Chua Ngọt (Chấm thêm)\"]', 'Ít cay, không lấy hành tây', 144000, '2026-09-09 11:23:45', '2026-09-09 11:23:45'),
(47, 22, 'product', 5, 3, 'Gà Sốt Cay Hàn', 45000, 2, 'Sốt Bơ Tỏi', 'Không cay', NULL, 'Cho thêm tương ớt và khăn ướt', 90000, '2026-09-09 12:46:45', '2026-09-09 12:46:45'),
(48, 22, 'product', 2, 2, 'Cơm Gà Sốt Mật Ong', 57000, 1, 'Sốt Mật Ong', 'Cay nhiều 🔥', '[\"Cốc Sốt Mật Ong (Chấm thêm)\"]', 'Gà chiên giòn rụm giúp mình nhé', 57000, '2026-09-09 12:46:45', '2026-09-09 12:46:45'),
(49, 22, 'product', 15, 2, 'Trứng Ốp La Lòng Đào', 28000, 1, 'Sốt Mật Ong', 'Không cay', '[\"Trứng Ốp La Lòng Đào\", \"Cốc Sốt Mật Ong (Chấm thêm)\"]', NULL, 28000, '2026-09-09 12:46:45', '2026-09-09 12:46:45'),
(50, 23, 'product', 3, 3, 'Cơm Gà Sốt Bơ Tỏi', 57000, 2, 'Sốt Bơ Tỏi', 'Cay nhẹ (Chuẩn vị)', '[\"Cốc Sốt Chua Ngọt (Chấm thêm)\"]', NULL, 114000, '2026-09-08 10:22:45', '2026-09-08 10:22:45'),
(51, 23, 'product', 1, 4, 'Cơm Gà Sốt Cay Hàn', 49000, 2, 'Sốt Chua Ngọt', 'Cay nhẹ (Chuẩn vị)', NULL, NULL, 98000, '2026-09-08 10:22:45', '2026-09-08 10:22:45'),
(52, 24, 'product', 12, 1, 'Gà Popcorn Lắc Giòn', 35000, 1, 'Sốt Cay Hàn', 'Không cay', NULL, NULL, 35000, '2026-09-08 07:58:45', '2026-09-08 07:58:45'),
(53, 25, 'product', 10, 2, 'Combo 2 Người', 99000, 1, 'Sốt Mật Ong', 'Cay nhiều 🔥', NULL, NULL, 99000, '2026-09-08 09:34:45', '2026-09-08 09:34:45'),
(54, 26, 'product', 9, 1, 'Combo 1 Người', 69000, 2, 'Sốt Cay Hàn', 'Cay nhẹ (Chuẩn vị)', NULL, 'Gà chiên giòn rụm giúp mình nhé', 138000, '2026-09-08 04:41:45', '2026-09-08 04:41:45'),
(55, 26, 'product', 2, 4, 'Cơm Gà Sốt Mật Ong', 72000, 1, 'Sốt Chua Ngọt', 'Không cay', '[\"Phô Mai Mozzarella Kéo Sợi\", \"Cốc Sốt Chua Ngọt (Chấm thêm)\"]', 'Ít cay, không lấy hành tây', 72000, '2026-09-08 04:41:45', '2026-09-08 04:41:45'),
(56, 26, 'product', 9, 4, 'Combo 1 Người', 69000, 1, 'Sốt Chua Ngọt', 'Cay vừa', NULL, 'Gà chiên giòn rụm giúp mình nhé', 69000, '2026-09-08 04:41:45', '2026-09-08 04:41:45'),
(57, 27, 'product', 13, 3, 'Gà Rán Giòn (1 Miếng)', 28000, 1, 'Sốt Bơ Tỏi', 'Cay nhiều 🔥', '[\"Thêm Cơm Dẻo Nóng\", \"Cốc Sốt Chua Ngọt (Chấm thêm)\"]', 'Cho thêm tương ớt và khăn ướt', 28000, '2026-09-07 07:24:45', '2026-09-07 07:24:45'),
(58, 28, 'product', 10, 2, 'Combo 2 Người', 109000, 1, 'Sốt Mật Ong', 'Cay nhẹ (Chuẩn vị)', '[\"Thêm Gà Giòn (1 miếng)\"]', 'Cho nhiều đá vào cốc nước ngọt', 109000, '2026-09-07 12:21:45', '2026-09-07 12:21:45'),
(59, 29, 'product', 16, 2, 'Coca Cola (Lon 320ml)', 12000, 2, 'Sốt Mật Ong', 'Cay nhiều 🔥', NULL, 'Gà chiên giòn rụm giúp mình nhé', 24000, '2026-09-06 13:46:45', '2026-09-06 13:46:45'),
(60, 29, 'product', 7, 2, 'Gà Sốt Bơ Tỏi', 60000, 2, 'Sốt Mật Ong', 'Cay nhẹ (Chuẩn vị)', '[\"Thêm Cơm Dẻo Nóng\", \"Kim Chi Hàn Quốc Thanh Mát\"]', NULL, 120000, '2026-09-06 13:46:45', '2026-09-06 13:46:45'),
(61, 30, 'product', 2, 1, 'Cơm Gà Sốt Mật Ong', 62000, 2, 'Sốt Cay Hàn', 'Cay nhẹ (Chuẩn vị)', '[\"Thêm Cơm Dẻo Nóng\", \"Cốc Sốt Cay Hàn (Chấm thêm)\"]', 'Cho nhiều sốt một chút ạ', 124000, '2026-09-06 11:18:45', '2026-09-06 11:18:45'),
(62, 30, 'product', 7, 4, 'Gà Sốt Bơ Tỏi', 45000, 2, 'Sốt Chua Ngọt', 'Cay vừa', NULL, 'Cho nhiều sốt một chút ạ', 90000, '2026-09-06 11:18:45', '2026-09-06 11:18:45'),
(63, 30, 'product', 15, 2, 'Trứng Ốp La Lòng Đào', 18000, 1, 'Sốt Mật Ong', 'Cay nhẹ (Chuẩn vị)', '[\"Cốc Sốt Bơ Tỏi (Chấm thêm)\"]', NULL, 18000, '2026-09-06 11:18:45', '2026-09-06 11:18:45'),
(64, 31, 'product', 1, 1, 'Cơm Gà Sốt Cay Hàn', 49000, 1, 'Sốt Cay Hàn', 'Cay nhẹ (Chuẩn vị)', NULL, 'Cho nhiều sốt một chút ạ', 49000, '2026-09-06 09:01:45', '2026-09-06 09:01:45'),
(65, 32, 'product', 9, 4, 'Combo 1 Người', 69000, 2, 'Sốt Chua Ngọt', 'Cay nhiều 🔥', NULL, NULL, 138000, '2026-09-06 03:43:45', '2026-09-06 03:43:45'),
(66, 32, 'product', 10, 2, 'Combo 2 Người', 99000, 1, 'Sốt Mật Ong', 'Cay vừa', NULL, NULL, 99000, '2026-09-06 03:43:45', '2026-09-06 03:43:45'),
(67, 32, 'product', 4, 1, 'Cơm Gà Sốt Chua Ngọt', 49000, 2, 'Sốt Cay Hàn', 'Cay nhiều 🔥', NULL, 'Gà chiên giòn rụm giúp mình nhé', 98000, '2026-09-06 03:43:45', '2026-09-06 03:43:45'),
(68, 33, 'product', 15, 2, 'Trứng Ốp La Lòng Đào', 28000, 1, 'Sốt Mật Ong', 'Cay nhẹ (Chuẩn vị)', '[\"Thêm Gà Giòn (1 miếng)\", \"Cốc Sốt Mật Ong (Chấm thêm)\"]', NULL, 28000, '2026-09-06 06:56:45', '2026-09-06 06:56:45'),
(69, 33, 'product', 13, 2, 'Gà Rán Giòn (1 Miếng)', 30000, 2, 'Sốt Mật Ong', 'Cay nhiều 🔥', '[\"Thêm Cơm Dẻo Nóng\", \"Kim Chi Hàn Quốc Thanh Mát\"]', NULL, 60000, '2026-09-06 06:56:45', '2026-09-06 06:56:45'),
(70, 34, 'product', 10, 2, 'Combo 2 Người', 99000, 1, 'Sốt Mật Ong', 'Cay nhiều 🔥', NULL, 'Ít cay, không lấy hành tây', 99000, '2026-09-06 02:16:45', '2026-09-06 02:16:45'),
(71, 34, 'product', 2, 1, 'Cơm Gà Sốt Mật Ong', 57000, 1, 'Sốt Cay Hàn', 'Cay nhiều 🔥', '[\"Cốc Sốt Cay Hàn (Chấm thêm)\"]', 'Ít cay, không lấy hành tây', 57000, '2026-09-06 02:16:45', '2026-09-06 02:16:45'),
(72, 34, 'product', 13, 4, 'Gà Rán Giòn (1 Miếng)', 15000, 1, 'Sốt Chua Ngọt', 'Cay vừa', NULL, 'Cho nhiều đá vào cốc nước ngọt', 15000, '2026-09-06 02:16:45', '2026-09-06 02:16:45'),
(73, 35, 'product', 16, 1, 'Coca Cola (Lon 320ml)', 37000, 1, 'Sốt Cay Hàn', 'Cay vừa', '[\"Thêm Gà Giòn (1 miếng)\", \"Phô Mai Mozzarella Kéo Sợi\"]', NULL, 37000, '2026-09-06 09:35:45', '2026-09-06 09:35:45'),
(74, 36, 'product', 1, 3, 'Cơm Gà Sốt Cay Hàn', 49000, 1, 'Sốt Bơ Tỏi', 'Cay vừa', NULL, 'Cho nhiều đá vào cốc nước ngọt', 49000, '2026-09-05 10:20:45', '2026-09-05 10:20:45'),
(75, 36, 'product', 9, 3, 'Combo 1 Người', 69000, 2, 'Sốt Bơ Tỏi', 'Cay nhẹ (Chuẩn vị)', NULL, 'Ít cay, không lấy hành tây', 138000, '2026-09-05 10:20:45', '2026-09-05 10:20:45'),
(76, 37, 'product', 14, 3, 'Khoai Tây Chiên Giòn', 20000, 1, 'Sốt Bơ Tỏi', 'Cay nhiều 🔥', NULL, 'Ít cay, không lấy hành tây', 20000, '2026-09-05 14:40:45', '2026-09-05 14:40:45'),
(77, 38, 'product', 13, 2, 'Gà Rán Giòn (1 Miếng)', 15000, 2, 'Sốt Mật Ong', 'Cay vừa', NULL, 'Cho nhiều đá vào cốc nước ngọt', 30000, '2026-09-05 14:17:45', '2026-09-05 14:17:45'),
(78, 39, 'product', 12, 4, 'Gà Popcorn Lắc Giòn', 35000, 2, 'Sốt Chua Ngọt', 'Cay nhẹ (Chuẩn vị)', NULL, 'Cho thêm tương ớt và khăn ướt', 70000, '2026-09-05 12:11:45', '2026-09-05 12:11:45'),
(79, 39, 'product', 10, 1, 'Combo 2 Người', 115000, 2, 'Sốt Cay Hàn', 'Cay nhẹ (Chuẩn vị)', '[\"Cốc Sốt Cay Hàn (Chấm thêm)\", \"Cốc Sốt Mật Ong (Chấm thêm)\"]', NULL, 230000, '2026-09-05 12:11:45', '2026-09-05 12:11:45'),
(80, 39, 'product', 14, 3, 'Khoai Tây Chiên Giòn', 20000, 2, 'Sốt Bơ Tỏi', 'Cay nhiều 🔥', NULL, 'Ít cay, không lấy hành tây', 40000, '2026-09-05 12:11:45', '2026-09-05 12:11:45'),
(81, 40, 'product', 10, 2, 'Combo 2 Người', 107000, 1, 'Sốt Mật Ong', 'Cay nhẹ (Chuẩn vị)', '[\"Cốc Sốt Mật Ong (Chấm thêm)\"]', 'Cho nhiều đá vào cốc nước ngọt', 107000, '2026-09-05 05:04:45', '2026-09-05 05:04:45'),
(82, 40, 'product', 15, 4, 'Trứng Ốp La Lòng Đào', 15000, 1, 'Sốt Chua Ngọt', 'Cay vừa', '[\"Thêm Cơm Dẻo Nóng\"]', 'Cho nhiều đá vào cốc nước ngọt', 15000, '2026-09-05 05:04:45', '2026-09-05 05:04:45'),
(83, 41, 'product', 10, 2, 'Combo 2 Người', 99000, 2, 'Sốt Mật Ong', 'Cay nhẹ (Chuẩn vị)', NULL, NULL, 198000, '2026-09-04 14:43:45', '2026-09-04 14:43:45'),
(84, 42, 'product', 9, 1, 'Combo 1 Người', 82000, 1, 'Sốt Cay Hàn', 'Cay nhiều 🔥', '[\"Thêm Cơm Dẻo Nóng\", \"Cốc Sốt Mật Ong (Chấm thêm)\"]', NULL, 82000, '2026-09-04 02:52:45', '2026-09-04 02:52:45'),
(85, 42, 'product', 1, 3, 'Cơm Gà Sốt Cay Hàn', 49000, 1, 'Sốt Bơ Tỏi', 'Cay vừa', NULL, NULL, 49000, '2026-09-04 02:52:45', '2026-09-04 02:52:45'),
(86, 43, 'product', 16, 1, 'Coca Cola (Lon 320ml)', 27000, 1, 'Sốt Cay Hàn', 'Cay vừa', '[\"Thêm Cơm Dẻo Nóng\", \"Kim Chi Hàn Quốc Thanh Mát\"]', NULL, 27000, '2026-09-03 04:44:45', '2026-09-03 04:44:45'),
(87, 43, 'product', 12, 2, 'Gà Popcorn Lắc Giòn', 43000, 2, 'Sốt Mật Ong', 'Cay vừa', '[\"Cốc Sốt Mật Ong (Chấm thêm)\"]', 'Cho nhiều sốt một chút ạ', 86000, '2026-09-03 04:44:45', '2026-09-03 04:44:45'),
(88, 44, 'product', 5, 3, 'Gà Sốt Cay Hàn', 45000, 1, 'Sốt Bơ Tỏi', 'Cay nhẹ (Chuẩn vị)', NULL, 'Cho nhiều sốt một chút ạ', 45000, '2026-09-03 05:27:45', '2026-09-03 05:27:45'),
(89, 44, 'product', 11, 3, 'Combo Nhóm (3-4 Người)', 149000, 2, 'Sốt Bơ Tỏi', 'Cay nhẹ (Chuẩn vị)', NULL, 'Cho thêm tương ớt và khăn ướt', 298000, '2026-09-03 05:27:45', '2026-09-03 05:27:45'),
(90, 45, 'product', 11, 3, 'Combo Nhóm (3-4 Người)', 149000, 1, 'Sốt Bơ Tỏi', 'Cay nhiều 🔥', NULL, NULL, 149000, '2026-09-03 11:53:45', '2026-09-03 11:53:45'),
(91, 45, 'product', 13, 4, 'Gà Rán Giòn (1 Miếng)', 15000, 2, 'Sốt Chua Ngọt', 'Cay vừa', NULL, NULL, 30000, '2026-09-03 11:53:45', '2026-09-03 11:53:45'),
(92, 46, 'product', 17, 1, 'Pepsi (Lon 320ml)', 12000, 1, 'Sốt Cay Hàn', 'Không cay', NULL, 'Cho nhiều đá vào cốc nước ngọt', 12000, '2026-09-02 05:58:45', '2026-09-02 05:58:45'),
(93, 47, 'product', 3, 1, 'Cơm Gà Sốt Bơ Tỏi', 57000, 1, 'Sốt Cay Hàn', 'Cay nhiều 🔥', '[\"Cốc Sốt Chua Ngọt (Chấm thêm)\"]', 'Cho nhiều đá vào cốc nước ngọt', 57000, '2026-09-02 08:50:45', '2026-09-02 08:50:45'),
(94, 48, 'product', 6, 2, 'Gà Sốt Mật Ong', 45000, 2, 'Sốt Mật Ong', 'Cay nhiều 🔥', NULL, 'Cho nhiều đá vào cốc nước ngọt', 90000, '2026-09-01 11:04:45', '2026-09-01 11:04:45'),
(95, 48, 'product', 12, 1, 'Gà Popcorn Lắc Giòn', 35000, 1, 'Sốt Cay Hàn', 'Cay nhẹ (Chuẩn vị)', NULL, 'Ít cay, không lấy hành tây', 35000, '2026-09-01 11:04:45', '2026-09-01 11:04:45'),
(96, 49, 'product', 6, 4, 'Gà Sốt Mật Ong', 45000, 2, 'Sốt Chua Ngọt', 'Cay nhẹ (Chuẩn vị)', NULL, NULL, 90000, '2026-09-01 13:11:45', '2026-09-01 13:11:45'),
(97, 50, 'product', 17, 1, 'Pepsi (Lon 320ml)', 27000, 2, 'Sốt Cay Hàn', 'Cay nhiều 🔥', '[\"Phô Mai Mozzarella Kéo Sợi\"]', 'Cho thêm tương ớt và khăn ướt', 54000, '2026-09-01 04:30:45', '2026-09-01 04:30:45'),
(98, 50, 'product', 14, 2, 'Khoai Tây Chiên Giòn', 20000, 2, 'Sốt Mật Ong', 'Không cay', NULL, 'Cho nhiều đá vào cốc nước ngọt', 40000, '2026-09-01 04:30:45', '2026-09-01 04:30:45'),
(99, 50, 'product', 8, 3, 'Gà Sốt Chua Ngọt', 63000, 2, 'Sốt Bơ Tỏi', 'Cay nhiều 🔥', '[\"Trứng Ốp La Lòng Đào\", \"Cốc Sốt Mật Ong (Chấm thêm)\"]', 'Gà chiên giòn rụm giúp mình nhé', 126000, '2026-09-01 04:30:45', '2026-09-01 04:30:45'),
(100, 51, 'product', 3, 2, 'Cơm Gà Sốt Bơ Tỏi', 49000, 2, 'Sốt Mật Ong', 'Cay vừa', NULL, 'Cho thêm tương ớt và khăn ướt', 98000, '2026-09-01 01:01:45', '2026-09-01 01:01:45'),
(101, 51, 'product', 3, 3, 'Cơm Gà Sốt Bơ Tỏi', 49000, 2, 'Sốt Bơ Tỏi', 'Cay nhẹ (Chuẩn vị)', NULL, 'Gà chiên giòn rụm giúp mình nhé', 98000, '2026-09-01 01:01:45', '2026-09-01 01:01:45'),
(102, 52, 'product', 10, 2, 'Combo 2 Người', 107000, 1, 'Sốt Mật Ong', 'Cay nhiều 🔥', '[\"Cốc Sốt Cay Hàn (Chấm thêm)\"]', 'Cho nhiều sốt một chút ạ', 107000, '2026-08-31 07:33:45', '2026-08-31 07:33:45'),
(103, 52, 'product', 11, 4, 'Combo Nhóm (3-4 Người)', 157000, 1, 'Sốt Chua Ngọt', 'Cay nhiều 🔥', '[\"Cốc Sốt Cay Hàn (Chấm thêm)\"]', 'Cho nhiều sốt một chút ạ', 157000, '2026-08-31 07:33:45', '2026-08-31 07:33:45'),
(104, 53, 'product', 8, 1, 'Gà Sốt Chua Ngọt', 45000, 1, 'Sốt Cay Hàn', 'Không cay', NULL, NULL, 45000, '2026-08-31 10:41:45', '2026-08-31 10:41:45'),
(105, 53, 'product', 15, 1, 'Trứng Ốp La Lòng Đào', 10000, 2, 'Sốt Cay Hàn', 'Không cay', NULL, 'Cho nhiều sốt một chút ạ', 20000, '2026-08-31 10:41:45', '2026-08-31 10:41:45'),
(106, 53, 'product', 4, 4, 'Cơm Gà Sốt Chua Ngọt', 57000, 1, 'Sốt Chua Ngọt', 'Cay nhẹ (Chuẩn vị)', '[\"Cốc Sốt Mật Ong (Chấm thêm)\"]', 'Cho nhiều sốt một chút ạ', 57000, '2026-08-31 10:41:45', '2026-08-31 10:41:45'),
(107, 54, 'product', 17, 1, 'Pepsi (Lon 320ml)', 25000, 1, 'Sốt Cay Hàn', 'Cay nhẹ (Chuẩn vị)', '[\"Thêm Cơm Dẻo Nóng\", \"Cốc Sốt Chua Ngọt (Chấm thêm)\"]', 'Gà chiên giòn rụm giúp mình nhé', 25000, '2026-08-31 04:58:45', '2026-08-31 04:58:45'),
(108, 54, 'product', 4, 4, 'Cơm Gà Sốt Chua Ngọt', 49000, 1, 'Sốt Chua Ngọt', 'Không cay', NULL, 'Gà chiên giòn rụm giúp mình nhé', 49000, '2026-08-31 04:58:45', '2026-08-31 04:58:45'),
(109, 55, 'product', 6, 3, 'Gà Sốt Mật Ong', 53000, 2, 'Sốt Bơ Tỏi', 'Cay nhiều 🔥', '[\"Cốc Sốt Mật Ong (Chấm thêm)\"]', NULL, 106000, '2026-08-31 04:52:45', '2026-08-31 04:52:45'),
(110, 55, 'product', 5, 2, 'Gà Sốt Cay Hàn', 60000, 2, 'Sốt Mật Ong', 'Không cay', '[\"Phô Mai Mozzarella Kéo Sợi\"]', 'Cho nhiều đá vào cốc nước ngọt', 120000, '2026-08-31 04:52:45', '2026-08-31 04:52:45'),
(111, 55, 'product', 9, 2, 'Combo 1 Người', 85000, 2, 'Sốt Mật Ong', 'Cay nhẹ (Chuẩn vị)', '[\"Cốc Sốt Mật Ong (Chấm thêm)\", \"Cốc Sốt Bơ Tỏi (Chấm thêm)\"]', NULL, 170000, '2026-08-31 04:52:45', '2026-08-31 04:52:45'),
(112, 56, 'product', 14, 4, 'Khoai Tây Chiên Giòn', 20000, 2, 'Sốt Chua Ngọt', 'Không cay', NULL, 'Cho nhiều sốt một chút ạ', 40000, '2026-08-30 06:48:45', '2026-08-30 06:48:45'),
(113, 57, 'product', 9, 2, 'Combo 1 Người', 69000, 2, 'Sốt Mật Ong', 'Cay nhiều 🔥', NULL, 'Cho nhiều sốt một chút ạ', 138000, '2026-08-30 07:49:45', '2026-08-30 07:49:45'),
(114, 57, 'product', 3, 2, 'Cơm Gà Sốt Bơ Tỏi', 54000, 2, 'Sốt Mật Ong', 'Không cay', '[\"Thêm Cơm Dẻo Nóng\"]', NULL, 108000, '2026-08-30 07:49:45', '2026-08-30 07:49:45'),
(115, 57, 'product', 10, 4, 'Combo 2 Người', 107000, 1, 'Sốt Chua Ngọt', 'Không cay', '[\"Cốc Sốt Chua Ngọt (Chấm thêm)\"]', NULL, 107000, '2026-08-30 07:49:45', '2026-08-30 07:49:45'),
(116, 58, 'product', 5, 1, 'Gà Sốt Cay Hàn', 45000, 2, 'Sốt Cay Hàn', 'Không cay', NULL, NULL, 90000, '2026-08-30 07:59:45', '2026-08-30 07:59:45'),
(117, 58, 'product', 10, 3, 'Combo 2 Người', 124000, 2, 'Sốt Bơ Tỏi', 'Cay nhẹ (Chuẩn vị)', '[\"Trứng Ốp La Lòng Đào\", \"Phô Mai Mozzarella Kéo Sợi\"]', 'Cho nhiều đá vào cốc nước ngọt', 248000, '2026-08-30 07:59:45', '2026-08-30 07:59:45'),
(118, 59, 'product', 8, 2, 'Gà Sốt Chua Ngọt', 68000, 1, 'Sốt Mật Ong', 'Cay nhiều 🔥', '[\"Phô Mai Mozzarella Kéo Sợi\", \"Cốc Sốt Mật Ong (Chấm thêm)\"]', 'Ít cay, không lấy hành tây', 68000, '2026-08-30 01:15:45', '2026-08-30 01:15:45'),
(119, 59, 'product', 3, 1, 'Cơm Gà Sốt Bơ Tỏi', 49000, 2, 'Sốt Cay Hàn', 'Cay nhẹ (Chuẩn vị)', NULL, 'Cho nhiều đá vào cốc nước ngọt', 98000, '2026-08-30 01:15:45', '2026-08-30 01:15:45'),
(120, 59, 'product', 5, 3, 'Gà Sốt Cay Hàn', 58000, 2, 'Sốt Bơ Tỏi', 'Cay nhiều 🔥', '[\"Thêm Cơm Dẻo Nóng\", \"Cốc Sốt Cay Hàn (Chấm thêm)\"]', 'Cho nhiều đá vào cốc nước ngọt', 116000, '2026-08-30 01:15:45', '2026-08-30 01:15:45'),
(121, 60, 'product', 12, 4, 'Gà Popcorn Lắc Giòn', 35000, 2, 'Sốt Chua Ngọt', 'Cay nhiều 🔥', NULL, 'Ít cay, không lấy hành tây', 70000, '2026-08-29 14:23:45', '2026-08-29 14:23:45'),
(122, 60, 'product', 14, 1, 'Khoai Tây Chiên Giòn', 45000, 2, 'Sốt Cay Hàn', 'Cay nhẹ (Chuẩn vị)', '[\"Phô Mai Mozzarella Kéo Sợi\", \"Kim Chi Hàn Quốc Thanh Mát\"]', NULL, 90000, '2026-08-29 14:23:45', '2026-08-29 14:23:45'),
(123, 61, 'product', 14, 1, 'Khoai Tây Chiên Giòn', 38000, 2, 'Sốt Cay Hàn', 'Không cay', '[\"Thêm Gà Giòn (1 miếng)\", \"Cốc Sốt Cay Hàn (Chấm thêm)\"]', 'Gà chiên giòn rụm giúp mình nhé', 76000, '2026-08-29 05:47:45', '2026-08-29 05:47:45'),
(124, 61, 'product', 16, 1, 'Coca Cola (Lon 320ml)', 12000, 2, 'Sốt Cay Hàn', 'Cay nhiều 🔥', NULL, 'Ít cay, không lấy hành tây', 24000, '2026-08-29 05:47:45', '2026-08-29 05:47:45'),
(125, 61, 'product', 15, 2, 'Trứng Ốp La Lòng Đào', 10000, 2, 'Sốt Mật Ong', 'Không cay', NULL, NULL, 20000, '2026-08-29 05:47:45', '2026-08-29 05:47:45'),
(126, 62, 'product', 5, 2, 'Gà Sốt Cay Hàn', 45000, 2, 'Sốt Mật Ong', 'Cay nhiều 🔥', NULL, 'Cho nhiều sốt một chút ạ', 90000, '2026-08-29 04:47:45', '2026-08-29 04:47:45'),
(127, 63, 'product', 8, 2, 'Gà Sốt Chua Ngọt', 45000, 2, 'Sốt Mật Ong', 'Cay nhẹ (Chuẩn vị)', NULL, 'Cho thêm tương ớt và khăn ướt', 90000, '2026-08-29 12:17:45', '2026-08-29 12:17:45'),
(128, 63, 'product', 11, 4, 'Combo Nhóm (3-4 Người)', 172000, 1, 'Sốt Chua Ngọt', 'Cay nhiều 🔥', '[\"Phô Mai Mozzarella Kéo Sợi\", \"Cốc Sốt Mật Ong (Chấm thêm)\"]', 'Cho nhiều sốt một chút ạ', 172000, '2026-08-29 12:17:45', '2026-08-29 12:17:45'),
(129, 64, 'product', 16, 4, 'Coca Cola (Lon 320ml)', 12000, 2, 'Sốt Chua Ngọt', 'Cay nhiều 🔥', NULL, 'Cho nhiều sốt một chút ạ', 24000, '2026-08-29 10:02:45', '2026-08-29 10:02:45'),
(130, 65, 'product', 14, 2, 'Khoai Tây Chiên Giòn', 28000, 1, 'Sốt Mật Ong', 'Cay nhẹ (Chuẩn vị)', '[\"Cốc Sốt Chua Ngọt (Chấm thêm)\"]', NULL, 28000, '2026-08-29 02:34:45', '2026-08-29 02:34:45'),
(131, 66, 'product', 11, 2, 'Combo Nhóm (3-4 Người)', 149000, 1, 'Sốt Mật Ong', 'Cay vừa', NULL, 'Cho nhiều sốt một chút ạ', 149000, '2026-08-28 12:00:45', '2026-08-28 12:00:45'),
(132, 66, 'product', 5, 1, 'Gà Sốt Cay Hàn', 45000, 1, 'Sốt Cay Hàn', 'Không cay', NULL, NULL, 45000, '2026-08-28 12:00:45', '2026-08-28 12:00:45'),
(133, 67, 'product', 12, 3, 'Gà Popcorn Lắc Giòn', 35000, 1, 'Sốt Bơ Tỏi', 'Cay vừa', NULL, 'Ít cay, không lấy hành tây', 35000, '2026-08-28 02:14:45', '2026-08-28 02:14:45'),
(134, 67, 'product', 14, 4, 'Khoai Tây Chiên Giòn', 43000, 1, 'Sốt Chua Ngọt', 'Cay nhiều 🔥', '[\"Phô Mai Mozzarella Kéo Sợi\", \"Cốc Sốt Cay Hàn (Chấm thêm)\"]', 'Gà chiên giòn rụm giúp mình nhé', 43000, '2026-08-28 02:14:45', '2026-08-28 02:14:45'),
(135, 67, 'product', 4, 4, 'Cơm Gà Sốt Chua Ngọt', 59000, 1, 'Sốt Chua Ngọt', 'Cay vừa', '[\"Trứng Ốp La Lòng Đào\"]', 'Ít cay, không lấy hành tây', 59000, '2026-08-28 02:14:45', '2026-08-28 02:14:45'),
(136, 68, 'product', 17, 1, 'Pepsi (Lon 320ml)', 22000, 2, 'Sốt Cay Hàn', 'Cay nhẹ (Chuẩn vị)', '[\"Thêm Gà Giòn (1 miếng)\"]', 'Cho nhiều đá vào cốc nước ngọt', 44000, '2026-08-28 05:57:45', '2026-08-28 05:57:45'),
(137, 68, 'product', 15, 3, 'Trứng Ốp La Lòng Đào', 10000, 2, 'Sốt Bơ Tỏi', 'Cay nhẹ (Chuẩn vị)', NULL, NULL, 20000, '2026-08-28 05:57:45', '2026-08-28 05:57:45'),
(138, 68, 'product', 1, 2, 'Cơm Gà Sốt Cay Hàn', 65000, 2, 'Sốt Mật Ong', 'Cay nhẹ (Chuẩn vị)', '[\"Cốc Sốt Bơ Tỏi (Chấm thêm)\", \"Cốc Sốt Chua Ngọt (Chấm thêm)\"]', 'Cho thêm tương ớt và khăn ướt', 130000, '2026-08-28 05:57:45', '2026-08-28 05:57:45'),
(139, 69, 'product', 10, 2, 'Combo 2 Người', 99000, 1, 'Sốt Mật Ong', 'Không cay', NULL, NULL, 99000, '2026-08-28 01:38:45', '2026-08-28 01:38:45'),
(140, 70, 'product', 16, 2, 'Coca Cola (Lon 320ml)', 12000, 1, 'Sốt Mật Ong', 'Cay nhẹ (Chuẩn vị)', NULL, NULL, 12000, '2026-08-27 13:06:45', '2026-08-27 13:06:45'),
(141, 70, 'product', 16, 1, 'Coca Cola (Lon 320ml)', 22000, 1, 'Sốt Cay Hàn', 'Cay nhiều 🔥', '[\"Thêm Gà Giòn (1 miếng)\"]', 'Cho thêm tương ớt và khăn ướt', 22000, '2026-08-27 13:06:45', '2026-08-27 13:06:45'),
(142, 71, 'product', 13, 4, 'Gà Rán Giòn (1 Miếng)', 15000, 2, 'Sốt Chua Ngọt', 'Không cay', NULL, 'Cho nhiều đá vào cốc nước ngọt', 30000, '2026-08-27 11:21:45', '2026-08-27 11:21:45'),
(143, 71, 'product', 11, 2, 'Combo Nhóm (3-4 Người)', 167000, 1, 'Sốt Mật Ong', 'Cay nhiều 🔥', '[\"Thêm Gà Giòn (1 miếng)\", \"Cốc Sốt Mật Ong (Chấm thêm)\"]', NULL, 167000, '2026-08-27 11:21:45', '2026-08-27 11:21:45'),
(144, 72, 'product', 15, 3, 'Trứng Ốp La Lòng Đào', 18000, 2, 'Sốt Bơ Tỏi', 'Cay nhiều 🔥', '[\"Cốc Sốt Bơ Tỏi (Chấm thêm)\"]', 'Ít cay, không lấy hành tây', 36000, '2026-08-26 02:56:45', '2026-08-26 02:56:45'),
(145, 72, 'product', 14, 4, 'Khoai Tây Chiên Giòn', 25000, 2, 'Sốt Chua Ngọt', 'Cay nhiều 🔥', '[\"Thêm Cơm Dẻo Nóng\"]', NULL, 50000, '2026-08-26 02:56:45', '2026-08-26 02:56:45'),
(146, 73, 'product', 8, 3, 'Gà Sốt Chua Ngọt', 70000, 1, 'Sốt Bơ Tỏi', 'Cay vừa', '[\"Trứng Ốp La Lòng Đào\", \"Phô Mai Mozzarella Kéo Sợi\"]', 'Ít cay, không lấy hành tây', 70000, '2026-08-26 08:54:45', '2026-08-26 08:54:45'),
(147, 73, 'product', 13, 3, 'Gà Rán Giòn (1 Miếng)', 38000, 2, 'Sốt Bơ Tỏi', 'Cay vừa', '[\"Phô Mai Mozzarella Kéo Sợi\", \"Cốc Sốt Chua Ngọt (Chấm thêm)\"]', NULL, 76000, '2026-08-26 08:54:45', '2026-08-26 08:54:45'),
(148, 73, 'product', 12, 4, 'Gà Popcorn Lắc Giòn', 43000, 1, 'Sốt Chua Ngọt', 'Cay nhẹ (Chuẩn vị)', '[\"Cốc Sốt Bơ Tỏi (Chấm thêm)\"]', 'Gà chiên giòn rụm giúp mình nhé', 43000, '2026-08-26 08:54:45', '2026-08-26 08:54:45'),
(149, 74, 'product', 17, 1, 'Pepsi (Lon 320ml)', 37000, 2, 'Sốt Cay Hàn', 'Cay nhẹ (Chuẩn vị)', '[\"Phô Mai Mozzarella Kéo Sợi\", \"Kim Chi Hàn Quốc Thanh Mát\"]', 'Cho nhiều sốt một chút ạ', 74000, '2026-08-26 14:32:45', '2026-08-26 14:32:45'),
(150, 75, 'product', 13, 2, 'Gà Rán Giòn (1 Miếng)', 33000, 1, 'Sốt Mật Ong', 'Cay nhiều 🔥', '[\"Trứng Ốp La Lòng Đào\", \"Cốc Sốt Cay Hàn (Chấm thêm)\"]', 'Cho nhiều đá vào cốc nước ngọt', 33000, '2026-08-26 11:38:45', '2026-08-26 11:38:45'),
(151, 76, 'product', 7, 2, 'Gà Sốt Bơ Tỏi', 45000, 1, 'Sốt Mật Ong', 'Không cay', NULL, 'Gà chiên giòn rụm giúp mình nhé', 45000, '2026-08-25 04:49:45', '2026-08-25 04:49:45'),
(152, 77, 'product', 12, 1, 'Gà Popcorn Lắc Giòn', 35000, 1, 'Sốt Cay Hàn', 'Không cay', NULL, 'Cho thêm tương ớt và khăn ướt', 35000, '2026-08-25 02:42:45', '2026-08-25 02:42:45'),
(153, 77, 'product', 12, 1, 'Gà Popcorn Lắc Giòn', 43000, 1, 'Sốt Cay Hàn', 'Không cay', '[\"Cốc Sốt Chua Ngọt (Chấm thêm)\"]', 'Gà chiên giòn rụm giúp mình nhé', 43000, '2026-08-25 02:42:45', '2026-08-25 02:42:45'),
(154, 78, 'product', 17, 1, 'Pepsi (Lon 320ml)', 30000, 1, 'Sốt Cay Hàn', 'Không cay', '[\"Kim Chi Hàn Quốc Thanh Mát\", \"Cốc Sốt Bơ Tỏi (Chấm thêm)\"]', 'Cho nhiều đá vào cốc nước ngọt', 30000, '2026-08-25 01:32:45', '2026-08-25 01:32:45'),
(155, 78, 'product', 7, 3, 'Gà Sốt Bơ Tỏi', 45000, 2, 'Sốt Bơ Tỏi', 'Cay vừa', NULL, 'Cho thêm tương ớt và khăn ướt', 90000, '2026-08-25 01:32:45', '2026-08-25 01:32:45'),
(156, 78, 'product', 4, 3, 'Cơm Gà Sốt Chua Ngọt', 59000, 1, 'Sốt Bơ Tỏi', 'Cay nhiều 🔥', '[\"Trứng Ốp La Lòng Đào\"]', NULL, 59000, '2026-08-25 01:32:45', '2026-08-25 01:32:45'),
(157, 79, 'product', 3, 4, 'Cơm Gà Sốt Bơ Tỏi', 62000, 2, 'Sốt Chua Ngọt', 'Không cay', '[\"Thêm Cơm Dẻo Nóng\", \"Cốc Sốt Chua Ngọt (Chấm thêm)\"]', 'Cho nhiều đá vào cốc nước ngọt', 124000, '2026-08-24 01:00:45', '2026-08-24 01:00:45'),
(158, 79, 'product', 16, 3, 'Coca Cola (Lon 320ml)', 12000, 2, 'Sốt Bơ Tỏi', 'Cay nhiều 🔥', NULL, 'Ít cay, không lấy hành tây', 24000, '2026-08-24 01:00:45', '2026-08-24 01:00:45'),
(159, 79, 'product', 10, 1, 'Combo 2 Người', 114000, 2, 'Sốt Cay Hàn', 'Cay nhiều 🔥', '[\"Phô Mai Mozzarella Kéo Sợi\"]', 'Cho nhiều sốt một chút ạ', 228000, '2026-08-24 01:00:45', '2026-08-24 01:00:45'),
(160, 80, 'product', 11, 3, 'Combo Nhóm (3-4 Người)', 149000, 1, 'Sốt Bơ Tỏi', 'Không cay', NULL, 'Ít cay, không lấy hành tây', 149000, '2026-08-24 03:35:45', '2026-08-24 03:35:45'),
(161, 80, 'product', 8, 1, 'Gà Sốt Chua Ngọt', 45000, 2, 'Sốt Cay Hàn', 'Cay vừa', NULL, NULL, 90000, '2026-08-24 03:35:45', '2026-08-24 03:35:45'),
(162, 80, 'product', 12, 2, 'Gà Popcorn Lắc Giòn', 53000, 1, 'Sốt Mật Ong', 'Không cay', '[\"Trứng Ốp La Lòng Đào\", \"Cốc Sốt Bơ Tỏi (Chấm thêm)\"]', 'Cho nhiều đá vào cốc nước ngọt', 53000, '2026-08-24 03:35:45', '2026-08-24 03:35:45'),
(163, 81, 'product', 5, 3, 'Gà Sốt Cay Hàn', 45000, 2, 'Sốt Bơ Tỏi', 'Cay vừa', NULL, NULL, 90000, '2026-08-23 01:58:45', '2026-08-23 01:58:45'),
(164, 82, 'product', 16, 4, 'Coca Cola (Lon 320ml)', 25000, 1, 'Sốt Chua Ngọt', 'Cay nhẹ (Chuẩn vị)', '[\"Thêm Cơm Dẻo Nóng\", \"Cốc Sốt Cay Hàn (Chấm thêm)\"]', 'Cho thêm tương ớt và khăn ướt', 25000, '2026-08-23 09:39:45', '2026-08-23 09:39:45'),
(165, 82, 'product', 16, 3, 'Coca Cola (Lon 320ml)', 22000, 1, 'Sốt Bơ Tỏi', 'Cay nhẹ (Chuẩn vị)', '[\"Thêm Gà Giòn (1 miếng)\"]', 'Cho nhiều sốt một chút ạ', 22000, '2026-08-23 09:39:45', '2026-08-23 09:39:45'),
(166, 82, 'product', 16, 3, 'Coca Cola (Lon 320ml)', 25000, 1, 'Sốt Bơ Tỏi', 'Không cay', '[\"Thêm Cơm Dẻo Nóng\", \"Cốc Sốt Mật Ong (Chấm thêm)\"]', 'Cho nhiều sốt một chút ạ', 25000, '2026-08-23 09:39:45', '2026-08-23 09:39:45'),
(167, 83, 'product', 10, 1, 'Combo 2 Người', 99000, 2, 'Sốt Cay Hàn', 'Cay vừa', NULL, 'Cho nhiều sốt một chút ạ', 198000, '2026-08-23 13:31:45', '2026-08-23 13:31:45'),
(168, 83, 'product', 2, 3, 'Cơm Gà Sốt Mật Ong', 49000, 2, 'Sốt Bơ Tỏi', 'Cay vừa', NULL, 'Ít cay, không lấy hành tây', 98000, '2026-08-23 13:31:45', '2026-08-23 13:31:45'),
(169, 83, 'product', 7, 3, 'Gà Sốt Bơ Tỏi', 45000, 1, 'Sốt Bơ Tỏi', 'Cay vừa', NULL, 'Gà chiên giòn rụm giúp mình nhé', 45000, '2026-08-23 13:31:45', '2026-08-23 13:31:45'),
(170, 84, 'product', 9, 3, 'Combo 1 Người', 69000, 1, 'Sốt Bơ Tỏi', 'Cay nhiều 🔥', NULL, 'Ít cay, không lấy hành tây', 69000, '2026-08-23 14:19:45', '2026-08-23 14:19:45'),
(171, 84, 'product', 4, 1, 'Cơm Gà Sốt Chua Ngọt', 49000, 1, 'Sốt Cay Hàn', 'Không cay', NULL, 'Cho nhiều sốt một chút ạ', 49000, '2026-08-23 14:19:45', '2026-08-23 14:19:45'),
(172, 84, 'product', 14, 3, 'Khoai Tây Chiên Giòn', 20000, 1, 'Sốt Bơ Tỏi', 'Cay nhiều 🔥', NULL, 'Cho nhiều sốt một chút ạ', 20000, '2026-08-23 14:19:45', '2026-08-23 14:19:45'),
(173, 85, 'product', 6, 2, 'Gà Sốt Mật Ong', 65000, 1, 'Sốt Mật Ong', 'Không cay', '[\"Trứng Ốp La Lòng Đào\", \"Thêm Gà Giòn (1 miếng)\"]', 'Gà chiên giòn rụm giúp mình nhé', 65000, '2026-08-23 02:16:45', '2026-08-23 02:16:45'),
(174, 85, 'product', 15, 4, 'Trứng Ốp La Lòng Đào', 10000, 2, 'Sốt Chua Ngọt', 'Cay nhẹ (Chuẩn vị)', NULL, 'Gà chiên giòn rụm giúp mình nhé', 20000, '2026-08-23 02:16:45', '2026-08-23 02:16:45'),
(175, 86, 'product', 4, 1, 'Cơm Gà Sốt Chua Ngọt', 49000, 1, 'Sốt Cay Hàn', 'Cay vừa', NULL, NULL, 49000, '2026-08-23 12:03:45', '2026-08-23 12:03:45'),
(176, 86, 'product', 1, 3, 'Cơm Gà Sốt Cay Hàn', 62000, 2, 'Sốt Bơ Tỏi', 'Cay vừa', '[\"Thêm Cơm Dẻo Nóng\", \"Cốc Sốt Mật Ong (Chấm thêm)\"]', NULL, 124000, '2026-08-23 12:03:45', '2026-08-23 12:03:45'),
(177, 87, 'product', 5, 2, 'Gà Sốt Cay Hàn', 55000, 2, 'Sốt Mật Ong', 'Cay vừa', '[\"Trứng Ốp La Lòng Đào\"]', 'Cho nhiều đá vào cốc nước ngọt', 110000, '2026-08-22 05:38:45', '2026-08-22 05:38:45'),
(178, 87, 'product', 2, 2, 'Cơm Gà Sốt Mật Ong', 49000, 1, 'Sốt Mật Ong', 'Cay nhiều 🔥', NULL, NULL, 49000, '2026-08-22 05:38:45', '2026-08-22 05:38:45'),
(179, 88, 'product', 9, 1, 'Combo 1 Người', 77000, 1, 'Sốt Cay Hàn', 'Cay nhẹ (Chuẩn vị)', '[\"Cốc Sốt Chua Ngọt (Chấm thêm)\"]', 'Cho nhiều đá vào cốc nước ngọt', 77000, '2026-08-22 02:27:45', '2026-08-22 02:27:45'),
(180, 88, 'product', 8, 1, 'Gà Sốt Chua Ngọt', 63000, 2, 'Sốt Cay Hàn', 'Cay nhiều 🔥', '[\"Trứng Ốp La Lòng Đào\", \"Cốc Sốt Bơ Tỏi (Chấm thêm)\"]', 'Cho nhiều đá vào cốc nước ngọt', 126000, '2026-08-22 02:27:45', '2026-08-22 02:27:45'),
(181, 89, 'product', 9, 1, 'Combo 1 Người', 69000, 1, 'Sốt Cay Hàn', 'Không cay', NULL, 'Gà chiên giòn rụm giúp mình nhé', 69000, '2026-08-22 10:01:45', '2026-08-22 10:01:45'),
(182, 89, 'product', 2, 2, 'Cơm Gà Sốt Mật Ong', 57000, 1, 'Sốt Mật Ong', 'Cay nhiều 🔥', '[\"Cốc Sốt Mật Ong (Chấm thêm)\"]', 'Cho thêm tương ớt và khăn ướt', 57000, '2026-08-22 10:01:45', '2026-08-22 10:01:45'),
(183, 90, 'product', 11, 2, 'Combo Nhóm (3-4 Người)', 149000, 2, 'Sốt Mật Ong', 'Cay vừa', NULL, NULL, 298000, '2026-08-22 03:23:45', '2026-08-22 03:23:45'),
(184, 91, 'product', 14, 1, 'Khoai Tây Chiên Giòn', 28000, 1, 'Sốt Cay Hàn', 'Cay vừa', '[\"Cốc Sốt Chua Ngọt (Chấm thêm)\"]', 'Ít cay, không lấy hành tây', 28000, '2026-08-22 12:50:45', '2026-08-22 12:50:45'),
(185, 91, 'product', 1, 2, 'Cơm Gà Sốt Cay Hàn', 49000, 2, 'Sốt Mật Ong', 'Cay nhẹ (Chuẩn vị)', NULL, NULL, 98000, '2026-08-22 12:50:45', '2026-08-22 12:50:45'),
(186, 91, 'product', 17, 2, 'Pepsi (Lon 320ml)', 32000, 1, 'Sốt Mật Ong', 'Cay nhẹ (Chuẩn vị)', '[\"Trứng Ốp La Lòng Đào\", \"Thêm Gà Giòn (1 miếng)\"]', 'Ít cay, không lấy hành tây', 32000, '2026-08-22 12:50:45', '2026-08-22 12:50:45'),
(187, 92, 'product', 16, 4, 'Coca Cola (Lon 320ml)', 12000, 1, 'Sốt Chua Ngọt', 'Cay nhiều 🔥', NULL, 'Cho thêm tương ớt và khăn ướt', 12000, '2026-08-22 11:40:45', '2026-08-22 11:40:45'),
(188, 92, 'product', 13, 3, 'Gà Rán Giòn (1 Miếng)', 28000, 1, 'Sốt Bơ Tỏi', 'Cay nhẹ (Chuẩn vị)', '[\"Thêm Cơm Dẻo Nóng\", \"Cốc Sốt Cay Hàn (Chấm thêm)\"]', NULL, 28000, '2026-08-22 11:40:45', '2026-08-22 11:40:45'),
(189, 92, 'product', 6, 2, 'Gà Sốt Mật Ong', 45000, 2, 'Sốt Mật Ong', 'Cay vừa', NULL, 'Gà chiên giòn rụm giúp mình nhé', 90000, '2026-08-22 11:40:45', '2026-08-22 11:40:45'),
(190, 93, 'product', 12, 2, 'Gà Popcorn Lắc Giòn', 35000, 2, 'Sốt Mật Ong', 'Cay vừa', NULL, 'Gà chiên giòn rụm giúp mình nhé', 70000, '2026-08-22 13:29:45', '2026-08-22 13:29:45'),
(191, 93, 'product', 17, 1, 'Pepsi (Lon 320ml)', 12000, 2, 'Sốt Cay Hàn', 'Cay nhiều 🔥', NULL, 'Cho nhiều sốt một chút ạ', 24000, '2026-08-22 13:29:45', '2026-08-22 13:29:45'),
(192, 93, 'product', 14, 4, 'Khoai Tây Chiên Giòn', 20000, 1, 'Sốt Chua Ngọt', 'Cay vừa', NULL, 'Cho thêm tương ớt và khăn ướt', 20000, '2026-08-22 13:29:45', '2026-08-22 13:29:45'),
(193, 94, 'product', 14, 4, 'Khoai Tây Chiên Giòn', 20000, 1, 'Sốt Chua Ngọt', 'Cay vừa', NULL, 'Cho nhiều đá vào cốc nước ngọt', 20000, '2026-08-21 10:14:45', '2026-08-21 10:14:45'),
(194, 94, 'product', 14, 4, 'Khoai Tây Chiên Giòn', 28000, 1, 'Sốt Chua Ngọt', 'Cay vừa', '[\"Cốc Sốt Mật Ong (Chấm thêm)\"]', 'Cho thêm tương ớt và khăn ướt', 28000, '2026-08-21 10:14:45', '2026-08-21 10:14:45'),
(195, 95, 'product', 6, 1, 'Gà Sốt Mật Ong', 53000, 1, 'Sốt Cay Hàn', 'Cay nhẹ (Chuẩn vị)', '[\"Cốc Sốt Bơ Tỏi (Chấm thêm)\"]', 'Cho nhiều đá vào cốc nước ngọt', 53000, '2026-08-21 13:11:45', '2026-08-21 13:11:45'),
(196, 95, 'product', 1, 4, 'Cơm Gà Sốt Cay Hàn', 49000, 1, 'Sốt Chua Ngọt', 'Cay nhiều 🔥', NULL, 'Ít cay, không lấy hành tây', 49000, '2026-08-21 13:11:45', '2026-08-21 13:11:45'),
(197, 96, 'product', 4, 4, 'Cơm Gà Sốt Chua Ngọt', 59000, 1, 'Sốt Chua Ngọt', 'Cay nhiều 🔥', '[\"Kim Chi Hàn Quốc Thanh Mát\"]', 'Cho nhiều đá vào cốc nước ngọt', 59000, '2026-08-20 07:09:45', '2026-08-20 07:09:45'),
(198, 96, 'product', 12, 3, 'Gà Popcorn Lắc Giòn', 45000, 2, 'Sốt Bơ Tỏi', 'Cay nhẹ (Chuẩn vị)', '[\"Kim Chi Hàn Quốc Thanh Mát\"]', NULL, 90000, '2026-08-20 07:09:45', '2026-08-20 07:09:45'),
(199, 97, 'product', 4, 3, 'Cơm Gà Sốt Chua Ngọt', 67000, 2, 'Sốt Bơ Tỏi', 'Cay nhẹ (Chuẩn vị)', '[\"Kim Chi Hàn Quốc Thanh Mát\", \"Cốc Sốt Mật Ong (Chấm thêm)\"]', 'Ít cay, không lấy hành tây', 134000, '2026-08-20 03:33:45', '2026-08-20 03:33:45'),
(200, 98, 'product', 10, 1, 'Combo 2 Người', 99000, 1, 'Sốt Cay Hàn', 'Cay nhẹ (Chuẩn vị)', NULL, NULL, 99000, '2026-08-20 02:30:45', '2026-08-20 02:30:45'),
(201, 98, 'product', 8, 2, 'Gà Sốt Chua Ngọt', 53000, 1, 'Sốt Mật Ong', 'Cay nhẹ (Chuẩn vị)', '[\"Cốc Sốt Cay Hàn (Chấm thêm)\"]', NULL, 53000, '2026-08-20 02:30:45', '2026-08-20 02:30:45'),
(202, 98, 'product', 15, 3, 'Trứng Ốp La Lòng Đào', 18000, 2, 'Sốt Bơ Tỏi', 'Cay nhẹ (Chuẩn vị)', '[\"Cốc Sốt Mật Ong (Chấm thêm)\"]', 'Cho thêm tương ớt và khăn ướt', 36000, '2026-08-20 02:30:45', '2026-08-20 02:30:45'),
(203, 99, 'product', 8, 2, 'Gà Sốt Chua Ngọt', 50000, 2, 'Sốt Mật Ong', 'Cay vừa', '[\"Thêm Cơm Dẻo Nóng\"]', 'Cho thêm tương ớt và khăn ướt', 100000, '2026-08-20 03:11:45', '2026-08-20 03:11:45'),
(204, 99, 'product', 10, 1, 'Combo 2 Người', 99000, 1, 'Sốt Cay Hàn', 'Cay nhẹ (Chuẩn vị)', NULL, NULL, 99000, '2026-08-20 03:11:45', '2026-08-20 03:11:45'),
(205, 100, 'product', 7, 1, 'Gà Sốt Bơ Tỏi', 45000, 1, 'Sốt Cay Hàn', 'Cay nhiều 🔥', NULL, 'Cho nhiều đá vào cốc nước ngọt', 45000, '2026-08-19 10:27:45', '2026-08-19 10:27:45'),
(206, 101, 'product', 3, 4, 'Cơm Gà Sốt Bơ Tỏi', 49000, 2, 'Sốt Chua Ngọt', 'Cay vừa', NULL, 'Cho thêm tương ớt và khăn ướt', 98000, '2026-08-19 06:03:45', '2026-08-19 06:03:45'),
(207, 102, 'product', 3, 4, 'Cơm Gà Sốt Bơ Tỏi', 49000, 2, 'Sốt Chua Ngọt', 'Cay vừa', NULL, 'Gà chiên giòn rụm giúp mình nhé', 98000, '2026-08-18 05:54:45', '2026-08-18 05:54:45'),
(208, 102, 'product', 2, 3, 'Cơm Gà Sốt Mật Ong', 69000, 2, 'Sốt Bơ Tỏi', 'Cay vừa', '[\"Trứng Ốp La Lòng Đào\", \"Thêm Gà Giòn (1 miếng)\"]', NULL, 138000, '2026-08-18 05:54:45', '2026-08-18 05:54:45'),
(209, 102, 'product', 7, 4, 'Gà Sốt Bơ Tỏi', 45000, 1, 'Sốt Chua Ngọt', 'Cay nhẹ (Chuẩn vị)', NULL, 'Cho nhiều đá vào cốc nước ngọt', 45000, '2026-08-18 05:54:45', '2026-08-18 05:54:45'),
(210, 103, 'product', 5, 3, 'Gà Sốt Cay Hàn', 55000, 2, 'Sốt Bơ Tỏi', 'Cay vừa', '[\"Thêm Gà Giòn (1 miếng)\"]', 'Ít cay, không lấy hành tây', 110000, '2026-08-18 02:23:45', '2026-08-18 02:23:45'),
(211, 103, 'product', 10, 3, 'Combo 2 Người', 99000, 2, 'Sốt Bơ Tỏi', 'Không cay', NULL, 'Cho thêm tương ớt và khăn ướt', 198000, '2026-08-18 02:23:45', '2026-08-18 02:23:45'),
(212, 103, 'product', 10, 1, 'Combo 2 Người', 99000, 1, 'Sốt Cay Hàn', 'Không cay', NULL, 'Cho nhiều đá vào cốc nước ngọt', 99000, '2026-08-18 02:23:45', '2026-08-18 02:23:45'),
(213, 104, 'product', 13, 4, 'Gà Rán Giòn (1 Miếng)', 15000, 2, 'Sốt Chua Ngọt', 'Cay vừa', NULL, 'Gà chiên giòn rụm giúp mình nhé', 30000, '2026-08-18 02:05:45', '2026-08-18 02:05:45'),
(214, 104, 'product', 4, 1, 'Cơm Gà Sốt Chua Ngọt', 49000, 1, 'Sốt Cay Hàn', 'Cay vừa', NULL, 'Cho nhiều đá vào cốc nước ngọt', 49000, '2026-08-18 02:05:45', '2026-08-18 02:05:45'),
(215, 105, 'product', 1, 4, 'Cơm Gà Sốt Cay Hàn', 49000, 1, 'Sốt Chua Ngọt', 'Cay vừa', NULL, 'Cho nhiều sốt một chút ạ', 49000, '2026-08-17 03:30:45', '2026-08-17 03:30:45'),
(216, 105, 'product', 10, 3, 'Combo 2 Người', 99000, 2, 'Sốt Bơ Tỏi', 'Cay nhiều 🔥', NULL, 'Cho nhiều đá vào cốc nước ngọt', 198000, '2026-08-17 03:30:45', '2026-08-17 03:30:45'),
(217, 106, 'product', 4, 2, 'Cơm Gà Sốt Chua Ngọt', 69000, 2, 'Sốt Mật Ong', 'Cay nhẹ (Chuẩn vị)', '[\"Trứng Ốp La Lòng Đào\", \"Thêm Gà Giòn (1 miếng)\"]', NULL, 138000, '2026-08-17 06:31:45', '2026-08-17 06:31:45'),
(218, 106, 'product', 11, 1, 'Combo Nhóm (3-4 Người)', 149000, 1, 'Sốt Cay Hàn', 'Cay nhiều 🔥', NULL, 'Cho nhiều sốt một chút ạ', 149000, '2026-08-17 06:31:45', '2026-08-17 06:31:45'),
(219, 107, 'product', 15, 1, 'Trứng Ốp La Lòng Đào', 10000, 1, 'Sốt Cay Hàn', 'Cay nhẹ (Chuẩn vị)', NULL, NULL, 10000, '2026-08-16 13:34:45', '2026-08-16 13:34:45'),
(220, 107, 'product', 16, 4, 'Coca Cola (Lon 320ml)', 12000, 1, 'Sốt Chua Ngọt', 'Cay vừa', NULL, 'Cho thêm tương ớt và khăn ướt', 12000, '2026-08-16 13:34:45', '2026-08-16 13:34:45'),
(221, 107, 'product', 13, 2, 'Gà Rán Giòn (1 Miếng)', 33000, 2, 'Sốt Mật Ong', 'Cay nhẹ (Chuẩn vị)', '[\"Thêm Gà Giòn (1 miếng)\", \"Cốc Sốt Cay Hàn (Chấm thêm)\"]', 'Ít cay, không lấy hành tây', 66000, '2026-08-16 13:34:45', '2026-08-16 13:34:45'),
(222, 108, 'product', 13, 3, 'Gà Rán Giòn (1 Miếng)', 15000, 1, 'Sốt Bơ Tỏi', 'Cay vừa', NULL, 'Cho thêm tương ớt và khăn ướt', 15000, '2026-08-16 01:50:45', '2026-08-16 01:50:45'),
(223, 109, 'product', 12, 4, 'Gà Popcorn Lắc Giòn', 35000, 2, 'Sốt Chua Ngọt', 'Cay nhiều 🔥', NULL, 'Gà chiên giòn rụm giúp mình nhé', 70000, '2026-08-16 07:49:45', '2026-08-16 07:49:45'),
(224, 110, 'product', 13, 2, 'Gà Rán Giòn (1 Miếng)', 15000, 1, 'Sốt Mật Ong', 'Cay nhẹ (Chuẩn vị)', NULL, 'Cho thêm tương ớt và khăn ướt', 15000, '2026-08-16 06:41:45', '2026-08-16 06:41:45'),
(225, 111, 'product', 15, 4, 'Trứng Ốp La Lòng Đào', 28000, 1, 'Sốt Chua Ngọt', 'Cay vừa', '[\"Trứng Ốp La Lòng Đào\", \"Cốc Sốt Mật Ong (Chấm thêm)\"]', NULL, 28000, '2026-08-15 01:39:45', '2026-08-15 01:39:45'),
(226, 111, 'product', 15, 2, 'Trứng Ốp La Lòng Đào', 18000, 1, 'Sốt Mật Ong', 'Không cay', '[\"Cốc Sốt Bơ Tỏi (Chấm thêm)\"]', NULL, 18000, '2026-08-15 01:39:45', '2026-08-15 01:39:45'),
(227, 111, 'product', 4, 4, 'Cơm Gà Sốt Chua Ngọt', 67000, 2, 'Sốt Chua Ngọt', 'Cay nhẹ (Chuẩn vị)', '[\"Thêm Gà Giòn (1 miếng)\", \"Cốc Sốt Cay Hàn (Chấm thêm)\"]', NULL, 134000, '2026-08-15 01:39:45', '2026-08-15 01:39:45'),
(228, 112, 'product', 9, 3, 'Combo 1 Người', 69000, 2, 'Sốt Bơ Tỏi', 'Cay nhẹ (Chuẩn vị)', NULL, 'Gà chiên giòn rụm giúp mình nhé', 138000, '2026-08-15 09:27:45', '2026-08-15 09:27:45'),
(229, 113, 'product', 2, 1, 'Cơm Gà Sốt Mật Ong', 72000, 2, 'Sốt Cay Hàn', 'Không cay', '[\"Phô Mai Mozzarella Kéo Sợi\", \"Cốc Sốt Bơ Tỏi (Chấm thêm)\"]', 'Cho nhiều sốt một chút ạ', 144000, '2026-08-15 13:56:45', '2026-08-15 13:56:45'),
(230, 114, 'product', 13, 4, 'Gà Rán Giòn (1 Miếng)', 38000, 2, 'Sốt Chua Ngọt', 'Không cay', '[\"Phô Mai Mozzarella Kéo Sợi\", \"Cốc Sốt Bơ Tỏi (Chấm thêm)\"]', NULL, 76000, '2026-08-15 02:31:45', '2026-08-15 02:31:45'),
(231, 115, 'product', 11, 4, 'Combo Nhóm (3-4 Người)', 149000, 2, 'Sốt Chua Ngọt', 'Cay nhiều 🔥', NULL, 'Cho nhiều sốt một chút ạ', 298000, '2026-08-14 06:02:45', '2026-08-14 06:02:45'),
(232, 115, 'product', 2, 2, 'Cơm Gà Sốt Mật Ong', 49000, 1, 'Sốt Mật Ong', 'Không cay', NULL, 'Cho thêm tương ớt và khăn ướt', 49000, '2026-08-14 06:02:45', '2026-08-14 06:02:45'),
(233, 115, 'product', 13, 4, 'Gà Rán Giòn (1 Miếng)', 15000, 1, 'Sốt Chua Ngọt', 'Cay nhiều 🔥', NULL, NULL, 15000, '2026-08-14 06:02:45', '2026-08-14 06:02:45'),
(234, 116, 'product', 11, 1, 'Combo Nhóm (3-4 Người)', 149000, 2, 'Sốt Cay Hàn', 'Cay nhẹ (Chuẩn vị)', NULL, NULL, 298000, '2026-08-14 05:33:45', '2026-08-14 05:33:45'),
(235, 116, 'product', 8, 3, 'Gà Sốt Chua Ngọt', 61000, 2, 'Sốt Bơ Tỏi', 'Cay vừa', '[\"Cốc Sốt Cay Hàn (Chấm thêm)\", \"Cốc Sốt Mật Ong (Chấm thêm)\"]', NULL, 122000, '2026-08-14 05:33:45', '2026-08-14 05:33:45'),
(236, 116, 'product', 17, 2, 'Pepsi (Lon 320ml)', 30000, 1, 'Sốt Mật Ong', 'Không cay', '[\"Trứng Ốp La Lòng Đào\", \"Cốc Sốt Mật Ong (Chấm thêm)\"]', 'Cho nhiều đá vào cốc nước ngọt', 30000, '2026-08-14 05:33:45', '2026-08-14 05:33:45'),
(237, 117, 'product', 12, 3, 'Gà Popcorn Lắc Giòn', 35000, 2, 'Sốt Bơ Tỏi', 'Cay vừa', NULL, NULL, 70000, '2026-08-14 09:38:45', '2026-08-14 09:38:45'),
(238, 118, 'product', 1, 3, 'Cơm Gà Sốt Cay Hàn', 69000, 2, 'Sốt Bơ Tỏi', 'Cay nhiều 🔥', '[\"Thêm Cơm Dẻo Nóng\", \"Phô Mai Mozzarella Kéo Sợi\"]', 'Ít cay, không lấy hành tây', 138000, '2026-08-13 03:13:45', '2026-08-13 03:13:45'),
(239, 118, 'product', 15, 2, 'Trứng Ốp La Lòng Đào', 20000, 2, 'Sốt Mật Ong', 'Cay nhiều 🔥', '[\"Kim Chi Hàn Quốc Thanh Mát\"]', NULL, 40000, '2026-08-13 03:13:45', '2026-08-13 03:13:45'),
(240, 119, 'product', 16, 4, 'Coca Cola (Lon 320ml)', 22000, 1, 'Sốt Chua Ngọt', 'Không cay', '[\"Thêm Gà Giòn (1 miếng)\"]', 'Cho nhiều sốt một chút ạ', 22000, '2026-08-13 09:50:45', '2026-08-13 09:50:45'),
(241, 119, 'product', 7, 2, 'Gà Sốt Bơ Tỏi', 45000, 2, 'Sốt Mật Ong', 'Không cay', NULL, 'Cho nhiều sốt một chút ạ', 90000, '2026-08-13 09:50:45', '2026-08-13 09:50:45'),
(242, 119, 'product', 2, 1, 'Cơm Gà Sốt Mật Ong', 49000, 2, 'Sốt Cay Hàn', 'Cay nhẹ (Chuẩn vị)', NULL, 'Cho nhiều sốt một chút ạ', 98000, '2026-08-13 09:50:45', '2026-08-13 09:50:45'),
(243, 120, 'product', 6, 4, 'Gà Sốt Mật Ong', 45000, 2, 'Sốt Chua Ngọt', 'Cay vừa', NULL, NULL, 90000, '2026-08-13 01:07:45', '2026-08-13 01:07:45'),
(244, 120, 'product', 14, 3, 'Khoai Tây Chiên Giòn', 20000, 2, 'Sốt Bơ Tỏi', 'Cay vừa', NULL, NULL, 40000, '2026-08-13 01:07:45', '2026-08-13 01:07:45'),
(245, 120, 'product', 9, 2, 'Combo 1 Người', 84000, 2, 'Sốt Mật Ong', 'Cay vừa', '[\"Thêm Cơm Dẻo Nóng\", \"Thêm Gà Giòn (1 miếng)\"]', 'Cho nhiều đá vào cốc nước ngọt', 168000, '2026-08-13 01:07:45', '2026-08-13 01:07:45'),
(246, 121, 'product', 15, 1, 'Trứng Ốp La Lòng Đào', 18000, 1, 'Sốt Cay Hàn', 'Không cay', '[\"Cốc Sốt Chua Ngọt (Chấm thêm)\"]', NULL, 18000, '2026-08-12 05:16:45', '2026-08-12 05:16:45'),
(247, 121, 'product', 9, 1, 'Combo 1 Người', 79000, 1, 'Sốt Cay Hàn', 'Không cay', '[\"Trứng Ốp La Lòng Đào\"]', NULL, 79000, '2026-08-12 05:16:45', '2026-08-12 05:16:45'),
(248, 121, 'product', 4, 4, 'Cơm Gà Sốt Chua Ngọt', 72000, 2, 'Sốt Chua Ngọt', 'Cay nhiều 🔥', '[\"Phô Mai Mozzarella Kéo Sợi\", \"Cốc Sốt Cay Hàn (Chấm thêm)\"]', NULL, 144000, '2026-08-12 05:16:45', '2026-08-12 05:16:45'),
(249, 122, 'product', 15, 1, 'Trứng Ốp La Lòng Đào', 18000, 1, 'Sốt Cay Hàn', 'Cay nhẹ (Chuẩn vị)', '[\"Cốc Sốt Cay Hàn (Chấm thêm)\"]', 'Cho nhiều sốt một chút ạ', 18000, '2026-08-12 10:02:45', '2026-08-12 10:02:45'),
(250, 122, 'product', 5, 2, 'Gà Sốt Cay Hàn', 45000, 1, 'Sốt Mật Ong', 'Cay nhiều 🔥', NULL, NULL, 45000, '2026-08-12 10:02:45', '2026-08-12 10:02:45'),
(251, 122, 'product', 11, 4, 'Combo Nhóm (3-4 Người)', 149000, 1, 'Sốt Chua Ngọt', 'Cay nhiều 🔥', NULL, NULL, 149000, '2026-08-12 10:02:45', '2026-08-12 10:02:45'),
(252, 123, 'product', 8, 1, 'Gà Sốt Chua Ngọt', 53000, 2, 'Sốt Cay Hàn', 'Cay nhiều 🔥', '[\"Cốc Sốt Bơ Tỏi (Chấm thêm)\"]', 'Gà chiên giòn rụm giúp mình nhé', 106000, '2026-08-12 09:43:45', '2026-08-12 09:43:45'),
(253, 123, 'product', 2, 4, 'Cơm Gà Sốt Mật Ong', 49000, 1, 'Sốt Chua Ngọt', 'Cay vừa', NULL, NULL, 49000, '2026-08-12 09:43:45', '2026-08-12 09:43:45'),
(254, 123, 'product', 16, 4, 'Coca Cola (Lon 320ml)', 12000, 1, 'Sốt Chua Ngọt', 'Cay vừa', NULL, 'Cho nhiều đá vào cốc nước ngọt', 12000, '2026-08-12 09:43:45', '2026-08-12 09:43:45'),
(255, 124, 'product', 9, 4, 'Combo 1 Người', 69000, 2, 'Sốt Chua Ngọt', 'Cay nhẹ (Chuẩn vị)', NULL, 'Cho nhiều đá vào cốc nước ngọt', 138000, '2026-08-11 05:07:45', '2026-08-11 05:07:45'),
(256, 125, 'product', 13, 2, 'Gà Rán Giòn (1 Miếng)', 15000, 2, 'Sốt Mật Ong', 'Cay nhiều 🔥', NULL, 'Cho thêm tương ớt và khăn ướt', 30000, '2026-08-11 10:49:45', '2026-08-11 10:49:45'),
(257, 126, 'product', 15, 4, 'Trứng Ốp La Lòng Đào', 10000, 1, 'Sốt Chua Ngọt', 'Không cay', NULL, NULL, 10000, '2026-08-11 14:22:45', '2026-08-11 14:22:45');
INSERT INTO `order_items` (`id`, `order_id`, `item_type`, `product_id`, `sauce_id`, `product_name`, `price`, `quantity`, `sauce`, `spice_level`, `toppings`, `note`, `total_item_price`, `created_at`, `updated_at`) VALUES
(258, 126, 'product', 1, 4, 'Cơm Gà Sốt Cay Hàn', 49000, 2, 'Sốt Chua Ngọt', 'Cay nhiều 🔥', NULL, 'Gà chiên giòn rụm giúp mình nhé', 98000, '2026-08-11 14:22:45', '2026-08-11 14:22:45'),
(259, 126, 'product', 17, 4, 'Pepsi (Lon 320ml)', 17000, 2, 'Sốt Chua Ngọt', 'Cay vừa', '[\"Thêm Cơm Dẻo Nóng\"]', 'Gà chiên giòn rụm giúp mình nhé', 34000, '2026-08-11 14:22:45', '2026-08-11 14:22:45');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `sauce_id` bigint UNSIGNED DEFAULT NULL,
  `sauce_selection` enum('none','fixed','required') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'none',
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `price` decimal(12,0) NOT NULL DEFAULT '0',
  `original_price` decimal(12,0) DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tag` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rating` decimal(2,1) NOT NULL DEFAULT '5.0',
  `review_count` int NOT NULL DEFAULT '0',
  `subtag` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `default_sauce` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_hot` tinyint(1) NOT NULL DEFAULT '0',
  `is_upsell` tinyint(1) NOT NULL DEFAULT '0',
  `is_available` tinyint(1) NOT NULL DEFAULT '1',
  `order` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `sauce_id`, `sauce_selection`, `name`, `slug`, `description`, `price`, `original_price`, `image`, `tag`, `rating`, `review_count`, `subtag`, `default_sauce`, `is_hot`, `is_upsell`, `is_available`, `order`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'fixed', 'Cơm Gà Sốt Cay Hàn', 'com-ga-sot-cay-han', 'Suất cơm gồm miếng gà chiên giòn rụm phủ đẫm sốt cay ngọt Hàn Quốc, ăn kèm cơm dẻo và dưa góp.', 49000, NULL, 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=700&q=80', 'BEST SELLER', 4.9, 263, '🍚 Cơm dẻo + Miếng gà sốt Sốt Cay Hàn', 'Sốt Cay Hàn', 1, 0, 1, 1, '2026-09-10 00:37:42', '2026-09-10 00:49:32'),
(2, 1, 2, 'fixed', 'Cơm Gà Sốt Mật Ong', 'com-ga-sot-mat-ong', 'Suất cơm gồm gà giòn óng ả phủ sốt mật ong hoa rừng ngọt dịu, ăn cùng cơm nóng và dưa góp thanh mát.', 49000, NULL, 'https://images.unsplash.com/photo-1512058564366-18510be2db19?auto=format&fit=crop&w=700&q=80', NULL, 4.8, 382, '🍚 Cơm dẻo + Miếng gà sốt Sốt Mật Ong', 'Sốt Mật Ong', 1, 0, 1, 2, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(3, 1, 3, 'fixed', 'Cơm Gà Sốt Bơ Tỏi', 'com-ga-sot-bo-toi', 'Suất cơm gồm gà giòn thơm nức mùi bơ tỏi phi vàng rụm, béo bùi ngập tràn từng hạt cơm dẻo.', 49000, NULL, 'https://images.unsplash.com/photo-1598515214211-89d3c73ae83b?auto=format&fit=crop&w=700&q=80', NULL, 4.9, 305, '🍚 Cơm dẻo + Miếng gà sốt Sốt Bơ Tỏi', 'Sốt Bơ Tỏi', 0, 0, 1, 3, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(4, 1, 4, 'fixed', 'Cơm Gà Sốt Chua Ngọt', 'com-ga-sot-chua-ngot', 'Suất cơm gồm gà chiên sốt hoa quả tươi mát kích thích vị giác, chua ngọt bùng nổ ăn không hề ngấy.', 49000, NULL, 'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?auto=format&fit=crop&w=700&q=80', NULL, 4.7, 152, '🍚 Cơm dẻo + Miếng gà sốt Sốt Chua Ngọt', 'Sốt Chua Ngọt', 0, 0, 1, 4, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(5, 2, 1, 'fixed', 'Gà Sốt Cay Hàn', 'ga-sot-cay-han', 'Từng miếng gà phi lê không xương chiên giòn rụm đẫm sốt cay đỏ óng ả, rắc mè rang thơm bùi chuẩn vị Hàn.', 45000, NULL, 'https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?auto=format&fit=crop&w=700&q=80', NULL, 4.9, 255, '🍗 5-6 miếng gà sốt Sốt Cay Hàn', 'Sốt Cay Hàn', 1, 0, 1, 5, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(6, 2, 2, 'fixed', 'Gà Sốt Mật Ong', 'ga-sot-mat-ong', 'Từng miếng gà chiên giòn tẩm sốt mật ong thơm phức, lớp da bóng bẩy cuốn hút mọi lứa tuổi.', 45000, NULL, 'https://images.unsplash.com/photo-1569058242253-92a9c755a0ec?auto=format&fit=crop&w=700&q=80', NULL, 4.8, 350, '🍗 5-6 miếng gà sốt Sốt Mật Ong', 'Sốt Mật Ong', 1, 0, 1, 6, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(7, 2, 3, 'fixed', 'Gà Sốt Bơ Tỏi', 'ga-sot-bo-toi', 'Từng miếng gà giòn thơm nức mũi bơ tỏi phi, béo bùi ngập tràn từng miếng cắn giòn tan.', 45000, NULL, 'https://images.unsplash.com/photo-1567620832903-9fc6debc209f?auto=format&fit=crop&w=700&q=80', NULL, 4.8, 182, '🍗 5-6 miếng gà sốt Sốt Bơ Tỏi', 'Sốt Bơ Tỏi', 0, 0, 1, 7, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(8, 2, 4, 'fixed', 'Gà Sốt Chua Ngọt', 'ga-sot-chua-ngot', 'Từng miếng gà giòn tan quyện sốt chua ngọt bắt vị, thanh mát giải ngấy cho bữa ăn sảng khoái.', 45000, NULL, 'https://images.unsplash.com/photo-1562967914-608f82629710?auto=format&fit=crop&w=700&q=80', NULL, 4.7, 387, '🍗 5-6 miếng gà sốt Sốt Chua Ngọt', 'Sốt Chua Ngọt', 0, 0, 1, 8, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(9, 3, NULL, 'required', 'Combo 1 Người', 'combo-1-nguoi', '1 Cơm gà sốt tuỳ chọn + 1 Nước ngọt có gas.', 69000, 79000, 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=700&q=80', 'TIẾT KIỆM', 4.9, 150, '🍱 Dành cho 1 người', NULL, 1, 0, 1, 9, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(10, 3, NULL, 'required', 'Combo 2 Người', 'combo-2-nguoi', '2 Cơm gà sốt tuỳ chọn + 2 Nước ngọt + 1 Khoai tây lắc.', 99000, 149000, 'https://images.unsplash.com/photo-1512058564366-18510be2db19?auto=format&fit=crop&w=700&q=80', 'BEST SELLER', 5.0, 280, '🍱 Ăn no gà — 2 người', NULL, 1, 0, 1, 10, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(11, 3, NULL, 'required', 'Combo Nhóm (3-4 Người)', 'combo-nhom-3-4-nguoi', '1 Mẹt gà sốt 8 miếng (tuỳ chọn vị) + 1 Gà popcorn + 1 Khoai chiên + 3 Nước ngọt.', 149000, 262000, 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=700&q=80', 'TIẾT KIỆM', 4.9, 190, '🍱 Party ngập tràn — 3-4 người', NULL, 1, 0, 1, 11, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(12, 4, NULL, 'none', 'Gà Popcorn Lắc Giòn', 'ga-popcorn-lac-gion', 'Từng viên gà popcorn chiên phồng giòn tan, lắc phô mai thơm lừng ăn cực cuốn.', 35000, NULL, 'https://images.unsplash.com/photo-1585109649139-366815a0d713?auto=format&fit=crop&w=700&q=80', NULL, 4.8, 229, '🍿 Gà viên giòn rụm', NULL, 0, 0, 1, 12, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(13, 4, NULL, 'none', 'Gà Rán Giòn (1 Miếng)', 'ga-ran-gion-1-mieng', '1 Miếng gà phi lê tẩm bột chiên vàng giòn rụm, vỏ mỏng thịt mọng nước.', 15000, NULL, 'https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?auto=format&fit=crop&w=700&q=80', NULL, 4.9, 251, '🍗 1 miếng gà giòn rụm', NULL, 0, 0, 1, 13, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(14, 4, NULL, 'none', 'Khoai Tây Chiên Giòn', 'khoai-tay-chien-gion', 'Khoai tây cắt thanh chiên vàng giòn rụm, lắc muối tiêu thơm ngon.', 20000, NULL, 'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?auto=format&fit=crop&w=700&q=80', NULL, 4.7, 116, '🍟 Khoai tây chiên giòn', NULL, 0, 0, 1, 14, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(15, 4, NULL, 'none', 'Trứng Ốp La Lòng Đào', 'trung-op-la-long-dao', 'Trứng gà tươi ốp la lòng đào béo ngậy, chảy tràn trên cơm nóng hấp dẫn.', 10000, NULL, 'https://images.unsplash.com/photo-1525351484163-7529414344d8?auto=format&fit=crop&w=700&q=80', NULL, 4.9, 185, '🍳 Topping cơm gà', NULL, 0, 0, 1, 15, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(16, 5, NULL, 'none', 'Coca Cola (Lon 320ml)', 'coca-cola-lon-320ml', 'Coca Cola mát lạnh đã khát, uống kèm gà chiên giòn chuẩn vị.', 12000, NULL, 'https://images.unsplash.com/photo-1622483767028-3f66f32aef97?auto=format&fit=crop&w=700&q=80', NULL, 5.0, 376, '🥤 Nước ngọt có gas', NULL, 0, 0, 1, 16, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(17, 5, NULL, 'none', 'Pepsi (Lon 320ml)', 'pepsi-lon-320ml', 'Pepsi ướp lạnh sảng khoái, giải ngấy tức thì sau từng miếng gà.', 12000, NULL, 'https://images.unsplash.com/photo-1551024709-8f23befc6f87?auto=format&fit=crop&w=700&q=80', NULL, 5.0, 282, '🥤 Nước ngọt ướp lạnh', NULL, 0, 0, 1, 17, '2026-09-10 00:37:43', '2026-09-10 00:37:43');

-- --------------------------------------------------------

--
-- Table structure for table `product_sauces`
--

CREATE TABLE `product_sauces` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `sauce_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_sauces`
--

INSERT INTO `product_sauces` (`id`, `product_id`, `sauce_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(2, 2, 2, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(3, 3, 3, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(4, 4, 4, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(5, 5, 1, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(6, 6, 2, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(7, 7, 3, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(8, 8, 4, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(9, 9, 1, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(10, 9, 2, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(11, 9, 3, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(12, 9, 4, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(13, 10, 1, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(14, 10, 2, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(15, 10, 3, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(16, 10, 4, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(17, 11, 1, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(18, 11, 2, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(19, 11, 3, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(20, 11, 4, '2026-09-10 00:37:43', '2026-09-10 00:37:43');

-- --------------------------------------------------------

--
-- Table structure for table `sauces`
--

CREATE TABLE `sauces` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tag` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subtitle` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `short_desc` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` decimal(12,0) NOT NULL DEFAULT '10000',
  `is_available` tinyint(1) NOT NULL DEFAULT '1',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sauces`
--

INSERT INTO `sauces` (`id`, `name`, `slug`, `icon`, `tag`, `subtitle`, `short_desc`, `description`, `image`, `price`, `is_available`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Sốt Cay Hàn', 'sot-cay-han', '🌶️', '🌶️ Vị cay đặc trưng', 'Cay nhẹ, ngọt hậu, thơm nồng ớt Gochujang Hàn Quốc.', 'Cay nhẹ, ngọt hậu, thơm Gochujang', 'Là sốt đặc trưng làm nên thương hiệu GAO. Gà giòn tan quyện cùng nước sốt sánh mịn óng ả, phủ đều từng thớ thịt.', 'https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?auto=format&fit=crop&w=900&q=80', 10000, 1, 1, '2026-09-03 12:18:25', '2026-09-03 12:18:25'),
(2, 'Sốt Mật Ong', 'sot-mat-ong', '🍯', '🍯 Ngọt dịu thanh tao', 'Vị ngọt ngào từ mật ong rừng hòa quyện bơ béo thơm lừng.', 'Ngọt dịu thơm bơ, không ngấy', 'Sốt mật ong vàng óng ánh, thấm đẫm lớp vỏ gà chiên giòn tan, vị ngọt ngào dễ ăn phù hợp cho cả trẻ nhỏ.', 'https://images.unsplash.com/photo-1569058242253-92a9c755a0ec?auto=format&fit=crop&w=900&q=80', 10000, 1, 1, '2026-09-03 12:18:25', '2026-09-03 12:18:25'),
(3, 'Sốt Bơ Tỏi', 'sot-bo-toi', '🧄', '🧄 Thơm nức mũi', 'Hương tỏi phi vàng rụm kết hợp bơ thực vật béo ngậy.', 'Béo ngậy ngập tràn tỏi phi', 'Tỏi phi giòn rụm rắc đều trên từng miếng gà phủ sốt bơ bóng bẩy. Mùi thơm nức mũi kích thích trọn vẹn vị giác.', 'https://images.unsplash.com/photo-1567620832903-9fc6debc209f?auto=format&fit=crop&w=900&q=80', 10000, 1, 1, '2026-09-03 12:18:25', '2026-09-03 12:18:25'),
(4, 'Sốt Chua Ngọt', 'sot-chua-ngot', '🥭', '🥭 Chua ngọt đậm đà', 'Vị chua ngọt hoa quả tươi mát kích thích vị giác.', 'Chua ngọt thanh mát, bắt vị', 'Lớp sốt chua ngọt bóng bẩy với sốt me dứa đậm đà, ăn nhiều không ngấy, hương vị tươi mát độc đáo.', 'https://images.unsplash.com/photo-1562967914-608f82629710?auto=format&fit=crop&w=900&q=80', 10000, 1, 1, '2026-09-03 12:18:25', '2026-09-03 12:18:25');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('8Ubis5WHVQZhenB9CGYYNot48zKJUcH2m2MOnta9', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.30.0 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36', 'eyJfdG9rZW4iOiJNNkNYaFdwaXNheVpGaDVqQWN5ckpEdmF2TU5OZkZ1SUdOSlZKZVVPIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2NoaWNrZW4udGVzdFwvP2hlcmQ9cHJldmlldyIsInJvdXRlIjoiaG9tZSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1791031594),
('Df8LHRR37Rl0PVw7u3BJVPWZ3qZLdTuv4PbM6sx6', NULL, '127.0.0.1', 'HerdApplications', 'eyJfdG9rZW4iOiJuNmNQckt3bUU3b05WcFBMSHhGSVpIV1JWemEwaHZqMkVFTkw1U1hpIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2NoaWNrZW4udGVzdFwvP2hlcmQ9cHJldmlldyIsInJvdXRlIjoiaG9tZSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1792986281),
('rvo8HXPNI0RBOL79220ItL5vJLqZx3Bzs8dCJ19g', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.30.0 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36', 'eyJfdG9rZW4iOiJzQURabzhaOEZJNTRNRkt5eldJWjlNVFpJWmdmYmk4ckxJNUJRanFnIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2NoaWNrZW4udGVzdFwvP2hlcmQ9cHJldmlldyIsInJvdXRlIjoiaG9tZSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1790765256),
('tkcCajipJGXSpVXOm9ARwSa908rb9nfmOz2UFwYx', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.30.0 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36', 'eyJfdG9rZW4iOiJuZ0haWFQ3UUVHU0xvcFpzQnRSZlAyblo5eTR0QnBMN2kzT3d4aGVTIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2NoaWNrZW4udGVzdFwvP2hlcmQ9cHJldmlldyIsInJvdXRlIjoiaG9tZSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1790440388),
('uTpRyaitdSzfbKV48L9JFWUjJTkZJ8nIM1trUpNG', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJlNzNZc3I0dmw5Vk13aFp2WGRYeThLMEhNZ0xkYko4bE9hV0dodk12IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2NoaWNrZW4udGVzdFwvYWRtaW5cL2FwaVwvb3JkZXJzXC9jaGVjay1uZXc/bGFzdF9vcmRlcl9pZD0xMjYiLCJyb3V0ZSI6ImFkbWluLm9yZGVycy5jaGVjay1uZXcifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6MX0=', 1790440749),
('wRlZXlXrYFZHrUkZGiB1Z2wlLfdCSD6uHQ6RCLTr', NULL, '127.0.0.1', 'HerdApplications', 'eyJfdG9rZW4iOiJ1cXNOUXN2S0lmMllXczV4TmM5TDRJbG5IbWp2d2RUZE9ua2lVcTBRIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2NoaWNrZW4udGVzdCIsInJvdXRlIjoiaG9tZSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1793000573);

-- --------------------------------------------------------

--
-- Table structure for table `site_settings`
--

CREATE TABLE `site_settings` (
  `id` bigint UNSIGNED NOT NULL,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` longtext COLLATE utf8mb4_unicode_ci,
  `group` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'general',
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'text',
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `site_settings`
--

INSERT INTO `site_settings` (`id`, `key`, `value`, `group`, `type`, `description`, `created_at`, `updated_at`) VALUES
(1, 'site_name', 'GAO', 'general', 'text', 'Tên thương hiệu', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(2, 'site_tagline', 'GÀ SỐT & CƠM', 'general', 'text', 'Khẩu hiệu thương hiệu', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(3, 'location_short', 'Hà Nội', 'general', 'text', 'Khu vực hoạt động', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(4, 'location_badge', 'Hà Nội (3–5km)', 'header', 'text', 'Bán kính giao hàng', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(5, 'hotline', '0988.868.GAO', 'contact', 'text', 'Hotline đặt món', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(6, 'top_notification', 'Ưu đãi hôm nay: Freeship bán kính 3km cho đơn hàng từ 100k!', 'header', 'text', 'Thanh thông báo đầu trang', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(7, 'header_cta_text', 'Đặt món', 'header', 'text', 'Chữ nút CTA trên Header', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(8, 'header_cta_url', '/menu', 'header', 'text', 'Đường dẫn CTA Header', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(9, 'shipping_fee_default', '15000', 'delivery', 'number', 'Phí ship mặc định', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(10, 'freeship_threshold', '100000', 'delivery', 'number', 'Ngưỡng đơn freeship', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(11, 'delivery_estimated_time', '25 – 40 phút', 'delivery', 'text', 'Thời gian giao hàng dự kiến', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(12, 'payment_cod_enabled', '1', 'payment', 'boolean', 'Bật thanh toán COD', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(13, 'payment_bank_enabled', '1', 'payment', 'boolean', 'Bật quét VietQR', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(14, 'payment_momo_enabled', '1', 'payment', 'boolean', 'Bật ví MoMo', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(15, 'bank_code', 'MB', 'payment', 'text', 'Mã ngân hàng VietQR', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(16, 'bank_name', 'MB Bank (Quân Đội)', 'payment', 'text', 'Tên ngân hàng', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(17, 'bank_account_number', '0988888888', 'payment', 'text', 'Số tài khoản ngân hàng', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(18, 'bank_account_holder', 'GAO CHICKEN HA NOI', 'payment', 'text', 'Chủ tài khoản', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(19, 'bank_transfer_prefix', 'HUBBY', 'payment', 'text', 'Tiền tố nội dung chuyển khoản', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(20, 'popup_enabled', '0', 'marketing', 'boolean', 'Bật popup khuyến mãi trang chủ', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(21, 'popup_title', '🎉 Ưu Đãi Đặc Biệt Hôm Nay!', 'marketing', 'text', 'Tiêu đề popup', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(22, 'popup_description', 'Tặng ngay 01 hũ sốt đặc trưng hoặc Freeship 3km cho đơn hàng từ 100k hôm nay. Đặt ngay để nhận ưu đãi!', 'marketing', 'textarea', 'Mô tả popup', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(23, 'popup_cta_text', 'Xem Thực Đơn Đặt Ngay →', 'marketing', 'text', 'Nút bấm popup', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(24, 'popup_cta_url', '/menu', 'marketing', 'text', 'Link popup', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(25, 'popup_banner_image', '', 'marketing', 'text', 'Ảnh banner popup', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(26, 'footer_description', 'Thương hiệu Gà Sốt & Cơm chuẩn vị tại Hà Nội. Gà giòn rụm, đẫm sốt đậm đà, phục vụ nóng hổi tận tay khách hàng trong bán kính 3–5km.', 'footer', 'textarea', 'Mô tả footer', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(27, 'store_address', 'Hà Nội: Đống Đa, Cầu Giấy, Hoàn Kiếm, Hai Bà Trưng, Ba Đình, Thanh Xuân.', 'contact', 'text', 'Địa bàn phục vụ', '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(28, 'opening_hours', 'Giờ nhận đơn: 09:30 – 22:00 hàng ngày', 'contact', 'text', 'Khung giờ mở cửa', '2026-09-10 00:37:44', '2026-09-10 00:37:44'),
(29, 'social_facebook', 'https://facebook.com', 'social', 'text', 'Link Facebook', '2026-09-10 00:37:44', '2026-09-10 00:37:44'),
(30, 'social_instagram', 'https://instagram.com', 'social', 'text', 'Link Instagram', '2026-09-10 00:37:44', '2026-09-10 00:37:44'),
(31, 'social_tiktok', 'https://tiktok.com', 'social', 'text', 'Link TikTok', '2026-09-10 00:37:44', '2026-09-10 00:37:44'),
(32, 'copyright', '© 2026 GAO - Gà Sốt & Cơm Hà Nội. All rights reserved.', 'footer', 'text', 'Bản quyền', '2026-09-10 00:37:44', '2026-09-10 00:37:44'),
(33, 'footer_slogan', 'Thực đơn gà sốt đậm vị chuẩn Hà Nội', 'footer', 'text', 'Slogan chân trang', '2026-09-10 00:37:44', '2026-09-10 00:37:44'),
(34, 'contact_zalo', '0973797151', 'contact', 'text', 'Số Zalo tư vấn', '2026-09-10 00:37:44', '2026-09-10 00:37:44'),
(35, 'contact_zalo_url', 'https://zalo.me/0973797151', 'contact', 'text', 'Đường dẫn Chat Zalo', '2026-09-10 00:37:44', '2026-09-10 00:37:44'),
(36, 'contact_messenger_url', 'https://m.me/luuhoang.it', 'contact', 'text', 'Đường dẫn Chat Messenger', '2026-09-10 00:37:44', '2026-09-10 00:37:44'),
(37, 'contact_facebook_url', 'https://facebook.com/luuhoang.it', 'contact', 'text', 'Đường dẫn Trang cá nhân Facebook', '2026-09-10 00:37:44', '2026-09-10 00:37:44'),
(38, 'meta_title', 'GAO - Gà Sốt & Cơm Hà Nội | Gà Giòn Sốt Đậm Vị', 'seo', 'text', 'SEO Title', '2026-09-10 00:37:44', '2026-09-10 00:37:44'),
(39, 'meta_description', 'Thương hiệu Gà Sốt & Cơm Hà Nội chuyên các món gà rán giòn rụm kết hợp cùng 4 vị sốt độc quyền chuẩn vị Hà Nội. Giao nhanh 25-40 phút.', 'seo', 'textarea', 'SEO Description', '2026-09-10 00:37:44', '2026-09-10 00:37:44'),
(40, 'meta_keywords', 'gà sốt, gà rán hà nội, cơm gà sốt, gao gà rán', 'seo', 'text', 'SEO Keywords', '2026-09-10 00:37:44', '2026-09-10 00:37:44'),
(41, 'og_image', '', 'seo', 'text', 'Ảnh chia sẻ Facebook/Zalo', '2026-09-10 00:37:44', '2026-09-10 00:37:44'),
(42, 'favicon_url', '', 'seo', 'text', 'Favicon URL', '2026-09-10 00:37:44', '2026-09-10 00:37:44'),
(43, 'google_analytics_id', '', 'seo', 'text', 'Google Analytics ID', '2026-09-10 00:37:44', '2026-09-10 00:37:44'),
(44, 'facebook_pixel_id', '', 'seo', 'text', 'Facebook Pixel ID', '2026-09-10 00:37:44', '2026-09-10 00:37:44'),
(45, 'telegram_bot_token', '', 'notification', 'text', 'Telegram Bot Token', '2026-09-10 00:37:44', '2026-09-10 00:37:44'),
(46, 'telegram_chat_id', '', 'notification', 'text', 'Telegram Chat ID', '2026-09-10 00:37:44', '2026-09-10 00:37:44'),
(47, 'telegram_notifications_enabled', '1', 'notification', 'boolean', 'Bật/Tắt thông báo Telegram', '2026-09-10 00:37:44', '2026-09-10 00:37:44');

-- --------------------------------------------------------

--
-- Table structure for table `spice_levels`
--

CREATE TABLE `spice_levels` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `level` int NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `spice_levels`
--

INSERT INTO `spice_levels` (`id`, `name`, `description`, `level`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Không cay', 'Dành cho người không ăn ớt', 0, 1, '2026-09-03 12:18:25', '2026-09-03 12:18:25'),
(2, 'Cay nhẹ (Chuẩn vị)', 'Hơi tê tê đầu lưỡi, chuẩn vị GAO', 1, 1, '2026-09-03 12:18:25', '2026-09-03 12:18:25'),
(3, 'Cay vừa', 'Vị cay ấm nồng đậm đà', 2, 1, '2026-09-03 12:18:25', '2026-09-03 12:18:25'),
(4, 'Cay nhiều 🔥', 'Thách thức tín đồ ăn cay', 3, 1, '2026-09-03 12:18:25', '2026-09-03 12:18:25');

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` bigint UNSIGNED NOT NULL,
  `customer_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar_bg` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'bg-rose-200 text-rose-800',
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `rating` int NOT NULL DEFAULT '5',
  `location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verified` tinyint(1) NOT NULL DEFAULT '1',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `order` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `testimonials`
--

INSERT INTO `testimonials` (`id`, `customer_name`, `avatar`, `avatar_bg`, `content`, `rating`, `location`, `verified`, `is_active`, `order`, `created_at`, `updated_at`) VALUES
(1, 'Minh Anh', 'MA', 'bg-rose-200 text-rose-800', 'Gà giòn rụm mà sốt cay ngọt đỉnh chóp. Cơm dẻo thơm, dưa chua vừa vị. 10/10 điểm cho bữa trưa văn phòng!', 5, 'Nhân viên văn phòng Cầu Giấy', 1, 1, 1, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(2, 'Đức Tuấn', 'ĐT', 'bg-amber-200 text-amber-800', 'Ship đến gà vẫn giòn và nóng hổi. Hộp đóng gói sạch đẹp, sốt bơ tỏi thơm ngất ngây. Sẽ ủng hộ dài dài!', 5, 'Sinh viên ĐH Quốc Gia Hà Nội', 1, 1, 2, '2026-09-10 00:37:43', '2026-09-10 00:37:43'),
(3, 'Phương Linh', 'PL', 'bg-purple-200 text-purple-800', 'Ăn combo duo với bạn gái ăn không hết luôn, quá nhiều gà mà giá siêu hạt dẻ. Sốt cay Hàn ăn dính lắm.', 5, 'Kế toán tại Ba Đình', 1, 1, 3, '2026-09-10 00:37:43', '2026-09-10 00:37:43');

-- --------------------------------------------------------

--
-- Table structure for table `toppings`
--

CREATE TABLE `toppings` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(12,0) NOT NULL DEFAULT '0',
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `toppings`
--

INSERT INTO `toppings` (`id`, `name`, `price`, `icon`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Trứng Ốp La Lòng Đào', 10000, '🍳', 1, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(2, 'Thêm Cơm Dẻo Nóng', 5000, '🍚', 1, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(3, 'Thêm Gà Giòn (1 miếng)', 10000, '🍗', 1, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(4, 'Phô Mai Mozzarella Kéo Sợi', 15000, '🧀', 1, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(5, 'Kim Chi Hàn Quốc Thanh Mát', 10000, '🥗', 1, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(6, 'Cốc Sốt Cay Hàn (Chấm thêm)', 8000, '🌶️', 1, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(7, 'Cốc Sốt Mật Ong (Chấm thêm)', 8000, '🍯', 1, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(8, 'Cốc Sốt Bơ Tỏi (Chấm thêm)', 8000, '🧄', 1, '2026-09-10 00:37:42', '2026-09-10 00:37:42'),
(9, 'Cốc Sốt Chua Ngọt (Chấm thêm)', 8000, '🥭', 1, '2026-09-10 00:37:42', '2026-09-10 00:37:42');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Quản Trị Viên GAO', 'admin@gao.vn', '2026-09-10 00:37:44', '$2y$12$C/fBdN3dYfNnFQmnVWp/Y.1j7XDy9EWJ0pQt1V0aNqkL83i5XaEby', 'ZsThZowcAn37Ciu5K3urPCanSvttJyUIdPysJX3SlThGKhL8Q1jX161vm1Rd', '2026-09-03 12:18:26', '2026-09-10 00:37:44');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `benefits`
--
ALTER TABLE `benefits`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`);

--
-- Indexes for table `combos`
--
ALTER TABLE `combos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `combos_slug_unique` (`slug`);

--
-- Indexes for table `combo_items`
--
ALTER TABLE `combo_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `combo_items_combo_id_foreign` (`combo_id`),
  ADD KEY `combo_items_product_id_foreign` (`product_id`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `coupons_code_unique` (`code`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

--
-- Indexes for table `heroes`
--
ALTER TABLE `heroes`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orders_order_code_unique` (`order_code`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`),
  ADD KEY `order_items_product_id_foreign` (`product_id`),
  ADD KEY `order_items_sauce_id_foreign` (`sauce_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_slug_unique` (`slug`),
  ADD KEY `products_category_id_foreign` (`category_id`),
  ADD KEY `products_sauce_id_foreign` (`sauce_id`);

--
-- Indexes for table `product_sauces`
--
ALTER TABLE `product_sauces`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `product_sauces_product_id_sauce_id_unique` (`product_id`,`sauce_id`),
  ADD KEY `product_sauces_sauce_id_foreign` (`sauce_id`);

--
-- Indexes for table `sauces`
--
ALTER TABLE `sauces`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sauces_slug_unique` (`slug`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `site_settings`
--
ALTER TABLE `site_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `site_settings_key_unique` (`key`);

--
-- Indexes for table `spice_levels`
--
ALTER TABLE `spice_levels`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `toppings`
--
ALTER TABLE `toppings`
  ADD PRIMARY KEY (`id`);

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
-- AUTO_INCREMENT for table `benefits`
--
ALTER TABLE `benefits`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `combos`
--
ALTER TABLE `combos`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `combo_items`
--
ALTER TABLE `combo_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `heroes`
--
ALTER TABLE `heroes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=127;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=260;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `product_sauces`
--
ALTER TABLE `product_sauces`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `sauces`
--
ALTER TABLE `sauces`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `site_settings`
--
ALTER TABLE `site_settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `spice_levels`
--
ALTER TABLE `spice_levels`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `toppings`
--
ALTER TABLE `toppings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `combo_items`
--
ALTER TABLE `combo_items`
  ADD CONSTRAINT `combo_items_combo_id_foreign` FOREIGN KEY (`combo_id`) REFERENCES `combos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `combo_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `order_items_sauce_id_foreign` FOREIGN KEY (`sauce_id`) REFERENCES `sauces` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_sauce_id_foreign` FOREIGN KEY (`sauce_id`) REFERENCES `sauces` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `product_sauces`
--
ALTER TABLE `product_sauces`
  ADD CONSTRAINT `product_sauces_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_sauces_sauce_id_foreign` FOREIGN KEY (`sauce_id`) REFERENCES `sauces` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
