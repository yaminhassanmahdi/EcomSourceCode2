-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Aug 22, 2024 at 12:29 AM
-- Server version: 8.0.37
-- PHP Version: 8.3.8

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `paikaris_demoecom3`
--

-- --------------------------------------------------------

--
-- Table structure for table `about_us`
--

CREATE TABLE `about_us` (
  `id` bigint UNSIGNED NOT NULL,
  `cover_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `page_title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sub_title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `speech` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `signature` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `page_desc` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slider_img_one` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slider_img_two` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slider_img_three` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slider_caption_one` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slider_caption_two` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slider_caption_three` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title_one` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title_two` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `desc_one` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `desc_two` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `video` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `site_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `site_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bangla_text`
--

CREATE TABLE `bangla_text` (
  `id` int UNSIGNED NOT NULL,
  `order_text` varchar(100) DEFAULT NULL,
  `cart_text` varchar(100) DEFAULT NULL,
  `checkout_form_top_text` varchar(100) DEFAULT NULL,
  `name_text` varchar(100) DEFAULT NULL,
  `mobile_text` varchar(100) DEFAULT NULL,
  `address_text` varchar(100) DEFAULT NULL,
  `order_confirm_text` varchar(100) DEFAULT NULL,
  `delivery_text` varchar(100) DEFAULT NULL,
  `select_text` varchar(100) DEFAULT NULL,
  `fshipping_text` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `bangla_text`
--

INSERT INTO `bangla_text` (`id`, `order_text`, `cart_text`, `checkout_form_top_text`, `name_text`, `mobile_text`, `address_text`, `order_confirm_text`, `delivery_text`, `select_text`, `fshipping_text`) VALUES
(1, 'অর্ডার করুন', 'কার্টে যোগ করুন', 'অর্ডার কনফার্ম করতে আপনার নাম, ঠিকানা, মোবাইল নাম্বার লিখে অর্ডার কনফার্ম করুন বাটনে ক্লিক করুন', 'আপনার নাম', 'আপনার মোবাইল নাম্বার', 'আপনার সম্পূর্ন ঠিকানা', 'অর্ডার কনফার্ম করুন', 'ডেলিভারি এলাকা নির্বাচন করুন', 'যেকোনো একটি নির্বাচন করুন', 'ফ্রি শিপিং');

-- --------------------------------------------------------

--
-- Table structure for table `blocked_ips`
--

CREATE TABLE `blocked_ips` (
  `id` bigint NOT NULL,
  `ip_address` varchar(255) DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Table structure for table `careers`
--

CREATE TABLE `careers` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `careers`
--

INSERT INTO `careers` (`id`, `title`, `description`, `image`, `created_at`, `updated_at`) VALUES
(3, 'test', 'test sdfgbvregb erre gher', '0906_hp_lux_takeover_c06_img1666696656.jpg', '2022-10-25 09:17:36', '2022-10-25 09:19:10');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `type_id` tinyint DEFAULT NULL,
  `parent_id` tinyint DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_popular` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `type_id`, `parent_id`, `name`, `url`, `created_at`, `updated_at`, `image`, `is_popular`) VALUES
(29, NULL, NULL, 'Home And Living', 'homeandlving', '2023-10-10 16:29:25', '2023-10-10 16:54:25', 'desk-in-living-room-ideas-6748783-hero-7275cfc992d44e59acdd04f4e0da92381696956865.jpg', 1),
(30, NULL, 29, 'Winter Demand', 'winterdemand', '2023-10-10 16:29:50', '2023-10-10 16:29:50', NULL, 1),
(31, NULL, NULL, 'Kitchen & Dining', 'Kitchen & Dining', '2023-10-10 16:44:19', '2023-10-10 16:55:37', 'images1696956937.jpeg', 1),
(32, NULL, 31, 'Juicer', 'juicer', '2023-10-10 16:44:49', '2023-10-10 16:44:49', NULL, 1),
(33, NULL, 31, 'Kitchen Shelf', 'KitchenShelf', '2023-10-10 16:44:58', '2023-10-10 16:44:58', NULL, 1),
(34, NULL, 31, 'Slicer & Cutter', 'Slicer & Cutter', '2023-10-10 16:45:11', '2023-10-10 16:45:11', NULL, 1),
(35, NULL, 29, 'summer\'s demand', 'summer\'s demand', '2023-10-10 16:45:23', '2023-10-10 16:45:23', NULL, 1),
(36, NULL, NULL, 'Health & Beauty', 'Health & Beauty', '2023-10-10 16:45:47', '2023-10-10 16:57:18', 'download - 2023-10-10T225707.8201696957038.jpeg', 1),
(37, NULL, 36, 'Medical Tools', 'Medical Tools', '2023-10-10 16:45:58', '2023-10-10 16:45:58', NULL, 1),
(38, NULL, NULL, 'Baby\'s Items', 'Baby\'s Items', '2023-10-10 16:46:18', '2023-10-10 16:57:54', 'download - 2023-10-10T225740.7351696957074.jpeg', 1),
(39, NULL, NULL, 'Gadget & Electronics', 'Gadget & Electronics', '2023-10-10 16:46:35', '2023-10-10 16:58:23', 'download - 2023-10-10T225814.7711696957103.jpeg', 1),
(40, NULL, NULL, 'Indoor Fashion', 'Indoor Fashion', '2023-10-10 16:46:44', '2023-10-10 16:59:56', 'download - 2023-10-10T225946.7581696957196.jpeg', 1),
(41, NULL, NULL, 'Organic Food', 'Organic Food', '2023-10-10 16:46:54', '2023-10-10 17:00:30', 'download - 2023-10-10T230021.9901696957230.jpeg', 1),
(43, NULL, 39, 'Camera', 'Camera', '2023-10-10 16:48:45', '2023-10-10 16:48:45', NULL, 1),
(44, NULL, 40, 'comfort', 'comfort', '2023-10-10 16:49:06', '2023-10-10 16:49:06', NULL, 1),
(45, NULL, 41, 'খেজুর', 'খেজুর', '2023-10-10 16:49:18', '2023-10-12 10:55:22', 'download1697072122.jpeg', 1),
(46, NULL, 39, 'Laptop', 'Laptop', '2023-10-12 11:00:12', '2023-10-12 11:00:12', '4416713482161697072412.jpg', 1),
(47, NULL, 38, 'baby toyes', 'baby toyes', '2023-10-12 14:27:56', '2023-10-12 14:30:04', '0536814_rocker-toys_12581697084876.jpeg', 1),
(48, NULL, 38, 'baby car', 'baby car', '2023-10-12 14:28:53', '2023-10-12 14:30:18', 'images1697084933.jpeg', 1),
(49, NULL, 36, 'Men Collection', 'watch', '2023-10-22 13:02:05', '2023-10-22 13:02:05', NULL, 1),
(50, NULL, 38, 'Baby Blanket', 'baby product', '2023-10-23 18:41:14', '2023-10-24 05:22:50', 'w1698050474.webp', 1),
(51, NULL, 36, 'Hearing Aid Device', 'Hearing Aid Device', '2023-10-24 03:10:09', '2023-10-24 03:10:09', 'loss1698081009.jpg', 1),
(52, NULL, 36, 'Watch', 'Smart Watch', '2023-10-24 03:13:01', '2023-10-24 03:13:01', '3web1698081181.jpg', 1);

-- --------------------------------------------------------

--
-- Table structure for table `colors`
--

CREATE TABLE `colors` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_default` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `colors`
--

INSERT INTO `colors` (`id`, `name`, `code`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 'Default', '000', NULL, '2022-12-17 07:21:06', '2022-12-17 07:21:06'),
(2, 'red', '#87667574', NULL, '2023-02-07 17:23:27', '2023-10-15 12:20:23'),
(3, 'Black', '#000000', NULL, '2023-02-07 17:23:42', '2023-02-07 17:23:42'),
(4, 'Blue', '0', NULL, '2023-02-19 17:37:49', '2023-02-19 17:37:49'),
(5, 'Pink', '0', NULL, '2023-02-19 17:37:56', '2023-02-19 17:37:56'),
(6, 'Purple', '0', NULL, '2023-02-19 17:38:05', '2023-02-19 21:01:31'),
(7, 'Orange', '0', NULL, '2023-02-19 17:38:20', '2023-02-19 17:38:20'),
(9, 'White', '0', NULL, '2023-02-19 20:24:03', '2023-02-19 20:24:03'),
(10, 'Olive', '0', NULL, '2023-02-19 20:54:35', '2023-02-19 20:54:35'),
(11, 'Ash', '0', NULL, '2023-02-19 21:00:52', '2023-02-19 21:00:52'),
(12, 'Brown', '0', NULL, '2023-02-19 21:01:02', '2023-02-19 21:01:02'),
(13, 'Navy Blue', '0', NULL, '2023-02-19 21:08:50', '2023-02-19 21:08:50'),
(14, 'Sky Blue', '0', NULL, '2023-02-19 21:09:01', '2023-02-19 21:09:01'),
(15, 'Lemon', '0', NULL, '2023-02-19 21:18:37', '2023-02-19 21:18:37'),
(16, 'Merun', '0', NULL, '2023-02-19 21:38:02', '2023-02-19 21:38:02'),
(17, 'Green', '0', NULL, '2023-02-19 22:53:08', '2023-02-19 22:53:08'),
(18, 'Nude', '0', NULL, '2023-02-19 22:58:00', '2023-02-19 22:58:00'),
(19, 'Golden', '0', NULL, '2023-02-19 23:07:02', '2023-02-19 23:07:02'),
(21, 'Blue', '4', NULL, '2023-05-27 23:28:57', '2023-05-27 23:28:57'),
(22, 'mad block', '01', NULL, '2023-09-07 16:18:07', '2023-09-07 16:18:07'),
(23, 'Red', '87667574', NULL, '2023-10-15 00:52:26', '2023-10-15 00:52:26'),
(24, 'Brown', '#964B00', NULL, '2023-10-16 15:50:17', '2023-10-16 15:50:17'),
(25, 'coffee', '#6F4E37', NULL, '2023-10-16 15:51:11', '2023-10-16 15:51:11'),
(26, 'Black', '#000000', NULL, '2023-10-16 15:51:29', '2023-10-16 15:51:29');

-- --------------------------------------------------------

--
-- Table structure for table `combos`
--

CREATE TABLE `combos` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` mediumint NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `combo_products`
--

CREATE TABLE `combo_products` (
  `id` bigint UNSIGNED NOT NULL,
  `combo_id` smallint NOT NULL,
  `product_id` mediumint NOT NULL,
  `size_id` tinyint NOT NULL,
  `quantity` decimal(8,2) DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `coupon_codes`
--

CREATE TABLE `coupon_codes` (
  `id` bigint UNSIGNED NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(8,2) NOT NULL,
  `start` date DEFAULT NULL,
  `end` date DEFAULT NULL,
  `status` tinyint DEFAULT NULL,
  `discount_type` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `minimum_amount` decimal(8,2) DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `couriers`
--

CREATE TABLE `couriers` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `couriers`
--

INSERT INTO `couriers` (`id`, `name`, `phone`, `email`, `address`, `created_at`, `updated_at`) VALUES
(1, 'Redx', '0156450000', 'client@client.com', 'dhaka', '2022-12-17 07:59:45', '2022-12-17 07:59:45'),
(2, 'Pathao', '01323626282', 'client@client.com', 'Dhaka', '2023-05-23 14:17:12', '2023-10-11 09:26:49'),
(3, 'Sa Poribohon', '01731937490', 'sahonsrabon3@gmail.com', 'Beltola Ferighat', '2023-07-12 17:41:20', '2023-10-11 09:27:15');

-- --------------------------------------------------------

--
-- Table structure for table `delivery_charges`
--

CREATE TABLE `delivery_charges` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(8,2) NOT NULL,
  `status` tinyint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `delivery_charges`
--

INSERT INTO `delivery_charges` (`id`, `title`, `amount`, `status`, `created_at`, `updated_at`) VALUES
(2, 'ঢাকার ভিতরে ডেলিভারি চার্জ 70 টাকা', 70.00, 1, NULL, '2023-10-05 06:05:40'),
(3, 'ঢাকার বাহিরে ডেলিভারি চার্জ 150 টাকা।', 150.00, 1, '0000-00-00 00:00:00', '2023-10-05 06:06:24');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `home_section_images`
--

CREATE TABLE `home_section_images` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `text` text COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `section` int DEFAULT NULL,
  `link` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_for_small` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `informations`
--

CREATE TABLE `informations` (
  `id` int NOT NULL,
  `site_name` varchar(255) NOT NULL,
  `site_logo` varchar(255) NOT NULL,
  `owner_phone` varchar(255) NOT NULL,
  `owner_email` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `tracking_code` text,
  `copyright` varchar(255) NOT NULL,
  `facebook` varchar(255) NOT NULL,
  `instagram` varchar(255) NOT NULL,
  `youtube` varchar(255) NOT NULL,
  `recommend_num` int DEFAULT NULL,
  `discount_num` int DEFAULT NULL,
  `newarrival_num` int DEFAULT NULL,
  `bkash` tinyint DEFAULT NULL,
  `bkash_number` varchar(100) DEFAULT NULL,
  `nogod` tinyint DEFAULT NULL,
  `nogod_number` varchar(100) NOT NULL,
  `rocket` tinyint DEFAULT NULL,
  `rocket_number` varchar(100) DEFAULT NULL,
  `paypal` tinyint DEFAULT NULL,
  `paypal_account` varchar(100) DEFAULT NULL,
  `stripe` tinyint DEFAULT NULL,
  `stripe_account` varchar(100) DEFAULT NULL,
  `supp_num1` varchar(20) DEFAULT NULL,
  `supp_num2` varchar(20) DEFAULT NULL,
  `supp_num3` varchar(20) DEFAULT NULL,
  `number_visibility` int DEFAULT NULL,
  `coupon_visibility` tinyint DEFAULT NULL,
  `currency` varchar(50) DEFAULT NULL,
  `redx_api_base_url` varchar(255) DEFAULT NULL,
  `redx_api_access_token` varchar(1000) DEFAULT NULL,
  `pathao_api_base_url` varchar(255) DEFAULT NULL,
  `pathao_api_access_token` varchar(1500) DEFAULT NULL,
  `pathao_store_id` int DEFAULT NULL,
  `steadfast_api_base_url` varchar(255) DEFAULT NULL,
  `steadfast_api_key` varchar(255) DEFAULT NULL,
  `steadfast_secret_key` varchar(255) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `informations`
--

INSERT INTO `informations` (`id`, `site_name`, `site_logo`, `owner_phone`, `owner_email`, `address`, `tracking_code`, `copyright`, `facebook`, `instagram`, `youtube`, `recommend_num`, `discount_num`, `newarrival_num`, `bkash`, `bkash_number`, `nogod`, `nogod_number`, `rocket`, `rocket_number`, `paypal`, `paypal_account`, `stripe`, `stripe_account`, `supp_num1`, `supp_num2`, `supp_num3`, `number_visibility`, `coupon_visibility`, `currency`, `redx_api_base_url`, `redx_api_access_token`, `pathao_api_base_url`, `pathao_api_access_token`, `pathao_store_id`, `steadfast_api_base_url`, `steadfast_api_key`, `steadfast_secret_key`) VALUES
(1, 'Fima', '1931957023.png', '01746446246', 'admin@fima.com.bd', '32/11 (3rd Floor), Kazlarpar, Jatrabari, Dhaka-1236.', NULL, 'Copyright © 2024 Fima - All Rights Reserved.', 'https://www.facebook.com/FIMAonlineShopping', 'https://www.facebook.com/', 'https://www.facebook.com/', 18, 18, 18, 1, '01600000000', 0, '01600000000', 0, '01600000000', 0, 'ad@gmail.com', 0, 'admin@gmail.com', '01746446246', '01700000000', NULL, 2, 0, 'BDT', 'https://sandbox.redx.com.bd/v1.0.0-beta/', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiI3Nzc2MjAiLCJpYXQiOjE2NzI4MTgyMDIsImlzcyI6IkVyeEZSY2VuemNOMkZrcmdyYXBUM1p6ZXN4emx2NnBOIiwic2hvcF9pZCI6Nzc3NjIwLCJ1c2VyX2lkIjoxNjQzNDY0fQ.1PO9zwZ-Wgy7bgzMfJ414EiEdqVCnSDJoodNXe1NNOU', 'https://hermes-api.p-stageenv.xyz', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6IjM2NWUyY2M3YjIxYzNhYTM0ZWFmM2Y3ZDY3OGM3ZDIxY2NkMjM4MjZhZjdlNGI2YzZiYTAwNTAyNTI1MGU3MTgwYTE2Mjk0ZmQwMGE1OTVhIn0.eyJhdWQiOiIyNjciLCJqdGkiOiIzNjVlMmNjN2IyMWMzYWEzNGVhZjNmN2Q2NzhjN2QyMWNjZDIzODI2YWY3ZTRiNmM2YmEwMDUwMjUyNTBlNzE4MGExNjI5NGZkMDBhNTk1YSIsImlhdCI6MTY4NDkxNTYzMCwibmJmIjoxNjg0OTE1NjMwLCJleHAiOjE2ODUzNDc2MzAsInN1YiI6IjM1MiIsInNjb3BlcyI6W119.jhAAwQOiL9It1If5KqCDqEXNfFnNal559166AQC782OwHgQMcysxt46-uUPfPViko_coZjD4MqXZZHc6CaVznfxU-6GTC4Bi-OTjTowUfGgJOi0PYXtxhn5fSxU_1_aFazvXaAlh2Css5H7oz_KH2zSZTpW42_yQzHK-d3UCcfWPuYO-0cYEWlfbvD8hA8GZVOHhz8e2k6Kn702GERWh251PyBsHLheCLo5g07l7d3KB6Hgd9KYDjPEeOEjJn_FIewVp8mJaa4a39CgCYlnDwujKfq2B8KUBpKkTJ75tRxtZiQnZNv4dK2lDtAAZnLY_UPgGSU1yLwZWXft08-A0G3NvZYBY2TuMFKNZa_L4TpEPJur0JYHjfgB0z1izqMD1BIk_lfZAtubvx3a1u9OZC9jx1YgNsUdSb-yWwjkELxuRleYGvY46RkhZ-ZdbpZZRIQpfGKf4bl3tPGRXgZTjdr-kRkq7IRkxJix_0xwz8HhYxC0nohdCpUJatiulrhCWZ5m1lONjBOXg1TJmfRH07Y6e-p8Vqvs9WqbsXUONcfTpUTnyrZ-1H3fkxh4CqFzdJ7F0Smm8YSPp_mWIH4JGCK8brhC6bEpy2nZeEvWq-nlnUNDTmshignvnt0DQttU8e0c6vf_FI_HMhtk_jsMl3RX9-QsNvodGmv9UlqDgFRc', 267, 'yourcord', 'yourcord', 'yourcord');

-- --------------------------------------------------------

--
-- Table structure for table `landing_pages`
--

CREATE TABLE `landing_pages` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` int NOT NULL,
  `title1` varchar(255) DEFAULT NULL,
  `title2` text,
  `video_url` text,
  `des1` text,
  `feature` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `old_price` varchar(200) DEFAULT NULL,
  `new_price` varchar(200) DEFAULT NULL,
  `phone` varchar(100) DEFAULT NULL,
  `des3` text,
  `pay_text` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `landing_pages`
--

INSERT INTO `landing_pages` (`id`, `product_id`, `title1`, `title2`, `video_url`, `des1`, `feature`, `image`, `old_price`, `new_price`, `phone`, `des3`, `pay_text`, `created_at`, `updated_at`) VALUES
(81, 164, 'যেকোনো প্রকার ওয়েবসাইটের জন্য আজই অর্ডার করুন', '<h1><a href=\"https://www.facebook.com/sahon.srabon\"><tt><strong>আস্থা ও বিশ্বাসের নির্ভরযোগ্য প্রতিষ্ঠান ডেভলাপার জোন</strong></tt></a></h1>', '<iframe src=\"https://www.facebook.com/plugins/video.php?height=476&href=https%3A%2F%2Fwww.facebook.com%2Fgolam.fun%2Fvideos%2F698663008816420%2F&show_text=false&width=476&t=0\" width=\"476\" height=\"476\" style=\"border:none;overflow:hidden\" scrolling=\"no\" frameborder=\"0\" allowfullscreen=\"true\" allow=\"autoplay; clipboard-write; encrypted-media; picture-in-picture; web-share\" allowFullScreen=\"true\"></iframe>', '<p>ডেভলপার জোন -</p>\r\n\r\n<p>ওয়েবসাইট ডেভেলপমেন্ট,</p>\r\n\r\n<p>ডোমেন,</p>\r\n\r\n<p>হোস্টিং</p>', 'Developer Zone_ Sahon-Srabon', 'screenshot16969810201696981348.png', '12000', '11500', '01323626282', NULL, NULL, '2023-10-11 09:42:28', '2023-10-13 10:09:40');

-- --------------------------------------------------------

--
-- Table structure for table `landing_page_sliders`
--

CREATE TABLE `landing_page_sliders` (
  `id` bigint UNSIGNED NOT NULL,
  `landing_page_id` bigint NOT NULL,
  `image` varchar(200) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `landing_page_sliders`
--

INSERT INTO `landing_page_sliders` (`id`, `landing_page_id`, `image`, `created_at`, `updated_at`) VALUES
(79, 80, '340256351_1596127490906389_3849554413318193400_n1696981020.jpg', '2023-10-11 09:37:00', '2023-10-11 09:37:00'),
(80, 81, '21696981348.jpg', '2023-10-11 09:42:28', '2023-10-11 09:42:28'),
(81, 81, '31696981348.jpg', '2023-10-11 09:42:28', '2023-10-11 09:42:28'),
(82, 81, '340256351_1596127490906389_3849554413318193400_n16969810201696981348.jpg', '2023-10-11 09:42:28', '2023-10-11 09:42:28'),
(83, 82, '111697744557.jpg', '2023-10-20 05:42:37', '2023-10-20 05:42:37'),
(84, 82, '221697744557.jpg', '2023-10-20 05:42:37', '2023-10-20 05:42:37'),
(85, 82, '331697744557.jpg', '2023-10-20 05:42:37', '2023-10-20 05:42:37'),
(86, 82, '441697744557.jpg', '2023-10-20 05:42:37', '2023-10-20 05:42:37'),
(87, 83, '111697744564.jpg', '2023-10-20 05:42:44', '2023-10-20 05:42:44'),
(88, 83, '221697744564.jpg', '2023-10-20 05:42:44', '2023-10-20 05:42:44'),
(89, 83, '331697744564.jpg', '2023-10-20 05:42:44', '2023-10-20 05:42:44'),
(90, 83, '441697744564.jpg', '2023-10-20 05:42:44', '2023-10-20 05:42:44');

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
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2022_09_21_061530_create_products_table', 2),
(6, '2022_09_21_105808_create_sliders_table', 3),
(7, '2022_09_21_105823_create_categories_table', 3),
(8, '2022_09_21_110337_add_title_to_sliders_table', 4),
(9, '2022_09_22_073647_add_image_to_categories_table', 5),
(10, '2022_09_27_092211_create_orders_table', 6),
(11, '2022_09_27_092410_create_order_details_table', 6),
(12, '2022_09_27_092547_create_order_payments_table', 6),
(13, '2022_09_28_152539_create_types_table', 7),
(14, '2022_09_28_152648_create_sizes_table', 7),
(15, '2022_09_28_152701_create_product_sizes_table', 8),
(16, '2022_10_13_111702_create_home_section_images_table', 9),
(17, '2022_10_14_104010_create_purchase_payments_table', 10),
(18, '2022_10_14_104112_create_purchases_table', 10),
(19, '2022_10_14_104348_create_purchase_lines_table', 10),
(20, '2022_10_14_105435_create_product_stocks_table', 10),
(21, '2022_10_14_120042_create_suppliers_table', 11),
(22, '2022_10_19_115117_create_permission_tables', 12),
(23, '2022_10_24_114941_create_about_us_table', 13),
(24, '2022_10_24_120601_create_careers_table', 13),
(25, '2022_10_25_173552_create_social_icons_table', 13),
(26, '2022_10_27_123708_create_combos_table', 14),
(27, '2022_10_27_123729_create_combo_products_table', 14),
(28, '2022_11_11_150834_create_product_images_table', 15),
(29, '2022_11_20_001912_create_colors_table', 16),
(30, '2022_11_20_002214_create_variations_table', 16),
(31, '2022_11_24_224227_create_contacts_table', 17),
(32, '2022_12_17_134049_create_couriers_table', 18);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(6, 'App\\Models\\User', 1),
(8, 'App\\Models\\User', 24),
(9, 'App\\Models\\User', 77),
(9, 'App\\Models\\User', 78),
(6, 'App\\Models\\User', 1110);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint NOT NULL,
  `invoice_no` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_address` text COLLATE utf8mb4_unicode_ci,
  `ip_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `area_id` int DEFAULT NULL,
  `area_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `zip_code` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `first_name` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date DEFAULT NULL,
  `payment_status` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'due',
  `status` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'pending',
  `amount` decimal(10,2) DEFAULT '0.00',
  `tax` decimal(10,2) DEFAULT '0.00',
  `discount` decimal(10,2) DEFAULT '0.00',
  `final_amount` decimal(10,2) DEFAULT '0.00',
  `delivery_charge_id` tinyint DEFAULT NULL,
  `shipping_charge` decimal(10,2) DEFAULT '0.00',
  `delivery_type` tinyint DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `courier_id` tinyint DEFAULT NULL,
  `courier_tracking_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assign_user_id` mediumint DEFAULT NULL,
  `store_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `weight` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `invoice_no`, `shipping_address`, `ip_address`, `area_id`, `area_name`, `city`, `state`, `zip_code`, `first_name`, `last_name`, `mobile`, `email`, `date`, `payment_status`, `status`, `amount`, `tax`, `discount`, `final_amount`, `delivery_charge_id`, `shipping_charge`, `delivery_type`, `note`, `courier_id`, `courier_tracking_id`, `assign_user_id`, `store_id`, `weight`, `created_at`, `updated_at`) VALUES
(1257, 1, '164042', 'Dhaka,Mirpur', NULL, NULL, NULL, NULL, NULL, NULL, 'Brooke islam', 'user', '01700000000', NULL, '2023-10-06', 'due', 'complete', 7940.00, 0.00, 3800.00, 4070.00, 2, 70.00, NULL, NULL, NULL, NULL, 24, NULL, '0.5', '2023-10-06 10:13:04', '2023-10-12 08:35:43'),
(1289, 1, '809486', 'tejgaon, track stand, mosjid ar samne', '103.109.238.98', NULL, NULL, NULL, NULL, NULL, 'md. ujjal', NULL, '01985051159', NULL, '2023-10-15', 'due', 'complete', 900.00, 0.00, NULL, 900.00, 2, 0.00, NULL, 'red color', 2, NULL, 24, NULL, NULL, '2023-10-15 20:34:29', '2023-10-18 23:15:19'),
(1291, 1, '821581', 'Thakur Bazar, Mirshorai Thana, Ctg', '103.109.238.98', NULL, NULL, NULL, NULL, NULL, 'Nur Momhammad', NULL, '01819166277', NULL, '2023-10-16', 'due', 'complete', 760.00, 0.00, 80.00, 680.00, 3, 0.00, NULL, '600 tk brown color', 2, NULL, 24, NULL, NULL, '2023-10-16 15:40:54', '2023-10-18 23:15:12'),
(1292, 1133, '466633', 'Zia bag, uttarkhan, Dhaka', '37.111.194.195', NULL, NULL, NULL, NULL, NULL, 'Mamun', NULL, '01712982288', NULL, '2023-10-16', 'due', 'complete', 1460.00, 0.00, 600.00, 860.00, 2, 0.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-16 22:49:28', '2023-10-18 23:15:05'),
(1293, 1, '669181', 'aminplaza, mongla thana, bagerhat, black -30 tk', '103.109.238.99', NULL, NULL, NULL, NULL, NULL, 'najrul', NULL, '01711482877', NULL, '2023-10-16', 'due', 'complete', 680.00, 0.00, 0.00, 680.00, 3, 0.00, NULL, '-30 tk black color', 2, NULL, 24, NULL, NULL, '2023-10-17 03:20:53', '2023-10-18 23:14:59'),
(1294, 1134, '833292', 'Harinpala, vhandariya, pirojpur,', '103.109.238.99', NULL, NULL, NULL, NULL, NULL, 'Azat', NULL, '01721369617', NULL, '2023-10-17', 'due', 'complete', 1540.00, 0.00, 600.00, 940.00, 3, 0.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-17 17:34:24', '2023-10-18 23:14:53'),
(1295, 1, '151500', 'Bogura, Dhonut Thana, Nimgachi Porishodh, Sonahata Bazar ( Mayer Dowa Pharnichar )', '103.109.238.99', NULL, NULL, NULL, NULL, NULL, 'Md. Momin Miya', NULL, '01792967454', NULL, '2023-10-17', 'due', 'complete', 2740.00, 0.00, 1800.00, 940.00, 3, 0.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-18 01:54:37', '2023-10-18 23:14:46'),
(1296, 1135, '501706', 'পশ্চিম সারুটিয়া কেশবপুর যশোর', '103.124.251.214', NULL, NULL, NULL, NULL, NULL, 'মোঃ আব্দুর রউফ', NULL, '01728075355', NULL, '2023-10-18', 'due', 'pending', 2140.00, 0.00, 1200.00, 940.00, 3, 0.00, NULL, 'pore janabe', 2, NULL, 24, NULL, NULL, '2023-10-18 10:42:07', '2023-10-26 05:19:37'),
(1297, 1, '818866', 'magura sadar, magura dhaka road', '103.109.238.98', NULL, NULL, NULL, NULL, NULL, 'Mahamudur Rahaman', NULL, '01728183816', NULL, '2023-10-18', 'due', 'complete', 1540.00, 0.00, 600.00, 940.00, 3, 0.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-18 13:43:48', '2023-10-18 23:14:39'),
(1298, 1, '292782', 'madaripur, pash khola, muti sena road', '103.109.238.98', NULL, NULL, NULL, NULL, NULL, 'hazi mohammad lokman shorif', NULL, '01944210946', NULL, '2023-10-18', 'due', 'complete', 1790.00, 0.00, 850.00, 940.00, 3, 0.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-18 13:49:58', '2023-10-18 23:14:32'),
(1299, 1, '214180', 'mosharahara bazar, jatrapur, muradnagor thana, cummila 01728621990', '103.109.238.99', NULL, NULL, NULL, NULL, NULL, 'Md Ershad', NULL, '01603664202', NULL, '2023-10-18', 'due', 'complete', 1540.00, 0.00, 600.00, 940.00, 3, 0.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-18 15:01:12', '2023-10-18 23:14:24'),
(1300, 1136, '624472', 'Nurpur Housing Estate,Section:4,Block:]U,Near East Side of Plote No:11,Highcourt Colony Road,Name of the House: BONDHON,Cumilla Sader,Cumilla', '114.130.184.58', NULL, NULL, NULL, NULL, NULL, 'Alam Chowdhury', NULL, '01720557066', NULL, '2023-10-18', 'due', 'complete', 2140.00, 0.00, 1200.00, 940.00, 3, 0.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-18 16:13:27', '2023-10-18 23:14:15'),
(1301, 1, '968632', '611 dharampur, binothpurbazr, motihat, Rajshahi university ar samne ( 19 tarik diben ar 20 tarik dile sokale diben ar pore hole hobe na ) 700 tk', '103.109.238.99', NULL, NULL, NULL, NULL, NULL, 'lutfur rahaman', NULL, '01711302121', NULL, '2023-10-18', 'due', 'complete', 1540.00, 0.00, 600.00, 940.00, 3, 0.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-18 21:10:48', '2023-10-18 23:14:07'),
(1302, 1, '739344', 'sylhet, biswonath thana, doshpaika', '103.109.238.98', NULL, NULL, NULL, NULL, NULL, 'Bablu Miya', NULL, '01712534033', NULL, '2023-10-18', 'due', 'complete', 1390.00, 0.00, 600.00, 940.00, 3, 150.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2023-10-18 21:12:33', '2023-10-18 23:13:56'),
(1304, 1138, '848022', 'থানা/উপজেলা, কালিগন্জ বাজার জকিগন্জ, সিলেট', '103.49.115.198', NULL, NULL, NULL, NULL, NULL, 'নাঈম উদ্দিন', NULL, '01742766444', NULL, '2023-10-19', 'due', 'pending', 1790.00, 0.00, 0.00, 1940.00, 3, 150.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2023-10-19 13:13:25', '2023-10-26 05:19:37'),
(1305, 1139, '184586', '২৭/৫ তাজমহল রোড ব্লক সি মোহাম্মদ পুর  ঢাকা  ১২০৭ ( ১২ টার মধ্যে দিবেন শুক্রবার অথবা শনিবার  ১২ পরে দিলে হবে না। )', '37.111.207.70', NULL, NULL, NULL, NULL, NULL, 'জামসেদ', NULL, '01715260771', NULL, '2023-10-19', 'due', 'complete', 2130.00, 0.00, 1200.00, 860.00, 2, 70.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-19 14:13:03', '2023-10-20 19:23:51'),
(1306, 1140, '357767', 'House-26, Road-13, Nikunja -2 , Dhaka', '119.148.30.197', NULL, NULL, NULL, NULL, NULL, 'RI.Parvez', NULL, '01717564460', NULL, '2023-10-19', 'due', 'complete', 780.00, 0.00, 420.00, 360.00, 2, 0.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-19 17:21:03', '2023-10-20 19:21:05'),
(1307, 1, '483218', 'cox\'sbazar, moheshkhali, keramtalibazar', '103.109.238.99', NULL, NULL, NULL, NULL, NULL, 'Md. Alauddin', NULL, '01882901612', NULL, '2023-10-19', 'due', 'complete', 1540.00, 0.00, 600.00, 940.00, 3, 0.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-19 18:32:31', '2023-10-20 19:19:22'),
(1308, 1141, '548100', 'শাহজালাল বস্র বিতান টুকের বাজার সিলেট, jalalabad thana -50/-', '37.111.201.69', NULL, NULL, NULL, NULL, NULL, 'শাহজাহান', NULL, '01797215926', NULL, '2023-10-19', 'due', 'complete', 650.00, 0.00, 210.00, 440.00, 3, 0.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-19 23:32:25', '2023-10-20 19:28:56'),
(1309, 1, '681976', 'Rajshahi, sador, passport office ar samne -40/-', NULL, NULL, NULL, NULL, NULL, NULL, 'Habibur', 'Rahaman', '01716960323', NULL, '2023-12-10', 'due', 'complete', 1580.00, 0.00, 640.00, 940.00, 3, 0.00, NULL, NULL, 2, NULL, 24, NULL, '0.5', '2023-10-20 02:51:37', '2023-10-20 19:14:10'),
(1310, 1142, '625697', 'Fahabsvcshs', '103.109.238.99', NULL, NULL, NULL, NULL, NULL, 'Hshsbsb', NULL, '01754848484', NULL, '2023-10-20', 'due', 'pending', 1530.00, 0.00, 600.00, 860.00, 2, 70.00, NULL, 'nibe na', 2, NULL, 24, NULL, NULL, '2023-10-20 15:57:20', '2023-10-26 05:19:37'),
(1311, 1143, '813103', 'Mohammed, bosila, West dhanmondi housing, 124/ 1A road no5 A block (01886575523)', '103.109.238.99', NULL, NULL, NULL, NULL, NULL, 'Saiful', NULL, '01794051873', NULL, '2023-10-20', 'due', 'complete', 1460.00, 0.00, 600.00, 860.00, 2, 0.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-21 03:33:41', '2023-10-22 11:58:24'),
(1312, 1144, '471611', 'টাংগাইল সদর, park bazar', '42.0.4.244', NULL, NULL, NULL, NULL, NULL, 'নুরুল ইসলাম', NULL, '01627572646', NULL, '2023-10-21', 'due', 'complete', 2290.00, 0.00, 1200.00, 940.00, 3, 150.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-21 14:27:48', '2023-10-22 11:58:16'),
(1313, 1145, '434168', 'Gandaria sadona goli dhaka.alfalah morjid.', '103.183.69.56', NULL, NULL, NULL, NULL, NULL, 'Md.Sowkat hossain', NULL, '01716165173', NULL, '2023-10-21', 'due', 'complete', 1460.00, 0.00, 600.00, 860.00, 2, 0.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-21 17:39:43', '2023-10-22 11:58:07'),
(1314, 1146, '173058', 'ABADMOR, ISHWARDI,PABNA.', '103.106.238.165', NULL, NULL, NULL, NULL, NULL, 'MD. JAHANGIR ALAM', NULL, '01711428455', NULL, '2023-10-21', 'due', 'complete', 1540.00, 0.00, 600.00, 940.00, 3, 0.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-21 20:08:07', '2023-10-22 11:57:58'),
(1315, 1, '541603', 'vatara thana, Basundhara abashik alaka, apollo hospital ar gat, momotaj kaca bazar, Dhaka', '103.109.238.98', NULL, NULL, NULL, NULL, NULL, 'md saidur rahaman uajjal', NULL, '01718881004', NULL, '2023-10-21', 'due', 'complete', 1460.00, 0.00, 600.00, 860.00, 2, 0.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-21 20:21:51', '2023-10-22 11:57:47'),
(1316, 1147, '885750', '115 santinagor, rupayan, za tower, flat j14, ragarbag police line ar dokkhin get ar samne/ white house ar samne, Dhaka', '103.109.238.98', NULL, NULL, NULL, NULL, NULL, 'Masud GM sir', NULL, '01912448096', NULL, '2023-10-21', 'due', 'complete', 1460.00, 0.00, 600.00, 860.00, 2, 0.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2023-10-21 21:21:02', '2023-10-22 11:57:09'),
(1317, 1148, '257086', 'গ্রাম: সারুটিয়া কেশবপুর যশোর', '103.124.251.69', NULL, NULL, NULL, NULL, NULL, 'মোঃ আব্দুর রউফ', NULL, '01728075355', NULL, '2023-10-23', 'due', 'complete', 1540.00, 0.00, 600.00, 940.00, 3, 0.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-23 16:30:28', '2023-10-25 03:40:47'),
(1318, 1149, '671660', 'Cotton group,habirbari,Bhaluka, Mymensingh', '59.153.17.19', NULL, NULL, NULL, NULL, NULL, 'Md. MATIUR RAHMAN', NULL, '01711633275', NULL, '2023-10-23', 'due', 'on_hold', 1540.00, 0.00, 600.00, 940.00, 3, 0.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-23 18:34:33', '2023-10-24 19:46:01'),
(1319, 1, '506346', 'Dhaka, Jigatola, pwd Officer\'s counters, Building No 4 Flat No 2 LB', NULL, NULL, NULL, NULL, NULL, NULL, 'Swapon Bhomick', NULL, '01552334665', NULL, '2023-10-23', 'due', 'complete', 1530.00, 0.00, 600.00, 860.00, 2, 70.00, NULL, NULL, 2, NULL, 24, NULL, '0.5', '2023-10-24 00:33:24', '2023-10-25 03:40:24'),
(1320, 1150, '789602', 'Chadva bazar atghoriya pabna ( Ekram store food conventions )', '103.31.178.84', NULL, NULL, NULL, NULL, NULL, 'Md Ekram', NULL, '01712896221', NULL, '2023-10-23', 'due', 'complete', 2290.00, 0.00, 1200.00, 940.00, 3, 150.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-24 02:52:21', '2023-10-25 03:40:13'),
(1321, 1, '627884', 'jalokathi, nalchiti, Soromhol Primary School ( ***sonibar ar age diben )', NULL, NULL, NULL, NULL, NULL, NULL, 'Ohidul Islam', NULL, '01764957675', NULL, '2023-10-24', 'due', 'complete', 1540.00, 0.00, 0.00, 1390.00, 3, 150.00, NULL, NULL, 2, NULL, 24, NULL, '0.5', '2023-10-24 15:17:12', '2023-10-25 03:40:04'),
(1322, 1151, '677235', 'Meherpur, gangni, Mohammedpur, মোহাম্মদপুর হাসপাতাল বাজার', '103.25.249.241', NULL, NULL, NULL, NULL, NULL, 'md soyeb', NULL, '01741779321', NULL, '2023-10-24', 'due', 'complete', 1540.00, 0.00, 600.00, 940.00, 3, 0.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-24 16:23:15', '2023-10-25 03:39:54'),
(1323, 1, '273818', '115 santinagor, rupayan, za tower, flat j14, ragarbag police line ar dokkhin get ar samne/ white house ar samne', NULL, NULL, NULL, NULL, NULL, NULL, 'Masud GM sir', NULL, '01912448096', NULL, '2023-10-24', 'due', 'complete', 1530.00, 0.00, 600.00, 860.00, 2, 70.00, NULL, NULL, 2, NULL, 24, NULL, '0.5', '2023-10-24 16:58:40', '2023-10-25 03:38:40'),
(1324, 1, '279238', 'Mohammadpur, Boshila', NULL, NULL, NULL, NULL, NULL, NULL, 'A Sarkar', NULL, '01741120491', NULL, '2023-10-24', 'due', 'pending', 140.00, 0.00, 0.00, 70.00, 2, 70.00, NULL, NULL, 2, NULL, 24, NULL, '0.5', '2023-10-24 18:07:21', '2023-10-24 18:07:21'),
(1325, 1152, '663354', 'চেংঠী,দেবীগঞ্জ, পনচগড়।', '37.111.231.76', NULL, NULL, NULL, NULL, NULL, 'মোঃ রাজেনুর আলী', NULL, '01713781433', NULL, '2023-10-24', 'due', 'pending', 1140.00, 0.00, 400.00, 740.00, 3, 0.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-24 20:05:43', '2023-10-26 05:19:37'),
(1326, 1153, '245049', 'Dulahazara, Chakaria, Cox\'s bazar.', '103.167.209.81', NULL, NULL, NULL, NULL, NULL, 'Nurul Kabir', NULL, '01613756013', NULL, '2023-10-24', 'due', 'complete', 1540.00, 0.00, 600.00, 940.00, 3, 0.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-24 20:26:06', '2023-10-25 03:38:03'),
(1327, 1, '407425', '6/1 iskaton garden, tem tower, romna thana, flat no A1 (12 Month)', NULL, NULL, NULL, NULL, NULL, NULL, 'Abul Kalam ajad', NULL, '01843529475', NULL, '2023-10-24', 'due', 'pending', 1060.00, 0.00, 400.00, 660.00, 2, 0.00, NULL, NULL, 2, NULL, 24, NULL, '0.5', '2023-10-24 22:46:34', '2023-10-26 05:19:37'),
(1328, 1154, '170157', 'থানা ঃসোনাগাজী জেলাঃফেনী', '103.25.251.245', NULL, NULL, NULL, NULL, NULL, 'মোঃ হাসান', NULL, '01811834153', NULL, '2023-10-24', 'due', 'processing', 1140.00, 0.00, 400.00, 740.00, 3, 0.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-25 00:40:36', '2023-10-25 15:58:15'),
(1329, 1, '482417', 'manikganj, ghuire, mailagi, kutumbari resturent', NULL, NULL, NULL, NULL, NULL, NULL, 'Abu Sayed', NULL, '01978915848', NULL, '2023-10-24', 'due', 'pending', 1690.00, 0.00, 620.00, 920.00, 3, 150.00, NULL, NULL, 2, NULL, 24, NULL, '0.5', '2023-10-25 03:58:07', '2023-10-26 05:19:37'),
(1330, 1155, '520836', 'Notun bazar, chal lakshampur, Rajbari sador, Rajbari', '103.139.9.157', NULL, NULL, NULL, NULL, NULL, 'MD Sagor Ahamed Rob', NULL, '01767037907', NULL, '2023-10-25', 'due', 'pending', 1540.00, 0.00, 600.00, 940.00, 3, 0.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-25 14:20:41', '2023-10-26 05:19:37'),
(1331, 1, '932957', 'habuliar briz, panchopotti, fatullah, narayanganj', NULL, NULL, NULL, NULL, NULL, NULL, 'MD Sentu Miya', NULL, '01943093241', NULL, '2023-10-25', 'due', 'pending', 1540.00, 0.00, 690.00, 850.00, 3, 0.00, NULL, NULL, 2, NULL, 24, NULL, '0.5', '2023-10-25 14:36:29', '2023-10-26 05:19:37'),
(1332, 1, '428481', 'chattogram, halishahar, police fhari road, halishahar thanar samne, palash digital studio (2Month)', NULL, NULL, NULL, NULL, NULL, NULL, 'Palash Majumdar', NULL, '01814266550', NULL, '2023-10-25', 'due', 'pending', 1290.00, 0.00, 420.00, 720.00, 3, 150.00, NULL, NULL, 2, NULL, 24, NULL, '0.5', '2023-10-25 14:59:48', '2023-10-26 05:19:37'),
(1333, 1156, '871272', 'জেলা মৌলভীবাজার উপজেলা বড়লেখা গ্রাম গোয়ালটা বাজার', '103.167.15.63', NULL, NULL, NULL, NULL, NULL, 'আবু হাসান শাকিল', NULL, '01314958911', NULL, '2023-10-25', 'due', 'processing', 1290.00, 0.00, 400.00, 740.00, 3, 150.00, NULL, NULL, 2, NULL, 24, NULL, NULL, '2023-10-25 15:43:27', '2023-10-25 15:55:24'),
(1334, 1157, '462244', 'কুয়াকাটা আলীপুর', '103.25.250.254', NULL, NULL, NULL, NULL, NULL, 'মোঃজব্বার হাং', NULL, '01721979750', NULL, '2023-10-25', 'due', 'pending', 1790.00, 0.00, 0.00, 1940.00, 3, 150.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2023-10-25 16:26:05', '2023-10-26 05:19:37'),
(1335, 1158, '616253', 'কুয়াকাটা আলীপুর', '103.25.251.228', NULL, NULL, NULL, NULL, NULL, 'মোঃজব্বার হাং', NULL, '01721979750', NULL, '2023-10-25', 'due', 'pending', 3840.00, 0.00, 1900.00, 1940.00, 3, 0.00, NULL, 'xyz', NULL, NULL, 24, NULL, NULL, '2023-10-25 22:31:55', '2023-10-26 05:19:37'),
(1336, 1159, '573302', 'G', '202.86.216.40', NULL, NULL, NULL, NULL, NULL, 'H', NULL, '01744465254', NULL, '2024-08-11', 'due', 'pending', 830.00, 0.00, 0.00, 900.00, 2, 70.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-11 06:09:13', '2024-08-11 06:09:13'),
(1337, 1160, '822316', 'Hdhzhhs', '37.111.206.101', NULL, NULL, NULL, NULL, NULL, 'Bzbz', NULL, '01814584221', NULL, '2024-08-11', 'due', 'pending', 54500.00, 0.00, 0.00, 54570.00, 2, 70.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-11 06:13:31', '2024-08-11 06:13:31'),
(1338, 1161, '477906', 'Hduh', '42.0.7.250', NULL, NULL, NULL, NULL, NULL, 'Rafiqul Islam', NULL, '01850636864', NULL, '2024-08-11', 'due', 'pending', 1790.00, 0.00, 0.00, 1860.00, 2, 70.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-11 09:28:20', '2024-08-11 09:28:20'),
(1339, 1162, '221308', 'Gsggs', '103.106.238.83', NULL, NULL, NULL, NULL, NULL, 'Angel', NULL, '01551789497', NULL, '2024-08-11', 'due', 'pending', 830.00, 0.00, 0.00, 980.00, 3, 150.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-11 09:54:41', '2024-08-11 09:54:41'),
(1340, 1163, '775931', 'Ghjj', '103.230.107.27', NULL, NULL, NULL, NULL, NULL, 'Ghhh', NULL, '01845215871', NULL, '2024-08-11', 'due', 'pending', 54500.00, 0.00, 0.00, 54570.00, 2, 70.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-11 16:12:05', '2024-08-11 16:12:05'),
(1341, 1164, '554648', 'p/.', '103.230.107.33', NULL, NULL, NULL, NULL, NULL, 'oi', NULL, '88582034243', NULL, '2024-08-11', 'due', 'pending', 9900.00, 0.00, 0.00, 10050.00, 3, 150.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-11 17:50:37', '2024-08-11 17:50:37'),
(1342, 1165, '982529', 'Gfcnj', '103.134.255.112', NULL, NULL, NULL, NULL, NULL, 'Ovi', NULL, '28992452545', NULL, '2024-08-12', 'due', 'pending', 830.00, 0.00, 0.00, 900.00, 2, 70.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-11 21:31:51', '2024-08-11 21:31:51'),
(1343, 1166, '123191', '653254', '103.112.205.206', NULL, NULL, NULL, NULL, NULL, 'Am', NULL, '01776380151', NULL, '2024-08-13', 'due', 'pending', 2590.00, 0.00, 400.00, 2260.00, 2, 70.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-13 03:36:05', '2024-08-13 03:36:05'),
(1344, 1167, '952844', 'Mohammadpur', '103.76.46.21', NULL, NULL, NULL, NULL, NULL, 'sxxx', NULL, '01587236512', NULL, '2024-08-13', 'due', 'pending', 1900.00, 0.00, 38.00, 1932.00, 2, 70.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-13 08:34:09', '2024-08-13 08:34:09'),
(1345, 1168, '625549', 'ণণতরদদ', '42.0.7.243', NULL, NULL, NULL, NULL, NULL, 'Ding', NULL, '56999996666', NULL, '2024-08-13', 'due', 'pending', 110900.00, 0.00, 38.00, 111012.00, 3, 150.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-13 11:05:05', '2024-08-13 11:05:05'),
(1346, 1169, '564843', '225/1 chotobon gram', '103.204.209.17', NULL, NULL, NULL, NULL, NULL, 'Rumi', NULL, '01764793363', NULL, '2024-08-14', 'due', 'pending', 1900.00, 0.00, 38.00, 2012.00, 3, 150.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-14 01:24:00', '2024-08-14 01:24:00'),
(1347, 1170, '982723', 'bariyer hat', '103.102.138.194', NULL, NULL, NULL, NULL, NULL, 'Azmir Uddin', NULL, '01829317005', NULL, '2024-08-14', 'due', 'pending', 470.00, 0.00, 0.00, 540.00, 2, 70.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-14 13:01:07', '2024-08-14 13:01:07'),
(1348, 1171, '709168', 'Dhaka bangladesh', '118.179.115.135', NULL, NULL, NULL, NULL, NULL, 'Toufik', NULL, '01745235826', NULL, '2024-08-15', 'due', 'pending', 830.00, 0.00, 0.00, 980.00, 3, 150.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-15 04:29:36', '2024-08-15 04:29:36'),
(1349, 1172, '502460', 'dhaka bangladesg ujghuughghg', '118.179.19.214', NULL, NULL, NULL, NULL, NULL, '[[[[[[[[[[[[[[[[[[[[[[', NULL, '01684109110', NULL, '2024-08-15', 'due', 'pending', 530.00, 0.00, 0.00, 600.00, 2, 70.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-15 07:30:56', '2024-08-15 07:30:56'),
(1350, 1173, '402046', 'sfsef', '103.138.173.62', NULL, NULL, NULL, NULL, NULL, 'dfsf', NULL, '01342343242', NULL, '2024-08-16', 'due', 'pending', 530.00, 0.00, 0.00, 680.00, 3, 150.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-16 02:40:14', '2024-08-16 02:40:14'),
(1351, 1174, '391047', 'Tg', '103.138.250.137', NULL, NULL, NULL, NULL, NULL, 'F', NULL, '00000000000', NULL, '2024-08-16', 'due', 'pending', 990.00, 0.00, 400.00, 740.00, 3, 150.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-16 03:13:40', '2024-08-16 03:13:40'),
(1352, 1175, '626578', 'দখথ', '103.181.163.111', NULL, NULL, NULL, NULL, NULL, 'Rohan', NULL, '01969411534', NULL, '2024-08-16', 'due', 'pending', 830.00, 0.00, 0.00, 900.00, 2, 70.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-16 06:21:55', '2024-08-16 06:21:55'),
(1353, 1176, '273126', 'Dhaka', '103.58.74.104', NULL, NULL, NULL, NULL, NULL, 'Test', NULL, '01632587421', NULL, '2024-08-18', 'due', 'pending', 1790.00, 0.00, 0.00, 1860.00, 2, 70.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-17 18:56:54', '2024-08-17 18:56:54'),
(1354, 1177, '523205', 'ghop', '103.124.251.11', NULL, NULL, NULL, NULL, NULL, 'rs', NULL, '01989767895', NULL, '2024-08-18', 'due', 'pending', 830.00, 0.00, 0.00, 980.00, 3, 150.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-18 10:34:44', '2024-08-18 10:34:44'),
(1355, 1178, '320667', 'hjhgjhg kjhkj h', '103.175.123.26', NULL, NULL, NULL, NULL, NULL, 'kjlkjlkj', NULL, '01775750486', NULL, '2024-08-18', 'due', 'pending', 54500.00, 0.00, 0.00, 54650.00, 3, 150.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-18 16:12:02', '2024-08-18 16:12:02'),
(1356, 1179, '314433', 'Dd', '202.86.219.204', NULL, NULL, NULL, NULL, NULL, 'Sowrov', NULL, '17566656688', NULL, '2024-08-19', 'due', 'pending', 0.00, 0.00, 0.00, 150.00, 3, 150.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-19 06:08:47', '2024-08-19 06:08:47'),
(1357, 1180, '991583', 'SUVESTU NAZAR VALLY', '103.148.98.73', NULL, NULL, NULL, NULL, NULL, 'Shariful Islam', NULL, '01739753605', NULL, '2024-08-20', 'due', 'pending', 470.00, 0.00, 0.00, 540.00, 2, 70.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-20 14:32:14', '2024-08-20 14:32:14'),
(1358, 1181, '341238', 'dvzngfjncv', '103.135.135.64', NULL, NULL, NULL, NULL, NULL, 'sdvn c', NULL, '01712557331', NULL, '2024-08-20', 'due', 'pending', 54500.00, 0.00, 0.00, 54570.00, 2, 70.00, NULL, NULL, NULL, NULL, 24, NULL, NULL, '2024-08-20 15:03:03', '2024-08-20 15:03:03');

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` bigint NOT NULL,
  `product_id` mediumint NOT NULL,
  `quantity` decimal(5,2) DEFAULT NULL,
  `variation_id` mediumint DEFAULT NULL,
  `unit_price` decimal(10,2) DEFAULT '0.00',
  `discount` decimal(10,2) DEFAULT '0.00',
  `is_stock` tinyint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_details`
--

INSERT INTO `order_details` (`id`, `order_id`, `product_id`, `quantity`, `variation_id`, `unit_price`, `discount`, `is_stock`, `created_at`, `updated_at`) VALUES
(1334, 1289, 180, 1.00, 273, 830.00, 0.00, 1, '2023-10-15 20:34:29', '2023-10-15 20:34:29'),
(1336, 1291, 177, 1.00, 270, 530.00, 0.00, 1, '2023-10-16 15:40:54', '2023-10-16 15:40:54'),
(1337, 1292, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-16 22:49:28', '2023-10-16 22:49:28'),
(1338, 1293, 177, 1.00, 270, 530.00, 0.00, 1, '2023-10-17 03:20:53', '2023-10-17 03:20:53'),
(1339, 1294, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-17 17:34:24', '2023-10-17 17:34:24'),
(1340, 1295, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-18 01:54:37', '2023-10-18 02:32:22'),
(1341, 1296, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-18 10:42:07', '2023-10-18 12:52:50'),
(1342, 1297, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-18 13:43:48', '2023-10-18 13:43:48'),
(1343, 1298, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-18 13:49:58', '2023-10-18 13:49:58'),
(1344, 1299, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-18 15:01:12', '2023-10-18 15:01:12'),
(1345, 1300, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-18 16:13:27', '2023-10-18 20:44:38'),
(1346, 1301, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-18 21:10:48', '2023-10-18 21:10:48'),
(1347, 1302, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-18 21:12:33', '2023-10-18 21:12:33'),
(1349, 1304, 178, 1.00, 271, 1790.00, 0.00, 1, '2023-10-19 13:13:25', '2023-10-19 13:13:25'),
(1350, 1305, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-19 14:13:03', '2023-10-19 14:20:28'),
(1351, 1306, 182, 1.00, 275, 290.00, 210.00, 1, '2023-10-19 17:21:03', '2023-10-19 18:21:32'),
(1352, 1307, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-19 18:32:31', '2023-10-19 18:32:31'),
(1353, 1308, 182, 1.00, 275, 290.00, 210.00, 1, '2023-10-19 23:32:25', '2023-10-19 23:32:25'),
(1354, 1309, 179, 1.00, 272, 790.00, 600.00, NULL, '2023-10-20 02:51:37', '2023-10-20 02:51:37'),
(1355, 1310, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-20 15:57:20', '2023-10-20 15:57:20'),
(1356, 1311, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-21 03:33:41', '2023-10-21 03:33:41'),
(1357, 1312, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-21 14:27:48', '2023-10-21 19:41:16'),
(1358, 1313, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-21 17:39:43', '2023-10-21 17:39:43'),
(1359, 1314, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-21 20:08:07', '2023-10-21 20:08:07'),
(1360, 1315, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-21 20:21:51', '2023-10-21 20:21:51'),
(1361, 1316, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-21 21:21:02', '2023-10-21 21:21:02'),
(1362, 1317, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-23 16:30:28', '2023-10-23 16:30:28'),
(1363, 1318, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-23 18:34:33', '2023-10-23 18:34:33'),
(1364, 1319, 179, 1.00, 272, 790.00, 600.00, NULL, '2023-10-24 00:33:24', '2023-10-24 00:33:24'),
(1365, 1320, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-24 02:52:21', '2023-10-24 03:04:40'),
(1366, 1321, 178, 1.00, 271, 1390.00, 0.00, NULL, '2023-10-24 15:17:12', '2023-10-24 15:17:12'),
(1367, 1322, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-24 16:23:15', '2023-10-24 16:23:15'),
(1368, 1323, 179, 1.00, 272, 790.00, 600.00, NULL, '2023-10-24 16:58:40', '2023-10-24 16:58:40'),
(1369, 1325, 195, 1.00, 298, 590.00, 400.00, 1, '2023-10-24 20:05:43', '2023-10-24 20:05:43'),
(1370, 1326, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-24 20:26:06', '2023-10-24 20:26:06'),
(1372, 1327, 195, 1.00, 298, 590.00, 400.00, NULL, '2023-10-24 22:46:34', '2023-10-24 22:46:34'),
(1373, 1328, 194, 1.00, 297, 590.00, 400.00, 1, '2023-10-25 00:40:36', '2023-10-25 00:40:36'),
(1374, 1329, 179, 1.00, 272, 790.00, 620.00, NULL, '2023-10-25 03:58:07', '2023-10-25 03:58:07'),
(1375, 1330, 179, 1.00, 272, 790.00, 600.00, 1, '2023-10-25 14:20:41', '2023-10-25 14:20:41'),
(1376, 1331, 179, 1.00, 272, 790.00, 690.00, NULL, '2023-10-25 14:36:29', '2023-10-25 14:36:29'),
(1377, 1332, 193, 1.00, 296, 590.00, 420.00, NULL, '2023-10-25 14:59:48', '2023-10-25 14:59:48'),
(1379, 1333, 193, 1.00, 296, 590.00, 400.00, 1, '2023-10-25 15:43:27', '2023-10-25 15:43:27'),
(1380, 1334, 178, 1.00, 271, 1790.00, 0.00, 1, '2023-10-25 16:26:05', '2023-10-25 16:26:05'),
(1381, 1335, 178, 1.00, 271, 1790.00, 0.00, 1, '2023-10-25 22:31:55', '2023-10-25 22:31:55'),
(1382, 1336, 180, 1.00, 273, 830.00, 0.00, 1, '2024-08-11 06:09:13', '2024-08-11 06:09:13'),
(1383, 1337, 172, 1.00, 265, 54500.00, 0.00, 1, '2024-08-11 06:13:31', '2024-08-11 06:13:31'),
(1384, 1338, 178, 1.00, 271, 1790.00, 0.00, 1, '2024-08-11 09:28:20', '2024-08-11 09:28:20'),
(1385, 1339, 180, 1.00, 273, 830.00, 0.00, 1, '2024-08-11 09:54:41', '2024-08-11 09:54:41'),
(1386, 1340, 172, 1.00, 265, 54500.00, 0.00, 1, '2024-08-11 16:12:05', '2024-08-11 16:12:05'),
(1387, 1341, 171, 1.00, 264, 9900.00, 0.00, 1, '2024-08-11 17:50:37', '2024-08-11 17:50:37'),
(1388, 1342, 180, 1.00, 273, 830.00, 0.00, 1, '2024-08-11 21:31:51', '2024-08-11 21:31:51'),
(1389, 1343, 165, 1.00, 254, 1600.00, 0.00, 1, '2024-08-13 03:36:05', '2024-08-13 03:36:05'),
(1390, 1343, 192, 1.00, 295, 590.00, 400.00, 1, '2024-08-13 03:36:05', '2024-08-13 03:36:05'),
(1391, 1344, 161, 1.00, 250, 1862.00, 38.00, 1, '2024-08-13 08:34:09', '2024-08-13 08:34:09'),
(1392, 1345, 161, 1.00, 250, 1862.00, 38.00, 1, '2024-08-13 11:05:05', '2024-08-13 11:05:05'),
(1393, 1345, 172, 2.00, 265, 54500.00, 0.00, 1, '2024-08-13 11:05:05', '2024-08-13 11:05:05'),
(1394, 1346, 161, 1.00, 250, 1862.00, 38.00, 1, '2024-08-14 01:24:00', '2024-08-14 01:24:00'),
(1395, 1347, 162, 1.00, 251, 470.00, 0.00, 1, '2024-08-14 13:01:07', '2024-08-14 13:01:07'),
(1396, 1348, 180, 1.00, 273, 830.00, 0.00, 1, '2024-08-15 04:29:36', '2024-08-15 04:29:36'),
(1397, 1349, 177, 1.00, 270, 530.00, 0.00, 1, '2024-08-15 07:30:56', '2024-08-15 07:30:56'),
(1398, 1350, 177, 1.00, 270, 530.00, 0.00, 1, '2024-08-16 02:40:14', '2024-08-16 02:40:14'),
(1399, 1351, 192, 1.00, 295, 590.00, 400.00, 1, '2024-08-16 03:13:40', '2024-08-16 03:13:40'),
(1400, 1352, 180, 1.00, 273, 830.00, 0.00, 1, '2024-08-16 06:21:55', '2024-08-16 06:21:55'),
(1401, 1353, 178, 1.00, 271, 1790.00, 0.00, 1, '2024-08-17 18:56:54', '2024-08-17 18:56:54'),
(1402, 1354, 180, 1.00, 273, 830.00, 0.00, 1, '2024-08-18 10:34:44', '2024-08-18 10:34:44'),
(1403, 1355, 172, 1.00, 265, 54500.00, 0.00, 1, '2024-08-18 16:12:02', '2024-08-18 16:12:02'),
(1404, 1356, 170, 1.00, 262, NULL, 0.00, 1, '2024-08-19 06:08:47', '2024-08-19 06:08:47'),
(1405, 1357, 162, 1.00, 251, 470.00, 0.00, 1, '2024-08-20 14:32:14', '2024-08-20 14:32:14'),
(1406, 1358, 172, 1.00, 265, 54500.00, 0.00, 1, '2024-08-20 15:03:03', '2024-08-20 15:03:03');

-- --------------------------------------------------------

--
-- Table structure for table `order_payments`
--

CREATE TABLE `order_payments` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` bigint NOT NULL,
  `method` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'cash',
  `amount` decimal(10,2) DEFAULT '0.00',
  `date` date DEFAULT NULL,
  `account_no` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tnx_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_payments`
--

INSERT INTO `order_payments` (`id`, `order_id`, `method`, `amount`, `date`, `account_no`, `tnx_id`, `email`, `name`, `note`, `created_at`, `updated_at`) VALUES
(5, 125, 'paypal', 36500.00, '2023-02-10', NULL, '48H180669Y986232S', NULL, NULL, '', '2023-02-10 02:35:05', '2023-02-10 02:35:05');

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

CREATE TABLE `pages` (
  `id` bigint UNSIGNED NOT NULL,
  `page` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `body` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'purchase.create', 'web', '2022-10-19 06:04:26', '2022-10-19 09:18:47'),
(2, 'purchase.edit', 'web', '2022-10-19 06:04:26', '2022-10-19 06:04:26'),
(3, 'purchase.delete', 'web', '2022-10-19 06:04:26', '2022-10-19 06:04:26'),
(4, 'role.create', 'web', '2022-10-19 06:04:26', '2022-10-19 06:04:26'),
(5, 'role.edit', 'web', '2022-10-19 08:46:38', '2022-10-19 08:46:38'),
(6, 'role.delete', 'web', '2022-10-19 08:49:08', '2022-10-19 08:49:08'),
(7, 'product.create', 'web', '2022-10-19 08:51:46', '2022-10-19 08:51:46'),
(8, 'product.edit', 'web', '2022-10-19 08:52:01', '2022-10-19 08:52:01'),
(10, 'product.delete', 'web', '2022-10-19 09:21:11', '2022-10-19 09:21:11'),
(11, 'permission.create', 'web', '2022-10-19 09:22:11', '2022-10-19 09:22:11'),
(12, 'permission.edit', 'web', '2022-10-19 09:22:19', '2022-10-19 09:22:19'),
(13, 'permission.delete', 'web', '2022-10-19 09:22:29', '2022-10-19 09:22:29'),
(14, 'order.create', 'web', '2022-10-19 09:22:48', '2022-10-19 09:22:48'),
(15, 'order.edit', 'web', '2022-10-19 09:22:56', '2022-10-19 09:22:56'),
(16, 'order.delete', 'web', '2022-10-19 09:23:03', '2022-10-19 09:23:03'),
(17, 'slider.create', 'web', '2022-10-19 09:23:33', '2022-10-19 09:23:33'),
(18, 'slider.edit', 'web', '2022-10-19 09:23:40', '2022-10-19 09:23:40'),
(19, 'slider.delete', 'web', '2022-10-19 09:23:47', '2022-10-19 09:23:47'),
(20, 'image.create', 'web', '2022-10-19 09:24:00', '2022-10-19 09:24:00'),
(21, 'image.edit', 'web', '2022-10-19 09:24:18', '2022-10-19 09:24:18'),
(22, 'image.delete', 'web', '2022-10-19 09:24:27', '2022-10-19 09:24:27'),
(23, 'type.create', 'web', '2022-10-19 09:24:41', '2022-10-19 09:24:41'),
(24, 'type.edit', 'web', '2022-10-19 09:24:48', '2022-10-19 09:24:48'),
(25, 'type.delete', 'web', '2022-10-19 09:25:21', '2022-10-19 09:25:21'),
(26, 'category.create', 'web', '2022-10-19 09:25:31', '2022-10-19 09:25:31'),
(27, 'category.edit', 'web', '2022-10-19 09:25:41', '2022-10-19 09:25:41'),
(28, 'category.delete', 'web', '2022-10-19 09:25:49', '2022-10-19 09:25:49'),
(29, 'size.create', 'web', '2022-10-19 09:26:02', '2022-10-19 09:26:02'),
(30, 'size.edit', 'web', '2022-10-19 09:26:12', '2022-10-19 09:26:12'),
(31, 'size.delete', 'web', '2022-10-19 09:26:21', '2022-10-19 09:26:21'),
(32, 'discount.create', 'web', '2022-10-19 09:27:11', '2022-10-19 09:27:11'),
(33, 'discount.edit', 'web', '2022-10-19 09:27:18', '2022-10-19 09:27:18'),
(34, 'discount.delete', 'web', '2022-10-19 09:27:26', '2022-10-19 09:27:26'),
(35, 'user.create', 'web', '2022-10-23 05:38:25', '2022-10-23 05:38:25'),
(36, 'user.edit', 'web', '2022-10-23 05:38:36', '2022-10-23 05:38:36'),
(37, 'user.delete', 'web', '2022-10-23 05:38:45', '2022-10-23 05:38:45'),
(42, 'delivery_charge.view', 'web', '2022-12-02 00:44:55', '2022-12-02 00:44:55'),
(43, 'delivery_charge.create', 'web', '2022-12-02 00:45:02', '2022-12-02 00:45:02'),
(44, 'delivery_charge.delete', 'web', '2022-12-02 00:45:08', '2022-12-02 00:45:08'),
(45, 'delivery_charge.edit', 'web', '2022-12-02 00:45:17', '2022-12-02 00:47:08'),
(46, 'purchase.view', 'web', '2022-12-09 01:25:59', '2022-12-09 01:25:59'),
(47, 'category.view', 'web', '2022-12-09 01:27:06', '2022-12-09 01:27:06'),
(48, 'discount.view', 'web', '2022-12-09 01:27:34', '2022-12-09 01:27:34'),
(49, 'image.view', 'web', '2022-12-09 01:28:07', '2022-12-09 01:28:07'),
(50, 'order.view', 'web', '2022-12-09 01:28:19', '2022-12-09 01:28:19'),
(51, 'permission.view', 'web', '2022-12-09 01:28:28', '2022-12-09 01:28:28'),
(52, 'role.view', 'web', '2022-12-09 01:28:49', '2022-12-09 01:28:49'),
(53, 'size.view', 'web', '2022-12-09 01:29:02', '2022-12-09 01:29:02'),
(54, 'user.view', 'web', '2022-12-09 01:29:11', '2022-12-09 01:29:11'),
(55, 'slider.view', 'web', '2022-12-09 01:29:23', '2022-12-09 01:29:23'),
(56, 'type.view', 'web', '2022-12-09 01:29:31', '2022-12-09 01:29:31'),
(57, 'page.create', 'web', '2022-12-09 01:29:44', '2022-12-09 01:29:44'),
(58, 'page.view', 'web', '2022-12-09 01:29:49', '2022-12-09 01:29:49'),
(59, 'page.edit', 'web', '2022-12-09 01:29:56', '2022-12-09 01:29:56'),
(60, 'page.delete', 'web', '2022-12-09 01:30:04', '2022-12-09 01:30:04'),
(61, 'color.view', 'web', '2022-12-09 01:39:50', '2022-12-09 01:39:50'),
(62, 'color.create', 'web', '2022-12-09 01:39:59', '2022-12-09 01:39:59'),
(63, 'color.edit', 'web', '2022-12-09 01:40:07', '2022-12-09 01:40:07'),
(64, 'color.delete', 'web', '2022-12-09 01:40:12', '2022-12-09 01:40:12'),
(65, 'dashboard.access', 'web', '2022-12-09 01:46:46', '2022-12-09 01:46:46'),
(66, 'product.view', 'web', '2022-12-09 13:51:54', '2022-12-09 13:51:54'),
(67, 'coupon_codes.view', 'web', '2022-12-16 16:27:26', '2022-12-16 16:27:26'),
(68, 'coupon_codes.create', 'web', '2022-12-16 16:27:32', '2022-12-16 16:27:32'),
(69, 'coupon_codes.edit', 'web', '2022-12-16 16:27:38', '2022-12-16 16:27:38'),
(70, 'coupon_codes.delete', 'web', '2022-12-16 16:27:43', '2022-12-16 16:27:43'),
(71, 'couriers.view', 'web', '2022-12-17 07:55:45', '2022-12-17 07:55:45'),
(72, 'couriers.create', 'web', '2022-12-17 07:55:51', '2022-12-17 07:55:51'),
(73, 'couriers.edit', 'web', '2022-12-17 07:55:56', '2022-12-17 07:55:56'),
(74, 'couriers.delete', 'web', '2022-12-17 07:56:02', '2022-12-17 07:56:02'),
(75, 'Sumi', 'web', '2023-08-13 22:05:46', '2023-08-13 22:05:46'),
(76, 'Admin', 'web', '2023-08-28 10:46:35', '2023-08-28 10:46:35'),
(78, 'orderStatusUPdate', 'web', '2023-09-07 22:23:34', '2023-09-07 22:23:34');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sku` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` text COLLATE utf8mb4_unicode_ci,
  `category_id` smallint DEFAULT NULL,
  `sub_category_id` smallint DEFAULT NULL,
  `type_id` tinyint DEFAULT NULL,
  `purchase_price` decimal(8,2) DEFAULT '0.00',
  `sell_price` decimal(12,2) DEFAULT '0.00',
  `regular_price` decimal(12,2) DEFAULT '0.00',
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `com_image` text COLLATE utf8mb4_unicode_ci,
  `video_link` text COLLATE utf8mb4_unicode_ci,
  `optional_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `body` longtext COLLATE utf8mb4_unicode_ci,
  `feature` text COLLATE utf8mb4_unicode_ci,
  `color` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount_type` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `after_discount` decimal(8,2) DEFAULT '0.00',
  `dicount_amount` decimal(8,2) DEFAULT '0.00',
  `discount` decimal(8,2) DEFAULT '0.00',
  `is_recommended` tinyint(1) DEFAULT NULL,
  `is_free_shipping` tinyint DEFAULT NULL,
  `user_id` mediumint DEFAULT NULL,
  `is_stock` tinyint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `sku`, `type`, `category_id`, `sub_category_id`, `type_id`, `purchase_price`, `sell_price`, `regular_price`, `image`, `com_image`, `video_link`, `optional_image`, `description`, `body`, `feature`, `color`, `discount_type`, `after_discount`, `dicount_amount`, `discount`, `is_recommended`, `is_free_shipping`, `user_id`, `is_stock`, `created_at`, `updated_at`) VALUES
(159, 'M10 TWS WIRELESS EARBUD', 'M10', 'single', 39, 43, NULL, 0.00, 790.00, 0.00, 'M10-TWS-Wireless-Earbuds16775674671696975519.jpg', NULL, NULL, NULL, NULL, '<p>Bluetooth version: 5.1</p>\r\n\r\n<p>Protocol: HFP 1.7 / HSP1.2 / A2DP 1 / AVRCP 1.6/ SPP1.2 / PBAP1.0</p>\r\n\r\n<p>Noise reduction version: CVC8.0</p>\r\n\r\n<p>Frequency range: 2402MHz ~ 2480MHz</p>\r\n\r\n<p>Working distance: 10m</p>\r\n\r\n<p>Charging input voltage and current: 5V</p>\r\n\r\n<p>Headphone battery capacity：50mAh</p>\r\n\r\n<p>Charging compartment battery capacity: 2000mAh</p>\r\n\r\n<p>Headphone charging time 2 hours</p>\r\n\r\n<p>Music playback time: 4-5 hours</p>\r\n\r\n<p>Talk time: 4-5 hours</p>\r\n\r\n<p><strong>Specifications:</strong>The latest Bluetooth V5.1 technology&nbsp;Using CVC8.0 digital noise reduction technology&nbsp;High capacity batteries are used for a long time&nbsp;IPX7 waterproof and sweatproof&nbsp;Binaural separation design&nbsp;Designed for sports</p>', NULL, NULL, 'fixed', 0.00, 790.00, 0.00, 1, NULL, 1, 1, '2023-10-11 08:05:19', '2023-10-11 08:22:07'),
(160, 'T500 Plus Smart Watch', 'T500', 'single', 36, 52, NULL, 0.00, 1200.00, 0.00, 'T500-Plus-Smart-Watch-500x500-550x55016775633861696975880.jpg', NULL, NULL, NULL, NULL, '<h2>T500 Plus Smart Watch</h2>\r\n\r\n<p>T500 Plus Smart Watch Men Women 1.54inch Full Touch Screen Bluetooth Call Waterproof Heart Rate Smartwatch For Android IOS Phone</p>\r\n\r\n<p><strong>Feature:</strong></p>\r\n\r\n<ul>\r\n	<li>1.75 inch HD fully fitted 2.5D arc TP,</li>\r\n	<li>T500 Plus Smart Watch Black Color is an IPS color screen, Ultra-High resolution,</li>\r\n	<li>280Ma High-Efficiency Battery</li>\r\n</ul>\r\n\r\n<p><strong>Specification:&nbsp;</strong></p>\r\n\r\n<ul>\r\n	<li>Mechanism: No</li>\r\n	<li>SIM Card Available: No</li>\r\n	<li>System: None</li>\r\n	<li>GPS: No</li>\r\n	<li>Type: On Wrist</li>\r\n	<li>Compatibility: All Compatible</li>\r\n	<li>ROM: &lt;128MB</li>\r\n	<li>Rear Camera: None</li>\r\n	<li>Language: english</li>\r\n	<li>RAM: &lt;128MB</li>\r\n	<li>Waterproof Grade: Not Waterproof</li>\r\n	<li>Multiple Dials: Yes</li>\r\n	<li>Battery Capacity: 180-220mAh</li>\r\n	<li>Network Mode: None</li>\r\n	<li>CPU Model: MTK2502</li>\r\n	<li>Style: SPORT</li>\r\n	<li>Movement Type: Electronic</li>\r\n	<li>Screen Shape: Square</li>\r\n	<li>Resolution: 240*240</li>\r\n	<li>APP Download Available: No</li>\r\n	<li>Case Material: ALLOY</li>\r\n	<li>CPU Manufacturer: Mediatek</li>\r\n	<li>Display Size: 1.54inch</li>\r\n	<li>Band Material: Silica Gel</li>\r\n	<li>Application Age Group: Adult</li>\r\n	<li>Battery Detachable: No</li>\r\n	<li>Band Detachable: Yes</li>\r\n</ul>', NULL, NULL, 'fixed', 0.00, 1200.00, 0.00, 1, NULL, 1, 1, '2023-10-11 08:11:20', '2023-10-24 03:14:01'),
(161, 'T55 Plus Smartwatch Series 6', 'T55', 'single', 39, 43, NULL, 0.00, 1900.00, 0.00, 't516775655441696977241.jpg', NULL, NULL, NULL, NULL, '<ul>\r\n	<li>Product Type: Smartwatch</li>\r\n	<li>Appearance shape : square</li>\r\n	<li>Bracelet size : 260*20*2.3mm</li>\r\n	<li>Bracelet weight 31.8g</li>\r\n	<li>Main screen size : 1.75inch high-definition color screen</li>\r\n	<li>touch screen : Full screen touch</li>\r\n	<li>Screen Resolution : 240*240</li>\r\n	<li>CPU platform&nbsp; MT2502</li>\r\n	<li>FLASH : RAM128KB+ROM1M</li>\r\n	<li>Bluetooth : Support BLE4.0</li>\r\n	<li>Acceleration sensor : G-sensor</li>\r\n	<li>Photoelectric sensor : SC7R30</li>\r\n	<li>Battery type: built-in&nbsp; lithium battery</li>\r\n	<li>Battery capacity : 170mAh</li>\r\n	<li>Charging method magnetic charging</li>\r\n	<li>Function introduction heart rate, blood pressure monitoring, sports data collection,</li>\r\n	<li>&nbsp;sleep monitoring, sedentary reminder, with client APP, personalized settings,&nbsp;</li>\r\n	<li>synchronized sports data, call reminder, alarm clock, stopwatch,Music control ,&nbsp;</li>\r\n	<li>photo, find mobile phone, information push</li>\r\n	<li>Packing box size : 101*81*71mm</li>\r\n</ul>', NULL, NULL, 'percentage', 1862.00, 38.00, 2.00, 1, NULL, 1, 1, '2023-10-11 08:34:01', '2023-10-11 08:57:47'),
(162, 'Wireless Bluetooth Speaker TF USB FM', NULL, 'single', 29, 30, NULL, 0.00, 470.00, 0.00, '4382efe82d3065217e6e876ce2a532a616713468621696977307.jpg', NULL, NULL, NULL, NULL, '<ul>\r\n	<li>Multimedia speakers</li>\r\n	<li>Simple design</li>\r\n	<li>Sound Booster</li>\r\n	<li>Low noise amplifier design</li>\r\n	<li>Color: blue,balck,red,golden,silver.</li>\r\n	<li>Size: 38*38*47cm.</li>\r\n	<li>Material: Plastic.</li>\r\n	<li>TF card supporteded: Yes.</li>\r\n	<li>Battery type: Lithium polymer.</li>\r\n	<li>Battery Capacity: 300 mAh.(Build in)</li>\r\n	<li>Charging mode: Charging seat.</li>\r\n	<li>Major function: TF-card support,answer phone call,listen to music.</li>\r\n</ul>\r\n\r\n<p><img alt=\"Best WS 887 Wireless Bluetooth Speaker TF USB FM AUX Portable Music Mini  Speaker For all: Buy Online at Best Prices in Bangladesh | Daraz.com.bd\" src=\"https://static-01.daraz.com.bd/p/704992fc534a322c8d7eb60f922ea5a9.jpg\" /></p>\r\n\r\n<p><img alt=\"Portable Mini Bluetooth Wireless Speaker Stereo Music\" src=\"https://udvabony.com/wp-content/uploads/2021/05/Portable-Rechargeable-Mini-Bluetooth-Wireless-Speaker-WS-887-Stereo-Music-Speaker-Hand-Free-TF-Card-FM-Memory-Card-Bluetooth-USB-4-247x296.jpg\" /></p>', NULL, NULL, NULL, 0.00, 0.00, 0.00, 1, NULL, 1, 1, '2023-10-11 08:35:07', '2023-10-11 08:35:18'),
(163, 'Smart Music Led Light Bulb With Remote', NULL, 'single', 31, 32, NULL, 0.00, 570.00, 0.00, '7d398ff4f0cab4d4ca29aa565f27433116713464921696977378.jpg', NULL, NULL, NULL, NULL, '<ul>\r\n	<li>Product details of LED Bluetooth Smart Music Colored led Light Bulb With Remote Control&amp; Bluetooth Speaker RGB Changing Color Music Lamp Built-in Audio Speaker-Pass Folder</li>\r\n	<li>Item Name: Led Music Bulb With Bluetooth &amp; Speaker</li>\r\n	<li>Product Color: White</li>\r\n	<li>Light Color : Multi Colors</li>\r\n	<li>Light Source: LED</li>\r\n	<li>Compatible Product: Universal</li>\r\n	<li>Bluetooth Version: V4.2</li>\r\n	<li>Supported Profile: A2DP</li>\r\n	<li>Base Type: E27</li>\r\n	<li>Rated power: 12W</li>\r\n	<li>Speaker Power: 3W</li>\r\n	<li>Special Feature: Super Bass, Portable, Wireless</li>\r\n	<li>Voltage: 100-240V/50Hz-60Hz</li>\r\n	<li>Bluetooth distance: Around 10 meter</li>\r\n	<li>Remote controller : 24 keys type</li>\r\n	<li>Material : PC/ABShttps://youtu.be/Bwr_sB-ZCG4</li>\r\n	<li><img alt=\"Smart Led Remote Control Bluetooth Speaker Music Bulb - AC, RGB remote  control Bluetooth music bulb lamp, Led Music Bulb With Bluetooth Speaker -  multycolour: Buy Online at Best Prices in Bangladesh |\" src=\"https://static-01.daraz.com.bd/p/e08f90fe3772d1dffc4106f5332986b3.jpg\" /><img alt=\"Smart Speaker Bulb With Remote Control LED Light Smart Bulb: Buy Online at  Best Prices in Bangladesh | Daraz.com.bd\" src=\"https://static-01.daraz.com.bd/p/b25f87ef5bdd09e779e23292a2b7217c.jpg\" /></li>\r\n</ul>', NULL, NULL, NULL, 0.00, 0.00, 0.00, 1, NULL, 1, 1, '2023-10-11 08:36:18', '2023-10-11 08:36:18'),
(165, '5-in-1 Vegetable Cutter', NULL, 'single', 36, 37, NULL, 0.00, 1600.00, 0.00, 'img16715366021696977626.jpg', NULL, NULL, NULL, NULL, '<p>This is a 5-in-1 vegetable cutting slicer that allows you to cut a variety of vegetables and fruits 0.5mm to 8mm thick by simply turning the controllers and pressing the handle. This product is made with a premium hygienic material and the blades are made with 420j stainless steel which is more sharp and durable. There is no need to change the blade of this cutter so you can use water for a long time. This vegetable cutter has hidden blades so it is safer to use.</p>', '<table>\r\n	<tbody>\r\n		<tr>\r\n			<th>Rating</th>\r\n			<td><img src=\"https://www.bdstall.com/asset/static-image/no-rating.png\" style=\"height:14px; width:15px\" /> <img src=\"https://www.bdstall.com/asset/static-image/no-rating.png\" style=\"height:14px; width:15px\" /> <img src=\"https://www.bdstall.com/asset/static-image/no-rating.png\" style=\"height:14px; width:15px\" /> <img src=\"https://www.bdstall.com/asset/static-image/no-rating.png\" style=\"height:14px; width:15px\" /> <img src=\"https://www.bdstall.com/asset/static-image/no-rating.png\" style=\"height:14px; width:15px\" /></td>\r\n		</tr>\r\n		<tr>\r\n			<th>ID</th>\r\n			<td>72158</td>\r\n		</tr>\r\n		<tr>\r\n			<th>Lowest Price</th>\r\n			<td>৳ 1,550</td>\r\n		</tr>\r\n		<tr>\r\n			<th>Item</th>\r\n			<td><a href=\"https://www.bdstall.com/chopper-slicer-appliance/\">Chopper</a></td>\r\n		</tr>\r\n		<tr>\r\n			<th>Status</th>\r\n			<td>In Stock</td>\r\n		</tr>\r\n		<tr>\r\n			<th>Updated</th>\r\n			<td>3 days ago</td>\r\n		</tr>\r\n		<tr>\r\n			<th>Seller Location</th>\r\n			<td>Dhaka, Bangladesh</td>\r\n		</tr>\r\n	</tbody>\r\n</table>', NULL, NULL, 0.00, 0.00, 0.00, 1, NULL, 1, 1, '2023-10-11 08:40:26', '2023-10-11 08:40:26'),
(166, 'Rechargeable Diamond Crystal Multicolor Table Lamp', NULL, 'single', 40, 44, NULL, 0.00, 1580.00, 0.00, 'la1677528391 (1)1696977786.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'percentage', 1532.60, 47.40, 3.00, 1, NULL, 1, 1, '2023-10-11 08:43:06', '2023-10-11 08:54:46'),
(167, 'Aeropex Wireless Bone Conduction Headphone', NULL, 'single', 41, 45, NULL, 0.00, 1090.00, 0.00, 'download16775008481696978013.jfif', NULL, NULL, NULL, NULL, '<p>SPECIFICATION</p>\r\n\r\n<p>Type:Bone Conduction Headphone</p>\r\n\r\n<p>Transmission Range: 10m</p>\r\n\r\n<p>Model:MSL-02</p>\r\n\r\n<p>Battery type:Lithium battery</p>\r\n\r\n<p>Voice Tips: Support</p>\r\n\r\n<p>Capacity: 150mAh Charging time:about 1-2 hours Colours:Black/Gray/Red/Blue</p>\r\n\r\n<p>Wireless version:V5.1</p>\r\n\r\n<p>Wireless mode:Handsfree/Headset/A2DP Radio frequency:2.4GHz</p>\r\n\r\n<p>Talking time:About 3-4H</p>\r\n\r\n<p>Music Play time: About 3-4H Standby time: About 120H</p>', NULL, NULL, 'percentage', 1057.30, 32.70, 3.00, 1, NULL, 1, 1, '2023-10-11 08:46:53', '2023-10-11 08:47:19'),
(169, 'Imported Ladies Hand Bag from China EBB-', NULL, 'single', 36, 37, NULL, 0.00, 1200.00, 0.00, 'ebb17a16768272351696978214.png', NULL, NULL, NULL, NULL, '<p><strong>Material PU Leather</strong></p>\r\n\r\n<p><strong>*High 15 cm</strong></p>\r\n\r\n<p><strong>*Width 10 cm</strong></p>\r\n\r\n<p><strong>*Thickness 8 cm</strong></p>\r\n\r\n<p><strong>*Shoulder strap 120cm</strong></p>', NULL, NULL, 'percentage', 1176.00, 24.00, 2.00, 1, NULL, 1, 1, '2023-10-11 08:50:14', '2023-10-23 19:16:01'),
(170, 'Imported Ladies Hand Bag from China EBB-11', NULL, 'variable', 36, NULL, NULL, 0.00, 1450.00, 0.00, 'ebb11b16768255801696978471.jpg', NULL, NULL, NULL, NULL, '<p><strong>Material PU Leather</strong></p>\r\n\r\n<p><strong>*High 16cm</strong></p>\r\n\r\n<p><strong>*Width 22 cm</strong></p>\r\n\r\n<p><strong>*Thickness 10 cm</strong></p>\r\n\r\n<p><strong>*Shoulder strap 120cm</strong></p>', NULL, NULL, NULL, 0.00, 0.00, 0.00, 1, NULL, 1, 1, '2023-10-11 08:54:31', '2023-10-23 19:13:54'),
(171, 'HP DeskJet 2320 All-in-One Printer', NULL, 'single', 40, 44, NULL, 0.00, 9900.00, 0.00, '2320-03-500x50016713557341696978632.jpg', NULL, NULL, NULL, NULL, '<ul>\r\n	<li>Brand: HP</li>\r\n	<li>Model: HP DeskJet 2320 All-in-One Ink Printer</li>\r\n	<li>Functions: Print, Scan, Copy</li>\r\n	<li>Output Color Color</li>\r\n	<li>Print Speed (Black) 20ppm</li>\r\n	<li>Print Speed (Color) 16ppm</li>\r\n</ul>\r\n\r\n<table>\r\n	<tbody>\r\n		<tr>\r\n			<td>\r\n			<p>Brand</p>\r\n			</td>\r\n			<td>\r\n			<p>HP</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Model</p>\r\n			</td>\r\n			<td>\r\n			<p>DeskJet 2320</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Print Speed</p>\r\n			</td>\r\n			<td>\r\n			<p>Print speed black: ISO: Up to 7.5 ppm Draft: Up to 20 ppm Print speed color: ISO: Up to 5.5 ppm Draft: Up to 16 ppm</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>First page out (ready)</p>\r\n			</td>\r\n			<td>\r\n			<p>Black: As fast as 15 sec Color: As fast as 18 sec&nbsp;</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Resolution</p>\r\n			</td>\r\n			<td>\r\n			<p>4800 x 1200 dpi (Color), 1200 x 1200 dpi (Black)</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Print Technology</p>\r\n			</td>\r\n			<td>\r\n			<p>HP Thermal Inkjet</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Duplex Printing</p>\r\n			</td>\r\n			<td>\r\n			<p>Manual (driver support provided)</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Duty cycle</p>\r\n			</td>\r\n			<td>\r\n			<p>Up to 1000 pages</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Interface</p>\r\n			</td>\r\n			<td>\r\n			<p>1 Hi-Speed USB 2.0</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Paper Sizes</p>\r\n			</td>\r\n			<td>\r\n			<p>A4; B5; A6; DL envelope MEDIA SIZES, CUSTOM: 89 x 127 to 215 x 279 mm</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Types</p>\r\n			</td>\r\n			<td>\r\n			<p>Plain paper, Photo paper, Brochure paper</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Weight</p>\r\n			</td>\r\n			<td>\r\n			<p>3.42 kg</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Input Capacity</p>\r\n			</td>\r\n			<td>\r\n			<p>Input tray 60 sheet</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Output capacity</p>\r\n			</td>\r\n			<td>\r\n			<p>Output tray 25 sheet</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Monthly Print Volume</p>\r\n			</td>\r\n			<td>\r\n			<p>Up to 1000 pages</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Maximum Number of Copies</p>\r\n			</td>\r\n			<td>\r\n			<p>Up to 9 copies</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Printer Memory</p>\r\n			</td>\r\n			<td>\r\n			<p>128 Mb</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Printer Memory Type</p>\r\n			</td>\r\n			<td>\r\n			<p>DRAM</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Storage</p>\r\n			</td>\r\n			<td>\r\n			<p>32 Mb Flash</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Card Slot / USB Host</p>\r\n			</td>\r\n			<td>\r\n			<p>1 x USB 2.0</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Power Source/ Power Consumption</p>\r\n			</td>\r\n			<td>\r\n			<p>220 to 240 VAC, 50/60 Hz, 0.05 watts (off), 1.83 watts (ready), 0.83 watt (sleep), 0.05 watts (auto-off)</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Supported Operating System&nbsp;</p>\r\n			</td>\r\n			<td>\r\n			<p>Windows 7, 10</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Dimensions</p>\r\n			</td>\r\n			<td>\r\n			<p>425.2 x 304.1 x 149.1 mm</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Other</p>\r\n			</td>\r\n			<td>\r\n			<p>Print technology: HP Thermal Inkjet, Printer drivers included: HP PCL 3 GUI, Number of print cartridges: 2 (1 each black, tri-color), Scanner type: Flatbed, Scan file format: JPEG, TIFF, PDF, BMP, PNG, Bit depth: 24-bit, Copies maximum: Up to 9 copies, operating humidity: 20 - 80% RH</p>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<p>Warranty</p>\r\n			</td>\r\n			<td>\r\n			<p>1 Year</p>\r\n			</td>\r\n		</tr>\r\n	</tbody>\r\n</table>\r\n\r\n<h2>Specifications of HP DeskJet 2320 All-in-One Ink Printer</h2>\r\n\r\n<ul>\r\n	<li>Brand\r\n	<p>HP</p>\r\n	</li>\r\n	<li>SKU\r\n	<p>259461702_BD-1213260908</p>\r\n	</li>\r\n	<li>USB Support\r\n	<p>Yes</p>\r\n	</li>\r\n	<li>Printer Connectivity Type\r\n	<p>USB</p>\r\n	</li>\r\n	<li>Input Tray Capacity (papers)\r\n	<p>51-100 Sheet</p>\r\n	</li>\r\n	<li>Mono/Color\r\n	<p>Mono &amp; Color</p>\r\n	</li>\r\n</ul>\r\n\r\n<p>What&rsquo;s in the box</p>\r\n\r\n<p>HP DeskJet 2320 All-in-One Ink Printer &amp; 1 Set Cartridges</p>\r\n\r\n<p><img alt=\"HP DeskJet 2320 All-in-One Ink Printer – SmallBridge\" src=\"https://www.smallbridgebd.com/wp-content/uploads/2022/01/hp-deskjet-2320.png\" /></p>', NULL, NULL, NULL, 0.00, 0.00, 0.00, 1, NULL, 1, 1, '2023-10-11 08:57:12', '2023-10-11 08:57:12'),
(172, 'HP 15s-du3611TU Core i3 11th Gen 15.6\" FHD Laptop', '15s-du3611TU', 'single', 39, 43, 15, 0.00, 54500.00, 0.00, '516713485381697072301.jpg', NULL, NULL, NULL, NULL, '<h2>Specification</h2>\r\n\r\n<table cellpadding=\"0\" cellspacing=\"0\">\r\n	<thead>\r\n		<tr>\r\n			<td colspan=\"3\">Processor</td>\r\n		</tr>\r\n	</thead>\r\n	<tbody>\r\n		<tr>\r\n			<td>Processor Brand</td>\r\n			<td>Intel</td>\r\n		</tr>\r\n		<tr>\r\n			<td>Processor Model</td>\r\n			<td>Core i3-1125G4</td>\r\n		</tr>\r\n		<tr>\r\n			<td>Genration</td>\r\n			<td>11th Gen</td>\r\n		</tr>\r\n		<tr>\r\n			<td>Processor Frequency</td>\r\n			<td>2.00 GHz up to 3.70 GHz</td>\r\n		</tr>\r\n		<tr>\r\n			<td>Processor Core</td>\r\n			<td>4</td>\r\n		</tr>\r\n		<tr>\r\n			<td>Processor Thread</td>\r\n			<td>8</td>\r\n		</tr>\r\n		<tr>\r\n			<td>CPU Cache</td>\r\n			<td>8 MB</td>\r\n		</tr>\r\n	</tbody>\r\n	<thead>\r\n		<tr>\r\n			<td colspan=\"3\">Chipset</td>\r\n		</tr>\r\n	</thead>\r\n	<tbody>\r\n		<tr>\r\n			<td>Chipset Model</td>\r\n			<td>Intel Integrated SoC</td>\r\n		</tr>\r\n	</tbody>\r\n	<thead>\r\n		<tr>\r\n			<td colspan=\"3\">Display</td>\r\n		</tr>\r\n	</thead>\r\n	<tbody>\r\n		<tr>\r\n			<td>Display Size</td>\r\n			<td>15.6 Inch</td>\r\n		</tr>\r\n		<tr>\r\n			<td>Display Resolution</td>\r\n			<td>FHD (1920 x 1080)</td>\r\n		</tr>\r\n		<tr>\r\n			<td>Display Features</td>\r\n			<td>Micro-edge<br />\r\n			Anti-glare<br />\r\n			250 nits<br />\r\n			45% NTSC</td>\r\n		</tr>\r\n	</tbody>\r\n	<thead>\r\n		<tr>\r\n			<td colspan=\"3\">Memory</td>\r\n		</tr>\r\n	</thead>\r\n	<tbody>\r\n		<tr>\r\n			<td>RAM</td>\r\n			<td>4 GB (1 x 4 GB)</td>\r\n		</tr>\r\n		<tr>\r\n			<td>RAM Type</td>\r\n			<td>DDR4</td>\r\n		</tr>\r\n		<tr>\r\n			<td>Removable</td>\r\n			<td>Yes</td>\r\n		</tr>\r\n		<tr>\r\n			<td>Bus Speed</td>\r\n			<td>2666 MHz</td>\r\n		</tr>\r\n	</tbody>\r\n	<thead>\r\n		<tr>\r\n			<td colspan=\"3\">Storage</td>\r\n		</tr>\r\n	</thead>\r\n	<tbody>\r\n		<tr>\r\n			<td>Storage Type</td>\r\n			<td>SATA HDD</td>\r\n		</tr>\r\n		<tr>\r\n			<td>Storage Capacity</td>\r\n			<td>1 TB</td>\r\n		</tr>\r\n		<tr>\r\n			<td>HDD RPM</td>\r\n			<td>5400 rpm</td>\r\n		</tr>\r\n		<tr>\r\n			<td>Extra M.2 Slot</td>\r\n			<td>Yes</td>\r\n		</tr>\r\n	</tbody>\r\n	<thead>\r\n		<tr>\r\n			<td colspan=\"3\">Graphics</td>\r\n		</tr>\r\n	</thead>\r\n	<tbody>\r\n		<tr>\r\n			<td>Graphics Model</td>\r\n			<td>Intel UHD Graphics</td>\r\n		</tr>\r\n		<tr>\r\n			<td>Graphics Memory</td>\r\n			<td>Shared</td>\r\n		</tr>\r\n	</tbody>\r\n	<thead>\r\n		<tr>\r\n			<td colspan=\"3\">Keyboard &amp; TouchPad</td>\r\n		</tr>\r\n	</thead>\r\n	<tbody>\r\n		<tr>\r\n			<td>Keyboard Type</td>\r\n			<td>Natural silver keyboard with numeric keypad</td>\r\n		</tr>\r\n		<tr>\r\n			<td>TouchPad</td>\r\n			<td>Yes</td>\r\n		</tr>\r\n	</tbody>\r\n	<thead>\r\n		<tr>\r\n			<td colspan=\"3\">Camera &amp; Audio</td>\r\n		</tr>\r\n	</thead>\r\n	<tbody>\r\n		<tr>\r\n			<td>WebCam</td>\r\n			<td>HP True Vision 720p HD</td>\r\n		</tr>\r\n		<tr>\r\n			<td>Speaker</td>\r\n			<td>Dual speakers</td>\r\n		</tr>\r\n		<tr>\r\n			<td>Microphone</td>\r\n			<td>Integrated dual array digital microphones</td>\r\n		</tr>\r\n	</tbody>\r\n	<thead>\r\n		<tr>\r\n			<td colspan=\"3\">Ports &amp; Slots</td>\r\n		</tr>\r\n	</thead>\r\n	<tbody>\r\n		<tr>\r\n			<td>Optical Drive</td>\r\n			<td>N/A</td>\r\n		</tr>\r\n		<tr>\r\n			<td>Card Reader</td>\r\n			<td>1x multi-format SD media card reader</td>\r\n		</tr>\r\n		<tr>\r\n			<td>HDMI Port</td>\r\n			<td>1x HDMI 1.4b</td>\r\n		</tr>\r\n		<tr>\r\n			<td>USB 3 Port</td>\r\n			<td>2x SuperSpeed USB 3.2 Gen 1&times;1 Type-A 5Gbps signaling rate</td>\r\n		</tr>\r\n		<tr>\r\n			<td>USB Type-C / Thunderbolt Port</td>\r\n			<td>1x SuperSpeed USB Type-C&reg; 5Gbps signaling rate</td>\r\n		</tr>\r\n		<tr>\r\n			<td>Headphone &amp; Microphone Port</td>\r\n			<td>1x headphone/microphone combo</td>\r\n		</tr>\r\n	</tbody>\r\n	<thead>\r\n		<tr>\r\n			<td colspan=\"3\">Network &amp; Connectivity</td>\r\n		</tr>\r\n	</thead>\r\n	<tbody>\r\n		<tr>\r\n			<td>LAN</td>\r\n			<td>N/A</td>\r\n		</tr>\r\n		<tr>\r\n			<td>WiFi</td>\r\n			<td>Realtek RTL8821CE-M 802.11a/b/g/n/ac (1x1) Wi-Fi</td>\r\n		</tr>\r\n		<tr>\r\n			<td>Bluetooth</td>\r\n			<td>Bluetooth 4.2</td>\r\n		</tr>\r\n	</tbody>\r\n	<thead>\r\n		<tr>\r\n			<td colspan=\"3\">Security</td>\r\n		</tr>\r\n	</thead>\r\n	<tbody>\r\n		<tr>\r\n			<td>Fingerprint Sensor</td>\r\n			<td>N/A</td>\r\n		</tr>\r\n	</tbody>\r\n	<thead>\r\n		<tr>\r\n			<td colspan=\"3\">Software</td>\r\n		</tr>\r\n	</thead>\r\n	<tbody>\r\n		<tr>\r\n			<td>Operating System</td>\r\n			<td>Windows 11 Home</td>\r\n		</tr>\r\n	</tbody>\r\n	<thead>\r\n		<tr>\r\n			<td colspan=\"3\">Power</td>\r\n		</tr>\r\n	</thead>\r\n	<tbody>\r\n		<tr>\r\n			<td>Battery Type</td>\r\n			<td>3-cell Li-ion</td>\r\n		</tr>\r\n		<tr>\r\n			<td>Battery Capacity</td>\r\n			<td>41 Wh</td>\r\n		</tr>\r\n		<tr>\r\n			<td>Backup Time (Approx)</td>\r\n			<td>Up to 5 hours and 30 minutes ( Mixed Usage )<br />\r\n			Up to 7 hours and 15 minutes 9 Video Playback )</td>\r\n		</tr>\r\n		<tr>\r\n			<td>Adapter Type</td>\r\n			<td>45 W Smart AC power adapter</td>\r\n		</tr>\r\n	</tbody>\r\n	<thead>\r\n		<tr>\r\n			<td colspan=\"3\">Physical Specification</td>\r\n		</tr>\r\n	</thead>\r\n	<tbody>\r\n		<tr>\r\n			<td>Color</td>\r\n			<td>Black</td>\r\n		</tr>\r\n		<tr>\r\n			<td>Dimensions</td>\r\n			<td>35.85 x 24.2 x 1.99 cm</td>\r\n		</tr>\r\n		<tr>\r\n			<td>Weight</td>\r\n			<td>1.75 kg</td>\r\n		</tr>\r\n	</tbody>\r\n</table>', NULL, NULL, NULL, 0.00, 0.00, NULL, 1, NULL, 1, 1, '2023-10-12 10:58:21', '2023-10-12 11:07:47'),
(176, 'Best qulity Airbus', 'Best qulity Airbus A380', 'single', 38, 47, NULL, 0.00, 890.00, 0.00, 'airbus21697093484.jpg', NULL, NULL, NULL, NULL, '<p>Airplane air bus best quality for your baby.</p>\r\n\r\n<p>The airplane is battery powered.</p>\r\n\r\n<p>with 3 batteries.</p>\r\n\r\n<p>&nbsp;</p>', '<p>Air Bus A380</p>', NULL, 'fixed', 670.00, 220.00, 220.00, NULL, NULL, 1, 1, '2023-10-12 16:51:24', '2023-10-23 19:12:52'),
(177, 'New stylish Jeep Crossbody Biker Bag Soft Backpack Leather Model Jeep Bag.', 'New stylish Jeep Crossbody Biker Bag Soft Backpack Leather Model Jeep Bag.', 'single', 40, 44, NULL, 0.00, 530.00, 0.00, '0e2ff07857da5eb9c42cc6a379408aad.jpg_750x7501697139576.jpg', NULL, NULL, NULL, NULL, '<p>Brand: Jeep<br />\r\nBag Name: Jeep Cross body Bag<br />\r\nMaterial: Soft Leather<br />\r\nColor : Brown, Khaki And Black<br />\r\nSize: 14&quot; X 9&quot;</p>', '<p>New stylish Jeep Crossbody Biker Bag Soft Backpack Leather Model Jeep Bag.</p>', NULL, NULL, 0.00, 0.00, 0.00, NULL, NULL, 1, 1, '2023-10-13 05:39:36', '2023-10-16 15:48:27'),
(178, 'Axon K-80 Mini Hearing Aid', 'Hearing Aid', 'single', 36, 51, NULL, 0.00, 1790.00, 0.00, 'giant_1182141697159171.jpg', NULL, NULL, NULL, NULL, '<table>\r\n	<tbody>\r\n		<tr>\r\n			<th>Style</th>\r\n			<td>In The Ear</td>\r\n		</tr>\r\n		<tr>\r\n			<th>Channel</th>\r\n			<td>4 Channel</td>\r\n		</tr>\r\n		<tr>\r\n			<th>Environmental Adaption</th>\r\n			<td>&ge;30dB Sound Gain</td>\r\n		</tr>\r\n		<tr>\r\n			<th>Telephone Response</th>\r\n			<td>300-4000Hz Frequency Range</td>\r\n		</tr>\r\n		<tr>\r\n			<th>Fitting Range</th>\r\n			<td>110&plusmn;5dB Maximum Sound Output</td>\r\n		</tr>\r\n		<tr>\r\n			<th>Other Features</th>\r\n			<td>Sleek Design<br />\r\n			ABS Material<br />\r\n			1 x Carrying Case<br />\r\n			1 x User&rsquo;s Manual<br />\r\n			3 x Ear Adapt</td>\r\n		</tr>\r\n	</tbody>\r\n</table>\r\n\r\n<p>Easy to operate, &le;40dB input noise, &le;10% total harmonic wave distortion, DC1.5V voltage, set the minimum volume before use to avoid a sudden increase in noise, hearing aid the user to control volume filter out unwanted noise, suitable for air conductive hearing loss patient, 3g net weight, 1.8 x 1.3 x 1.1cm dimension.</p>', NULL, NULL, NULL, 0.00, 0.00, 0.00, 1, NULL, 1, 1, '2023-10-13 11:06:11', '2023-10-24 03:11:35'),
(179, 'Digital Cyber Sonic Hearing Aid Device', 'Digital Cyber Sonic Hearing Aid Device', 'single', 36, 51, NULL, 0.00, 1390.00, 0.00, 'hearing aid 00041697337950.jpg', NULL, NULL, NULL, NULL, '<p>যারা কানে কম শুনতে পান এই হিয়ারিং এইড ডিজিটাল ডিভাইসটি তাদের জন্য।<br />\r\nযারা দূরের ফিসফিসানি কথা স্পস্ট শুনতে চান তাদের জন্য এটি অত্যান্ত কার্যকারী একটি যন্ত্র হিয়ারিং এইড।<br />\r\nএই ডিজিটাল ডিভাইসটি সিভিয়ার ও প্রোফাউল্ড হিয়ারিং লসের পেশেন্টদের জন্য অত্যান্ত উপযোগী<br />\r\nAmplity sound up to 40 decibelts and volumes leves 8</p>', NULL, NULL, 'fixed', 790.00, 600.00, 600.00, NULL, NULL, 1, 1, '2023-10-13 21:25:43', '2023-10-24 03:11:01'),
(180, 'Music 3D Sport Lighting Remote Control Car', 'Music 3D Sport Lighting Remote Control Car', 'single', 38, 47, 19, 0.00, 830.00, 0.00, 'rc 11697226072.jpg', NULL, NULL, NULL, NULL, '<p>Brand ROCK SOLID RUNNER WRC</p>\r\n\r\n<p>BEST IN THE MARKET 3D HIGH QUALITY CAR<br />\r\nLatest styles<br />\r\nINFINITE POWER<br />\r\nRECHARGEABLE<br />\r\nPLASTIC TOYS<br />\r\nPLAY LEARN &amp; GROW</p>\r\n\r\n<p>FUNCTION:<br />\r\nSTOP<br />\r\nLIGHTING<br />\r\nFORVARD/ REVERSE DRIVE<br />\r\nLEFT/ RIGHT STEERING</p>\r\n\r\n<p>COLOR: RED &amp; BLUE</p>\r\n\r\n<p>Deluxe Car High speed<br />\r\nFine Tuning<br />\r\nLighting &amp; Music</p>', '<p>BEST IN THE MARKET 3D HIGH QUALITY CAR</p>', NULL, NULL, 0.00, 0.00, 0.00, NULL, NULL, 1, 1, '2023-10-14 05:41:12', '2023-10-23 19:13:06'),
(182, 'Multifunctional Spring Pipe Dredging Tool Household Hair Catcher Sewer Sink Tub Tool Drain Clog Cleaner', 'Multifunctional Spring Pipe Dredging Tool Household Hair Catcher Sewer Sink Tub Tool Drain Clog Cleaner', 'single', 31, 33, NULL, 0.00, 500.00, 0.00, 'Dredging Tool 101697598293.jpg', NULL, NULL, NULL, NULL, '<p>মাল্টিফাংশনাল স্প্রিং পাইপ ড্রেজিং টুল ক্লিনিং ক্লো নর্দমা টয়লেট ড্রেজার হোম সিঙ্ক অ্যান্টি-ব্লকিং ক্লিনিং হুক রান্নাঘরের নর্দমার<br />\r\nচুল আটকে রাখা একটি ড্রেনকে সমাধান করা সবচেয়ে কঠিন চ্যালেঞ্জগুলির মধ্যে একটি কারণ চুল সহজেই জট পাকিয়ে যায় এবং সময়ের সাথে সাথে বৃদ্ধি পায়। স্প্রিং পাইপ ড্রেজিং টুলের সাহায্যে, আপনার বাড়িতে আটকে থাকা পাইপ ঠিক করার বিষয়ে আপনাকে আর চিন্তা করতে হবে না।<br />\r\nস্টেইনলেস স্টিলের তৈরি, স্প্রিং, নরম এবং বাঁকানো সহজ, পাইপে অবাধে বাঁকানো যায়, গ্রিপ সহ, প্লাগটি আরও ভালভাবে পরিষ্কার করতে পারে। যখন আপনার বাড়িতে ড্রেন ব্লক করা হয়. পরিষ্কার করার জন্য আপনাকে প্রচুর অর্থ ব্যয় করতে হবে না। এই গ্যাজেটটি ব্যবহার করে, অবরুদ্ধ বস্তুগুলি সরানো এবং ড্রেনগুলি আনক্লগ করা সহজ৷<br />\r\nরঙ: কমলা স্টেইনলেস স্টীল।<br />\r\nউপাদান: লোহার তার + পিপি।<br />\r\nআকার: 90CM, 2M/200CM, 3M/300CM ,<br />\r\nপ্যাকেজ অন্তর্ভুক্ত:<br />\r\n1 x মাল্টিফাংশনাল পাইপ ড্রেজিং টুল<br />\r\nরঙ: রেডম</p>', NULL, NULL, 'fixed', 290.00, 210.00, 210.00, NULL, NULL, 1, 1, '2023-10-18 13:04:53', '2023-10-18 13:37:36'),
(184, '24\" - 32 আকাশি / বেগুনি রঙের TV Cover', NULL, 'single', 29, 30, NULL, 0.00, 1070.00, 0.00, 'TV cover sky blue 21697693721.jpg', NULL, NULL, NULL, NULL, '<p>32 ইঞ্চি টিভি কভারটি 24 ইঞ্চি থেকে 32 ইঞ্চি টিভিতে ব্যাবহার করতে পাবেন।&nbsp;<br />\r\nআপনার টিভিটি পোকামাকড়, ধুলাবালি এবং দাগ থেকে মুক্ত রাখুন। বছরের পর বছর ধরে টিভি থাকবে নতুনের মত।<br />\r\nকভারটির সৌন্দর্যে ঘর ও ঘরের দেয়াল করে তুলুন সুন্দর ও মোহনীয়।<br />\r\nএই কভারটিতে কার্বন ফাইবার থাকায় বজ্রপাতে আপনার শখের টিভিটি থাকবে শতভাগ সুরক্ষিত।</p>', NULL, NULL, 'fixed', 670.00, 400.00, 400.00, NULL, NULL, 1, 1, '2023-10-19 15:35:21', '2023-10-19 16:03:41'),
(185, '33\" - 43\" আকাশি / বেগুনি রঙের TV Cover', NULL, 'variable', 29, 30, NULL, 0.00, 1270.00, 0.00, 'TV cover sky purple color 21697694749.jpg', NULL, NULL, NULL, NULL, '<p>33 ইঞ্চি টিভি কভারটি 33 ইঞ্চি থেকে 43 ইঞ্চি টিভিতে ব্যাবহার করতে পারবেন।&nbsp;<br />\r\nআপনার টিভিটি পোকামাকড়, ধুলাবালি এবং দাগ থেকে মুক্ত রাখুন। বছরের পর বছর ধরে টিভি থাকবে নতুনের মত।<br />\r\nকভারটির সৌন্দর্যে ঘর ও ঘরের দেয়াল করে তুলুন সুন্দর ও মোহনীয়।<br />\r\nএই কভারটিতে কার্বন ফাইবার থাকায় বজ্রপাতে আপনার শখের টিভিটি থাকবে শতভাগ সুরক্ষিত।</p>', NULL, NULL, 'fixed', 770.00, 500.00, 500.00, NULL, NULL, 1, 1, '2023-10-19 15:52:29', '2023-10-19 15:59:19'),
(186, '44\" - 52\"  আকাশি /বেগুনি রঙের TV Cover', '44\" - 52\"  আকাশি /বেগুনি রঙের TV Cover', 'variable', 29, 30, NULL, 0.00, 1470.00, 0.00, 'TV cover sky purple color11697695792.jpg', NULL, NULL, NULL, NULL, '<p>44 ইঞ্চি টিভি কভারটি 42&nbsp;ইঞ্চি থেকে 52&nbsp;ইঞ্চি টিভিতে ব্যাবহার করতে পারবেন।&nbsp;<br />\r\nআপনার টিভিটি পোকামাকড়, ধুলাবালি এবং দাগ থেকে মুক্ত রাখুন। বছরের পর বছর ধরে টিভি থাকবে নতুনের মত।<br />\r\nকভারটির সৌন্দর্যে ঘর ও ঘরের দেয়াল করে তুলুন সুন্দর ও মোহনীয়।<br />\r\nএই কভারটিতে কার্বন ফাইবার থাকায় বজ্রপাতে আপনার শখের টিভিটি থাকবে শতভাগ সুরক্ষিত।</p>', NULL, NULL, 'fixed', 870.00, 600.00, 600.00, NULL, NULL, 1, 0, '2023-10-19 16:09:52', '2023-10-19 16:10:30'),
(187, '53\" - 65\"  আকাশি /বেগুনি রঙের TV Cover', '43\" - 65\"  আকাশি /বেগুনি রঙের TV Cover', 'variable', 29, 30, NULL, 0.00, 1770.00, 0.00, 'TV cover sky blue 31697696033.jpg', NULL, NULL, NULL, NULL, '<p>43 ইঞ্চি টিভি কভারটি 43&nbsp;ইঞ্চি থেকে 65&nbsp;ইঞ্চি টিভিতে ব্যাবহার করতে পারবেন।&nbsp;<br />\r\nআপনার টিভিটি পোকামাকড়, ধুলাবালি এবং দাগ থেকে মুক্ত রাখুন। বছরের পর বছর ধরে টিভি থাকবে নতুনের মত।<br />\r\nকভারটির সৌন্দর্যে ঘর ও ঘরের দেয়াল করে তুলুন সুন্দর ও মোহনীয়।<br />\r\nএই কভারটিতে কার্বন ফাইবার থাকায় বজ্রপাতে আপনার শখের টিভিটি থাকবে শতভাগ সুরক্ষিত।<br />\r\n&nbsp;</p>', NULL, NULL, 'fixed', 1170.00, 600.00, 600.00, NULL, NULL, 1, 1, '2023-10-19 16:13:53', '2023-10-19 22:56:00'),
(189, 'T800 Ultra waterproof BT call heart rate exercise information reminder wireless charging fitness tracker smart watch.', 'T800 Ultra waterproof BT call heart rate exercise information reminder wireless charging fitness tracker smart watch.', 'single', 36, 52, NULL, 0.00, 1690.00, 0.00, 'T800 81697962980.jpg', NULL, NULL, NULL, NULL, '<p>Product Details:</p>\r\n\r\n<p>Model Number&nbsp;&nbsp;&nbsp;&nbsp;T800 ultra</p>\r\n\r\n<p>Display Type&nbsp;&nbsp;&nbsp;&nbsp;IPS</p>\r\n\r\n<p>Screen Resolution&nbsp;&nbsp;&nbsp;&nbsp;320x240</p>\r\n\r\n<p>Battery Life&nbsp;&nbsp;&nbsp;&nbsp;Up to 4 days</p>\r\n\r\n<p>Case Material&nbsp;&nbsp;&nbsp;&nbsp;ALLOY</p>\r\n\r\n<p>Screen Size&nbsp;&nbsp;&nbsp;&nbsp;44-49mm</p>\r\n\r\n<p>Single gross weight:&nbsp;&nbsp;&nbsp;&nbsp;0.150 kg</p>\r\n\r\n<p>Operation System&nbsp;&nbsp;&nbsp;&nbsp;Android, IOS</p>\r\n\r\n<p>Band Material&nbsp;&nbsp;&nbsp;&nbsp;Silica Gel</p>\r\n\r\n<p>Item Shape&nbsp;&nbsp;&nbsp;&nbsp;rectangular</p>\r\n\r\n<p>Applicable People&nbsp;&nbsp;&nbsp;&nbsp;Unisex</p>\r\n\r\n<p>Feature&nbsp;&nbsp;&nbsp;&nbsp;wifi, Touch Screen, 4g, APP Control, with earphone, SDK available<br />\r\nFunction&nbsp;&nbsp;&nbsp;&nbsp;chronograph, COMPASS, THERMOMETER, Calendar, Alarm Clock, Power Reserve, Remote Control, Countdown, Noctilucent, Sleep Tracker, Speed Measurement, Fitness Tracker, Passometer, Call Reminder, Answer Call, Push Message, Mood Tracker, Message Reminder, Dial Call, Altitude Meter, Heart Rate Tracker, Moisture Measurement, Gesture control, Blood oxygen monitor, Payment<br />\r\nOther attributes<br />\r\n&nbsp;</p>', NULL, NULL, 'fixed', 1090.00, 600.00, 600.00, NULL, NULL, 1, 1, '2023-10-22 18:23:00', '2023-10-24 03:13:42'),
(192, 'Ultra-Soft Cute Baby Blanket (Blue)', 'Ultra-Soft Cute Baby Blanket (Blue)', 'single', 38, 50, NULL, 0.00, 990.00, 0.00, 'baby blanket 71698053778.jpg', NULL, NULL, NULL, NULL, '<p><em><strong>Baby Sleeping Blanket</strong></em></p>\r\n\r\n<p>এই শীতে আপনার আদরের বাচ্চার সুরক্ষায় বেবী ব্লাংকেট।</p>\r\n\r\n<p><strong>পণ্যের নাম: বেবি ব্লাংকেট</strong><br />\r\nফেব্রিক্স: চায়না ফাইবার কম্বল।<br />\r\nসাইজ ০-৩ মাস এবং ৩-১২ মাস।</p>\r\n\r\n<p>কালার: রেড, পিংক, ব্রাউন, ব্লু</p>\r\n\r\n<p>আপনার সোনামণি কে সারাক্ষণ ঠান্ডা থেকে নিরাপদে রাখতে এটিই হতে পারে আপনার প্রথম পছন্দ।</p>\r\n\r\n<p>&nbsp;</p>', NULL, NULL, 'fixed', 590.00, 400.00, 400.00, NULL, NULL, 1, 1, '2023-10-23 19:36:18', '2023-10-24 05:24:00'),
(193, 'Ultra-Soft Cute Baby Blanket (Pink)', 'Ultra-Soft Cute Baby Blanket (Pink)', 'single', 38, 50, NULL, 0.00, 990.00, 0.00, 'baby blanket 91698053919.jpg', NULL, NULL, NULL, NULL, '<p><em><strong>Baby Sleeping Blanket</strong></em></p>\r\n\r\n<p>এই শীতে আপনার আদরের বাচ্চার সুরক্ষায় বেবী ব্লাংকেট।</p>\r\n\r\n<p><strong>পণ্যের নাম: বেবি ব্লাংকেট</strong><br />\r\nফেব্রিক্স: চায়না ফাইবার কম্বল।<br />\r\nসাইজ ০-৩ মাস এবং ৩-১২ মাস।</p>\r\n\r\n<p>কালার: রেড, পিংক, ব্রাউন, ব্লু</p>\r\n\r\n<p>আপনার সোনামণি কে সারাক্ষণ ঠান্ডা থেকে নিরাপদে রাখতে এটিই হতে পারে আপনার প্রথম পছন্দ।</p>', NULL, NULL, 'fixed', 590.00, 400.00, 400.00, NULL, NULL, 1, 1, '2023-10-23 19:38:39', '2023-10-24 05:23:46'),
(194, 'Ultra-Soft Cute Baby Blanket (Red)', 'Ultra-Soft Cute Baby Blanket (Red)', 'single', 38, 50, NULL, 0.00, 990.00, 0.00, 'baby blanket 21698055216.jpg', NULL, NULL, NULL, NULL, '<p><strong><em>Baby Sleeping Blanket</em></strong></p>\r\n\r\n<p>এই শীতে আপনার আদরের বাচ্চার সুরক্ষায় বেবী ব্লাংকেট।</p>\r\n\r\n<p><strong>পণ্যের নাম: বেবি ব্লাংকেট</strong><br />\r\nফেব্রিক্স: চায়না ফাইবার কম্বল।<br />\r\nসাইজ ০-৩ মাস এবং ৩-১২ মাস।</p>\r\n\r\n<p>কালার: রেড, পিংক, ব্রাউন, ব্লু</p>\r\n\r\n<p>আপনার সোনামণি কে সারাক্ষণ ঠান্ডা থেকে নিরাপদে রাখতে এটিই হতে পারে আপনার প্রথম পছন্দ।</p>', NULL, NULL, 'fixed', 590.00, 400.00, 400.00, NULL, NULL, 1, 1, '2023-10-23 20:00:16', '2023-10-24 05:23:37'),
(195, 'Ultra-Soft Cute Baby Blanket (Brown)', 'Ultra-Soft Cute Baby Blanket (Brown)', 'single', 38, 50, NULL, 0.00, 990.00, 0.00, 'brown color1698055713.jpg', NULL, NULL, NULL, NULL, '<p><em><strong>Baby Sleeping Blanket</strong></em></p>\r\n\r\n<p>এই শীতে আপনার আদরের বাচ্চার সুরক্ষায় বেবী ব্লাংকেট।</p>\r\n\r\n<p><strong>পণ্যের নাম: বেবি ব্লাংকেট</strong><br />\r\nফেব্রিক্স: চায়না ফাইবার কম্বল।<br />\r\nসাইজ ০-৩ মাস এবং ৩-১২ মাস।</p>\r\n\r\n<p>কালার: রেড, পিংক, ব্রাউন, ব্লু</p>\r\n\r\n<p>আপনার সোনামণি কে সারাক্ষণ ঠান্ডা থেকে নিরাপদে রাখতে এটিই হতে পারে আপনার প্রথম পছন্দ।</p>', NULL, NULL, 'fixed', 590.00, 400.00, 400.00, NULL, NULL, 1, 1, '2023-10-23 20:08:33', '2023-10-24 05:23:29');

-- --------------------------------------------------------

--
-- Table structure for table `product_images`
--

CREATE TABLE `product_images` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_images`
--

INSERT INTO `product_images` (`id`, `product_id`, `image`, `created_at`, `updated_at`) VALUES
(253, 160, '7f4208c1a8d35feea7c1d1e79b80da6116775633861696975880.jpg', '2023-10-11 08:11:20', '2023-10-11 08:11:20'),
(254, 160, 'd31ae33f8f07d63898b37834a51ee70c16775633861696975880.jpg', '2023-10-11 08:11:20', '2023-10-11 08:11:20'),
(255, 161, 't5516775655441696977241.jpg', '2023-10-11 08:34:01', '2023-10-11 08:34:01'),
(256, 161, 't55516775655441696977241.webp', '2023-10-11 08:34:01', '2023-10-11 08:34:01'),
(257, 161, 't555516775655441696977241.jpg', '2023-10-11 08:34:01', '2023-10-11 08:34:01'),
(258, 165, 'v216712974871696977626.jpg', '2023-10-11 08:40:26', '2023-10-11 08:40:26'),
(259, 166, 'la1677528391 (1)1696977786.jpg', '2023-10-11 08:43:06', '2023-10-11 08:43:06'),
(260, 166, 'la16775283911696977786.jpg', '2023-10-11 08:43:06', '2023-10-11 08:43:06'),
(261, 166, 'lb16775283911696977786.jpg', '2023-10-11 08:43:06', '2023-10-11 08:43:06'),
(266, 169, 'ebb17a16768272351696978214.png', '2023-10-11 08:50:14', '2023-10-11 08:50:14'),
(267, 169, 'ebb17b16768272351696978214.png', '2023-10-11 08:50:14', '2023-10-11 08:50:14'),
(268, 169, 'ebb17c16768272351696978214.png', '2023-10-11 08:50:14', '2023-10-11 08:50:14'),
(269, 169, 'ebb17e16768272351696978214.jpg', '2023-10-11 08:50:14', '2023-10-11 08:50:14'),
(270, 170, 'ebb11b16768255801696978471.jpg', '2023-10-11 08:54:31', '2023-10-11 08:54:31'),
(271, 170, 'ebb11d16768255801696978471.jpg', '2023-10-11 08:54:31', '2023-10-11 08:54:31'),
(272, 170, 'ebb17a16768272351696978471.png', '2023-10-11 08:54:31', '2023-10-11 08:54:31'),
(275, 172, '5516713485381697072301.jpg', '2023-10-12 10:58:21', '2023-10-12 10:58:21'),
(276, 172, '555516713485381697072301.jpg', '2023-10-12 10:58:21', '2023-10-12 10:58:21'),
(277, 172, '5555516713485381697072301.jpg', '2023-10-12 10:58:21', '2023-10-12 10:58:21'),
(287, 176, 'airbus11697093484.jpg', '2023-10-12 16:51:24', '2023-10-12 16:51:24'),
(288, 176, 'car11697093484.JPG', '2023-10-12 16:51:24', '2023-10-12 16:51:24'),
(289, 177, '31e64c10536d7fdd0621838101b16b7e.jpg_750x7501697139576.jpg', '2023-10-13 05:39:36', '2023-10-13 05:39:36'),
(290, 177, 'a716e2847bd4376b1a91fe78929c81a9.jpg_750x7501697139576.jpg', '2023-10-13 05:39:36', '2023-10-13 05:39:36'),
(293, 178, 'giant_1182141697159171.jpg', '2023-10-13 11:06:11', '2023-10-13 11:06:11'),
(294, 178, 'giant_1182151697159171.jpg', '2023-10-13 11:06:11', '2023-10-13 11:06:11'),
(295, 178, 'giant_1182161697159171.jpg', '2023-10-13 11:06:11', '2023-10-13 11:06:11'),
(296, 180, 'cr1697226072.jpg', '2023-10-14 05:41:12', '2023-10-14 05:41:12'),
(297, 180, 'cr21697226072.jpg', '2023-10-14 05:41:12', '2023-10-14 05:41:12'),
(298, 180, 'cr31697226072.jpg', '2023-10-14 05:41:12', '2023-10-14 05:41:12'),
(303, 179, 'syber sonic hearing aid 31697337950.jpg', '2023-10-15 12:45:50', '2023-10-15 12:45:50'),
(304, 179, 'syber sonic hearing aid 41697337950.jpg', '2023-10-15 12:45:50', '2023-10-15 12:45:50'),
(305, 179, 'syber sonic hearing aid211697337950.jpg', '2023-10-15 12:45:50', '2023-10-15 12:45:50'),
(306, 182, 'Dredging Tool 11697598293.jpg', '2023-10-18 13:04:53', '2023-10-18 13:04:53'),
(307, 182, 'Dredging Tool 21697598293.jpg', '2023-10-18 13:04:53', '2023-10-18 13:04:53'),
(308, 182, 'Dredging Tool 31697598293.jpg', '2023-10-18 13:04:53', '2023-10-18 13:04:53'),
(309, 182, 'Dredging Tool 41697598293.jpg', '2023-10-18 13:04:53', '2023-10-18 13:04:53'),
(310, 182, 'Dredging Tool 51697598293.jpg', '2023-10-18 13:04:53', '2023-10-18 13:04:53'),
(311, 182, 'Dredging Tool 61697598293.jpg', '2023-10-18 13:04:53', '2023-10-18 13:04:53'),
(312, 182, 'Dredging Tool 71697598293.jpg', '2023-10-18 13:04:53', '2023-10-18 13:04:53'),
(313, 182, 'Dredging Tool 81697598293.jpg', '2023-10-18 13:04:53', '2023-10-18 13:04:53'),
(314, 182, 'Dredging Tool 91697598293.jpg', '2023-10-18 13:04:53', '2023-10-18 13:04:53'),
(324, 184, 'TV cover sky purple color1697694053.jpg', '2023-10-19 15:40:53', '2023-10-19 15:40:53'),
(325, 185, 'TV cover sky blue1697694749.jpg', '2023-10-19 15:52:29', '2023-10-19 15:52:29'),
(326, 186, 'TV cover sky blue 31697695792.jpg', '2023-10-19 16:09:52', '2023-10-19 16:09:52'),
(327, 187, 'TV cover sky purple color1697696033.jpg', '2023-10-19 16:13:53', '2023-10-19 16:13:53'),
(335, 189, 'T800 21697962980.jpg', '2023-10-22 18:23:00', '2023-10-22 18:23:00'),
(336, 189, 'T800 31697962980.jpg', '2023-10-22 18:23:00', '2023-10-22 18:23:00'),
(337, 189, 'T800 41697962980.jpg', '2023-10-22 18:23:00', '2023-10-22 18:23:00'),
(338, 189, 'T800 51697962980.jpg', '2023-10-22 18:23:00', '2023-10-22 18:23:00'),
(339, 189, 'T800 61697962980.jpg', '2023-10-22 18:23:00', '2023-10-22 18:23:00'),
(340, 189, 'T800 71697962980.jpg', '2023-10-22 18:23:00', '2023-10-22 18:23:00'),
(341, 189, 'T800 91697962980.jpg', '2023-10-22 18:23:00', '2023-10-22 18:23:00'),
(342, 192, 'baby blanket 41698053778.jpg', '2023-10-23 19:36:18', '2023-10-23 19:36:18'),
(343, 192, 'baby blanket 101698053778.jpg', '2023-10-23 19:36:18', '2023-10-23 19:36:18'),
(344, 192, 'baby blanket 111698053778.jpg', '2023-10-23 19:36:18', '2023-10-23 19:36:18'),
(345, 193, 'baby blanket 51698053919.jpg', '2023-10-23 19:38:39', '2023-10-23 19:38:39'),
(346, 193, 'baby blanket 81698053919.jpg', '2023-10-23 19:38:39', '2023-10-23 19:38:39');

-- --------------------------------------------------------

--
-- Table structure for table `product_reviews`
--

CREATE TABLE `product_reviews` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `review` decimal(4,0) DEFAULT '0',
  `user_id` mediumint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_sizes`
--

CREATE TABLE `product_sizes` (
  `id` bigint UNSIGNED NOT NULL,
  `size_id` tinyint NOT NULL,
  `product_id` bigint NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_stocks`
--

CREATE TABLE `product_stocks` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` mediumint NOT NULL,
  `variation_id` mediumint NOT NULL,
  `quantity` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_stocks`
--

INSERT INTO `product_stocks` (`id`, `product_id`, `variation_id`, `quantity`, `created_at`, `updated_at`) VALUES
(159, 169, 258, 2.00, '2023-10-12 05:14:38', '2023-10-12 19:14:53'),
(160, 171, 264, 2.00, '2023-10-12 19:14:53', '2023-10-12 19:14:53'),
(161, 165, 254, 7.00, '2023-10-12 19:14:53', '2023-10-14 13:12:42'),
(162, 164, 253, 2.00, '2023-10-12 19:14:53', '2023-10-14 13:12:48'),
(163, 162, 251, 3.00, '2023-10-12 19:14:53', '2023-10-12 19:14:53'),
(164, 159, 248, 1.00, '2023-10-12 19:14:53', '2023-10-12 19:14:53'),
(165, 173, 266, 1.00, '2023-10-12 19:14:53', '2023-10-12 19:14:53'),
(166, 163, 252, 1.00, '2023-10-12 19:14:53', '2023-10-12 19:14:53'),
(167, 175, 268, 1.00, '2023-10-12 19:14:53', '2023-10-12 19:14:53'),
(168, 176, 269, 6.00, '2023-10-12 19:14:53', '2023-10-25 15:55:24'),
(169, 172, 265, 1.00, '2023-10-14 13:12:42', '2023-10-14 13:12:42'),
(170, 177, 270, 3.00, '2023-10-14 13:12:42', '2023-10-14 13:12:48'),
(171, 178, 271, 1.00, '2023-10-14 13:12:42', '2023-10-24 15:17:12'),
(172, 180, 273, 4.00, '2023-10-14 13:12:48', '2023-10-18 21:28:17'),
(173, 179, 272, 3.00, '2023-10-18 02:32:22', '2023-10-25 14:36:29'),
(174, 182, 275, 1.00, '2023-10-19 18:21:32', '2023-10-19 18:21:32'),
(175, 192, 295, 1.00, '2023-10-24 22:52:31', '2023-10-24 22:52:31');

-- --------------------------------------------------------

--
-- Table structure for table `purchases`
--

CREATE TABLE `purchases` (
  `id` bigint UNSIGNED NOT NULL,
  `supplier_id` smallint DEFAULT NULL,
  `user_id` smallint DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `ref` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date DEFAULT NULL,
  `status` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount_type` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount_amount` decimal(10,2) DEFAULT NULL,
  `shipping_cost` decimal(10,2) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_lines`
--

CREATE TABLE `purchase_lines` (
  `id` bigint UNSIGNED NOT NULL,
  `purchase_id` bigint NOT NULL,
  `variation_id` smallint NOT NULL,
  `product_id` mediumint NOT NULL,
  `quantity` decimal(10,2) DEFAULT NULL,
  `unit_price` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_payments`
--

CREATE TABLE `purchase_payments` (
  `id` bigint UNSIGNED NOT NULL,
  `purchase_id` mediumint NOT NULL,
  `date` date DEFAULT NULL,
  `method` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(6, 'admin', 'web', '2022-10-19 11:26:05', '2022-10-19 11:26:05'),
(7, 'user', 'web', '2022-10-20 05:17:08', '2022-10-20 05:17:08'),
(8, 'worker', 'web', '2022-10-20 05:17:20', '2022-10-20 05:17:20'),
(9, 'vendor', 'web', '2022-11-17 00:51:15', '2022-11-17 00:51:15'),
(10, 'Client', 'web', '2023-01-09 13:03:59', '2023-01-09 13:03:59');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 6),
(2, 6),
(3, 6),
(4, 6),
(5, 6),
(6, 6),
(7, 6),
(8, 6),
(10, 6),
(11, 6),
(12, 6),
(13, 6),
(14, 6),
(15, 6),
(16, 6),
(17, 6),
(18, 6),
(19, 6),
(20, 6),
(21, 6),
(22, 6),
(23, 6),
(24, 6),
(25, 6),
(26, 6),
(27, 6),
(28, 6),
(29, 6),
(30, 6),
(31, 6),
(32, 6),
(33, 6),
(34, 6),
(35, 6),
(36, 6),
(37, 6),
(42, 6),
(43, 6),
(44, 6),
(45, 6),
(46, 6),
(47, 6),
(48, 6),
(49, 6),
(50, 6),
(51, 6),
(52, 6),
(53, 6),
(54, 6),
(55, 6),
(56, 6),
(57, 6),
(58, 6),
(59, 6),
(60, 6),
(61, 6),
(62, 6),
(63, 6),
(64, 6),
(65, 6),
(66, 6),
(67, 6),
(68, 6),
(69, 6),
(70, 6),
(71, 6),
(72, 6),
(73, 6),
(74, 6),
(7, 7),
(8, 7),
(10, 7),
(1, 8),
(2, 8),
(3, 8),
(7, 8),
(14, 8),
(15, 8),
(50, 8),
(65, 8),
(1, 9),
(2, 9),
(3, 9),
(7, 9),
(8, 9),
(10, 9),
(26, 9),
(27, 9),
(28, 9),
(47, 9),
(65, 9),
(66, 9),
(78, 9),
(1, 10),
(7, 10),
(14, 10),
(26, 10),
(29, 10),
(32, 10),
(42, 10),
(46, 10),
(47, 10),
(48, 10),
(49, 10),
(50, 10),
(51, 10),
(52, 10),
(53, 10),
(54, 10),
(55, 10),
(56, 10),
(57, 10),
(58, 10),
(61, 10),
(65, 10),
(66, 10),
(67, 10),
(71, 10),
(72, 10);

-- --------------------------------------------------------

--
-- Table structure for table `sizes`
--

CREATE TABLE `sizes` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_default` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sizes`
--

INSERT INTO `sizes` (`id`, `title`, `is_default`, `created_at`, `updated_at`) VALUES
(3, 'free', NULL, '2023-02-19 17:40:22', '2023-02-19 17:40:22'),
(4, 'M', NULL, '2023-05-27 23:04:22', '2023-05-27 23:04:22'),
(5, 'L', NULL, '2023-05-27 23:04:27', '2023-05-27 23:04:27'),
(6, 'Xl', NULL, '2023-05-27 23:04:32', '2023-05-27 23:04:32'),
(7, '40', NULL, '2023-06-08 17:07:56', '2023-06-08 17:07:56'),
(9, 'xxl', NULL, '2023-07-12 16:36:23', '2023-07-12 16:36:23');

-- --------------------------------------------------------

--
-- Table structure for table `sliders`
--

CREATE TABLE `sliders` (
  `id` bigint UNSIGNED NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `link` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sliders`
--

INSERT INTO `sliders` (`id`, `image`, `mobile_image`, `created_at`, `updated_at`, `title`, `link`, `description`) VALUES
(5, 'hearing aid website slider1697652050.jpg', 'hearing aid website slider1697652050.jpg', '2023-10-19 04:00:50', '2023-10-19 04:00:50', 'Digital Cyber Sonic Hearing Aid Device', 'https://pallibazarbd.com/product-show/179', 'Digital Cyber Sonic Hearing Aid Device Spatial Offer'),
(6, 'baby blanket slight img1698089424.jpg', 'baby blanket slight img1698089424.jpg', '2023-10-24 05:30:24', '2023-10-24 05:30:24', 'Baby Blanket', 'https://pallibazarbd.com/products-list?category_id=38&sub_category_id=50', 'Baby Blanket'),
(7, 'Banner17147694731719661629.webp', 'Banner-mobile17147694731719661629.webp', '2024-06-29 11:47:09', '2024-06-29 11:47:09', 'Demo Title', NULL, 'Demo Description');

-- --------------------------------------------------------

--
-- Table structure for table `social_icons`
--

CREATE TABLE `social_icons` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `link` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `social_icons`
--

INSERT INTO `social_icons` (`id`, `title`, `link`, `image`, `created_at`, `updated_at`) VALUES
(1, 'Fb', 'www.Facebook.com', 'cart16965071141697101121.png', '2023-05-27 23:07:49', '2023-10-12 18:58:41');

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mobile` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `types`
--

CREATE TABLE `types` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_top` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `types`
--

INSERT INTO `types` (`id`, `name`, `image`, `is_top`, `created_at`, `updated_at`) VALUES
(12, 'Apple', 'kF5ms97SPUKXKfI9w7SLqLD0Pbque1nWVvxqpZdL1696978819.webp', 1, '2023-10-11 09:00:19', '2023-10-11 09:00:19'),
(13, 'Acer', 'TmtQ60r6034gl4dVxEFp8Ed5VUvoi0XGmtSJ6se41696978859.webp', 1, '2023-10-11 09:00:59', '2023-10-11 09:00:59'),
(14, 'Dove', 'A3woXlMGAuO4oeRECXGyKzzs9fKSjAye3zVkwOCC1696978872.webp', 1, '2023-10-11 09:01:12', '2023-10-11 09:01:12'),
(15, 'Dell', 'lCiV5ax9tGLLmj2TOlDxvvM6kJfb7bMcYKWFudd71696978890.webp', 1, '2023-10-11 09:01:30', '2023-10-11 09:01:30'),
(16, 'Nike', '6jUnFB2TI4SVhLzpgSI2kU4KOoCcRDmC93ecIVy81696978905.webp', 1, '2023-10-11 09:01:45', '2023-10-11 09:01:45'),
(17, 'Yamaha', 'R5vIEQ6rXYSCc6pPzmDSjrbng8UzMJFeJKqo4czJ1696978953.webp', 1, '2023-10-11 09:02:33', '2023-10-11 09:02:33'),
(19, 'car', 'IMG_97441697084665.JPG', 1, '2023-10-12 14:24:25', '2023-10-12 14:24:25');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `business_name` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile` text COLLATE utf8mb4_unicode_ci,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `is_seller` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `business_name`, `first_name`, `last_name`, `email`, `username`, `mobile`, `email_verified_at`, `password`, `image`, `remember_token`, `status`, `is_seller`, `created_at`, `updated_at`) VALUES
(1, 'IT Pratidin', 'IT', 'Pratidin', 'admin@gmail.com', 'admin', '01977710908', NULL, '$2y$10$lURlHfXvo3..4NmcBgIfzuEjKHW2X.Khyyzyio2t3eBOZRR/Kxjlu', '549471227.png', NULL, 1, NULL, '2022-09-20 23:53:37', '2024-06-29 11:48:57'),
(24, 'user', 'user', 'user', 'user@gmail.com', 'user', '01000000000', NULL, '$2y$10$tN03VKy9MZOgKb8VBIlHuOLAd.otV1f6wA8GEEiXYQFSLkwRrZe', NULL, NULL, 1, NULL, '2022-12-18 20:47:35', '2022-12-24 18:59:11'),
(1111, NULL, 'Sahon', NULL, NULL, NULL, '01731937490', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-11 09:17:53', '2023-10-11 09:17:53'),
(1112, NULL, 'Bellal Hossain', NULL, NULL, NULL, '01768724842', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-11 14:37:30', '2023-10-11 14:37:30'),
(1113, NULL, 'Joy', NULL, NULL, NULL, '01846449454', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-11 15:11:59', '2023-10-11 15:11:59'),
(1114, NULL, 'Sdd', NULL, NULL, NULL, '01754848454', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-12 01:56:00', '2023-10-12 01:56:00'),
(1115, NULL, 'Dgsg', NULL, NULL, NULL, '01764848408', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-12 04:21:59', '2023-10-12 04:21:59'),
(1116, NULL, 'বেল্লাল', NULL, NULL, NULL, '01768724842', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-12 06:56:22', '2023-10-12 06:56:22'),
(1117, NULL, 'A', NULL, NULL, NULL, '01700000000', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-12 07:22:03', '2023-10-12 07:22:03'),
(1118, NULL, 'জানি না', NULL, NULL, NULL, '01546488454', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-12 13:39:41', '2023-10-12 13:39:41'),
(1119, NULL, 'Fahsb', NULL, NULL, NULL, '01754848782', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-12 13:58:52', '2023-10-12 13:58:52'),
(1120, NULL, 'Fahwhj', NULL, NULL, NULL, '01864548487', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-12 14:04:14', '2023-10-12 14:04:14'),
(1121, NULL, 'Ggsfvdx df', NULL, NULL, NULL, '01578580850', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-12 14:08:59', '2023-10-12 14:08:59'),
(1122, NULL, 'A', NULL, NULL, NULL, '01700000000', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-12 14:47:22', '2023-10-12 14:47:22'),
(1123, NULL, 'আমি', NULL, NULL, NULL, '01754688284', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-12 17:33:03', '2023-10-12 17:33:03'),
(1124, NULL, 'Fshavdn', NULL, NULL, NULL, '01754846788', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-12 22:53:24', '2023-10-12 22:53:24'),
(1125, NULL, 'Bellal', NULL, NULL, NULL, '01768724842', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-13 02:43:53', '2023-10-13 02:43:53'),
(1126, NULL, 'Tor chele', NULL, NULL, NULL, '01768724842', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-13 06:48:34', '2023-10-13 06:48:34'),
(1127, NULL, 'Developer', NULL, NULL, NULL, '01750556555', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-13 11:18:25', '2023-10-13 11:18:25'),
(1128, NULL, 'Jhsjsb', NULL, NULL, NULL, '01540764840', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-14 03:56:50', '2023-10-14 03:56:50'),
(1129, NULL, 'Jogodis', NULL, NULL, NULL, '01700000001', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-14 05:03:33', '2023-10-14 05:03:33'),
(1130, NULL, 'Somir', NULL, NULL, NULL, '01366665555', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-14 05:05:13', '2023-10-14 05:05:13'),
(1131, NULL, 'Atiar Rahaman', NULL, NULL, NULL, '01730398190', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-14 22:56:38', '2023-10-14 22:56:38'),
(1132, NULL, 'Atiar Rahaman', NULL, NULL, NULL, '01730398190', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-14 22:56:38', '2023-10-14 22:56:38'),
(1133, NULL, 'Mamun', NULL, NULL, NULL, '01712982288', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-16 22:49:28', '2023-10-16 22:49:28'),
(1134, NULL, 'Azat', NULL, NULL, NULL, '01721369617', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-17 17:34:24', '2023-10-17 17:34:24'),
(1135, NULL, 'মোঃ আব্দুর রউফ', NULL, NULL, NULL, '01728075355', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-18 10:42:07', '2023-10-18 10:42:07'),
(1136, NULL, 'Alam Chowdhury', NULL, NULL, NULL, '01720557066', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-18 16:13:27', '2023-10-18 16:13:27'),
(1137, NULL, 'Test', NULL, NULL, NULL, '01926977996', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-18 22:14:53', '2023-10-18 22:14:53'),
(1138, NULL, 'নাঈম উদ্দিন', NULL, NULL, NULL, '01742766444', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-19 13:13:25', '2023-10-19 13:13:25'),
(1139, NULL, 'জামসেদ', NULL, NULL, NULL, '01715260771', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-19 14:13:03', '2023-10-19 14:13:03'),
(1140, NULL, 'RI.Parvez', NULL, NULL, NULL, '01717564460', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-19 17:21:03', '2023-10-19 17:21:03'),
(1141, NULL, 'শাহজাহান', NULL, NULL, NULL, '01797215926', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-19 23:32:25', '2023-10-19 23:32:25'),
(1142, NULL, 'Hshsbsb', NULL, NULL, NULL, '01754848484', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-20 15:57:19', '2023-10-20 15:57:19'),
(1143, NULL, 'Saiful', NULL, NULL, NULL, '01794051873', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-21 03:33:41', '2023-10-21 03:33:41'),
(1144, NULL, 'নুরুল ইসলাম', NULL, NULL, NULL, '01627572646', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-21 14:27:48', '2023-10-21 14:27:48'),
(1145, NULL, 'Md.Sowkat hossain', NULL, NULL, NULL, '01716165173', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-21 17:39:43', '2023-10-21 17:39:43'),
(1146, NULL, 'MD. JAHANGIR ALAM', NULL, NULL, NULL, '01711428455', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-21 20:08:07', '2023-10-21 20:08:07'),
(1147, NULL, 'Masud GM sir', NULL, NULL, NULL, '01912448096', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-21 21:21:02', '2023-10-21 21:21:02'),
(1148, NULL, 'মোঃ আব্দুর রউফ', NULL, NULL, NULL, '01728075355', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-23 16:30:28', '2023-10-23 16:30:28'),
(1149, NULL, 'Md. MATIUR RAHMAN', NULL, NULL, NULL, '01711633275', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-23 18:34:33', '2023-10-23 18:34:33'),
(1150, NULL, 'md Ekram', NULL, NULL, NULL, '01712896221', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-24 02:52:21', '2023-10-24 02:52:21'),
(1151, NULL, 'md soyeb', NULL, NULL, NULL, '01741779321', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-24 16:23:15', '2023-10-24 16:23:15'),
(1152, NULL, 'মোঃ রাজেনুর আলী', NULL, NULL, NULL, '01713781433', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-24 20:05:43', '2023-10-24 20:05:43'),
(1153, NULL, 'Nurul Kabir', NULL, NULL, NULL, '01613756013', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-24 20:26:06', '2023-10-24 20:26:06'),
(1154, NULL, 'মোঃ হাসান', NULL, NULL, NULL, '01811834153', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-25 00:40:36', '2023-10-25 00:40:36'),
(1155, NULL, 'মোহাম্মদ সাগর আহমেদ র ব', NULL, NULL, NULL, '01767037907', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-25 14:20:41', '2023-10-25 14:20:41'),
(1156, NULL, 'আবু হাসান শাকিল', NULL, NULL, NULL, '01314958911', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-25 15:43:27', '2023-10-25 15:43:27'),
(1157, NULL, 'মোঃজব্বার হাং', NULL, NULL, NULL, '01721979750', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-25 16:26:05', '2023-10-25 16:26:05'),
(1158, NULL, 'মোঃজব্বার হাং', NULL, NULL, NULL, '01721979750', NULL, NULL, NULL, NULL, NULL, NULL, '2023-10-25 22:31:55', '2023-10-25 22:31:55'),
(1159, NULL, 'H', NULL, NULL, NULL, '01744465254', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-11 06:09:13', '2024-08-11 06:09:13'),
(1160, NULL, 'Bzbz', NULL, NULL, NULL, '01814584221', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-11 06:13:31', '2024-08-11 06:13:31'),
(1161, NULL, 'Rafiqul Islam', NULL, NULL, NULL, '01850636864', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-11 09:28:20', '2024-08-11 09:28:20'),
(1162, NULL, 'Angel', NULL, NULL, NULL, '01551789497', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-11 09:54:41', '2024-08-11 09:54:41'),
(1163, NULL, 'Ghhh', NULL, NULL, NULL, '01845215871', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-11 16:12:05', '2024-08-11 16:12:05'),
(1164, NULL, 'oi', NULL, NULL, NULL, '88582034243', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-11 17:50:37', '2024-08-11 17:50:37'),
(1165, NULL, 'Ovi', NULL, NULL, NULL, '28992452545', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-11 21:31:51', '2024-08-11 21:31:51'),
(1166, NULL, 'Am', NULL, NULL, NULL, '01776380151', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-13 03:36:05', '2024-08-13 03:36:05'),
(1167, NULL, 'sxxx', NULL, NULL, NULL, '01587236512', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-13 08:34:09', '2024-08-13 08:34:09'),
(1168, NULL, 'Ding', NULL, NULL, NULL, '56999996666', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-13 11:05:05', '2024-08-13 11:05:05'),
(1169, NULL, 'Rumi', NULL, NULL, NULL, '01764793363', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-14 01:24:00', '2024-08-14 01:24:00'),
(1170, NULL, 'Azmir Uddin', NULL, NULL, NULL, '01829317005', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-14 13:01:07', '2024-08-14 13:01:07'),
(1171, NULL, 'Toufik', NULL, NULL, NULL, '01745235826', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-15 04:29:36', '2024-08-15 04:29:36'),
(1172, NULL, '[[[[[[[[[[[[[[[[[[[[[[', NULL, NULL, NULL, '01684109110', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-15 07:30:56', '2024-08-15 07:30:56'),
(1173, NULL, 'dfsf', NULL, NULL, NULL, '01342343242', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-16 02:40:14', '2024-08-16 02:40:14'),
(1174, NULL, 'F', NULL, NULL, NULL, '00000000000', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-16 03:13:40', '2024-08-16 03:13:40'),
(1175, NULL, 'Rohan', NULL, NULL, NULL, '01969411534', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-16 06:21:55', '2024-08-16 06:21:55'),
(1176, NULL, 'Test', NULL, NULL, NULL, '01632587421', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-17 18:56:54', '2024-08-17 18:56:54'),
(1177, NULL, 'rs', NULL, NULL, NULL, '01989767895', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-18 10:34:44', '2024-08-18 10:34:44'),
(1178, NULL, 'kjlkjlkj', NULL, NULL, NULL, '01775750486', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-18 16:12:02', '2024-08-18 16:12:02'),
(1179, NULL, 'Sowrov', NULL, NULL, NULL, '17566656688', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-19 06:08:47', '2024-08-19 06:08:47'),
(1180, NULL, 'Shariful Islam', NULL, NULL, NULL, '01739753605', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-20 14:32:14', '2024-08-20 14:32:14'),
(1181, NULL, 'sdvn c', NULL, NULL, NULL, '01712557331', NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-20 15:03:03', '2024-08-20 15:03:03');

-- --------------------------------------------------------

--
-- Table structure for table `variations`
--

CREATE TABLE `variations` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint NOT NULL,
  `size_id` tinyint DEFAULT NULL,
  `color_id` tinyint DEFAULT NULL,
  `price` float DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `variations`
--

INSERT INTO `variations` (`id`, `product_id`, `size_id`, `color_id`, `price`, `created_at`, `updated_at`) VALUES
(2, 3, 3, 1, NULL, '2022-12-17 22:46:41', '2023-06-10 23:29:05'),
(3, 4, 3, 1, NULL, '2022-12-17 22:56:48', '2023-06-10 23:29:58'),
(4, 5, 3, 1, NULL, '2022-12-17 23:06:23', '2023-06-10 23:30:09'),
(5, 6, 3, 1, NULL, '2022-12-17 23:15:59', '2023-06-10 23:30:53'),
(6, 7, 3, 1, NULL, '2022-12-17 23:18:07', '2023-06-10 23:31:03'),
(8, 9, 3, 1, NULL, '2022-12-18 12:09:47', '2023-06-10 23:31:21'),
(9, 10, 3, 1, NULL, '2022-12-18 12:13:28', '2023-06-10 23:31:37'),
(10, 11, 3, 1, NULL, '2022-12-18 12:14:37', '2023-06-10 23:31:48'),
(11, 12, 3, 1, NULL, '2022-12-18 12:18:41', '2023-06-10 23:32:50'),
(12, 13, 3, 1, NULL, '2022-12-18 12:19:04', '2023-06-10 23:33:01'),
(13, 14, 3, 1, NULL, '2022-12-18 12:21:17', '2023-06-10 23:33:13'),
(14, 15, 3, 1, NULL, '2022-12-18 12:23:04', '2023-06-10 23:33:26'),
(15, 16, 3, 1, NULL, '2022-12-18 12:25:50', '2023-06-10 23:33:35'),
(16, 17, 3, 1, NULL, '2022-12-18 12:26:13', '2023-06-10 23:33:45'),
(17, 18, 3, 1, NULL, '2022-12-18 12:28:33', '2023-06-10 23:33:57'),
(18, 19, 3, 1, NULL, '2022-12-18 12:28:36', '2023-06-10 23:34:07'),
(23, 24, 3, 1, NULL, '2022-12-18 12:40:07', '2023-06-10 23:35:23'),
(24, 25, 3, 1, NULL, '2022-12-18 12:41:19', '2023-06-10 23:35:39'),
(25, 26, 3, 1, NULL, '2022-12-18 12:44:39', '2023-06-10 23:35:59'),
(27, 28, 3, 1, NULL, '2022-12-18 12:49:33', '2023-06-10 23:36:23'),
(28, 29, 3, 1, NULL, '2022-12-18 12:49:43', '2023-06-10 23:36:43'),
(29, 30, 3, 1, NULL, '2022-12-18 12:52:27', '2023-06-10 23:36:55'),
(30, 31, 3, 1, NULL, '2022-12-18 12:54:27', '2023-06-10 23:37:09'),
(31, 32, 3, 1, NULL, '2022-12-18 12:54:52', '2023-06-10 23:37:32'),
(32, 33, 3, 1, NULL, '2022-12-18 12:58:46', '2023-06-10 23:37:46'),
(33, 34, 3, 1, NULL, '2022-12-18 13:01:02', '2023-06-10 23:38:28'),
(34, 35, 3, 1, NULL, '2022-12-18 13:06:15', '2023-06-10 23:39:09'),
(35, 36, 3, 1, NULL, '2022-12-18 13:09:37', '2023-06-10 23:39:37'),
(36, 37, 3, 1, NULL, '2022-12-18 13:12:40', '2023-06-10 23:39:51'),
(37, 38, 3, 1, NULL, '2022-12-18 13:15:04', '2023-06-10 23:40:04'),
(38, 39, 3, 1, NULL, '2022-12-18 13:16:15', '2023-06-10 23:40:25'),
(39, 40, 3, 1, NULL, '2022-12-18 13:19:53', '2023-06-10 23:44:23'),
(40, 41, 3, 1, NULL, '2022-12-18 13:20:23', '2023-06-10 23:44:39'),
(41, 42, 3, 1, NULL, '2022-12-18 13:23:36', '2023-06-10 23:44:50'),
(42, 43, 3, 1, NULL, '2022-12-18 13:25:01', '2023-06-10 23:45:15'),
(43, 44, 3, 1, NULL, '2022-12-18 13:28:58', '2023-06-10 23:45:28'),
(44, 45, 3, 1, NULL, '2022-12-18 15:28:54', '2023-06-10 23:45:53'),
(50, 50, 3, 1, NULL, '2023-02-08 15:33:41', '2023-06-10 23:46:33'),
(87, 65, 3, 2, 1050, '2023-02-19 21:33:09', '2023-09-13 03:04:59'),
(88, 65, 3, 3, 1060, '2023-02-19 21:33:09', '2023-09-13 03:04:59'),
(89, 65, 3, 5, 1100, '2023-02-19 21:33:09', '2023-09-13 03:04:59'),
(90, 65, 3, 10, 1106, '2023-02-19 21:33:09', '2023-09-13 03:04:59'),
(91, 65, 3, 11, 1120, '2023-02-19 21:33:09', '2023-09-13 03:04:59'),
(92, 65, 3, 12, 1096, '2023-02-19 21:33:09', '2023-09-13 03:04:59'),
(93, 66, 3, 3, 750, '2023-02-19 21:40:50', '2023-09-13 03:03:51'),
(94, 66, 3, 16, 760, '2023-02-19 21:40:50', '2023-09-13 03:03:51'),
(95, 66, 3, 5, 690, '2023-02-19 21:40:50', '2023-09-13 03:03:51'),
(96, 66, 3, 11, 830, '2023-02-19 21:40:50', '2023-09-13 03:03:51'),
(97, 67, 3, 2, NULL, '2023-02-19 22:53:00', '2023-02-19 22:53:00'),
(98, 67, 3, 5, NULL, '2023-02-19 22:53:00', '2023-02-19 22:53:00'),
(99, 67, 3, 3, NULL, '2023-02-19 22:53:00', '2023-02-19 22:53:00'),
(100, 67, 3, 17, NULL, '2023-02-19 22:53:00', '2023-02-19 22:53:19'),
(101, 68, 7, 2, NULL, '2023-02-19 22:57:19', '2023-07-09 19:43:14'),
(102, 68, 6, 16, NULL, '2023-02-19 22:57:19', '2023-07-09 19:43:14'),
(103, 68, 5, 3, NULL, '2023-02-19 22:57:19', '2023-07-09 19:43:14'),
(104, 68, 4, 18, NULL, '2023-02-19 22:57:19', '2023-07-09 19:43:14'),
(105, 69, 3, 16, NULL, '2023-02-19 23:00:55', '2023-02-19 23:00:55'),
(106, 69, 3, 3, NULL, '2023-02-19 23:00:55', '2023-02-19 23:00:55'),
(107, 69, 3, 12, NULL, '2023-02-19 23:00:55', '2023-02-19 23:00:55'),
(108, 70, 3, 3, NULL, '2023-02-19 23:06:47', '2023-02-19 23:06:47'),
(109, 70, 3, 9, NULL, '2023-02-19 23:06:47', '2023-02-19 23:06:47'),
(110, 70, 3, 19, NULL, '2023-02-19 23:06:47', '2023-02-19 23:07:25'),
(111, 71, 3, 2, NULL, '2023-02-19 23:10:08', '2023-02-19 23:10:08'),
(112, 71, 3, 5, NULL, '2023-02-19 23:10:08', '2023-02-19 23:10:08'),
(113, 71, 3, 4, NULL, '2023-02-19 23:10:08', '2023-02-19 23:10:08'),
(114, 71, 3, 3, NULL, '2023-02-19 23:10:08', '2023-02-19 23:10:08'),
(115, 71, 3, 6, NULL, '2023-02-19 23:10:08', '2023-02-19 23:10:08'),
(116, 72, 3, 3, NULL, '2023-02-19 23:16:47', '2023-02-19 23:16:47'),
(117, 72, 3, 5, NULL, '2023-02-19 23:16:47', '2023-02-19 23:16:47'),
(118, 72, 3, 12, NULL, '2023-02-19 23:16:47', '2023-02-19 23:16:47'),
(119, 72, 3, 20, NULL, '2023-02-19 23:16:47', '2023-02-19 23:16:57'),
(120, 73, 3, 9, NULL, '2023-02-19 23:20:35', '2023-02-19 23:20:35'),
(121, 73, 3, 5, NULL, '2023-02-19 23:20:35', '2023-02-19 23:20:35'),
(122, 73, 3, 3, NULL, '2023-02-19 23:20:35', '2023-02-19 23:20:35'),
(123, 73, 3, 10, NULL, '2023-02-19 23:20:35', '2023-02-19 23:20:35'),
(124, 73, 3, 20, NULL, '2023-02-19 23:20:35', '2023-02-19 23:20:35'),
(130, 75, 3, 19, 1000, '2023-02-19 23:32:16', '2023-10-05 12:46:46'),
(131, 75, 3, 17, 900, '2023-02-19 23:32:16', '2023-10-05 12:46:46'),
(132, 76, 3, 3, NULL, '2023-02-19 23:34:57', '2023-02-19 23:34:57'),
(133, 77, 3, 1, NULL, '2023-02-27 17:25:55', '2023-02-27 17:25:55'),
(134, 78, 3, 1, NULL, '2023-02-27 17:49:12', '2023-02-27 17:49:12'),
(135, 79, 3, 1, NULL, '2023-02-27 18:09:21', '2023-02-27 18:09:21'),
(136, 80, 3, 1, NULL, '2023-02-27 18:27:28', '2023-02-27 18:27:28'),
(137, 81, 3, 1, NULL, '2023-02-28 02:06:31', '2023-02-28 02:06:31'),
(138, 82, 3, 1, NULL, '2023-02-28 11:36:51', '2023-02-28 11:36:51'),
(139, 83, 3, 1, NULL, '2023-02-28 11:49:46', '2023-02-28 11:49:46'),
(140, 84, 3, 1, NULL, '2023-02-28 11:58:14', '2023-02-28 11:58:14'),
(141, 85, 3, 1, NULL, '2023-02-28 12:14:18', '2023-02-28 12:14:18'),
(142, 86, 3, 1, NULL, '2023-02-28 12:25:44', '2023-02-28 12:25:44'),
(143, 87, 3, 1, NULL, '2023-02-28 12:30:28', '2023-02-28 12:30:28'),
(144, 88, 3, 1, NULL, '2023-02-28 12:36:01', '2023-02-28 12:36:01'),
(145, 89, 3, 1, NULL, '2023-02-28 12:44:53', '2023-02-28 12:44:53'),
(146, 90, 3, 1, NULL, '2023-02-28 12:57:47', '2023-02-28 12:57:47'),
(248, 159, 3, 1, 790, '2023-10-11 08:05:19', '2023-10-11 08:05:19'),
(249, 160, 3, 1, 1200, '2023-10-11 08:11:20', '2023-10-11 08:11:20'),
(250, 161, 3, 1, 1900, '2023-10-11 08:34:01', '2023-10-11 08:34:01'),
(251, 162, 3, 1, 470, '2023-10-11 08:35:07', '2023-10-11 08:35:07'),
(252, 163, 3, 1, 570, '2023-10-11 08:36:18', '2023-10-11 08:36:18'),
(254, 165, 3, 1, 1600, '2023-10-11 08:40:26', '2023-10-11 08:40:26'),
(255, 166, 3, 1, 1580, '2023-10-11 08:43:06', '2023-10-11 08:43:06'),
(256, 167, 3, 1, 1090, '2023-10-11 08:46:53', '2023-10-11 08:46:53'),
(258, 169, 3, 1, 1200, '2023-10-11 08:50:14', '2023-10-11 08:50:14'),
(259, 170, 3, 1, 1450, '2023-10-11 08:54:31', '2023-10-11 08:54:31'),
(260, 170, 3, 2, 1400, '2023-10-11 08:54:31', '2023-10-11 08:54:31'),
(261, 170, 3, 21, 1200, '2023-10-11 08:54:31', '2023-10-11 08:54:31'),
(262, 170, 3, 15, NULL, '2023-10-11 08:54:31', '2023-10-11 08:54:31'),
(263, 170, 3, 6, NULL, '2023-10-11 08:54:31', '2023-10-11 08:54:31'),
(264, 171, 3, 1, 9900, '2023-10-11 08:57:12', '2023-10-11 08:57:12'),
(265, 172, 3, 1, 54500, '2023-10-12 10:58:21', '2023-10-12 10:58:21'),
(269, 176, 3, 1, 1390, '2023-10-12 16:51:24', '2023-10-12 16:51:24'),
(270, 177, 3, 1, 530, '2023-10-13 05:39:36', '2023-10-13 05:39:36'),
(271, 178, 3, 1, 1300, '2023-10-13 11:06:11', '2023-10-13 11:06:11'),
(272, 179, 3, 1, 790, '2023-10-13 21:25:43', '2023-10-13 21:25:43'),
(273, 180, 3, 21, 830, '2023-10-14 05:41:12', '2023-10-14 05:45:57'),
(275, 182, 3, 1, 500, '2023-10-18 13:04:53', '2023-10-18 13:04:53'),
(277, 184, 3, 1, 670, '2023-10-19 15:35:21', '2023-10-19 15:35:21'),
(278, 185, 3, 1, 1770, '2023-10-19 15:52:29', '2023-10-19 15:52:29'),
(279, 185, 3, 14, 770, '2023-10-19 15:52:29', '2023-10-19 15:54:20'),
(280, 185, 3, 6, 770, '2023-10-19 15:52:29', '2023-10-19 15:54:20'),
(281, 186, 3, 1, 1470, '2023-10-19 16:09:52', '2023-10-19 16:09:52'),
(282, 186, 3, 14, 870, '2023-10-19 16:09:52', '2023-10-19 16:09:52'),
(283, 186, 3, 6, 870, '2023-10-19 16:09:52', '2023-10-19 16:09:52'),
(284, 187, 3, 1, 1770, '2023-10-19 16:13:53', '2023-10-19 16:13:53'),
(285, 187, 3, 14, 1170, '2023-10-19 16:13:53', '2023-10-19 16:13:53'),
(286, 187, 3, 6, 1170, '2023-10-19 16:13:53', '2023-10-19 16:13:53'),
(292, 189, 3, 1, 1690, '2023-10-22 18:23:00', '2023-10-22 18:23:00'),
(295, 192, 3, 1, 900, '2023-10-23 19:36:18', '2023-10-23 19:36:18'),
(296, 193, 3, 1, 900, '2023-10-23 19:38:39', '2023-10-23 19:38:39'),
(297, 194, 3, 1, 900, '2023-10-23 20:00:16', '2023-10-23 20:00:16'),
(298, 195, 3, 1, 900, '2023-10-23 20:08:33', '2023-10-23 20:08:33');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `about_us`
--
ALTER TABLE `about_us`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bangla_text`
--
ALTER TABLE `bangla_text`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blocked_ips`
--
ALTER TABLE `blocked_ips`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `careers`
--
ALTER TABLE `careers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `colors`
--
ALTER TABLE `colors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `combos`
--
ALTER TABLE `combos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `combo_products`
--
ALTER TABLE `combo_products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `coupon_codes`
--
ALTER TABLE `coupon_codes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `couriers`
--
ALTER TABLE `couriers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `delivery_charges`
--
ALTER TABLE `delivery_charges`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `home_section_images`
--
ALTER TABLE `home_section_images`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `informations`
--
ALTER TABLE `informations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `landing_pages`
--
ALTER TABLE `landing_pages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `landing_page_sliders`
--
ALTER TABLE `landing_page_sliders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_payments`
--
ALTER TABLE `order_payments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_images`
--
ALTER TABLE `product_images`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_reviews`
--
ALTER TABLE `product_reviews`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_sizes`
--
ALTER TABLE `product_sizes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_stocks`
--
ALTER TABLE `product_stocks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `purchases`
--
ALTER TABLE `purchases`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `purchase_lines`
--
ALTER TABLE `purchase_lines`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `purchase_payments`
--
ALTER TABLE `purchase_payments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `sizes`
--
ALTER TABLE `sizes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sliders`
--
ALTER TABLE `sliders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `social_icons`
--
ALTER TABLE `social_icons`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `types`
--
ALTER TABLE `types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `variations`
--
ALTER TABLE `variations`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `about_us`
--
ALTER TABLE `about_us`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `bangla_text`
--
ALTER TABLE `bangla_text`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `blocked_ips`
--
ALTER TABLE `blocked_ips`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `careers`
--
ALTER TABLE `careers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `colors`
--
ALTER TABLE `colors`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `combos`
--
ALTER TABLE `combos`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `combo_products`
--
ALTER TABLE `combo_products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `coupon_codes`
--
ALTER TABLE `coupon_codes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `couriers`
--
ALTER TABLE `couriers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `delivery_charges`
--
ALTER TABLE `delivery_charges`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `home_section_images`
--
ALTER TABLE `home_section_images`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `informations`
--
ALTER TABLE `informations`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `landing_pages`
--
ALTER TABLE `landing_pages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=84;

--
-- AUTO_INCREMENT for table `landing_page_sliders`
--
ALTER TABLE `landing_page_sliders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=91;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1359;

--
-- AUTO_INCREMENT for table `order_details`
--
ALTER TABLE `order_details`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1407;

--
-- AUTO_INCREMENT for table `order_payments`
--
ALTER TABLE `order_payments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `pages`
--
ALTER TABLE `pages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=79;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=196;

--
-- AUTO_INCREMENT for table `product_images`
--
ALTER TABLE `product_images`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=347;

--
-- AUTO_INCREMENT for table `product_reviews`
--
ALTER TABLE `product_reviews`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `product_sizes`
--
ALTER TABLE `product_sizes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_stocks`
--
ALTER TABLE `product_stocks`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=176;

--
-- AUTO_INCREMENT for table `purchases`
--
ALTER TABLE `purchases`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT for table `purchase_lines`
--
ALTER TABLE `purchase_lines`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=165;

--
-- AUTO_INCREMENT for table `purchase_payments`
--
ALTER TABLE `purchase_payments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `sizes`
--
ALTER TABLE `sizes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `sliders`
--
ALTER TABLE `sliders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `social_icons`
--
ALTER TABLE `social_icons`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `types`
--
ALTER TABLE `types`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1182;

--
-- AUTO_INCREMENT for table `variations`
--
ALTER TABLE `variations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=299;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
