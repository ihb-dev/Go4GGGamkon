-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 28, 2026 at 04:57 AM
-- Server version: 8.0.30
-- PHP Version: 8.3.19

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `gamkon-buyer`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` bigint UNSIGNED NOT NULL,
  `avatar` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `avatar`, `name`, `email`, `phone`, `password`, `status`, `created_at`, `updated_at`) VALUES
(11, 'global/images/g64CUvMfVVmx8P3ZkUgE.png', 'Super Admin', 'admin@gamkon.com', '01412101010', '$2y$10$bPlv.BtT1dkwzu/mEH5mu.UZYuQi6srIsYJ2EbX7u/Q7ReIx4YNSq', 1, '2024-04-28 22:59:41', '2025-04-09 04:43:44');

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` bigint UNSIGNED NOT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cover` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `view_count` int NOT NULL DEFAULT '0',
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `locale_id` int NOT NULL,
  `locale` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'en'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int UNSIGNED NOT NULL,
  `parent_id` int DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `order` int DEFAULT '0',
  `status` int DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_trending` tinyint NOT NULL DEFAULT '0',
  `in_landing_hero` tinyint(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `chats`
--

CREATE TABLE `chats` (
  `id` int NOT NULL,
  `sender_id` int NOT NULL,
  `receiver_id` int NOT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `seen` tinyint(1) DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `chat_attachments`
--

CREATE TABLE `chat_attachments` (
  `chat_id` int DEFAULT NULL,
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` bigint UNSIGNED NOT NULL,
  `seller_id` int NOT NULL,
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `discount_type` enum('percentage','amount') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `discount_value` decimal(8,2) NOT NULL,
  `max_use_limit` int NOT NULL,
  `total_used` int NOT NULL DEFAULT '0',
  `status` tinyint NOT NULL DEFAULT '1',
  `admin_approval` tinyint NOT NULL,
  `expires_at` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cron_jobs`
--

CREATE TABLE `cron_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `next_run_at` timestamp NOT NULL,
  `last_run_at` timestamp NULL DEFAULT NULL,
  `schedule` int NOT NULL,
  `type` enum('system','custom') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('running','paused') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `reserved_method` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `url` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cron_jobs`
--

INSERT INTO `cron_jobs` (`id`, `name`, `next_run_at`, `last_run_at`, `schedule`, `type`, `status`, `reserved_method`, `url`, `created_at`, `updated_at`) VALUES
(1, 'User Inactive Account Disabled', '2025-03-25 02:39:17', '2025-03-24 02:39:17', 86400, 'system', 'running', 'userInactive', NULL, NULL, '2025-03-24 02:39:17'),
(2, 'Plan Subscription Checker', '2025-08-24 03:54:31', '2025-08-23 03:54:31', 86400, 'system', 'running', 'planSubscription', NULL, NULL, '2025-08-23 03:54:31'),
(3, 'Portfolio Bouns', '2025-08-20 07:51:23', '2025-08-19 07:51:23', 86400, 'system', 'running', 'userPortfolio', '', NULL, '2025-08-19 07:51:23'),
(12, 'Trending and popular listings, categories and users set', '2025-03-25 06:57:31', '2025-03-24 06:57:31', 86400, 'system', 'running', 'trendingAndPopularSet', '', NULL, '2025-03-24 06:57:31');

-- --------------------------------------------------------

--
-- Table structure for table `cron_job_logs`
--

CREATE TABLE `cron_job_logs` (
  `id` bigint UNSIGNED NOT NULL,
  `cron_job_id` bigint UNSIGNED NOT NULL,
  `error` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `started_at` timestamp NOT NULL,
  `ended_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `custom_css`
--

CREATE TABLE `custom_css` (
  `id` bigint UNSIGNED NOT NULL,
  `css` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `custom_css`
--

INSERT INTO `custom_css` (`id`, `css`, `created_at`, `updated_at`) VALUES
(1, '//The Custom CSS will be added on the site head tag \r\n.site-head-tag {\r\n	margin: 0;\r\n  	padding: 0;\r\n}', NULL, '2022-11-17 05:44:06');

-- --------------------------------------------------------

--
-- Table structure for table `delivery_items`
--

CREATE TABLE `delivery_items` (
  `id` int NOT NULL,
  `listing_id` int NOT NULL,
  `data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `order_id` int DEFAULT NULL,
  `is_used` tinyint NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `deposit_methods`
--

CREATE TABLE `deposit_methods` (
  `id` bigint UNSIGNED NOT NULL,
  `gateway_id` int UNSIGNED DEFAULT NULL,
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('auto','manual') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'manual',
  `gateway_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `charge` double NOT NULL DEFAULT '0',
  `charge_type` enum('percentage','fixed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `minimum_deposit` double NOT NULL,
  `maximum_deposit` double NOT NULL,
  `rate` double NOT NULL,
  `currency` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency_symbol` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `field_options` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `payment_details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `email_templates`
--

CREATE TABLE `email_templates` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `for` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'User',
  `banner` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `salutation` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `message_body` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `button_level` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `button_link` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `footer_status` tinyint(1) NOT NULL DEFAULT '1',
  `footer_body` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `bottom_status` tinyint(1) NOT NULL DEFAULT '1',
  `bottom_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bottom_body` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `short_codes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `email_templates`
--

INSERT INTO `email_templates` (`id`, `name`, `code`, `for`, `banner`, `title`, `subject`, `salutation`, `message_body`, `button_level`, `button_link`, `footer_status`, `footer_body`, `bottom_status`, `bottom_title`, `bottom_body`, `short_codes`, `status`, `created_at`, `updated_at`) VALUES
(1, 'User Mail Send', 'user_mail', 'User', 'global/images/Uxp3vfYFFi4GuO95lyZn.jpg', 'Sample Email', '[[subject]] for [[full_name]]', 'Hi [[full_name]],', 'Thanks for joining us  [[site_title]]<br />\r\n<br />\r\n[[message]]<br />\r\n<br />\r\n<br />\r\nFind out more about in - [[site_url]]', 'Login Your Account', '/', 1, 'Regards,<br />\r\n[[site_title]]', 0, 'What is [[site_title]]', '[[site_title]]', '[\"[[full_name]]\",\"[[site_url]]\",\"[[site_title]]\",\"[[subject]]\",\"[[message]]\"]', 1, NULL, '2025-06-25 04:24:40'),
(2, 'Subscriber Mail Send', 'subscriber_mail', 'Subscriber', NULL, 'Welcome to [[site_title]]', '[[subject]] for [[full_name]]', 'Hi [[full_name]],', 'Thanks for joining our platform! ---  [[site_title]]<br />\r\n<br />\r\n[[message]]<br />\r\n<br />\r\nAs a member of our platform, you can mange your account, buy or sell cryptocurrency, invest and earn profits.<br />\r\n<br />\r\nFind out more about in - [[site_url]]', 'Login Your Account', NULL, 1, 'Thanks for joining our platform! ---  [[site_title]]<br />\r\n<br />\r\n[[message]]<br />\r\n<br />\r\nAs a member of our platform, you can mange your account, buy or sell cryptocurrency, invest and earn profits.<br />\r\n<br />\r\nFind out more about in - [[site_url]]', 1, 'What is [[site_title]]', '[[site_title]]', '[\"[[site_url]]\",\"[[site_title]]\",\"[[subject]]\",\"[[message]]\"]', 0, NULL, '2022-12-09 18:37:30'),
(3, 'Email Verification', 'email_verification', 'User', NULL, 'Verify Email Address', 'Verify Email Address', 'Hi [[full_name]],', 'Hello!<br />\r\nPlease click the button below to verify your email address.', 'Verify Email Address', '[[token]]', 1, 'Regards,<br />\r\n[[site_title]]', 1, 'Verify Email Address', 'If you\'re having trouble clicking the \"Verify Email Address\" button, copy and paste the URL below into your web browser:[[token]]', '[\"[[token]]\",\"[[full_name]]\",\"[[site_title]]\",\"[[site_url]]\"]', 1, NULL, '2023-02-16 03:06:43'),
(4, 'Forget Password', 'user_password_change', 'User', NULL, 'User Password Change', 'User Forget Password', 'Hi user,', 'Please click the button below to Change the Password.', 'Reset Password', '[[token]]', 1, 'Regards,<br />\r\n[[site_title]]', 0, 'User Password Change', '[[token]]', '[\"[[token]]\",\"[[site_title]]\",\"[[site_url]]\"]', 1, NULL, '2023-02-16 03:07:29'),
(6, 'User Account Disabled', 'user_account_disabled', 'User', NULL, 'Sorry to say that', 'Your Account is Disabled', 'Hi [[full_name]],', 'I hope this message finds you well. We are reaching out to inform you that your account with [[site_title]] has been deactivated due to inactivity. It appears that you have not logged in for the past [[inactive_days]] days.<br />\r\n<br />\r\nAccount security is a top priority for us, and as part of our regular security measures, inactive accounts are deactivated to ensure the safety of your information and our systems. If you believe this deactivation is in error or if you would like to reactivate your account, please contact our support team as soon as possible.<br />\r\n<br />\r\nIf you wish to reactivate your account, our support team will guide you through the necessary steps to regain access. Please note that for security reasons, we may require additional verification to ensure the account\'s rightful owner is making the request.<br />\r\n<br />\r\nWe value your membership with [[site_title]] and encourage you to stay engaged with our services. If you have any concerns or questions regarding this deactivation, feel free to reach out to our support team.<br />\r\n<br />\r\nThank you for your understanding and cooperation.', 'Contact Us', 'https://hyiprio.tdevs.co/contact', 0, 'Regards,<br />\r\n[[site_title]]', 0, 'User Account Disabled', '[[full_name]]', '[\"[[full_name]]\",\"[[site_title]]\",\"[[site_url]]\"]', 1, NULL, '2023-12-25 03:43:10'),
(7, 'Manual Payment request', 'manual_payment_request', 'Admin', NULL, 'Manual Payment request', 'Got a request for Manual Payment ', 'Hi Admin,', 'The manual deposit request details:<br />\r\n[[txn]]<br />\r\n[[gateway_name]]<br />\r\n[[deposit_amount]]', 'Review The requests', NULL, 1, 'Regards,<br />\r\n[[site_title]]', 0, 'Manual Deposit request', '[[site_title]]', '[\"[[full_name]]\",\"[[txn]]\",\"[[gateway_name]]\",\"[[deposit_amount]]\",\"[[site_title]]\",\"[[site_url]]\"]', 0, NULL, '2023-02-03 20:27:15'),
(8, 'Withdraw Request', 'withdraw_request ', 'Admin', NULL, 'Withdraw Request', 'Got a Withdraw Request', 'Hi Admin,', 'Withdraw Request details:<br />\r\n[[txn]]<br />\r\n[[method_name]]<br />\r\n[[withdraw_amount]]', 'Withdraw Request', '[[token]]', 1, 'Regards,<br />\r\n[[site_title]]', 0, 'Withdraw Request', '[[full_name]]', '[\"[[full_name]]\",\"[[txn]]\",\"[[method_name]]\",\"[[withdraw_amount]]\",\"[[site_title]]\",\"[[site_url]]\"]', 0, NULL, '2022-12-04 20:03:27'),
(9, 'Admin Forget Password', 'admin_forget_password', 'Admin', NULL, 'Admin Forget Password', 'Admin Forget Password', 'Hi Admin,', 'Please click the button below to reset your password', 'Password reset', '[[token]]', 1, 'Regards,<br />\r\n[[site_title]]', 0, 'Withdraw Request', '[[full_name]]   <br />\r\n[[token]]', '[\"[[token]]\",\"[[site_title]]\",\"[[site_url]]\"]', 0, NULL, '2022-12-04 20:03:31'),
(10, 'Contact Mail Send', 'contact_mail', 'Admin', NULL, 'Welcome to [[site_title]]', '[[subject]] for [[full_name]]', 'Hi [[full_name]],', 'Thanks for joining our platform! ---  [[site_title]]<br />\r\n<br />\r\n[[message]]<br />\r\n[[full_name]]<br />\r\n[[email]]<br />\r\n<br />\r\nAs a member of our platform, you can mange your account, buy or sell cryptocurrency, invest and earn profits.<br />\r\n<br />\r\nFind out more about in - [[site_url]]', 'Login Your Account', NULL, 1, 'Thanks for joining our platform! ---  [[site_title]]<br />\r\n<br />\r\n[[message]]<br />\r\n<br />\r\n<br />\r\nAs a member of our platform, you can mange your account, buy or sell cryptocurrency, invest and earn profits.<br />\r\n<br />\r\nFind out more about in - [[site_url]]', 1, 'What is [[site_title]]', '[[site_title]]', '[\"[[site_url]]\",\"[[site_title]]\",\"[[full_name]]\",\"[[email]]\",\"[[subject]]\",\"[[message]]\"]', 1, NULL, '2022-12-04 20:03:36'),
(11, 'ID Verification Request', 'kyc_request', 'Admin', NULL, 'Welcome to [[site_title]]', '[[subject]] for [[full_name]]', 'Hi [[full_name]],', 'Thanks for joining our platform! ---  [[site_title]]<br />\n<br />\n[[full_name]]<br />\n[[email]]<br />\n<br />\nAs a member of our platform, you can mange your account, buy or sell cryptocurrency, invest and earn profits.<br />\n<br />\nFind out more about in - [[site_url]]', 'Login Your Account', NULL, 1, 'Thanks for joining our platform! ---  [[site_title]]<br />\r\n<br />\r\n[[kyc_type]]<br />\r\n<br />\r\n<br />\r\nAs a member of our platform, you can mange your account, buy or sell cryptocurrency, invest and earn profits.<br />\r\n<br />\r\nFind out more about in - [[site_url]]', 1, 'What is [[site_title]]', '[[site_title]]', '[\"[[site_url]]\",\"[[site_title]]\",\"[[full_name]]\",\"[[email]]\",\"[[kyc_type]]\"]', 0, NULL, '2023-01-29 23:12:10'),
(12, 'ID Verification Action', 'kyc_action', 'User', NULL, 'Welcome to [[site_title]]', '[[subject]] for [[full_name]]', 'Hi [[full_name]],', 'Thanks for joining our platform! ---  [[site_title]]<br />\r\n<br />\r\n[[message]]<br />\r\n[[full_name]]<br />\r\n[[email]]<br />\r\n<br />\r\nAs a member of our platform, you can mange your account, buy or sell cryptocurrency, invest and earn profits.<br />\r\n<br />\r\nFind out more about in - [[site_url]]', 'Login Your Account', NULL, 1, 'Thanks for joining our platform! ---  [[site_title]]<br />\r\n<br />\r\n[[kyc_type]]<br />\r\n<br />\r\n<br />\r\nAs a member of our platform, you can mange your account, buy or sell cryptocurrency, invest and earn profits.<br />\r\n<br />\r\nFind out more about in - [[site_url]]', 1, 'What is [[site_title]]', '[[site_title]]', '[\"[[site_url]]\",\"[[site_title]]\",\"[[full_name]]\",\"[[email]]\",\"[[message]]\",\"[[kyc_type]]\"]', 0, NULL, '2023-01-29 23:12:19'),
(15, 'Withdraw Request Action', 'withdraw_request_user', 'User', 'global/images/3Z7UnXe62WeZkJdpSQic.jpg', 'Withdraw Request', 'Got a Withdraw Request', 'Hi [[full_name]],', 'Withdraw Request details:<br />\r\n[[message]]<br />\r\n[[txn]]<br />\r\n[[method_name]]<br />\r\n[[withdraw_amount]]<br />\r\n[[status]]', 'Withdraw Request', '[[site_url]]', 1, 'Regards,<br />\r\n[[site_title]]', 0, 'Withdraw Request', '[[full_name]]', '[\"[[full_name]]\",\"[[message]]\",\"[[txn]]\",\"[[method_name]]\",\"[[withdraw_amount]]\",\"[[site_title]]\",\"[[site_url]]\",\"[[status]]\"]', 0, NULL, '2023-01-29 23:11:57'),
(16, 'Manual Payment request Action', 'user_manual_payment_request', 'User', 'global/images/3Z7UnXe62WeZkJdpSQic.jpg', 'Manual Payment request', 'Got a request for Manual Payment ', 'Hi [[full_name]],', 'The manual deposit request details:<br />\r\n[[message]]\r\n[[txn]]<br />\r\n[[gateway_name]]<br />\r\n[[deposit_amount]]\r\n[[status]]\r\n', 'Review The requests', '[[site_url]]', 1, 'Regards,<br />\r\n[[site_title]]', 0, 'Manual Deposit request', '[[full_name]]', '[\"[[full_name]]\",\"[[message]]\",\"[[txn]]\",\"[[gateway_name]]\",\"[[deposit_amount]]\",\"[[site_title]]\",\"[[site_url]]\",\"[[status]]\"]', 0, NULL, '2023-01-29 23:11:57'),
(17, 'Support Ticket', 'user_support_ticket', 'User', 'global/images/3Z7UnXe62WeZkJdpSQic.jpg', 'Support Ticket', 'Support Ticket', 'Hi [[full_name]],', 'Support Ticket:<br />\r\n[[title]]<br />\r\n[[message]]<br />\r\n[[status]]', '..', '[[site_url]]', 1, 'Regards,<br />\r\n[[site_title]]', 0, 'Support Ticket', '[[full_name]]', '[\"[[full_name]]\",\"[[title]]\",\"[[message]]\",\"[[site_title]]\",\"[[site_url]]\",\"[[status]]\"]', 1, NULL, '2023-04-26 08:44:42'),
(18, 'Support Ticket', 'admin_support_ticket', 'Admin', 'global/images/3Z7UnXe62WeZkJdpSQic.jpg', 'Support Ticket', 'Support Ticket', 'Hi [[full_name]],', 'Support Ticket:<br />\r\n[[title]]<br />\r\n[[message]]<br />\r\n[[status]]', 'Click here', '[[ticket_url]]', 1, 'Regards,<br />\r\n[[site_title]]', 0, 'Support Ticket', '[[full_name]]', '[\"[[full_name]]\",\"[[title]]\",\"[[message]]\",\"[[site_title]]\",\"[[site_url]]\",\"[[status]]\",\"[[ticket_url]]\"]', 1, NULL, '2025-08-04 11:10:07'),
(43, 'Plan Subscribed', 'plan_subscribed', 'User', NULL, 'Your [[plan_name]] subscription has expired. Reactivate your plan now.', NULL, 'Hi [[full_name]],', 'Your [[plan_name]] subscription has expired. Reactivate your plan now.', NULL, NULL, 1, 'Regards,<br/> [[site_title]]', 1, NULL, '[[site_title]]', '[\"[[site_title]]\",\"[[full_name]]\",\"[[status]]\",\"[[plan_name]]\",\"[[amount]]\",\"[[subscribed_at]]\"]', 1, '2024-04-23 00:15:59', '2024-04-23 00:15:59'),
(45, 'Plan Subscribed', 'plan_subscribed_admin', 'Admin', NULL, '\"[[full_name]]\"\'s subscribed to \"[[plan_name]]\" plan. ', NULL, 'Hi [[full_name]],', '\"[[full_name]]\"\'s subscribed to \"[[plan_name]]\" plan. ', NULL, NULL, 1, 'Regards,<br/> [[site_title]]', 1, NULL, '[[site_title]]', '[\"[[site_title]]\",\"[[full_name]]\",\"[[status]]\",\"[[plan_name]]\",\"[[amount]]\",\"[[subscribed_at]]\"]', 1, '2024-04-23 00:15:59', '2024-04-23 00:15:59'),
(49, 'Order Created', 'order_placed', 'User', NULL, 'Order Confirmation - [[order_number]]', 'Your order [[order_number]] has been successfully created', 'Hello [[full_name]],', 'Thank you for your order! We are excited to confirm that your order [[order_number]] has been successfully created on [[order_date]].<br />\n<br />\n    Order Details:<br />\n    <br />\n        Order Number: [[order_number]]<br />\n        Products: [[product_names]]<br />\n        Quantity: [[quantity]]<br />\n        Total Price: [[total_price]]<br />\n        Payment Status: [[payment_status]]<br />\n        Order Status: [[order_status]]', 'View Invoice', '[[invoice_link]]', 0, 'Best regards,[[site_title]]', 0, '#', '[[site_title]]', '[\"[[order_number]]\", \"[[full_name]]\", \"[[email]]\", \"[[order_date]]\", \"[[site_title]]\", \"[[site_url]]\", \"[[product_names]]\", \"[[quantity]]\", \"[[total_price]]\", \"[[payment_status]]\", \"[[order_status]]\",\"[[invoice_link]]\"]\n', 1, '2024-04-23 00:15:59', '2025-03-09 05:34:34'),
(50, 'Order Payment Completed', 'order_payment_completed', 'User', NULL, 'Payment Confirmation - [[order_number]]', 'Your payment for order [[order_number]] has been successfully completed', 'Hello [[full_name]],', 'Thank you for your payment! We are pleased to confirm that your payment for order [[order_number]] has been successfully completed on [[payment_date]].<br />\r\n<br />\r\nPayment Details:<br />\r\n<br />\r\nOrder Number: [[order_number]]<br />\r\nPayment Amount: [[payment_amount]]<br />\r\nPayment Status: [[payment_status]]<br />\r\nOrder Status: [[order_status]]', 'View Order', '[[invoice_link]]', 0, 'Best regards, [[site_title]]', 0, '#', '[[site_title]]', '[\"[[order_number]]\", \"[[full_name]]\", \"[[email]]\", \"[[payment_date]]\", \"[[site_title]]\", \"[[site_url]]\", \"[[payment_amount]]\", \"[[payment_status]]\", \"[[order_status]]\", \"[[invoice_link]]\"]\n', 1, '2024-04-23 00:15:59', '2025-03-09 06:34:34'),
(51, 'Order Payment Completed - Admin', 'order_payment_completed_admin', 'Admin', NULL, 'New Payment Confirmation - [[order_number]]', 'New payment received for order [[order_number]]', 'Hello Admin,', 'A new payment has been received for order [[order_number]] on [[payment_date]].<br />\r\n<br />\r\nPayment Details:<br />\r\n<br />\r\nOrder Number: [[order_number]]<br />\r\nCustomer Name: [[full_name]]<br />\r\nPayment Amount: [[payment_amount]]<br />\r\nPayment Status: [[payment_status]]<br />\r\nOrder Status: [[order_status]]<br />\r\nCustomer Email: [[email]]', 'View Order', '[[invoice_link]]', 0, 'Best regards, [[site_title]]', 0, '#', '[[site_title]]', '[\"[[order_number]]\", \"[[full_name]]\", \"[[email]]\", \"[[payment_date]]\", \"[[site_title]]\", \"[[site_url]]\", \"[[payment_amount]]\", \"[[payment_status]]\", \"[[order_status]]\", \"[[invoice_link]]\"]\r\n', 1, '2024-04-23 00:15:59', '2025-03-09 06:34:34'),
(52, 'Order Delivery', 'order_delivery', 'User', NULL, 'Delivery Confirmation - [[order_number]]', 'Your Order [[order_number]] Has Been Delivered!', 'Hello [[full_name]],', 'We are delighted to let you know that your order [[order_number]] has been delivered successfully on [[delivery_date]].<br />\r\n<br />\r\nDelivery Details:<br />\r\n<br />\r\nOrder Number: [[order_number]]<br />\r\nDelivery Items: [[delivery_items]]<br />\r\n<br />\r\nFor more information about your order or to access your order receipt, please click the button below.', 'View Order', '[[invoice_link]]', 1, 'Thank you for choosing [[site_title]]. We look forward to serving you again!', 1, 'Need Assistance?', 'If you have any questions, feel free to visit us at [[site_url]].', '[[full_name]],[[email]],[[order_number]],[[delivery_date]],[[site_title]],[[site_url]],[[delivery_items]],[[order_link]]', 1, '2025-03-20 05:24:17', '2025-03-20 05:24:17'),
(54, 'Waiting for Delivery - Seller', 'waiting_for_delivery_seller', 'Seller', NULL, 'Action Required: Add Delivery Items for Order [[order_number]]', 'Please Update Delivery Items for Order [[order_number]]', 'Hello [[seller_name]],', 'We hope this message finds you well. The order [[order_number]] is waiting for delivery, but we need you to add the necessary delivery items (e.g., activation keys, access links, etc.) before it can proceed further.<br />\n<br />\nOrder Details:<br />\n<br />\nOrder Number: [[order_number]]<br />\nBuyer Name: [[full_name]]<br />\nBuyer Email: [[email]]<br />\n<br />\nTo update the delivery items for this order, click the button below and provide the necessary details. Thank you for your prompt action.', 'Update Delivery Items', '[[update_items_link]]', 1, 'Thank you for ensuring smooth delivery for [[site_title]]. Your cooperation is highly appreciated!', 1, 'Need Help?', 'If you have any questions, feel free to contact us at [[site_url]].', '[[seller_name]],[[order_number]],[[full_name]],[[email]],[[update_items_link]],[[site_title]],[[site_url]]', 1, '2025-03-20 08:33:47', '2025-03-20 08:33:47'),
(55, 'Waiting for Delivery - Buyer', 'waiting_for_delivery_buyer', 'User', NULL, 'Your Order [[order_number]] is On Its Way!', 'Your Order [[order_number]] is On Its Way!', 'Hello [[full_name]],', 'Thank you for your order! We are excited to inform you that your order [[order_number]] is now on its way and will be delivered by [[delivery_date]].<br />\r\n<br />\r\nDelivery Details:<br />\r\n<br />\r\nOrder Number: [[order_number]]<br />\r\nDelivery Items: [[delivery_items]]<br />\r\n<br />\r\nFor more details about your order or to access your receipt, click the button below.', 'View Order', '[[invoice_link]]', 1, 'Thank you for choosing [[site_title]]. We look forward to serving you again!', 1, 'Need Help?', 'If you have any questions, feel free to visit us at [[site_url]].', '[[full_name]],[[email]],[[order_number]],[[delivery_date]],[[site_title]],[[site_url]],[[delivery_items]],[[invoice_link]]', 1, '2025-03-20 08:36:54', '2025-03-20 08:36:54'),
(57, 'Plan Expired', 'plan_expired', 'User', NULL, 'Your \"[[plan_name]]\" plan has expired.', 'Your \"[[plan_name]]\" plan has expired.', 'Hi [[full_name]],', 'We wanted to let you know that your \"[[plan_name]]\" plan expired on [[expired_at]]. To continue enjoying our services, please consider renewing or choosing a new plan.', NULL, NULL, 1, 'Regards,<br/> [[site_title]]', 1, NULL, '[[site_title]]', '[\"[[site_title]]\",\"[[full_name]]\",\"[[plan_name]]\",\"[[expired_at]]\"]', 1, '2024-04-23 00:15:59', '2024-04-23 00:15:59'),
(58, 'Seller Review Notification', 'seller_review_received', 'Seller', NULL, 'You received a new review', 'New review on [[listing_title]] ([[rating]]/5) - [[site_title]]', 'Hi [[seller_name]],', 'Good news! [[buyer_name]] left a [[rating]]-star review on your listing \"[[listing_title]]\".Review message:\"[[review]]\"Order: #[[order_number]]Listing: [[listing_title]]', 'View Listing', '[[listing_url]]', 1, 'This is an automated message from [[site_title]].', 0, 'View Listing', '', '[\"[[seller_name]]\",\"[[buyer_name]]\",\"[[rating]]\",\"[[listing_title]]\",\"[[review]]\",\"[[order_number]]\",\"[[listing_url]]\",\"[[site_title]]\"]', 1, '2025-08-26 09:49:37', '2025-08-26 10:18:34');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `favorite_seller`
--

CREATE TABLE `favorite_seller` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `seller_id` int NOT NULL,
  `created_at` int NOT NULL,
  `updated_at` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `followers`
--

CREATE TABLE `followers` (
  `id` bigint UNSIGNED NOT NULL,
  `follow_from` bigint UNSIGNED NOT NULL,
  `follow_to` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `gateways`
--

CREATE TABLE `gateways` (
  `id` bigint UNSIGNED NOT NULL,
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `gateway_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `supported_currencies` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `credentials` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_withdraw` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `status` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `gateways`
--

INSERT INTO `gateways` (`id`, `logo`, `name`, `gateway_code`, `supported_currencies`, `credentials`, `is_withdraw`, `status`, `created_at`, `updated_at`) VALUES
(1, 'global/gateway/paypal.png', 'Paypal', 'paypal', '[\"USD\", \"EUR\", \"GBP\", \"CAD\", \"AUD\", \"JPY\", \"SGD\", \"NZD\", \"CHF\", \"SEK\", \"NOK\", \"DKK\", \"PLN\", \"HUF\", \"CZK\", \"ILS\", \"BRL\", \"MXN\", \"HKD\", \"TWD\", \"TRY\", \"INR\", \"RUB\", \"ZAR\", \"MYR\", \"THB\", \"IDR\", \"PHP\", \"NGN\", \"GHS\"]', '{\"client_id\":\"AUnfkQ3v2J-d5g-ZEq8l5Oosha8FmAJ3Z9jt71BkD6l-Z3FMIR5FmkYp_6QHwaYx0LvMNvHDsB9Vh84O\",\"client_secret\":\"EJjci35CFj762ut15pn0VWmojEG0GwE68byyHnBq_NoAXXW9mjkjdLFYLfVQwyLs8QAbP1QJAXPl5oAl\",\"app_id\":\"APP-80W284485P519543T\",\"mode\":\"sandbox\"}', 'paypal_email', 1, NULL, '2023-06-20 10:51:45'),
(2, 'global/gateway/stripe.png', 'Stripe', 'stripe', '[\"USD\",\"AUD\",\"BRL\",\"CAD\",\"CHF\",\"DKK\",\"EUR\",\"GBP\",\"HKD\",\"INR\",\"JPY\",\"MXN\",\"MYR\",\"NOK\",\"NZD\",\"PLN\",\"SEK\",\"SGD\"]', '{\"stripe_key\":\"pk_test_51KHQhKAmfDlh6wQq4srkOEY3FkivTCXmRSb7bJqr90q3ZkVWAR2AkRWfKBnegpmKAHea5cNVAToiy7yoa3Q075mR00jlhXsZTO\",\"stripe_secret\":\"sk_test_51KHQhKAmfDlh6wQqXfg4ZScnTRahxbdXV0mKw30nOI4f8gtB2v5rho7IyJtZqkf8SwwuNgLTO2WPGFyk9vnFl8gO00MhSe8Kbj\"}', '0', 1, NULL, '2022-11-13 01:46:46'),
(3, 'global/gateway/mollie.png', 'Mollie', 'mollie', '[\"EUR\", \"USD\", \"GBP\", \"CAD\", \"AUD\", \"CHF\", \"DKK\", \"NOK\", \"SEK\", \"PLN\", \"CZK\", \"HUF\", \"RON\", \"BGN\", \"HRK\", \"ISK\", \"ZAR\"]', '{\"api_key\":\"test_intSTCDEBaDSu28D6DUpn5wnQhTnzB\"}', '0', 1, NULL, '2022-10-28 09:43:50'),
(4, 'global/gateway/perfectmoney.png', 'Perfect Money', 'perfectmoney', '[\"USD\", \"EUR\", \"RUB\", \"UAH\"]', '{\"PM_ACCOUNTID\":\"96793260\",\"PM_PASSPHRASE\":\"77887848a\",\"PM_MARCHANTID\":\"U36928259\",\"PM_MARCHANT_NAME\":\"tdevs\"}', 'member_id', 1, NULL, '2023-06-19 07:01:24'),
(5, 'global/gateway/coinbase.png', 'Coinbase', 'coinbase', '[\"USD\", \"EUR\", \"GBP\", \"CAD\", \"AUD\", \"JPY\", \"BTC\", \"ETH\", \"LTC\", \"BCH\", \"XRP\", \"EOS\"]', '{\"apiKey\":\"8ef6c4ca-f5c7-4717-9d9a-002adf7e7590\",\"account_id\":\"\",\"private_key\":\"\",\"webhookSecret\":\"b789f547-8954-4880-89ae-5a0233006647\",\"apiVersion\":\"2018-03-22\"}', 'email_address', 1, NULL, '2022-10-28 13:16:15'),
(6, 'global/gateway/paystack.png', 'Paystack', 'paystack', '[\"NGN\", \"USD\", \"GBP\", \"EUR\", \"GHS\", \"KES\", \"ZAR\", \"UGX\", \"TZS\", \"RWF\"]', '{\"public_key\":\"pk_test_8e60e513e47ba5619ac0888c9fac99f2853641fa\",\"secret_key\":\"sk_test_e521a3c6d1c37897092868e02e0ddba8c3f0aa01\",\"merchant_email\":\"learn2222earn@gmail.com\"}', '0', 1, NULL, '2022-12-17 03:18:45'),
(7, 'global/gateway/voguepay.png', 'Voguepay', 'voguepay', '[\"USD\", \"EUR\", \"GBP\", \"NGN\", \"GHS\", \"KES\", \"ZAR\", \"UGX\", \"TZS\", \"RWF\"]', '{\"merchant_id\":\"sandbox_760e43f202878f651659820234cad9\"}', '0', 1, NULL, '2022-11-13 20:08:13'),
(8, 'global/gateway/flutterwave.png', 'Flutterwave', 'flutterwave', '[\"USD\", \"EUR\", \"GBP\", \"NGN\", \"GHS\", \"KES\", \"ZAR\", \"UGX\", \"TZS\", \"RWF\", \"CAD\", \"AUD\", \"JPY\", \"INR\"]', '{\"public_key\":\"FLWPUBK_TEST-34d73043494d02b871d7ba051efa471f-X\",\"secret_key\":\"FLWSECK_TEST-efc192c9a48969fc259c517aef8bcc82-X\",\"encryption_key\":\"FLWSECK_TEST4a47bb501118\"}', 'account_bank,account_number', 1, NULL, '2022-12-16 17:06:06'),
(9, 'global/gateway/coingate.png', 'CoinGate', 'coingate', '[\"BTC\", \"ETH\", \"LTC\", \"XRP\", \"BCH\", \"EOS\", \"XLM\", \"XMR\", \"DASH\", \"DOGE\", \"ZEC\"]', '{\"api_token\":\"NPfn5eAGjha_PqfQmC6F_rMA6_zaGVLmVk6Uvsfu\"}', '0', 1, NULL, '2022-11-22 16:01:12'),
(10, 'global/gateway/monnify.svg', 'Monnify', 'monnify', '[\"NGN\"]', '{\"api_key\":\"MK_TEST_BDQKAE9QNX\",\"api_secret\":\"4PSEUWJJ1HAKEYPXTT375CR9Y1LLX369\",\"base_url\":\"https:\\/\\/sandbox.monnify.com\",\"contract_code\":\"0086188339\"}', '0', 1, NULL, '2022-12-05 03:02:39'),
(11, 'global/gateway/securionpay.png', 'SecurionPay', 'securionpay', '[\"USD\", \"EUR\", \"GBP\", \"JPY\", \"CAD\", \"AUD\", \"CHF\", \"SEK\", \"NOK\", \"DKK\"]', '{\"public_key\":\"pk_test_7bkvbNaJzb1Eh2Egtp9NQ9Os\",\"secret_key\":\"sk_test_7bkvbSEKpHWR4bJL8qdoq7c9\"}', '0', 1, NULL, '2022-12-07 05:11:19'),
(12, 'global/gateway/coinpayments.svg', 'CoinPayments', 'coinpayments', '[\"BTC\", \"BTC.LN\", \"BCH\", \"LTC\", \"VLX\", \"VLX.Native\", \"APL\", \"ASK\", \"BCN\", \"BEAM\", \"BIZZ.TRC20\", \"BNB\", \"BNB.BSC\", \"BTCV\", \"BTG\", \"BTT.OLD\", \"BTT.TRC20\", \"CELO\", \"CLOAK\", \"CRW\", \"CURE\", \"cUSD\", \"USD\", \"CAD\", \"EUR\", \"ARS\", \"AUD\", \"AZN\", \"BGN\", \"BRL\", \"BYN\", \"CHF\", \"CLP\", \"CNY\", \"COP\", \"CZK\",\"DKK\", \"GBP\", \"GIP\", \"HKD\", \"HUF\", \"IDR\", \"ILS\", \"INR\", \"IRR\", \"IRT\", \"ISK\",\"JPY\",\"KRW\",\"LAK\",\"MKD\",\"MXN\",\"ZAR\",\"MYR\", \"NGN\", \"NOK\", \"NZD\", \"PEN\", \"PHP\", \"PKR\", \"PLN\", \"RON\", \"RUB\", \"SEK\", \"SGD\", \"THB\", \"TRY\", \"TWD\", \"UAH\", \"VND\"]', '{\"buyer_email\":\"tdevs330@gmail.com\",\"public_key\":\"07de16d3d2100a2440dc81b8659e1b1e607501ca1a5d57f5dfeeedcee361d7a2\",\"private_key\":\"077D15c2C8F915efbbb054a97A3dcc35a7c994e5F6111deb20f38D3AfF34eD8D\",\"ipn_secret\":\"@tdevs\",\"marchant_id\":\"26dd12941806e2c5e8ecc30460c8b7fc\"}', '0', 1, NULL, '2023-07-07 20:18:04'),
(13, 'global/gateway/nowpayments.png', 'Nowpayments', 'nowpayments', '[\"BTC\", \"ETH\", \"LTC\", \"BCH\", \"BNB\", \"XRP\", \"USDT\", \"DOGE\", \"ADA\", \"DOT\", \"LINK\", \"XLM\", \"USDC\", \"TRX\", \"ATOM\", \"XTZ\", \"EOS\", \"XMR\", \"ZEC\", \"DASH\"]', '{\"api_key\":\"SZTR71W-Z48MZ8G-Q5YH6X5-91F72XK\",\"secret_key\":\"cX7FhXcLYX\\/KJPqFnGgRKbcXDzyVUccN\"}', '0', 1, NULL, '2023-07-06 21:33:31'),
(14, 'global/gateway/coinremitter.png', 'Coinremitter', 'coinremitter', '[\"BTC\",\"ETH\"]', '{\"api_key\":\"$2y$10$mTa7SwWG8k1hJ\\/LP3PLTrOclnliQSrC99fsc528mBeTqBsNlj4MvK\",\"password\":\"12345678\"}', 'to_address', 1, NULL, '2023-07-06 21:33:31'),
(15, 'global/gateway/cryptomus.png', 'Cryptomus', 'cryptomus', '[\"BCH\",\"BNB\",\"BTC\",\"BUSD\",\"CGPT\",\"DAI\",\"DASH\",\"DOFE\",\"ETH\",\"LTC\",\"MATIC\",\"TON\",\"TRX\",\"USDC\",\"USDT\",\"VERSE\",\"XMR\"]\r\n\r\n', '{\"payment_key\":\"uQ4LFWCBE3dT84uQnt7ycL7p9WcSwjkSPQaZbik3ChoWO0egw51f4EAaZQKmefhPP0F1cX8OpRcl2c3HexNedoR7FGEYGA1mTgMPI8lzKl7Ct2I43R6SSC3gVDS3rkGX\",\"payout_key\":\"qseRhcxu6wsxhygfhyidwrrgryrrgefhPP0F1cNedoR7FGEYGA1mTgMPX8OpRcl2c3HexNedoR7FGEYGA1mTgMPI8lzKl7Ct2I43R6S1f4EAaZQKmefhSC3gVDS3rkGX\",\"merchant_id\":\"c26b80a8-9549-4a66-bb53-774f12809249\"}', 'address', 1, NULL, '2023-07-08 04:20:55'),
(16, 'global/gateway/paymongo.png', 'Paymongo', 'paymongo', '[\"PHP\", \"USD\", \"AUD\", \"CAD\", \"EUR\", \"HKD\", \"JPY\", \"SGD\", \"GBP\"]\n', '{\"public_key\":\"pk_test_4dV3PdbbGie3BffowbHVSKCU\",\"secret_key\":\"sk_test_xA6gsPKtgESQY1YMndhufaCo\",\"password\":\"5k0HVZ0^%33n\"}', '0', 1, NULL, '2023-07-10 22:48:12'),
(17, 'global/gateway/btcpayserver.png', 'Btcpayserver', 'btcpayserver', '[\"BTC\", \"ETH\", \"XRP\", \"BCH\", \"LTC\", \"ADA\", \"DOT\", \"LINK\", \"XLM\", \"DOGE\"]', '{\"host\":\"https:\\/\\/mainnet.demo.btcpayserver.org\",\"api_key\":\"CrdlOI0P7rWZi7d1RdRZldv0iCQbDDBY77C0HlPrO7W\",\"store_id\":\"9q4je44TSomnHDwDf5CZgDk3X5RfjHMYftUE6sr8EWUD\",\"webhook_secret\":\"3awb9SbJkqozTkYrfGJ5Bx1R8Xrz\"}', '0', 1, NULL, '2025-12-24 11:38:02'),
(18, 'global/gateway/binance.svg', 'Binance', 'binance', '[\"BTC\", \"ETH\", \"BNB\", \"XRP\", \"LTC\", \"BCH\", \"ADA\", \"DOT\", \"LINK\",\"XLM\",\"USDT\",\"USDC\",\"DOGE\",\"SOL\",\"UNI\",\"MATIC\",\"ICP\", \"ETC\", \"XMR\", \"THETA\"]', '{\"api_key\":\"nmgmcaz7oaqijdefee8okmoghsrxrnxzctxzkm7nsgqwjhxe2i7hhyncsgihgxiu\",\"api_secret\":\"birh9qjpyyg4jtt9zsok2ozvpaq3cc9gb1wrtn8ojcnfas71ulg9cxm4su6kttbx\"}', 'address', 1, NULL, '2023-08-17 11:42:51'),
(19, 'global/gateway/cashmaal.png', 'Cashmaal', 'cashmaal', '[\"USD\", \"PKR\"]', '{\"web_id\":\"9101\",\"secret_key\":\"\"}', 'to_email', 1, NULL, '2023-08-19 12:47:56'),
(20, 'global/gateway/blockio.png', 'Block.io', 'blockio', '[\"BTC\", \"LTC\",\"DOGE\"]', '{\"pin\":\"169725cdd2800148b029f804f8f681f102c69b3c\",\"api_key\":\"d4a4-399b-8b74-c73f\"}', 'to_address', 1, NULL, '2023-09-02 08:06:34'),
(21, 'global/gateway/blockchain.png', 'Blockchain', 'blockchain', '[\"BTC\"]', '{\"api_key\":\"21\",\"xpub_code\":\"12\"}', '0', 1, NULL, '2023-08-28 22:30:54'),
(22, 'global/gateway/instamojo.png', 'Instamojo', 'instamojo', '[\"INR\"]', '{\"api_key\":\"test_2241633c3bc44a3de84a3b33969\",\"auth_token\":\"test_279f083f7bebefd35217feef22d\",\"salt\":\"19d38908eeff4f58b2ddda2c6d86ca25\"}', '0', 1, NULL, '2023-08-28 22:30:54'),
(23, 'global/gateway/paytm.png', 'Paytm', 'paytm', '[\"AUD\", \"ARS\", \"BDT\", \"BRL\", \"BGN\", \"CAD\", \"CLP\", \"CNY\", \"COP\",\r\n    \"HRK\", \"CZK\", \"DKK\", \"EGP\", \"EUR\", \"GEL\", \"GHS\", \"HKD\", \"HUF\",\r\n    \"INR\", \"IDR\", \"ILS\", \"JPY\", \"KES\", \"MYR\", \"MXN\", \"MAD\", \"NPR\",\r\n    \"NZD\", \"NGN\", \"NOK\", \"PKR\", \"PEN\", \"PHP\", \"PLN\", \"RON\", \"RUB\",\r\n    \"SGD\", \"ZAR\", \"KRW\", \"LKR\", \"SEK\", \"CHF\", \"THB\", \"TRY\", \"UGX\",\r\n    \"UAH\", \"AED\", \"GBP\", \"USD\", \"VND\", \"XOF\"]', '{\"merchant_id\":\"DIY12386817555501617\",\"merchant_key\":\"bKMfNxPPf_QdZppa\",\"merchant_website\":\"DIYtestingweb\",\"channel\":\"WEB\",\"industry_type\":\"Retail\"}', '0', 1, NULL, '2023-08-30 01:47:57'),
(24, 'global/gateway/razorpay.png', 'Razorpay', 'razorpay', '[\"INR\"]', '{\"razorpay_key\":\"rzp_test_HJglWlpB9j4Uez\",\"razorpay_secret\":\"tPqyGrZbb3j2yfp9kwVg6Cve\"}', '0', 1, NULL, '2025-12-22 10:42:21'),
(25, 'global/gateway/twocheckout.png', '2Checkout', 'twocheckout', '[\"AFN\", \"ALL\", \"DZD\", \"ARS\", \"AUD\", \"AZN\", \"BSD\", \"BDT\", \"BBD\", \"BZD\", \r\n    \"BMD\", \"BOB\", \"BWP\", \"BRL\", \"GBP\", \"BND\", \"BGN\", \"CAD\", \"CLP\", \"CNY\", \r\n    \"COP\", \"CRC\", \"HRK\", \"CZK\", \"DKK\", \"DOP\", \"XCD\", \"EGP\", \"EUR\", \"FJD\", \r\n    \"GTQ\", \"HKD\", \"HNL\", \"HUF\", \"INR\", \"IDR\", \"ILS\", \"JMD\", \"JPY\", \"KZT\", \r\n    \"KES\", \"LAK\", \"MMK\", \"LBP\", \"LRD\", \"MOP\", \"MYR\", \"MVR\", \"MRO\", \"MUR\", \r\n    \"MXN\", \"MAD\", \"NPR\", \"TWD\", \"NZD\", \"NIO\", \"NOK\", \"PKR\", \"PGK\", \"PEN\", \r\n    \"PHP\", \"PLN\", \"QAR\", \"RON\", \"RUB\", \"WST\", \"SAR\", \"SCR\", \"SGD\", \"SBD\", \r\n    \"ZAR\", \"KRW\", \"LKR\", \"SEK\", \"CHF\", \"SYP\", \"THB\", \"TOP\", \"TTD\", \"TRY\", \r\n    \"UAH\", \"AED\", \"USD\", \"VUV\", \"VND\", \"XOF\", \"YER\"]', '{\"seller_id\":\"250507228545\",\"secret_word\":\"=+0CNzfvTItqp*ygwiQE\"}', '0', 1, NULL, '2023-08-30 08:13:27');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kycs`
--

CREATE TABLE `kycs` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `fields` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `is_seller_kyc` tinyint(1) NOT NULL DEFAULT '0',
  `user_type` enum('buyer','seller','both') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'both',
  `status` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kycs`
--

INSERT INTO `kycs` (`id`, `name`, `fields`, `is_seller_kyc`, `user_type`, `status`, `created_at`, `updated_at`) VALUES
(2, 'Sell Information Verification', '{\"1\":{\"name\":\"Date of Birth\",\"type\":\"date\",\"validation\":\"required\"}}', 1, 'seller', 1, '2025-03-12 14:39:12', '2025-12-20 05:51:26');

-- --------------------------------------------------------

--
-- Table structure for table `landing_contents`
--

CREATE TABLE `landing_contents` (
  `id` bigint UNSIGNED NOT NULL,
  `theme` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `photo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `locale_id` int NOT NULL,
  `locale` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'en'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `landing_contents`
--

INSERT INTO `landing_contents` (`id`, `theme`, `icon`, `title`, `description`, `photo`, `type`, `created_at`, `updated_at`, `locale_id`, `locale`) VALUES
(30, 'default', NULL, 'How do I buy a game account safely?', 'To purchase safely, verify the seller’s reputation, use secure payment methods, and check account details.', NULL, 'faq', '2022-11-16 06:50:52', '2022-11-16 06:50:52', 30, 'en'),
(31, 'default', NULL, 'Can I sell my game account?', 'Yes, list your account with detailed stats and pricing to attract buyers quickly.', NULL, 'faq', '2022-11-16 06:50:52', '2022-11-16 06:50:52', 31, 'en'),
(32, 'default', NULL, 'What happens if a transaction fails?', 'Our platform offers refunds or mediation to resolve issues between buyers and sellers.', NULL, 'faq', '2022-11-16 06:50:52', '2022-11-16 06:50:52', 32, 'en'),
(33, 'default', NULL, 'How to verify an account’s authenticity?', 'Check seller ratings, request screenshots, and use our verification tools before purchasing.', NULL, 'faq', '2022-11-16 06:50:52', '2022-11-16 06:50:52', 33, 'en'),
(34, 'default', NULL, 'Are there fees for selling accounts?', 'A small commission is charged on successful sales to maintain platform security.', NULL, 'faq', '2022-11-16 06:50:52', '2022-11-16 06:50:52', 34, 'en'),
(638, 'default', NULL, 'Account Ownership', 'You must legally own the account you are selling. Selling stolen or unauthorized accounts is strictly prohibited and will result in a permanent ban.', NULL, 'what-i-can-do', '2025-07-09 09:05:42', '2025-07-09 09:05:42', 638, 'en'),
(639, 'default', NULL, 'Accurate Listings', 'All account details, including levels, items, and stats, must be accurate. Misleading information may lead to listing removal and account suspension.', NULL, 'what-i-can-do', '2025-07-09 09:06:26', '2025-07-09 09:06:26', 639, 'en'),
(640, 'default', NULL, 'Secure Transactions', 'Use only the platform’s secure payment methods. Direct or external payments bypassing the system are not allowed to ensure buyer and seller safety.', NULL, 'what-i-can-do', '2025-07-09 09:06:39', '2025-07-09 09:06:39', 640, 'en'),
(641, 'default', NULL, 'No Account Sharing', 'Sharing account login details with buyers before a sale is finalized is forbidden to prevent scams and unauthorized access.', NULL, 'what-i-can-do', '2025-07-09 09:06:58', '2025-07-09 09:06:58', 641, 'en'),
(642, 'default', NULL, 'Respectful Communication', 'Maintain respectful and professional communication with buyers and sellers. Harassment or abusive behavior will result in account penalties.', NULL, 'what-i-can-do', '2025-07-09 09:07:06', '2025-07-09 09:07:06', 642, 'en'),
(658, 'default', 'global/images/FtYBjVAPdvMNGA3WsH16.svg', 'Subscription Wise Pricing', 'We prioritize your security with advanced encryption to safeguard your information and transactions.', NULL, 'features', '2025-07-14 09:22:24', '2025-07-14 11:44:07', 658, 'en'),
(659, 'default', 'global/images/UJu8ZnuCEKz1toaF4sK5.svg', 'Buyer & Seller Connection', 'Our platform securely connects buyers and sellers, protecting your information and transactions.', NULL, 'features', '2025-07-14 09:25:16', '2025-07-14 11:44:25', 659, 'en'),
(660, 'default', 'global/images/0VDNcy7NpONc39EyhW0G.svg', 'Instant & Auto Delivery', 'Engage in secure, direct communication with our Buyer & Seller Chat, safeguarding your information.', NULL, 'features', '2025-07-14 09:25:33', '2025-07-14 11:44:34', 660, 'en'),
(661, 'default', 'global/images/FK6dWq0zcID0ggpn6Nn0.svg', 'Committed with Millions', 'Enjoy fast, secure instant & auto delivery with robust protection for your information and transactions.', NULL, 'features', '2025-07-14 09:25:50', '2025-07-14 11:44:43', 661, 'en'),
(670, 'default', 'global/images/HvE3Pvn1uXxxG05lkV4o.svg', '17+', 'Awards Rewarded', NULL, 'about-stats', '2025-08-06 11:56:14', '2025-08-06 12:12:33', 662, 'en'),
(672, 'default', 'global/images/kSz8bRgRSv1zHg3EWlJD.svg', '20K', 'Games and Item', NULL, 'about-stats', '2025-08-06 12:12:52', '2025-08-06 12:12:52', 672, 'en'),
(673, 'default', 'global/images/YuuF8NSvfauhilP3SlFE.svg', '183K', 'Happy Client', NULL, 'about-stats', '2025-08-06 12:13:02', '2025-08-06 12:13:02', 673, 'en'),
(674, 'default', 'global/images/wdNpm1FKUKzL3LxZ6MmG.svg', '200K', 'Users', NULL, 'about-stats', '2025-08-06 12:13:14', '2025-08-06 12:13:14', 674, 'en');

-- --------------------------------------------------------

--
-- Table structure for table `landing_pages`
--

CREATE TABLE `landing_pages` (
  `id` bigint UNSIGNED NOT NULL,
  `theme` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `short` int DEFAULT NULL,
  `locale` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'en'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `landing_pages`
--

INSERT INTO `landing_pages` (`id`, `theme`, `name`, `code`, `data`, `status`, `created_at`, `updated_at`, `short`, `locale`) VALUES
(244, 'default', 'Hero Section', 'hero', '{\"hero_title\":\"Get the Account You Need. [[color_text=Sell the One You Don\\u2019t ]]\",\"hero_button_level\":\"Get Started\",\"hero_button_url\":\"\\/register\",\"hero_button_target\":\"_blank\",\"left_info_card_title\":\"500\",\"left_info_card_description\":\"All User\",\"right_info_card_title\":\"200\",\"right_info_card_description\":\"Positive Review\",\"background_image\":\"global\\/images\\/Yu5G1RUzinHqSdGpy0tx.png\",\"right_image\":\"global\\/images\\/qJLPL3wBjozIsby2PseJ.png\",\"left_info_card_img\":\"global\\/images\\/zb5O4h3cCkeeJ3EsGpx7.png\",\"right_info_card_img\":\"global\\/images\\/RSEbvgjv2aHdNLGfxu9F.png\",\"hero_description\":\"Our secure marketplace makes it easy to turn your digital assets into real income \\u2014 all from the comfort of your own space.\",\"all_users_count\":\"500+\",\"all_users_text\":\"Users\",\"positive_review_count\":\"200+\",\"positive_review_text\":\"Positive Review\",\"hero_avatar_1\":\"global\\/images\\/1tsA7a6RAlVrEfL96BeR.png\",\"hero_avatar_2\":\"global\\/images\\/x4viZ9ZUzcIH31X3hjG9.png\",\"hero_avatar_3\":\"global\\/images\\/5jHzftgb6HK3htxkJLpB.png\",\"hero_avatar_4\":\"global\\/images\\/kL9Wn2lyZZdVJmmjJbUa.png\",\"hero_user_1\":\"global\\/images\\/MfwD4SkOMJ07siD7HKwj.png\",\"hero_user_2\":\"global\\/images\\/w5qi97H5TiQJVnOqYm1q.png\",\"hero_user_3\":\"global\\/images\\/4geRU4GWBRpgDGlYa6VS.png\",\"positive_review_icon\":\"global\\/images\\/Qa6R3WoZGi8xcMYE5zEw.svg\",\"hero_avatar\":\"global\\/images\\/2N8jpjTw5jN4goisjeyz.png\",\"hero_user\":\"global\\/images\\/onjQwUxPx14AZzZfeDlS.png\"}', 1, '2022-10-21 19:54:01', '2025-12-24 09:34:23', 1, 'en'),
(245, 'default', 'Footer Section\r\n', 'footer', '{\"widget_left_title\":\"DIgiBank\",\"widget_left_description\":\"Gamkon In publishing and graphic design, Lorem ipsum is a placeholder text commonly used.\",\"widget_title_1\":\"Base Navigation\",\"widget_title_2\":\"Important Links\",\"widget_title_3\":\"Need Help?\",\"contact_address\":\"1234 Elm Street, Suite 101, Springfield, Illinois 62701, United States of America\",\"contact_email_address\":\"info@gamkon.com\",\"contact_phone_title\":\"Call Us\",\"contact_phone_number\":\"(510) 652-7401\",\"copyright_text\":\"Gamkon  \\u00a9 2025. All rights reserved.\",\"footer_logo\":\"global\\/images\\/b0W5rMWW0mi4gzvjBPMG.png\",\"contact_telegram_title\":\"Telegram\",\"contact_telegram_link\":\"https:\\/\\/telegram.com\",\"left_img\":\"global\\/images\\/uqIsjo1ZUKiOVGrtlkg9.png\",\"footer_widget_1_title\":\"Site Items\",\"footer_widget_2_title\":\"Company\",\"footer_widget_3_title\":\"Useful Links\",\"about_us\":\"A Legacy of Excellence in Game Solutions. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages\"}', 1, '2022-10-21 19:54:48', '2025-12-24 09:34:23', 11, 'en'),
(246, 'default', 'Flash Sale', 'flash_sell', '{\"title\":\"Flash Sale\",\"flash_sell_date\":\"2025-04-04\",\"left_img\":\"global\\/images\\/lCAAj5oo2y4uRI78eI5h.png\"}', 1, '2024-09-24 06:00:00', '2025-08-14 06:36:16', 2, 'en'),
(247, 'default', 'Blog', 'blog', '{\"title\":\"Recent Articles\",\"blog_title_small\":\"Blog Title\",\"blog_title_big\":\"Blog Title\",\"blog_title\":\"Blog Title\"}', 1, '2025-03-07 13:58:35', '2025-12-24 09:34:23', 9, 'en'),
(248, 'default', 'Trending Category', 'trending-category', '{\"title\":\"Trending Category\"}', 1, '2025-03-07 13:58:35', '2025-12-24 09:34:23', 5, 'en'),
(249, 'default', 'Popular Seller', 'popular-seller', '{\"title\":\"Popular Sellers\"}', 1, '2025-03-07 13:58:35', '2025-12-24 09:34:23', 6, 'en'),
(250, 'default', 'Trending Items', 'trending-items', '{\"title\":\"Best Selling Products\"}', 1, '2025-03-07 13:58:35', '2025-12-24 09:34:23', 3, 'en'),
(258, 'default', 'FAQ Section\r\n', 'faq', '{\"title\":\"Frequently Asked Questions\",\"left_img\":\"global\\/images\\/W1EKTyw6tbulqIDP03Sv.png\",\"description\":\"Quick answers to common queries, ensuring a seamless trading experience. Your questions.\"}', 0, '2022-10-21 19:54:48', '2025-08-24 11:47:01', 8, 'en'),
(259, 'default', 'About State Section', 'about-stats', '{\"hero_title\":\"Easy, Secure and Best Way to Earn Money From Your Own Place\",\"hero_button_icon\":\"icon-arrow-right-2\",\"hero_button_level\":\"Get Started\",\"hero_button_url\":\"\\/register\",\"hero_button_target\":\"_blank\",\"hero_right_img\":\"global\\/images\\/Yo8mId9DAXgErmwPnGPI.png\",\"sub_title\":\"Build Your Creativity\",\"left_smallest_img\":\"global\\/images\\/EGzxpp7A9v987J7GHC5m.png\",\"left_small_img\":\"global\\/images\\/8fDG7FcerE3EcuOmXCBS.png\",\"middle_img\":\"global\\/images\\/78mWkQTWZBacdsM5K5JF.png\",\"right_small_img\":\"global\\/images\\/uFG1axpA1TSpaoqSvX6n.png\",\"right_smallest_img\":\"global\\/images\\/ulWACLLabKcyjEpJar19.png\",\"title\":\"10 years of Item Selling\",\"flash_sell_date\":\"2025-03-12\",\"hero_second_button_level\":\"Explore Games\",\"hero_second_button_url\":\"\\/categories\",\"hero_second_button_target\":\"_blank\",\"description\":\"\",\"background_image\":\"global\\/images\\/uuph1uTcphmO9B4EpI3V.png\",\"animated_icon_left_1\":\"global\\/images\\/L0plJ0RQJs0lblQjAXGj.png\",\"animated_icon_left_2\":\"global\\/images\\/0uAyFkjmH91SMyYHWgqj.png\",\"animated_icon_left_3\":\"global\\/images\\/5RnH25hwsYRKsj8Ks9a0.png\",\"animated_icon_right_1\":\"global\\/images\\/OjhfwQKpLD1aQ1GKfEEW.png\",\"animated_icon_right_2\":\"global\\/images\\/ksKPK5byRZCvgae7IOau.png\",\"animated_icon_right_3\":\"global\\/images\\/i81dzlF9hmwENnNaHFjg.png\"}', 1, '2022-10-21 19:54:01', '2025-08-14 06:36:16', 9, 'en'),
(260, 'default', 'CTA Banner Section\r\n', 'cta-banner', '{\"widget_left_title\":\"DIgiBank\",\"widget_left_description\":\"Gamkon In publishing and graphic design, Lorem ipsum is a placeholder text commonly used.\",\"widget_title_1\":\"Base Navigation\",\"widget_title_2\":\"Important Links\",\"widget_title_3\":\"Need Help?\",\"contact_address\":\"Tongi, Dhaka, Bangladesh\",\"contact_email_address\":\"info@gamkon.com\",\"contact_phone_title\":\"Call Us\",\"contact_phone_number\":\"(510) 652-7401\",\"copyright_text\":\"Gamkon  \\u00a9 2025. All rights reserved.\",\"footer_logo\":\"global\\/images\\/b0W5rMWW0mi4gzvjBPMG.png\",\"contact_telegram_title\":\"Telegram\",\"contact_telegram_link\":\"https:\\/\\/telegram.com\",\"left_img\":\"global\\/images\\/uqIsjo1ZUKiOVGrtlkg9.png\",\"hero_title\":\"To sell Your Account [[color_text= Please Join Our ]] Platform\",\"hero_button_level\":\"Join Now\",\"hero_button_url\":\"\\/register\",\"hero_button_target\":\"_blank\",\"hero_second_button_level\":\"Buy Now\",\"hero_second_button_url\":\"\\/categories\",\"hero_second_button_target\":\"_blank\",\"background_image\":\"global\\/images\\/cazgnf1yeXZ7DKzOhcR0.png\",\"title\":\"To sell Your Account [[color_text= Please Join Our ]] Platform\",\"button_level\":\"Join Now\",\"button_url\":\"\\/register\",\"button_target\":\"_self\",\"second_button_level\":\"Buy Now\",\"second_button_url\":\"\\/all-items\",\"second_button_target\":\"_self\"}', 1, '2022-10-21 19:54:48', '2025-12-24 09:34:23', 10, 'en'),
(263, 'default', 'Testimonial Section', 'testimonial', '{\"testimonial_title\":\"Customer Reviews\",\"sub_title\":\"Clients praise the crypto wallet system for its ease of use, robust security, seamless transactions, and reliable multi-currency support.\"}', 1, '2025-03-19 20:07:55', '2025-12-24 09:34:23', 8, 'en'),
(293, 'default', 'Features Section', 'features', '{\"top_small_title\":\"Features\",\"title\":\"Crafted With Useful Features\",\"description\":\"when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged.\"}', 1, '2025-03-19 20:07:55', '2025-08-14 06:36:16', 7, 'en'),
(294, 'default', 'Latest Items', 'latest-items', '{\"title\":\"Latest Listed\"}', 1, '2025-03-07 13:58:35', '2025-12-24 09:34:23', 7, 'en'),
(296, 'accxone', 'Hero Section', 'hero', '{\"hero_title\":\"Get the Account You Need. Sell the One You Don\\u2019t\",\"hero_button_level\":\"Get Started\",\"hero_button_url\":\"\\/register\",\"hero_button_target\":\"_blank\",\"left_info_card_title\":\"500\",\"left_info_card_description\":\"All User\",\"right_info_card_title\":\"200\",\"right_info_card_description\":\"Positive Review\",\"background_image\":\"global\\/images\\/SFb2OnpmXYeaUtLtez3j.png\",\"right_image\":\"global\\/images\\/qJLPL3wBjozIsby2PseJ.png\",\"left_info_card_img\":\"global\\/images\\/zb5O4h3cCkeeJ3EsGpx7.png\",\"right_info_card_img\":\"global\\/images\\/RSEbvgjv2aHdNLGfxu9F.png\",\"hero_description\":\"Our secure marketplace makes it easy to turn your digital assets into real income \\u2014 all from the comfort of your own space.\",\"all_users_count\":\"500+\",\"all_users_text\":\"Users\",\"positive_review_count\":\"200+\",\"positive_review_text\":\"Positive Review\",\"hero_avatar_1\":\"global\\/images\\/1tsA7a6RAlVrEfL96BeR.png\",\"hero_avatar_2\":\"global\\/images\\/x4viZ9ZUzcIH31X3hjG9.png\",\"hero_avatar_3\":\"global\\/images\\/5jHzftgb6HK3htxkJLpB.png\",\"hero_avatar_4\":\"global\\/images\\/kL9Wn2lyZZdVJmmjJbUa.png\",\"hero_user_1\":\"global\\/images\\/MfwD4SkOMJ07siD7HKwj.png\",\"hero_user_2\":\"global\\/images\\/w5qi97H5TiQJVnOqYm1q.png\",\"hero_user_3\":\"global\\/images\\/4geRU4GWBRpgDGlYa6VS.png\",\"positive_review_icon\":\"global\\/images\\/Qa6R3WoZGi8xcMYE5zEw.svg\",\"hero_avatar\":\"global\\/images\\/X3X5bQv10ZlAXEGsg1Mh.png\",\"hero_user\":\"global\\/images\\/QpazEPARSJyTKawktFoa.png\"}', 1, '2022-10-21 19:54:01', '2025-12-24 09:34:23', 1, 'en'),
(297, 'accxone', 'Best Selling Category', 'best-selling-category', '{\"title\":\"Best Selling Category\",\"category_id\":\"[\\\"16\\\"]\"}', 1, '2025-03-07 13:58:35', '2025-12-24 09:34:23', 2, 'en'),
(298, 'accxone', 'Trending Items', 'trending-items', '{\"title\":\"Trending Products\",\"category_id\":\"[\\\"21\\\",\\\"17\\\",\\\"16\\\",\\\"38\\\"]\"}', 1, '2025-03-07 13:58:35', '2025-12-24 09:34:23', 3, 'en'),
(299, 'accxone', 'Browsing History\r\n', 'browsing-history', '{\"title\":\"Browsing History\"}', 1, '2025-03-07 13:58:35', '2025-12-24 09:34:23', 4, 'en'),
(300, 'accxone', 'Trending Category', 'trending-category', '{\"title\":\"Trending Category\",\"category_id\":\"[\\\"21\\\",\\\"38\\\"]\"}', 1, '2025-03-07 13:58:35', '2025-12-24 09:34:23', 5, 'en'),
(301, 'accxone', 'Latest Items', 'latest-items', '{\"title\":\"New Listing\"}', 1, '2025-03-07 13:58:35', '2025-12-24 09:34:23', 7, 'en'),
(302, 'accxone', 'Testimonial Section', 'testimonial', '{\"testimonial_title\":\"Customer Reviews\",\"sub_title\":\"Clients praise the crypto wallet system for its ease of use, robust security, seamless transactions, and reliable multi-currency support.\"}', 1, '2025-03-19 20:07:55', '2025-12-24 09:34:23', 8, 'en'),
(303, 'accxone', 'Blog', 'blog', '{\"title\":\"Recent Articles\",\"blog_title_small\":\"Blog Title\",\"blog_title_big\":\"Blog Title\",\"blog_title\":\"Blog Title\"}', 1, '2025-03-07 13:58:35', '2025-12-24 09:34:23', 9, 'en'),
(304, 'accxone', 'CTA Banner Section\r\n', 'cta-banner', '{\"widget_left_title\":\"DIgiBank\",\"widget_left_description\":\"Gamkon In publishing and graphic design, Lorem ipsum is a placeholder text commonly used.\",\"widget_title_1\":\"Base Navigation\",\"widget_title_2\":\"Important Links\",\"widget_title_3\":\"Need Help?\",\"contact_address\":\"Tongi, Dhaka, Bangladesh\",\"contact_email_address\":\"info@gamkon.com\",\"contact_phone_title\":\"Call Us\",\"contact_phone_number\":\"(510) 652-7401\",\"copyright_text\":\"Gamkon  \\u00a9 2025. All rights reserved.\",\"footer_logo\":\"global\\/images\\/b0W5rMWW0mi4gzvjBPMG.png\",\"contact_telegram_title\":\"Telegram\",\"contact_telegram_link\":\"https:\\/\\/telegram.com\",\"left_img\":\"global\\/images\\/uqIsjo1ZUKiOVGrtlkg9.png\",\"hero_title\":\"To sell Your Account [[color_text= Please Join Our ]] Platform\",\"hero_button_level\":\"Join Now\",\"hero_button_url\":\"\\/register\",\"hero_button_target\":\"_blank\",\"hero_second_button_level\":\"Buy Now\",\"hero_second_button_url\":\"\\/categories\",\"hero_second_button_target\":\"_blank\",\"background_image\":\"global\\/images\\/zdSPn3b9kkKWpB5tVFex.png\",\"title\":\"To sell Your Account [[color_text= Please Join Our ]] Platform\",\"button_level\":\"Join Now\",\"button_url\":\"\\/register\",\"button_target\":\"_self\",\"second_button_level\":\"Buy Now\",\"second_button_url\":\"\\/all-items\",\"second_button_target\":\"_self\"}', 1, '2022-10-21 19:54:48', '2025-12-24 09:34:23', 10, 'en'),
(305, 'accxone', 'Footer Section\r\n', 'footer', '{\"widget_left_title\":\"DIgiBank\",\"widget_left_description\":\"Gamkon In publishing and graphic design, Lorem ipsum is a placeholder text commonly used.\",\"widget_title_1\":\"Base Navigation\",\"widget_title_2\":\"Important Links\",\"widget_title_3\":\"Need Help?\",\"contact_address\":\"1234 Elm Street, Suite 101, Springfield, Illinois 62701, United States of America\",\"contact_email_address\":\"info@gamkon.com\",\"contact_phone_title\":\"Call Us\",\"contact_phone_number\":\"(510) 652-7401\",\"copyright_text\":\"Gamkon  \\u00a9 2025. All rights reserved.\",\"footer_logo\":\"global\\/images\\/b0W5rMWW0mi4gzvjBPMG.png\",\"contact_telegram_title\":\"Telegram\",\"contact_telegram_link\":\"https:\\/\\/telegram.com\",\"left_img\":\"global\\/images\\/aviOP2Wl6yAws9uzxv9F.png\",\"footer_widget_1_title\":\"Site Items\",\"footer_widget_2_title\":\"Company\",\"footer_widget_3_title\":\"Useful Links\",\"about_us\":\"A Legacy of Excellence in Game Solutions. It was popularised in the 1960s with the release of Letraset sheets containing passages\"}', 1, '2022-10-21 19:54:48', '2025-12-24 09:34:23', 11, 'en'),
(306, 'accxone', 'Popular Seller', 'popular-seller', '{\"title\":\"Popular Sellers\"}', 1, '2025-03-07 13:58:35', '2025-12-24 09:34:23', 6, 'en');

-- --------------------------------------------------------

--
-- Table structure for table `languages`
--

CREATE TABLE `languages` (
  `id` bigint UNSIGNED NOT NULL,
  `flag` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `locale` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_rtl` tinyint(1) NOT NULL DEFAULT '0',
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `languages`
--

INSERT INTO `languages` (`id`, `flag`, `name`, `locale`, `is_rtl`, `is_default`, `status`, `created_at`, `updated_at`) VALUES
(1, NULL, 'English', 'en', 0, 1, 1, NULL, '2025-03-25 06:37:31');

-- --------------------------------------------------------

--
-- Table structure for table `level_referrals`
--

CREATE TABLE `level_referrals` (
  `id` bigint UNSIGNED NOT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `the_order` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `bounty` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `listings`
--

CREATE TABLE `listings` (
  `id` bigint UNSIGNED NOT NULL,
  `seller_id` bigint UNSIGNED NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `subcategory_id` int DEFAULT NULL,
  `product_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `views` int DEFAULT '0',
  `discount_type` enum('percentage','amount','none') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'none',
  `discount_value` decimal(10,2) DEFAULT '0.00',
  `quantity` int NOT NULL,
  `thumbnail` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `delivery_method` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `delivery_speed` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'draft',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delivery_speed_unit` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'day, min, hrs, sec etc',
  `is_flash` tinyint DEFAULT '0',
  `sold_count` int NOT NULL DEFAULT '0',
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT '0',
  `is_approved` tinyint NOT NULL DEFAULT '1',
  `is_trending` tinyint NOT NULL DEFAULT '0',
  `avg_rating` float(3,2) NOT NULL DEFAULT '0.00',
  `custom_fields` json DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `listing_analysis`
--

CREATE TABLE `listing_analysis` (
  `id` int NOT NULL,
  `listing_id` int NOT NULL,
  `event_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `listing_galleries`
--

CREATE TABLE `listing_galleries` (
  `id` int NOT NULL,
  `listing_id` int DEFAULT NULL,
  `image_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `listing_reviews`
--

CREATE TABLE `listing_reviews` (
  `id` bigint UNSIGNED NOT NULL,
  `listing_id` bigint UNSIGNED NOT NULL,
  `seller_id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED DEFAULT NULL,
  `parent_id` int DEFAULT NULL,
  `rating` tinyint UNSIGNED NOT NULL COMMENT '1-5 star rating',
  `review` text,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `flag_reason` varchar(255) DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `admin_notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `buyer_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `login_activities`
--

CREATE TABLE `login_activities` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int DEFAULT NULL,
  `ip` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `agent` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` bigint UNSIGNED NOT NULL,
  `model` enum('user','admin') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `user_id` bigint UNSIGNED NOT NULL,
  `ticket_id` bigint UNSIGNED NOT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attachments` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `message_attachments`
--

CREATE TABLE `message_attachments` (
  `Message_id` int DEFAULT NULL,
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\Admin', 11);

-- --------------------------------------------------------

--
-- Table structure for table `navigations`
--

CREATE TABLE `navigations` (
  `id` bigint UNSIGNED NOT NULL,
  `page_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `footer_position` int DEFAULT NULL,
  `header_position` int DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `translate` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `navigations`
--

INSERT INTO `navigations` (`id`, `page_id`, `name`, `url`, `type`, `footer_position`, `header_position`, `status`, `created_at`, `updated_at`, `translate`) VALUES
(13, 361, 'FAQ', 'faq', '[\"footer-widget-2\"]', 6, NULL, 1, '2022-10-27 09:38:56', '2025-08-24 11:50:43', NULL),
(18, 10, 'Account Login', '/login', '[\"footer\"]', 2, NULL, 1, '2022-11-16 18:01:03', '2023-07-31 09:14:53', NULL),
(32, NULL, 'All Sellers', 'all-sellers/', '[\"footer-widget-1\"]', 5, NULL, 1, '2025-03-03 04:28:45', '2025-08-27 08:07:52', NULL),
(34, 314, 'About', 'about-us', '[\"footer-widget-2\"]', 7, NULL, 1, '2025-03-03 04:28:45', '2025-08-24 11:48:26', NULL),
(36, 317, 'Privacy Policy', 'privacy-policy', '[\"footer-widget-bottom\",\"footer-widget-2\"]', 9, NULL, 1, '2025-03-03 04:28:45', '2025-08-24 11:48:26', NULL),
(43, NULL, 'Items', '/all-items', '[\"footer-widget-1\",\"header\"]', 3, 2, 1, '2025-07-14 06:40:07', '2025-08-24 11:47:59', NULL),
(46, 323, 'Seller Rules', 'what-i-can-do', '[\"footer-widget-3\"]', 12, NULL, 1, '2025-07-26 03:46:30', '2025-08-24 11:48:26', NULL),
(47, NULL, 'Best Rated', 'all-items?sort=best-rated', '[\"footer-widget-3\"]', 11, NULL, 1, '2025-07-26 03:47:56', '2025-08-24 11:48:26', NULL),
(48, 322, 'Seller Subscription', 'seller-subscription', '[\"footer-widget-3\",\"header\"]', 13, 4, 1, '2025-07-26 03:48:09', '2025-08-24 11:47:59', NULL),
(52, 316, 'Contact', 'contact', '[\"header\",\"footer-widget-2\"]', 8, 5, 1, '2022-10-24 08:02:26', '2025-08-24 11:48:26', NULL),
(53, 4, 'FAQ', 'faq', '[\"footer\"]', 8, NULL, 1, '2022-10-27 09:38:56', '2023-07-31 09:13:20', NULL),
(54, NULL, 'Home', '/', '[\"header\"]', NULL, 1, 1, '2022-10-28 02:34:49', '2025-07-10 04:36:27', '{\"en\":\"Home\",\"ar\":\"\\u0628\\u064a\\u062a\"}'),
(55, NULL, 'Categories', '/categories', '[\"header\",\"footer-widget-1\"]', 4, 3, 1, '2022-11-16 20:35:57', '2025-08-24 11:47:59', '{\"ar\":\"\\u0641\\u0626\\u0629\"}'),
(57, 318, 'Terms and Conditions', 'terms-and-conditions', '[\"footer-widget-2\",\"footer-widget-bottom\"]', 10, NULL, 1, '2022-11-16 18:03:30', '2025-08-24 11:48:26', NULL),
(67, NULL, 'New Items', '/all-items?sort=newest', '[\"footer-widget-3\"]', 2, NULL, 1, '2025-08-23 12:05:42', '2025-08-24 11:47:59', NULL),
(68, 315, 'Recent Articles', 'blog', '[\"footer-widget-1\"]', 1, NULL, 1, '2025-08-24 11:09:50', '2025-08-28 12:28:33', NULL),
(69, 376, 'Refund Policy', '/page/refund-policy', '[\"footer-widget-bottom\"]', 14, NULL, 1, '2025-12-10 05:20:26', '2025-12-10 05:20:51', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint UNSIGNED NOT NULL,
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `for` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notice` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `action_url` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `read` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int NOT NULL,
  `order_number` int NOT NULL,
  `buyer_id` int DEFAULT NULL,
  `seller_id` int DEFAULT NULL,
  `listing_id` int DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `plan_id` int DEFAULT NULL,
  `is_topup` tinyint NOT NULL DEFAULT '0',
  `quantity` int NOT NULL,
  `org_unit_price` float(10,2) NOT NULL COMMENT 'original unit price before discount',
  `unit_price` float(10,2) NOT NULL,
  `total_price` decimal(10,2) NOT NULL COMMENT 'after discount',
  `status` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'pending',
  `payment_status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'pending',
  `order_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `delivery_method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `delivery_speed` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `delivery_speed_unit` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `gateway_id` int DEFAULT NULL,
  `transaction_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `coupon_id` int DEFAULT NULL,
  `discount_amount` decimal(5,2) DEFAULT '0.00',
  `custom_fields` json DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

CREATE TABLE `pages` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `theme` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('static','dynamic') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'dynamic',
  `status` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `locale` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'en',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pages`
--

INSERT INTO `pages` (`id`, `title`, `code`, `theme`, `data`, `type`, `status`, `created_at`, `updated_at`, `locale`, `url`) VALUES
(287, 'Blog ', 'blog', NULL, '{\"title\":\"All Blogs\",\"title_small\":\"Blog Title Smallss\",\"title_big\":\"Our Latest News\",\"sidebar_widget_title\":\"Recent Posts\",\"sidebar_widget_title_2\":\"Recent Blogss\",\"meta_keywords\":\"All Blogs\",\"meta_description\":\"All Blogs\"}', 'static', 1, NULL, '2025-08-28 11:36:12', 'en', 'blog'),
(314, 'About Us', 'about', 'default', '{\"title_small\":\"About Us\",\"left_img\":\"global\\/images\\/lD7phpN3sVBQ1dq7XsJN.png\",\"content\":\"<p>Dear visitor<span style=\\\"font-weight:normal;\\\">,<\\/span><\\/p>\\r\\n\\r\\n<p><span style=\\\"font-weight:normal;\\\">Welcome to Gamkon (<i>http:\\/\\/gamkon.tdevs.co\\/<\\/i>). It looks like you are interested to know more about Gamkon. We will be happier to share about us, our Digital Product, goals, and feature plan with you.<\\/span><\\/p>\\r\\n\\r\\n\\r\\n\\r\\n<p><span style=\\\"font-weight:normal;\\\">We are Gamkon revolutionizing the way people shop for their favorite products. We are a one-stop shop for all your needs, and we offer the freshest and finest goods at the best prices. Founded in 2025, our mission is to deliver only the highest quality products to our customers with a focus on sustainability and fair trade practices.<\\/span><\\/p>\\r\\n\\r\\n<p><span style=\\\"font-weight:normal;\\\">We firmly believe in the importance of maintaining a close relationship with our customers, which is why we go out of our way to make sure that each and every one of your purchases is up to your satisfaction. We pride ourselves in offering the most comprehensive selection of organic, handmade and eCommerce products, and we guarantee that each of these products is of the highest quality.<\\/span><\\/p>\\r\\n\\r\\n<p><span style=\\\"font-weight:normal;\\\">Our mission is to provide you with the highest quality products possible, while maintaining the utmost integrity and transparency. We are dedicated to providing an enjoyable shopping experience and ensuring that our customers are always satisfied.<\\/span><\\/p>\\r\\n\\r\\n<p><span style=\\\"font-weight:normal;\\\">Our commitment to customer service and satisfaction is unparalleled, and we make sure that every customer experience is positive and stress-free. We are always on the lookout for new products and suppliers in order to ensure that our customers are receiving the best possible products at the most affordable prices.<\\/span><\\/p>\\r\\n\\r\\n<p><span style=\\\"font-weight:normal;\\\">We are committed to only sourcing the freshest ingredients and producing products that are safe, healthy and delicious. Our products are made using traditional recipes and techniques, so that you can rest assured that you are getting the best quality product available.<\\/span><\\/p>\\r\\n\\r\\n<p><span style=\\\"font-weight:normal;\\\">At Gamkon, we strive to provide a safe, secure and enjoyable shopping experience for all our customers. We use the latest technology and industry-leading security measures to make sure that your personal information is kept safe and secure. In addition, we offer a range of payment options to make the purchase process as convenient and secure as possible.<\\/span><\\/p>\\r\\n\\r\\n<p><span style=\\\"font-weight:normal;\\\">We are passionate about providing our customers with the highest level of customer service and satisfaction. If you ever have questions or concerns, please don\'t hesitate to <a href=\\\"http:\\/\\/gamkon.tdevs.co\\/contact\\\">Contact Us<\\/a> or use our live chat feature on the website. We are always available to help and guide you through the purchase process.<br>\\r\\nWe take great pleasure in providing our customers with quality products and an unparalleled shopping experience.<\\/span><\\/p>\\r\\n\\r\\n\\r\\n\\r\\n<p><span style=\\\"font-weight:normal;\\\">Thank you for visiting Gamkon and giving us the opportunity to be your go-to source for all your product needs. We look forward to being your trusted source for the freshest and finest products available.<\\/span><\\/p>\\r\\n\\r\\n<p><span style=\\\"font-weight:normal;\\\">This About Us page has been generated by Newisty using <a href=\\\"https:\\/\\/newisty.com\\/about-us-page-generator\\\">Free About Us Page Generator Tool For Any Website<\\/a> tool\\r\\n<\\/span><\\/p>\",\"about_us_button_icon\":\"icon-send-1\",\"about_us_button_level\":\"Register With Us\",\"about_us_button_url\":\"\\/register\",\"about_us_button_target\":\"_self\",\"title\":\"About Us\",\"meta_keywords\":\"About Us\",\"meta_description\":\"About Us\",\"section_id\":\"[\\\"292\\\"]\",\"left_top_text\":\"100% Safe and Secure\",\"left_bottom_text\":\"Since 2015\",\"right_img\":\"global\\/images\\/GV3JHFgxttSagHODRaPU.png\",\"total_Seller\":\"650K\",\"total_seller_description\":\"Scrambled it to make a type specimen book. It has only five centuries\",\"years_of_Selling\":\"10\",\"number_of_awards\":\"17+\",\"number_of_games_and_item\":\"20K+\",\"number_of_happy_client\":\"183K\",\"number_of_users\":\"200K\",\"bottom_img\":\"global\\/images\\/ldBZZAVi98tBaUHHsga5.png\",\"right_top_img\":\"global\\/images\\/tnlGSrLLYhBpNopg88Uo.png\",\"right_middle_img\":\"global\\/images\\/W2G8gmbx9S0KBelCuyL6.png\",\"right_bottom_img\":\"global\\/images\\/MTy741bRdklJvp5gVVtS.png\",\"left_title\":\"A Legacy of Excellence in Game Solutions\",\"left_description\":\"when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions  when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions\",\"right_image_level\":\"50+\",\"right_image_title\":\"Seller\"}', 'static', 1, NULL, '2025-12-09 08:54:12', 'en', 'about-us'),
(315, 'Blog ', 'blog', 'default', '{\"title\":\"Explore Articles\",\"title_small\":\"Blog Title Smallss\",\"title_big\":\"Our Latest News\",\"sidebar_widget_title\":\"Recent Posts\",\"sidebar_widget_title_2\":\"Recent Blogss\",\"meta_keywords\":\"All Blogs\",\"meta_description\":\"All Blogs\"}', 'static', 1, NULL, '2025-08-28 11:36:12', 'en', 'blog'),
(316, 'Contact Us', 'contact', 'default', '{\"title\":\"Contact Us\",\"title_small\":\"Let\'s connect with us\",\"title_big\":\"In publishing and graphic design, Lorem ipsum is a placeholder text commonly used to demonstrate the visual form of a document or a typeface without relying on meaningful content.\",\"meta_keywords\":\"Contact Us\",\"meta_description\":\"Contact Us\",\"contact_one_icon\":\"fa-regular fa-envelope\",\"contact_one_title\":\"Email Address\",\"contact_one_value\":\"contact@digibank.com\",\"contact_two_icon\":\"fa-regular fa-phone\",\"contact_two_title\":\"Whatsapp\",\"contact_two_value\":\"+01503512000\",\"form_button_title\":\"Submit\",\"form_background_img\":\"global\\/images\\/20ljGA8JYuLaHgrkMvEC.png\",\"phone\":\"12354789\",\"email\":\"admin@gamkon.com\",\"location\":\"New York, USA\",\"phone_icon\":\"material-symbols:call-outline\",\"email_icon\":\"material-symbols:mail-outline\",\"location_icon\":\"mingcute:location-line\"}', 'static', 1, NULL, '2025-12-09 08:10:00', 'en', 'contact'),
(317, 'Privacy Policy', 'privacy', 'default', '{\"url\": \"privacy-policy\", \"files\": \"global/images/h0hwylrv2QFLC0bAHxQk.jpg\", \"title\": \"Privacy Policy\", \"content\": \"<h3>Privacy Policy</h3>\\r\\n               <strong>Date: <span style=\\\"color: #FF5463;\\\">22 March, 2025</span></strong>\\r\\n               <br>\\r\\n               <br>\\r\\n                <hr style=\\\"border-style: dashed;\\\">\\r\\n               <p>\\r\\n                  At <strong>Accxone</strong>, accessible from\\r\\n                  <a href=\\\"http://accxone.tdevs.co/\\\">http://accxone.tdevs.co/</a>, one of our main priorities is the\\r\\n                  privacy of our visitors. This Privacy Policy document contains types of information that is collected\\r\\n                  and recorded by <strong>Accxone</strong> and how we use it.\\r\\n               </p>\\r\\n\\r\\n               <p>\\r\\n                  If you have additional questions or require more information about our Privacy Policy, do not hesitate\\r\\n                  to&nbsp;\\r\\n                  <a href=\\\"#\\\">Contact Us</a>.\\r\\n               </p>\\r\\n\\r\\n               <p>\\r\\n                  This Privacy Policy applies only to our online activities and is valid for visitors to our website\\r\\n                  with regards to the information that they shared and/or collect in Accxone. This policy does not\\r\\n                  applicable to any information collected offline or via channels other than this website.\\r\\n               </p>\\r\\n\\r\\n               <h4>Consent</h4>\\r\\n               <hr style=\\\"border-style: dashed;\\\">\\r\\n               <p>\\r\\n                  By using our website, you hereby consent to our Privacy Policy and agree to its\\r\\n                  <a href=\\\"http://accxone.tdevs.co/terms-condition\\\">Terms &amp; Conditions</a>.\\r\\n               </p>\\r\\n\\r\\n               <h4>Information we collect</h4>\\r\\n               <p>The personal information we ask you to provide will always be clear at the moment we ask for it.</p>\\r\\n\\r\\n               <p>\\r\\n                  If you contact us directly, we may receive additional information such as your name, email, phone\\r\\n                  number, and\\r\\n                  message attachments.\\r\\n               </p>\\r\\n\\r\\n               <p>\\r\\n                  When creating an account, we may request your name, company name, address, email, and phone number.\\r\\n               </p>\\r\\n\\r\\n               <h4>How we use your information</h4>\\r\\n               <hr style=\\\"border-style: dashed;\\\">\\r\\n               <ul>\\r\\n                  <li>Provide, operate, and maintain our website</li>\\r\\n                  <li>Improve, personalize, and expand our website</li>\\r\\n                  <li>Analyze and understand how you use our website</li>\\r\\n                  <li>Develop new products and services</li>\\r\\n                  <li>Communicate for customer service</li>\\r\\n               </ul>\\r\\n\\r\\n               <h4>Log Files</h4>\\r\\n               <hr style=\\\"border-style: dashed;\\\">\\r\\n               <p>\\r\\n                  Accxone follows standard log-file procedures. The data includes IP address, browser type, ISP, date &amp;\\r\\n                  time,\\r\\n                  referring pages, and clicks.\\r\\n                  None of this is personally identifiable.\\r\\n               </p>\\r\\n\\r\\n               <h4>Cookies and Web Beacons</h4>\\r\\n               <hr style=\\\"border-style: dashed;\\\">\\r\\n               <p>\\r\\n                  We use cookies to store information like preferences and visited pages to optimize the browsing\\r\\n                  experience.\\r\\n               </p>\\r\\n\\r\\n               <h4>CCPA Privacy Rights (Do Not Sell My Personal Information)</h4>\\r\\n               <hr style=\\\"border-style: dashed;\\\">\\r\\n               <ul>\\r\\n                  <li>Request disclosure of personal data collected</li>\\r\\n                  <li>Request deletion of personal data</li>\\r\\n                  <li>Request that we do not sell your personal information</li>\\r\\n               </ul>\\r\\n               <p>If you want to exercise these rights, please <a href=\\\"#\\\">Contact Us</a>.</p>\\r\\n\\r\\n               <h4>GDPR Data Protection Rights</h4>\\r\\n               <hr style=\\\"border-style: dashed;\\\">\\r\\n               <ul>\\r\\n                  <li>The right to access</li>\\r\\n                  <li>The right to rectification</li>\\r\\n                  <li>The right to erasure</li>\\r\\n                  <li>The right to restrict processing</li>\\r\\n                  <li>The right to object to processing</li>\\r\\n                  <li>The right to data portability</li>\\r\\n               </ul>\\r\\n               <p>If you want to exercise these rights, please <a href=\\\"#\\\">Contact Us</a>.</p>\\r\\n\\r\\n               <h4>Children’s Information</h4>\\r\\n               <hr style=\\\"border-style: dashed;\\\">\\r\\n               <p>\\r\\n                  Protecting children online is important to us. Accxone does not knowingly collect personal information\\r\\n                  from\\r\\n                  children under 13.\\r\\n               </p>\\r\\n\\r\\n               <h4>Revisions to our Privacy Policy</h4>\\r\\n               <hr style=\\\"border-style: dashed;\\\">\\r\\n               <p>\\r\\n                  We may update this Privacy Policy at any time. Please review it regularly.\\r\\n               </p><p>This Privacy Policy page has been generated by Newisty using <b><a href=\\\"https://newisty.com/privacy-policy-generator\\\">Privacy Policy Generator</a></b> tool</p>\", \"meta_keywords\": \"Privacy Policy\", \"meta_description\": \"Privacy Policy\"}', 'static', 1, NULL, '2025-12-09 09:19:04', 'en', 'privacy-policy'),
(318, 'Terms and Conditions', 'terms', 'default', '{\"title\":\"Terms and Conditions\",\"content\":\"<h4>Terms and Conditions<\\/h4>\\r\\n\\r\\n<p><b>Last updated:<\\/b> 22 March, 2025<\\/p>\\r\\n\\r\\n\\r\\n<p><b>Introduction<\\/b><\\/p>\\r\\n\\r\\n<p>Welcome to <b>Gamkon<\\/b> (\\\"Company\\\", \\\"we\\\", \\\"our\\\", \\\"us\\\")!<\\/p>\\r\\n\\r\\n<p>These Terms of Service (\\\"Terms\\\", \\\"Terms of Service\\\") govern your use of our website located at <b>http:\\/\\/gamkon.tdevs.co\\/<\\/b> (together or individually \\\"Service\\\") operated by <b>Gamkon<\\/b>.<\\/p>\\r\\n\\r\\n<p>Our <a href=\\\"http:\\/\\/gamkon.tdevs.co\\/privacy-policy\\\" title=\\\"Privacy Policy\\\">Privacy Policy<\\/a> also governs your use of our Service and explains how we collect, safeguard and disclose information that results from your use of our web pages.<\\/p>\\r\\n\\r\\n<p>Your agreement with us includes these Terms and our <a href=\\\"http:\\/\\/gamkon.tdevs.co\\/privacy-policy\\\" title=\\\"Privacy Policy\\\">Privacy Policy<\\/a> (\\\"Agreements\\\"). You acknowledge that you have read and understood Agreements, and agree to be bound of them.<\\/p>\\r\\n\\r\\n<p>If you do not agree with (or cannot comply with) Agreements, then you may not use the Service, but please let us know by submitting this <a href=\\\"http:\\/\\/gamkon.tdevs.co\\/contact\\\">Contact Us<\\/a> so we can try to find a solution. These Terms apply to all visitors, users and others who wish to access or use Service.<\\/p>\\r\\n\\r\\n<p><b>Communications<\\/b><\\/p>\\r\\n\\r\\n<p>By using our Service, you agree to subscribe to newsletters, marketing or promotional materials and other information we may send. However, you may opt-out of receiving any, or all, of these communications from us by following the unsubscribe link or by submitting this <a href=\\\"http:\\/\\/gamkon.tdevs.co\\/contact\\\">Contact Us<\\/a>.<\\/p>\\r\\n\\r\\n<p><b>Contests, Sweepstakes and Promotions<\\/b><\\/p>\\r\\n\\r\\n<p>Any contests, sweepstakes or other promotions (collectively, \\\"Promotions\\\") made available through Service may be governed by rules that are separate from these Terms of Service. If you participate in any Promotions, please review the applicable rules as well as our Privacy Policy. If the rules for a Promotion conflict with these Terms of Service, Promotion rules will apply.<\\/p>\\r\\n\\r\\n<p><b>Content<\\/b><\\/p>\\r\\n\\r\\n<p>The content\\/material found on or through this Service is the property of Gamkon or used with permission. You may not distribute, redistribute, modify, transmit, use, reuse, download, reproduce, repost, copy, or use said Content\\/material, whether in whole or in part, for commercial purposes or for personal gain, without express advance written permission from us.<\\/p>\\r\\n\\r\\n<p><b>Prohibited Uses<\\/b><\\/p>\\r\\n\\r\\n<p>You may use Service only for lawful purposes and in accordance with Terms. You agree not to use Service:<\\/p>\\r\\n\\r\\n<p>0.1. In any way that violates any applicable national or international law or regulation.<\\/p>\\r\\n\\r\\n<p>0.2. For the purpose of exploiting, harming, or attempting to exploit or harm minors in any way by exposing them to inappropriate content or otherwise.<\\/p>\\r\\n\\r\\n<p>0.3. To transmit, or procure the sending of, any advertising or promotional material, including any \\\"junk mail\\\", \\\"chain letter,\\\" \\\"spam,\\\" or any other similar solicitation.<\\/p>\\r\\n\\r\\n<p>0.4. To impersonate or attempt to impersonate Company, a Company employee, another user, or any other person or entity.<\\/p>\\r\\n\\r\\n<p>0.5. In any way that infringes upon the rights of others, or in any way is illegal, threatening, fraudulent, or harmful, or in connection with any unlawful, illegal, fraudulent, or harmful purpose or activity.<\\/p>\\r\\n\\r\\n<p>0.6. To engage in any other conduct that restricts or inhibits anyone\\u2019s use or enjoyment of Service, or which, as determined by us, may harm or offend Company or users of Service or expose them to liability.<\\/p>\\r\\n\\r\\n<p>Additionally, you agree not to:<\\/p>\\r\\n\\r\\n<p>0.1. Use Service in any manner that could disable, overburden, damage, or impair Service or interfere with any other party\\u2019s use of Service, including their ability to engage in real time activities through Service.<\\/p>\\r\\n\\r\\n<p>0.2. Use any robot, spider, or other automatic devices, process, or means to access Service for any purpose, including monitoring or copying any of the material on Service.<\\/p>\\r\\n\\r\\n<p>0.3. Use any manual process to monitor or copy any of the material on Service or for any other unauthorized purpose without our prior written consent.<\\/p>\\r\\n\\r\\n<p>0.4. Use any device, software, or routine that interferes with the proper working of Service.<\\/p>\\r\\n\\r\\n<p>0.5. Introduce any viruses, trojan horses, worms, logic bombs, or other material which is malicious or technologically harmful.<\\/p>\\r\\n\\r\\n<p>0.6. Attempt to gain unauthorized access to, interfere with, damage, or disrupt any parts of Service, the server on which Service is stored, or any server, computer, or database connected to Service.<\\/p>\\r\\n\\r\\n<p>0.7. Attack Service via a denial-of-service attack or a distributed denial-of-service attack.<\\/p>\\r\\n\\r\\n<p>0.8. Take any action that may damage or falsify the Company rating.<\\/p>\\r\\n\\r\\n<p>0.9. Otherwise attempt to interfere with the proper working of Service.<\\/p>\\r\\n\\r\\n<p><b>No Use By Minors<\\/b><\\/p>\\r\\n\\r\\n<p>Service is intended only for access and use by individuals at least eighteen (18) years old. By accessing or using Service, you warrant and represent that you are at least eighteen (18) years of age and with the full authority, right, and capacity to enter into this agreement and abide by all of the terms and conditions of Terms. If you are not at least eighteen (18) years old, you are prohibited from both the access and usage of Service.<\\/p>\\r\\n\\r\\n<p><b>Accounts<\\/b><\\/p>\\r\\n\\r\\n<p>When you create an account with us, you guarantee that you are above the age of 18 and that the information you provide us is accurate, complete, and current at all times. Inaccurate, incomplete, or obsolete information may result in the immediate termination of your account on Service.<\\/p>\\r\\n\\r\\n<p>You are responsible for maintaining the confidentiality of your account and password, including but not limited to the restriction of access to your computer and\\/or account. You agree to accept responsibility for any and all activities or actions that occur under your account and\\/or password, whether your password is with our Service or a third-party service. You must notify us immediately upon becoming aware of any breach of security or unauthorized use of your account.<\\/p>\\r\\n\\r\\n<p>You may not use as a username the name of another person or entity or that is not lawfully available for use, a name or trademark that is subject to any rights of another person or entity other than you, without appropriate authorization. You may not use as a username any name that is offensive, vulgar or obscene.<\\/p>\\r\\n\\r\\n<p>We reserve the right to refuse service, terminate accounts, remove or edit content, or cancel orders at our sole discretion.<\\/p>\\r\\n\\r\\n<p><b>Intellectual Property<\\/b><\\/p>\\r\\n\\r\\n<p>Service and its original content (excluding Content provided by users), features and functionality are and will remain the exclusive property of Gamkon and its licensors. Service is protected by copyright, trademark, and other laws of and foreign countries. Our trademarks may not be used in connection with any product or service without the prior written consent of Gamkon.<\\/p>\\r\\n\\r\\n<p><b>Copyright Policy<\\/b><\\/p>\\r\\n\\r\\n<p>We respect the intellectual property rights of others. It is our policy to respond to any claim that Content posted on Service infringes on the copyright or other intellectual property rights (\\\"Infringement\\\") of any person or entity.<\\/p>\\r\\n\\r\\n<p>If you are a copyright owner or authorized on behalf of one, and you believe that the copyrighted work has been copied in a way that constitutes copyright infringement, please submit your claim via submitting this <a href=\\\"http:\\/\\/gamkon.tdevs.co\\/contact\\\">Contact Us<\\/a>, with the subject line: \\\"Copyright Infringement\\\" and include in your claim a detailed description of the alleged Infringement as detailed below, under \\\"DMCA Notice and Procedure for Copyright Infringement Claims\\\"<\\/p>\\r\\n\\r\\n<p>You may be held accountable for damages (including costs and attorneys\\u2019 fees) for misrepresentation or bad-faith claims on the infringement of any Content found on and\\/or through Service on your copyright.<\\/p>\\r\\n\\r\\n<p><b>DMCA Notice and Procedure for Copyright Infringement Claims<\\/b><\\/p>\\r\\n\\r\\n<p>You may submit a notification pursuant to the Digital Millennium Copyright Act (DMCA) by providing our Copyright Agent with the following information in writing (see 17 U.S.C 512(c)(3) for further detail):<\\/p>\\r\\n\\r\\n<p>0.1. an electronic or physical signature of the person authorized to act on behalf of the owner of the copyright\\u2019s interest;<\\/p>\\r\\n\\r\\n<p>0.2. a description of the copyrighted work that you claim has been infringed, including the URL (i.e., web page address) of the location where the copyrighted work exists or a copy of the copyrighted work;<\\/p>\\r\\n\\r\\n<p>0.3. identification of the URL or other specific location on Service where the material that you claim is infringing is located;<\\/p>\\r\\n\\r\\n<p>0.4. your address, telephone number, and email address;<\\/p>\\r\\n\\r\\n<p>0.5. a statement by you that you have a good faith belief that the disputed use is not authorized by the copyright owner, its agent, or the law;<\\/p>\\r\\n\\r\\n<p>0.6. a statement by you, made under penalty of perjury, that the above information in your notice is accurate and that you are the copyright owner or authorized to act on the copyright owner\\u2019s behalf.<\\/p>\\r\\n\\r\\n<p>You can contact our Copyright Agent via submitting this <a href=\\\"http:\\/\\/gamkon.tdevs.co\\/contact\\\">Contact Us<\\/a><\\/p>\\r\\n\\r\\n<p><b>Error Reporting and Feedback<\\/b><\\/p>\\r\\n\\r\\n<p>You may provide us either directly submitting this <a href=\\\"http:\\/\\/gamkon.tdevs.co\\/contact\\\">Contact Us<\\/a> or via third-party sites and tools with information and feedback concerning errors, suggestions for improvements, ideas, problems, complaints, and other matters related to our Service (\\\"Feedback\\\"). You acknowledge and agree that: (i) you shall not retain, acquire or assert any intellectual property right or other rights, title or interest in or to the Feedback; (ii) Company may have developed ideas similar to the Feedback; (iii) Feedback does not contain confidential information or proprietary information from you or any third party, and (iv) Company is not under any obligation of confidentiality with respect to the Feedback. In the event the transfer of the ownership to the Feedback is not possible due to applicable mandatory laws, you grant Company and its affiliates an exclusive, transferable, irrevocable, free-of-charge, sub-licensable, unlimited and perpetual right to use (including copy, modify, create derivative works, publish, distribute and commercialize) Feedback in any manner and for any purpose.<\\/p>\\r\\n\\r\\n<p><b>Links To Other Web Sites<\\/b><\\/p>\\r\\n\\r\\n<p>Our Service may contain links to third-party websites or services that are not owned or controlled by Gamkon.<\\/p>\\r\\n\\r\\n<p>Gamkon has no control over and assumes no responsibility for the content, privacy policies, or practices of any third-party websites or services. We do not warrant the offerings of any of these entities\\/individuals or their websites.<\\/p>\\r\\n\\r\\n<p><strong>13.1 Reservation of Rights<\\/strong><\\/p>\\r\\n\\r\\n<p>We reserve the right to request that you remove all links or any particular link to our Website. You approve to immediately remove all links to our Website upon request. We also reserve the right to amend these terms and conditions and its linking policy at any time. By continuously linking to our Website, you agree to be bound to and follow these linking terms and conditions.<\\/p>\\r\\n\\r\\n<p><strong>13.2 Removal of links from our website<\\/strong><\\/p>\\r\\n\\r\\n<p>If you find any link on our Website that is offensive for any reason, you are free to <a href=\\\"http:\\/\\/gamkon.tdevs.co\\/contact\\\">Contact Us<\\/a> and inform us at any moment. We will consider requests to remove links but we are not obligated to or so or to respond to you directly.<\\/p>\\r\\n\\r\\n<p>We do not ensure that the information on this website is correct, we do not warrant its completeness or accuracy; nor do we promise to ensure that the website remains available or that the material on the website is kept up to date.<\\/p>\\r\\n\\r\\n\\r\\n\\r\\n<p>YOU ACKNOWLEDGE AND AGREE THAT COMPANY SHALL NOT BE RESPONSIBLE OR LIABLE, DIRECTLY OR INDIRECTLY, FOR ANY DAMAGE OR LOSS CAUSED OR ALLEGED TO BE CAUSED BY OR IN CONNECTION WITH USE OF OR RELIANCE ON ANY SUCH CONTENT, GOODS OR SERVICES AVAILABLE ON OR THROUGH ANY SUCH THIRD-PARTY WEB SITES OR SERVICES.<\\/p>\\r\\n\\r\\n<p>WE STRONGLY ADVISE YOU TO READ THE TERMS OF SERVICE AND PRIVACY POLICIES OF ANY THIRD-PARTY WEBSITES OR SERVICES THAT YOU VISIT.<\\/p>\\r\\n\\r\\n<p><b>Disclaimer Of Warranty<\\/b><\\/p>\\r\\n\\r\\n<p>THESE SERVICES ARE PROVIDED BY COMPANY ON AN \\\"AS IS\\\" AND \\\"AS AVAILABLE\\\" BASIS. COMPANY MAKES NO REPRESENTATIONS OR WARRANTIES OF ANY KIND, EXPRESS OR IMPLIED, AS TO THE OPERATION OF THEIR SERVICES, OR THE INFORMATION, CONTENT OR MATERIALS INCLUDED THEREIN. YOU EXPRESSLY AGREE THAT YOUR USE OF THESE SERVICES, THEIR CONTENT, AND ANY SERVICES OR ITEMS OBTAINED FROM US IS AT YOUR SOLE RISK.<\\/p>\\r\\n\\r\\n<p>NEITHER COMPANY NOR ANY PERSON ASSOCIATED WITH COMPANY MAKES ANY WARRANTY OR REPRESENTATION WITH RESPECT TO THE COMPLETENESS, SECURITY, RELIABILITY, QUALITY, ACCURACY, OR AVAILABILITY OF THE SERVICES. WITHOUT LIMITING THE FOREGOING, NEITHER COMPANY NOR ANYONE ASSOCIATED WITH COMPANY REPRESENTS OR WARRANTS THAT THE SERVICES, THEIR CONTENT, OR ANY SERVICES OR ITEMS OBTAINED THROUGH THE SERVICES WILL BE ACCURATE, RELIABLE, ERROR-FREE, OR UNINTERRUPTED, THAT DEFECTS WILL BE CORRECTED, THAT THE SERVICES OR THE SERVER THAT MAKES IT AVAILABLE ARE FREE OF VIRUSES OR OTHER HARMFUL COMPONENTS OR THAT THE SERVICES OR ANY SERVICES OR ITEMS OBTAINED THROUGH THE SERVICES WILL OTHERWISE MEET YOUR NEEDS OR EXPECTATIONS.<\\/p>\\r\\n\\r\\n<p>COMPANY HEREBY DISCLAIMS ALL WARRANTIES OF ANY KIND, WHETHER EXPRESS OR IMPLIED, STATUTORY, OR OTHERWISE, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OF MERCHANTABILITY, NON-INFRINGEMENT, AND FITNESS FOR PARTICULAR PURPOSE.<\\/p>\\r\\n\\r\\n<p>THE FOREGOING DOES NOT AFFECT ANY WARRANTIES WHICH CANNOT BE EXCLUDED OR LIMITED UNDER APPLICABLE LAW.<\\/p>\\r\\n\\r\\n<p><b>Limitation Of Liability<\\/b><\\/p>\\r\\n\\r\\n<p>EXCEPT AS PROHIBITED BY LAW, YOU WILL HOLD US AND OUR OFFICERS, DIRECTORS, EMPLOYEES, AND AGENTS HARMLESS FOR ANY INDIRECT, PUNITIVE, SPECIAL, INCIDENTAL, OR CONSEQUENTIAL DAMAGE, HOWEVER IT ARISES (INCLUDING ATTORNEYS\\u2019 FEES AND ALL RELATED COSTS AND EXPENSES OF LITIGATION AND ARBITRATION, OR AT TRIAL OR ON APPEAL, IF ANY, WHETHER OR NOT LITIGATION OR ARBITRATION IS INSTITUTED), WHETHER IN AN ACTION OF CONTRACT, NEGLIGENCE, OR OTHER TORTIOUS ACTION, OR ARISING OUT OF OR IN CONNECTION WITH THIS AGREEMENT, INCLUDING WITHOUT LIMITATION ANY CLAIM FOR PERSONAL INJURY OR PROPERTY DAMAGE, ARISING FROM THIS AGREEMENT AND ANY VIOLATION BY YOU OF ANY FEDERAL, STATE, OR LOCAL LAWS, STATUTES, RULES, OR REGULATIONS, EVEN IF COMPANY HAS BEEN PREVIOUSLY ADVISED OF THE POSSIBILITY OF SUCH DAMAGE. EXCEPT AS PROHIBITED BY LAW, IF THERE IS LIABILITY FOUND ON THE PART OF THE COMPANY, IT WILL BE LIMITED TO THE AMOUNT PAID FOR THE PRODUCTS AND\\/OR SERVICES, AND UNDER NO CIRCUMSTANCES WILL THERE BE CONSEQUENTIAL OR PUNITIVE DAMAGES. SOME STATES DO NOT ALLOW THE EXCLUSION OR LIMITATION OF PUNITIVE, INCIDENTAL OR CONSEQUENTIAL DAMAGES, SO THE PRIOR LIMITATION OR EXCLUSION MAY NOT APPLY TO YOU.<\\/p>\\r\\n\\r\\n<p><b>Termination<\\/b><\\/p>\\r\\n\\r\\n<p>We may terminate or suspend your account and bar access to Service immediately, without prior notice or liability, under our sole discretion, for any reason whatsoever and without limitation, including but not limited to a breach of Terms.<\\/p>\\r\\n\\r\\n<p>If you wish to terminate your account, you may simply discontinue using Service.<\\/p>\\r\\n\\r\\n<p>All provisions of Terms which by their nature should survive termination shall survive termination, including, without limitation, ownership provisions, warranty disclaimers, indemnity and limitations of liability.<\\/p>\\r\\n\\r\\n<p><b>Governing Law<\\/b><\\/p>\\r\\n\\r\\n<p>These Terms shall be governed and construed in accordance with the laws of Bangladesh, which governing law applies to the agreement without regard to its conflict of law provisions.<\\/p>\\r\\n\\r\\n<p>Our failure to enforce any right or provision of these Terms will not be considered a waiver of those rights. If any provision of these Terms is held to be invalid or unenforceable by a court, the remaining provisions of these Terms will remain in effect. These Terms constitute the entire agreement between us regarding our Service and supersede and replace any prior agreements we might have had between us regarding Service.<\\/p>\\r\\n\\r\\n<p><b>Changes To Service<\\/b><\\/p>\\r\\n\\r\\n<p>We reserve the right to withdraw or amend our Service, and any service or material we provide via Service, in our sole discretion without notice. We will not be liable if for any reason all or any part of Service is unavailable at any time or for any period. From time to time, we may restrict access to some parts of Service, or the entire Service, to users, including registered users.<\\/p>\\r\\n\\r\\n<p><b>Amendments To Terms<\\/b><\\/p>\\r\\n\\r\\n<p>We may amend Terms at any time by posting the amended terms on this site. It is your responsibility to review these Terms periodically.<\\/p>\\r\\n\\r\\n<p>Your continued use of the Platform following the posting of revised Terms means that you accept and agree to the changes. You are expected to check this page frequently so you are aware of any changes, as they are binding on you.<\\/p>\\r\\n\\r\\n<p>By continuing to access or use our Service after any revisions become effective, you agree to be bound by the revised terms. If you do not agree to the new terms, you are no longer authorized to use Service.<\\/p>\\r\\n\\r\\n<p><b>Waiver And Severability<\\/b><\\/p>\\r\\n\\r\\n<p>No waiver by Company of any term or condition set forth in Terms shall be deemed a further or continuing waiver of such term or condition or a waiver of any other term or condition, and any failure of Company to assert a right or provision under Terms shall not constitute a waiver of such right or provision.<\\/p>\\r\\n\\r\\n<p>If any provision of Terms is held by a court or other tribunal of competent jurisdiction to be invalid, illegal or unenforceable for any reason, such provision shall be eliminated or limited to the minimum extent such that the remaining provisions of Terms will continue in full force and effect.<\\/p>\\r\\n\\r\\n<p><b>Acknowledgement<\\/b><\\/p>\\r\\n\\r\\n<p>BY USING SERVICE OR OTHER SERVICES PROVIDED BY US, YOU ACKNOWLEDGE THAT YOU HAVE READ THESE TERMS OF SERVICE AND AGREE TO BE BOUND BY THEM.<\\/p>\\r\\n\\r\\n<p><b>Contact Us<\\/b><\\/p>\\r\\n\\r\\n<p>Please send your feedback, comments, requests for technical support by submitting this <a href=\\\"http:\\/\\/gamkon.tdevs.co\\/contact\\\">Contact Us<\\/a><\\/p>\\r\\n\\r\\n<p>This Terms and Condition page has been generated by Newisty using <b><a href=\\\"https:\\/\\/newisty.com\\/terms-and-condition-generator\\\">Free Terms and Conditions Generator<\\/a><\\/b> tool<\\/p>\",\"files\":\"global\\/images\\/1gcQReqxFvALwGLLItbu.jpg\",\"meta_keywords\":\"Terms and Conditions\",\"meta_description\":\"Terms and Conditions\"}', 'static', 1, NULL, '2025-12-09 09:20:12', 'en', 'terms-and-conditions'),
(319, 'Login', 'login', 'default', '{\"title\":\"Welcome Back!\",\"right_image\":\"global\\/images\\/AB6fxmIoN6Q06fsL1OMQ.png\",\"description\":\"Access your account to browse, purchase, and manage your digital products with ease. Log in to continue where you left off.\"}', 'static', 1, NULL, '2025-08-18 08:20:55', 'en', '/login'),
(320, 'Registration', 'registration', 'default', '{\"title\":\"Create an Account\",\"bottom_text\":\"Register\",\"right_image\":\"global\\/images\\/NmSFh40ilpj1XsvuWgrF.png\",\"description\":\"Join us today! Create an account to explore, buy, and enjoy a seamless experience with our exclusive digital products. Signing up is quick and easy!\"}', 'static', 1, NULL, '2025-08-18 08:21:00', 'en', '/register'),
(321, 'Forgot Password', 'forgetpassword', 'default', '{\"title\":\"Password Reset\",\"bottom_text\":\"Reset your Password\",\"right_image\":\"global\\/images\\/CdNamAa0Sy1Dfg8piuv6.png\",\"description\":\"Enter your registered email address, and we\'ll send you a link to reset your password.\"}', 'static', 1, NULL, '2025-08-18 08:21:06', 'en', '/forgot-password'),
(322, 'Seller Subcription', 'seller-subcription', 'default', '{\"title\":\"Seller Subscription\",\"plan_choose_title\":\"Choose Your Right Plan\",\"meta_keywords\":\"Plans\",\"meta_description\":\"Plans\"}', 'static', 1, NULL, '2025-08-20 11:41:10', 'en', 'seller-subscription'),
(323, 'Seller Rules', 'seller-rules', 'default', '{\"title\":\"Seller Rules\",\"category_text\":\"Choose the type of product or service you want to list, and start reaching buyers today! Whether it\'s game items, accounts, or gift cards, we\'ve got the perfect marketplace for you.\",\"meta_keywords\":\"What I can do\",\"meta_description\":\"What I can do\",\"right_image\":\"global\\/images\\/gqSMGjCHN0dwpU0YuPpZ.png\"}', 'static', 1, '2025-03-07 19:58:35', '2025-08-23 05:56:39', 'en', 'seller-rules'),
(324, 'Payment Successful', 'payment-successful', 'default', '{\"title\":\"Payment Successful\",\"bottom_text\":\"Thank you for your purchase! We are delighted to inform you that your payment has been successfully processed. Your transaction has been completed without any issues, and we truly appreciate your trust in us.\",\"image\":\"global\\/images\\/yOk21gAofvfPhk0rqA3o.png\",\"category_text\":\"1Thank you for your purchase! We are delighted to inform you that your payment has been successfully processed. Your transaction has been completed without any issues, and we truly appreciate your trust in us.\"}', 'static', 1, '2025-03-07 19:58:35', '2025-06-30 10:19:25', 'en', 'payment-successful'),
(361, 'FAQ', 'faq', 'default', '{\"title\":\"FAQ\",\"meta_keywords\":\"All FAQ\",\"meta_description\":\"All FAQ\"}', 'static', 1, NULL, '2025-08-20 11:40:49', 'en', 'faq'),
(363, 'Blog ', 'blog', NULL, '{\"title\":\"All Blogs\",\"title_small\":\"Blog Title Smallss\",\"title_big\":\"Our Latest News\",\"sidebar_widget_title\":\"Recent Posts\",\"sidebar_widget_title_2\":\"Recent Blogss\",\"meta_keywords\":\"All Blogs\",\"meta_description\":\"All Blogs\"}', 'static', 1, NULL, '2025-08-28 11:36:12', 'en', 'blog'),
(364, 'About Us', 'about', 'accxone', '{\"title_small\":\"About Us\",\"left_img\":\"global\\/images\\/lD7phpN3sVBQ1dq7XsJN.png\",\"content\":\"<p>Dear visitor<span style=\\\"font-weight:normal;\\\">,<\\/span><\\/p>\\r\\n\\r\\n<p><span style=\\\"font-weight:normal;\\\">Welcome to Gamkon (<i>http:\\/\\/gamkon.tdevs.co\\/<\\/i>). It looks like you are interested to know more about Gamkon. We will be happier to share about us, our Digital Product, goals, and feature plan with you.<\\/span><\\/p>\\r\\n\\r\\n\\r\\n\\r\\n<p><span style=\\\"font-weight:normal;\\\">We are Gamkon revolutionizing the way people shop for their favorite products. We are a one-stop shop for all your needs, and we offer the freshest and finest goods at the best prices. Founded in 2025, our mission is to deliver only the highest quality products to our customers with a focus on sustainability and fair trade practices.<\\/span><\\/p>\\r\\n\\r\\n<p><span style=\\\"font-weight:normal;\\\">We firmly believe in the importance of maintaining a close relationship with our customers, which is why we go out of our way to make sure that each and every one of your purchases is up to your satisfaction. We pride ourselves in offering the most comprehensive selection of organic, handmade and eCommerce products, and we guarantee that each of these products is of the highest quality.<\\/span><\\/p>\\r\\n\\r\\n<p><span style=\\\"font-weight:normal;\\\">Our mission is to provide you with the highest quality products possible, while maintaining the utmost integrity and transparency. We are dedicated to providing an enjoyable shopping experience and ensuring that our customers are always satisfied.<\\/span><\\/p>\\r\\n\\r\\n<p><span style=\\\"font-weight:normal;\\\">Our commitment to customer service and satisfaction is unparalleled, and we make sure that every customer experience is positive and stress-free. We are always on the lookout for new products and suppliers in order to ensure that our customers are receiving the best possible products at the most affordable prices.<\\/span><\\/p>\\r\\n\\r\\n<p><span style=\\\"font-weight:normal;\\\">We are committed to only sourcing the freshest ingredients and producing products that are safe, healthy and delicious. Our products are made using traditional recipes and techniques, so that you can rest assured that you are getting the best quality product available.<\\/span><\\/p>\\r\\n\\r\\n<p><span style=\\\"font-weight:normal;\\\">At Gamkon, we strive to provide a safe, secure and enjoyable shopping experience for all our customers. We use the latest technology and industry-leading security measures to make sure that your personal information is kept safe and secure. In addition, we offer a range of payment options to make the purchase process as convenient and secure as possible.<\\/span><\\/p>\\r\\n\\r\\n<p><span style=\\\"font-weight:normal;\\\">We are passionate about providing our customers with the highest level of customer service and satisfaction. If you ever have questions or concerns, please don\'t hesitate to <a href=\\\"http:\\/\\/gamkon.tdevs.co\\/contact\\\">Contact Us<\\/a> or use our live chat feature on the website. We are always available to help and guide you through the purchase process.<br>\\r\\nWe take great pleasure in providing our customers with quality products and an unparalleled shopping experience.<\\/span><\\/p>\\r\\n\\r\\n\\r\\n\\r\\n<p><span style=\\\"font-weight:normal;\\\">Thank you for visiting Gamkon and giving us the opportunity to be your go-to source for all your product needs. We look forward to being your trusted source for the freshest and finest products available.<\\/span><\\/p>\\r\\n\\r\\n<p><span style=\\\"font-weight:normal;\\\">This About Us page has been generated by Newisty using <a href=\\\"https:\\/\\/newisty.com\\/about-us-page-generator\\\">Free About Us Page Generator Tool For Any Website<\\/a> tool\\r\\n<\\/span><\\/p>\",\"about_us_button_icon\":\"icon-send-1\",\"about_us_button_level\":\"Join Now\",\"about_us_button_url\":\"\\/register\",\"about_us_button_target\":\"_self\",\"title\":\"About Us\",\"meta_keywords\":\"About Us\",\"meta_description\":\"About Us\",\"section_id\":\"[\\\"292\\\"]\",\"left_top_text\":\"100% Safe and Secure\",\"left_bottom_text\":\"Since 2015\",\"right_img\":\"global\\/images\\/GV3JHFgxttSagHODRaPU.png\",\"total_Seller\":\"650K\",\"total_seller_description\":\"Scrambled it to make a type specimen book. It has only five centuries\",\"years_of_Selling\":\"10\",\"number_of_awards\":\"17+\",\"number_of_games_and_item\":\"20K+\",\"number_of_happy_client\":\"183K\",\"number_of_users\":\"200K\",\"bottom_img\":\"global\\/images\\/ldBZZAVi98tBaUHHsga5.png\",\"right_top_img\":\"global\\/images\\/80KfQzip6VtNvHPoA01J.png\",\"right_middle_img\":\"global\\/images\\/W2G8gmbx9S0KBelCuyL6.png\",\"right_bottom_img\":\"global\\/images\\/MTy741bRdklJvp5gVVtS.png\",\"left_title\":\"To sell Your Account Please Join Our Platform\",\"left_description\":\"When an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software\",\"right_image_level\":\"50+\",\"right_image_title\":\"Seller\",\"about_us_right_button_level\":\"Buy Now\",\"about_us_right_button_url\":\"all-items\",\"about_us_right_button_target\":\"_self\",\"right_background_image\":\"global\\/images\\/ALCAsMEvCsEEOih9jGJw.png\",\"right_box_img\":\"global\\/images\\/tcsTd9yUpSURIy12RBy8.png\",\"stat_1_number\":\"10K+\",\"stat_1_label\":\"Awards Rewarded\",\"stat_2_number\":\"500K+\",\"stat_2_label\":\"Games and Item\",\"stat_3_number\":\"$50M+\",\"stat_3_label\":\"Happy Client\",\"stat_4_number\":\"200K\",\"stat_4_label\":\"Users\"}', 'static', 1, NULL, '2025-12-09 08:54:12', 'en', 'about-us'),
(365, 'Blog ', 'blog', 'accxone', '{\"title\":\"Explore Articles\",\"title_small\":\"Blog Title Smallss\",\"title_big\":\"Our Latest News\",\"sidebar_widget_title\":\"Recent Posts\",\"sidebar_widget_title_2\":\"Recent Blogss\",\"meta_keywords\":\"All Blogs\",\"meta_description\":\"All Blogs\"}', 'static', 1, NULL, '2025-08-28 11:36:12', 'en', 'blog'),
(366, 'Contact Us', 'contact', 'accxone', '{\"title\":\"Contact Us\",\"title_small\":\"Let\'s connect with us\",\"title_big\":\"In publishing and graphic design, Lorem ipsum is a placeholder text commonly used to demonstrate the visual form of a document or a typeface without relying on meaningful content.\",\"meta_keywords\":\"Contact Us\",\"meta_description\":\"Contact Us\",\"contact_one_icon\":\"fa-regular fa-envelope\",\"contact_one_title\":\"Email Address\",\"contact_one_value\":\"contact@digibank.com\",\"contact_two_icon\":\"fa-regular fa-phone\",\"contact_two_title\":\"Whatsapp\",\"contact_two_value\":\"+01503512000\",\"form_button_title\":\"Submit\",\"form_background_img\":\"global\\/images\\/20ljGA8JYuLaHgrkMvEC.png\",\"phone\":\"12354789\",\"email\":\"admin@gamkon.com\",\"location\":\"New York, USA\",\"phone_icon\":\"fi fi-rr-envelope\",\"email_icon\":\"fi fi-rr-phone-rotary\",\"location_icon\":\"fi fi-rr-marker\",\"left_title\":\"Get In Touch\"}', 'static', 1, NULL, '2025-12-09 08:10:00', 'en', 'contact');
INSERT INTO `pages` (`id`, `title`, `code`, `theme`, `data`, `type`, `status`, `created_at`, `updated_at`, `locale`, `url`) VALUES
(367, 'Privacy Policy', 'privacy', 'accxone', '{\"url\":\"privacy-policy\",\"files\":\"global\\/images\\/h0hwylrv2QFLC0bAHxQk.jpg\",\"title\":\"Privacy Policy\",\"content\":\"<h3>Privacy Policy<\\/h3>\\r\\n\\r\\n<p>\\r\\n               <strong>Date: <span style=\\\"color:#FF5463;\\\">22 March, 2025<\\/span><\\/strong>\\r\\n               <br>\\r\\n               <br>\\r\\n                \\r\\n               <\\/p>\\r\\n\\r\\n<p>\\r\\n                  At <strong>Accxone<\\/strong>, accessible from\\r\\n                  <a href=\\\"http:\\/\\/accxone.tdevs.co\\/\\\">http:\\/\\/accxone.tdevs.co\\/<\\/a>, one of our main priorities is the\\r\\n                  privacy of our visitors. This Privacy Policy document contains types of information that is collected\\r\\n                  and recorded by <strong>Accxone<\\/strong> and how we use it.<\\/p>\\r\\n\\r\\n<p><br><\\/p>\\r\\n\\r\\n\\r\\n\\r\\n               <p>\\r\\n                  If you have additional questions or require more information about our Privacy Policy, do not hesitate\\r\\n                  to\\u00a0\\r\\n                  <a href=\\\"#\\\">Contact Us<\\/a>.<\\/p>\\r\\n\\r\\n<p><br><\\/p>\\r\\n\\r\\n\\r\\n\\r\\n               <p>\\r\\n                  This Privacy Policy applies only to our online activities and is valid for visitors to our website\\r\\n                  with regards to the information that they shared and\\/or collect in Accxone. This policy does not\\r\\n                  applicable to any information collected offline or via channels other than this website.\\r\\n               <\\/p>\\r\\n\\r\\n               <h4><br><\\/h4>\\r\\n\\r\\n<h4>Consent<\\/h4>\\r\\n\\r\\n\\r\\n\\r\\n<p>\\r\\n                  By using our website, you hereby consent to our Privacy Policy and agree to its\\r\\n                  <a href=\\\"http:\\/\\/accxone.tdevs.co\\/terms-condition\\\">Terms &amp; Conditions<\\/a>.<\\/p>\\r\\n\\r\\n<p><br><\\/p>\\r\\n\\r\\n\\r\\n\\r\\n               <h4>Information we collect<\\/h4>\\r\\n               <p>The personal information we ask you to provide will always be clear at the moment we ask for it.<\\/p>\\r\\n\\r\\n               <p>\\r\\n                  If you contact us directly, we may receive additional information such as your name, email, phone\\r\\n                  number, and\\r\\n                  message attachments.\\r\\n               <\\/p>\\r\\n\\r\\n               <p>\\r\\n                  When creating an account, we may request your name, company name, address, email, and phone number.<\\/p>\\r\\n\\r\\n<p><br><\\/p>\\r\\n\\r\\n\\r\\n\\r\\n               <h4>How we use your information<\\/h4>\\r\\n\\r\\n<p><br><\\/p>\\r\\n\\r\\n\\r\\n\\r\\n<ul>\\r\\n                  <li>Provide, operate, and maintain our website<\\/li>\\r\\n                  <li>Improve, personalize, and expand our website<\\/li>\\r\\n                  <li>Analyze and understand how you use our website<\\/li>\\r\\n                  <li>Develop new products and services<\\/li>\\r\\n                  <li>Communicate for customer service<\\/li>\\r\\n               <\\/ul>\\r\\n\\r\\n               <h4><br><\\/h4>\\r\\n\\r\\n<h4>Log Files<\\/h4>\\r\\n\\r\\n\\r\\n\\r\\n<p>\\r\\n                  Accxone follows standard log-file procedures. The data includes IP address, browser type, ISP, date &amp;\\r\\n                  time,\\r\\n                  referring pages, and clicks.\\r\\n                  None of this is personally identifiable.\\r\\n               <\\/p>\\r\\n\\r\\n               <h4><br><\\/h4>\\r\\n\\r\\n<h4>Cookies and Web Beacons<\\/h4>\\r\\n\\r\\n\\r\\n\\r\\n<p>\\r\\n                  We use cookies to store information like preferences and visited pages to optimize the browsing\\r\\n                  experience.\\r\\n               <\\/p>\\r\\n\\r\\n               <h4><br><\\/h4>\\r\\n\\r\\n<h4>CCPA Privacy Rights (Do Not Sell My Personal Information)<\\/h4>\\r\\n\\r\\n\\r\\n\\r\\n<ul>\\r\\n                  <li>Request disclosure of personal data collected<\\/li>\\r\\n                  <li>Request deletion of personal data<\\/li>\\r\\n                  <li>Request that we do not sell your personal information<\\/li>\\r\\n               <\\/ul>\\r\\n               <p>If you want to exercise these rights, please <a href=\\\"#\\\">Contact Us<\\/a>.<\\/p>\\r\\n\\r\\n               <h4>GDPR Data Protection Rights<\\/h4>\\r\\n\\r\\n\\r\\n\\r\\n<ul>\\r\\n                  <li>The right to access<\\/li>\\r\\n                  <li>The right to rectification<\\/li>\\r\\n                  <li>The right to erasure<\\/li>\\r\\n                  <li>The right to restrict processing<\\/li>\\r\\n                  <li>The right to object to processing<\\/li>\\r\\n                  <li>The right to data portability<\\/li>\\r\\n               <\\/ul>\\r\\n               <p>If you want to exercise these rights, please <a href=\\\"#\\\">Contact Us<\\/a>.<\\/p>\\r\\n\\r\\n<p><br><\\/p>\\r\\n\\r\\n               <h4>Children\\u2019s Information<\\/h4>\\r\\n\\r\\n\\r\\n\\r\\n<p>\\r\\n                  Protecting children online is important to us. Accxone does not knowingly collect personal information\\r\\n                  from\\r\\n                  children under 13.<\\/p>\\r\\n\\r\\n\\r\\n\\r\\n               <h4><br><\\/h4>\\r\\n\\r\\n<h4>Revisions to our Privacy Policy<\\/h4>\\r\\n\\r\\n\\r\\n\\r\\n<p>\\r\\n                  We may update this Privacy Policy at any time. Please review it regularly.\\r\\n               <\\/p>\\r\\n\\r\\n<p>This Privacy Policy page has been generated by Newisty using <b><a href=\\\"https:\\/\\/newisty.com\\/privacy-policy-generator\\\">Privacy Policy Generator<\\/a><\\/b> tool<\\/p>\",\"meta_keywords\":\"Privacy Policy\",\"meta_description\":\"Privacy Policy\"}', 'static', 1, NULL, '2025-12-09 09:19:04', 'en', 'privacy-policy'),
(368, 'Terms and Conditions', 'terms', 'accxone', '{\"title\":\"Terms and Conditions\",\"content\":\"<h4>Terms and Conditions<\\/h4>\\r\\n\\r\\n<p><b><br><\\/b><\\/p>\\r\\n\\r\\n<p><b>Last updated:<\\/b> 22 March, 2025<\\/p>\\r\\n\\r\\n\\r\\n<p><b><br><\\/b><\\/p>\\r\\n\\r\\n<p><b>Introduction<\\/b><\\/p>\\r\\n\\r\\n<p>Welcome to <b>Gamkon<\\/b> (\\\"Company\\\", \\\"we\\\", \\\"our\\\", \\\"us\\\")!<\\/p>\\r\\n\\r\\n<p>These Terms of Service (\\\"Terms\\\", \\\"Terms of Service\\\") govern your use of our website located at <b>http:\\/\\/gamkon.tdevs.co\\/<\\/b> (together or individually \\\"Service\\\") operated by <b>Gamkon<\\/b>.<\\/p>\\r\\n\\r\\n<p>Our <a href=\\\"http:\\/\\/gamkon.tdevs.co\\/privacy-policy\\\" title=\\\"Privacy Policy\\\">Privacy Policy<\\/a> also governs your use of our Service and explains how we collect, safeguard and disclose information that results from your use of our web pages.<\\/p>\\r\\n\\r\\n<p>Your agreement with us includes these Terms and our <a href=\\\"http:\\/\\/gamkon.tdevs.co\\/privacy-policy\\\" title=\\\"Privacy Policy\\\">Privacy Policy<\\/a> (\\\"Agreements\\\"). You acknowledge that you have read and understood Agreements, and agree to be bound of them.<\\/p>\\r\\n\\r\\n<p>If you do not agree with (or cannot comply with) Agreements, then you may not use the Service, but please let us know by submitting this <a href=\\\"http:\\/\\/gamkon.tdevs.co\\/contact\\\">Contact Us<\\/a> so we can try to find a solution. These Terms apply to all visitors, users and others who wish to access or use Service.<\\/p>\\r\\n\\r\\n<p><b><br><\\/b><\\/p>\\r\\n\\r\\n<p><b>Communications<\\/b><\\/p>\\r\\n\\r\\n<p>By using our Service, you agree to subscribe to newsletters, marketing or promotional materials and other information we may send. However, you may opt-out of receiving any, or all, of these communications from us by following the unsubscribe link or by submitting this <a href=\\\"http:\\/\\/gamkon.tdevs.co\\/contact\\\">Contact Us<\\/a>.<\\/p>\\r\\n\\r\\n<p><b><br><\\/b><\\/p>\\r\\n\\r\\n<p><b>Contests, Sweepstakes and Promotions<\\/b><\\/p>\\r\\n\\r\\n<p>Any contests, sweepstakes or other promotions (collectively, \\\"Promotions\\\") made available through Service may be governed by rules that are separate from these Terms of Service. If you participate in any Promotions, please review the applicable rules as well as our Privacy Policy. If the rules for a Promotion conflict with these Terms of Service, Promotion rules will apply.<\\/p>\\r\\n\\r\\n<p><b>Content<\\/b><\\/p>\\r\\n\\r\\n<p>The content\\/material found on or through this Service is the property of Gamkon or used with permission. You may not distribute, redistribute, modify, transmit, use, reuse, download, reproduce, repost, copy, or use said Content\\/material, whether in whole or in part, for commercial purposes or for personal gain, without express advance written permission from us.<\\/p>\\r\\n\\r\\n<p><b>Prohibited Uses<\\/b><\\/p>\\r\\n\\r\\n<p>You may use Service only for lawful purposes and in accordance with Terms. You agree not to use Service:<\\/p>\\r\\n\\r\\n<p>0.1. In any way that violates any applicable national or international law or regulation.<\\/p>\\r\\n\\r\\n<p>0.2. For the purpose of exploiting, harming, or attempting to exploit or harm minors in any way by exposing them to inappropriate content or otherwise.<\\/p>\\r\\n\\r\\n<p>0.3. To transmit, or procure the sending of, any advertising or promotional material, including any \\\"junk mail\\\", \\\"chain letter,\\\" \\\"spam,\\\" or any other similar solicitation.<\\/p>\\r\\n\\r\\n<p>0.4. To impersonate or attempt to impersonate Company, a Company employee, another user, or any other person or entity.<\\/p>\\r\\n\\r\\n<p>0.5. In any way that infringes upon the rights of others, or in any way is illegal, threatening, fraudulent, or harmful, or in connection with any unlawful, illegal, fraudulent, or harmful purpose or activity.<\\/p>\\r\\n\\r\\n<p>0.6. To engage in any other conduct that restricts or inhibits anyone\\u2019s use or enjoyment of Service, or which, as determined by us, may harm or offend Company or users of Service or expose them to liability.<\\/p>\\r\\n\\r\\n<p>Additionally, you agree not to:<\\/p>\\r\\n\\r\\n<p>0.1. Use Service in any manner that could disable, overburden, damage, or impair Service or interfere with any other party\\u2019s use of Service, including their ability to engage in real time activities through Service.<\\/p>\\r\\n\\r\\n<p>0.2. Use any robot, spider, or other automatic devices, process, or means to access Service for any purpose, including monitoring or copying any of the material on Service.<\\/p>\\r\\n\\r\\n<p>0.3. Use any manual process to monitor or copy any of the material on Service or for any other unauthorized purpose without our prior written consent.<\\/p>\\r\\n\\r\\n<p>0.4. Use any device, software, or routine that interferes with the proper working of Service.<\\/p>\\r\\n\\r\\n<p>0.5. Introduce any viruses, trojan horses, worms, logic bombs, or other material which is malicious or technologically harmful.<\\/p>\\r\\n\\r\\n<p>0.6. Attempt to gain unauthorized access to, interfere with, damage, or disrupt any parts of Service, the server on which Service is stored, or any server, computer, or database connected to Service.<\\/p>\\r\\n\\r\\n<p>0.7. Attack Service via a denial-of-service attack or a distributed denial-of-service attack.<\\/p>\\r\\n\\r\\n<p>0.8. Take any action that may damage or falsify the Company rating.<\\/p>\\r\\n\\r\\n<p>0.9. Otherwise attempt to interfere with the proper working of Service.<\\/p>\\r\\n\\r\\n<p><b><br><\\/b><\\/p>\\r\\n\\r\\n<p><b>No Use By Minors<\\/b><\\/p>\\r\\n\\r\\n<p>Service is intended only for access and use by individuals at least eighteen (18) years old. By accessing or using Service, you warrant and represent that you are at least eighteen (18) years of age and with the full authority, right, and capacity to enter into this agreement and abide by all of the terms and conditions of Terms. If you are not at least eighteen (18) years old, you are prohibited from both the access and usage of Service.<\\/p>\\r\\n\\r\\n<p><b><br><\\/b><\\/p>\\r\\n\\r\\n<p><b>Accounts<\\/b><\\/p>\\r\\n\\r\\n<p>When you create an account with us, you guarantee that you are above the age of 18 and that the information you provide us is accurate, complete, and current at all times. Inaccurate, incomplete, or obsolete information may result in the immediate termination of your account on Service.<\\/p>\\r\\n\\r\\n<p>You are responsible for maintaining the confidentiality of your account and password, including but not limited to the restriction of access to your computer and\\/or account. You agree to accept responsibility for any and all activities or actions that occur under your account and\\/or password, whether your password is with our Service or a third-party service. You must notify us immediately upon becoming aware of any breach of security or unauthorized use of your account.<\\/p>\\r\\n\\r\\n<p>You may not use as a username the name of another person or entity or that is not lawfully available for use, a name or trademark that is subject to any rights of another person or entity other than you, without appropriate authorization. You may not use as a username any name that is offensive, vulgar or obscene.<\\/p>\\r\\n\\r\\n<p>We reserve the right to refuse service, terminate accounts, remove or edit content, or cancel orders at our sole discretion.<\\/p>\\r\\n\\r\\n<p><b><br><\\/b><\\/p>\\r\\n\\r\\n<p><b>Intellectual Property<\\/b><\\/p>\\r\\n\\r\\n<p>Service and its original content (excluding Content provided by users), features and functionality are and will remain the exclusive property of Gamkon and its licensors. Service is protected by copyright, trademark, and other laws of and foreign countries. Our trademarks may not be used in connection with any product or service without the prior written consent of Gamkon.<\\/p>\\r\\n\\r\\n<p><b><br><\\/b><\\/p>\\r\\n\\r\\n<p><b>Copyright Policy<\\/b><\\/p>\\r\\n\\r\\n<p>We respect the intellectual property rights of others. It is our policy to respond to any claim that Content posted on Service infringes on the copyright or other intellectual property rights (\\\"Infringement\\\") of any person or entity.<\\/p>\\r\\n\\r\\n<p>If you are a copyright owner or authorized on behalf of one, and you believe that the copyrighted work has been copied in a way that constitutes copyright infringement, please submit your claim via submitting this <a href=\\\"http:\\/\\/gamkon.tdevs.co\\/contact\\\">Contact Us<\\/a>, with the subject line: \\\"Copyright Infringement\\\" and include in your claim a detailed description of the alleged Infringement as detailed below, under \\\"DMCA Notice and Procedure for Copyright Infringement Claims\\\"<\\/p>\\r\\n\\r\\n<p>You may be held accountable for damages (including costs and attorneys\\u2019 fees) for misrepresentation or bad-faith claims on the infringement of any Content found on and\\/or through Service on your copyright.<\\/p>\\r\\n\\r\\n<p><b><br><\\/b><\\/p>\\r\\n\\r\\n<p><b>DMCA Notice and Procedure for Copyright Infringement Claims<\\/b><\\/p>\\r\\n\\r\\n<p>You may submit a notification pursuant to the Digital Millennium Copyright Act (DMCA) by providing our Copyright Agent with the following information in writing (see 17 U.S.C 512(c)(3) for further detail):<\\/p>\\r\\n\\r\\n<p>0.1. an electronic or physical signature of the person authorized to act on behalf of the owner of the copyright\\u2019s interest;<\\/p>\\r\\n\\r\\n<p>0.2. a description of the copyrighted work that you claim has been infringed, including the URL (i.e., web page address) of the location where the copyrighted work exists or a copy of the copyrighted work;<\\/p>\\r\\n\\r\\n<p>0.3. identification of the URL or other specific location on Service where the material that you claim is infringing is located;<\\/p>\\r\\n\\r\\n<p>0.4. your address, telephone number, and email address;<\\/p>\\r\\n\\r\\n<p>0.5. a statement by you that you have a good faith belief that the disputed use is not authorized by the copyright owner, its agent, or the law;<\\/p>\\r\\n\\r\\n<p>0.6. a statement by you, made under penalty of perjury, that the above information in your notice is accurate and that you are the copyright owner or authorized to act on the copyright owner\\u2019s behalf.<\\/p>\\r\\n\\r\\n<p>You can contact our Copyright Agent via submitting this <a href=\\\"http:\\/\\/gamkon.tdevs.co\\/contact\\\">Contact Us<\\/a><\\/p>\\r\\n\\r\\n<p><b><br><\\/b><\\/p>\\r\\n\\r\\n<p><b>Error Reporting and Feedback<\\/b><\\/p>\\r\\n\\r\\n<p>You may provide us either directly submitting this <a href=\\\"http:\\/\\/gamkon.tdevs.co\\/contact\\\">Contact Us<\\/a> or via third-party sites and tools with information and feedback concerning errors, suggestions for improvements, ideas, problems, complaints, and other matters related to our Service (\\\"Feedback\\\"). You acknowledge and agree that: (i) you shall not retain, acquire or assert any intellectual property right or other rights, title or interest in or to the Feedback; (ii) Company may have developed ideas similar to the Feedback; (iii) Feedback does not contain confidential information or proprietary information from you or any third party, and (iv) Company is not under any obligation of confidentiality with respect to the Feedback. In the event the transfer of the ownership to the Feedback is not possible due to applicable mandatory laws, you grant Company and its affiliates an exclusive, transferable, irrevocable, free-of-charge, sub-licensable, unlimited and perpetual right to use (including copy, modify, create derivative works, publish, distribute and commercialize) Feedback in any manner and for any purpose.<\\/p>\\r\\n\\r\\n<p><b><br><\\/b><\\/p>\\r\\n\\r\\n<p><b>Links To Other Web Sites<\\/b><\\/p>\\r\\n\\r\\n<p>Our Service may contain links to third-party websites or services that are not owned or controlled by Gamkon.<\\/p>\\r\\n\\r\\n<p>Gamkon has no control over and assumes no responsibility for the content, privacy policies, or practices of any third-party websites or services. We do not warrant the offerings of any of these entities\\/individuals or their websites.<\\/p>\\r\\n\\r\\n<p><strong><br><\\/strong><\\/p>\\r\\n\\r\\n<p><strong>13.1 Reservation of Rights<\\/strong><\\/p>\\r\\n\\r\\n<p>We reserve the right to request that you remove all links or any particular link to our Website. You approve to immediately remove all links to our Website upon request. We also reserve the right to amend these terms and conditions and its linking policy at any time. By continuously linking to our Website, you agree to be bound to and follow these linking terms and conditions.<\\/p>\\r\\n\\r\\n<p><strong><br><\\/strong><\\/p>\\r\\n\\r\\n<p><strong>13.2 Removal of links from our website<\\/strong><\\/p>\\r\\n\\r\\n<p>If you find any link on our Website that is offensive for any reason, you are free to <a href=\\\"http:\\/\\/gamkon.tdevs.co\\/contact\\\">Contact Us<\\/a> and inform us at any moment. We will consider requests to remove links but we are not obligated to or so or to respond to you directly.<\\/p>\\r\\n\\r\\n<p>We do not ensure that the information on this website is correct, we do not warrant its completeness or accuracy; nor do we promise to ensure that the website remains available or that the material on the website is kept up to date.<\\/p>\\r\\n\\r\\n\\r\\n\\r\\n<p>YOU ACKNOWLEDGE AND AGREE THAT COMPANY SHALL NOT BE RESPONSIBLE OR LIABLE, DIRECTLY OR INDIRECTLY, FOR ANY DAMAGE OR LOSS CAUSED OR ALLEGED TO BE CAUSED BY OR IN CONNECTION WITH USE OF OR RELIANCE ON ANY SUCH CONTENT, GOODS OR SERVICES AVAILABLE ON OR THROUGH ANY SUCH THIRD-PARTY WEB SITES OR SERVICES.<\\/p>\\r\\n\\r\\n<p>WE STRONGLY ADVISE YOU TO READ THE TERMS OF SERVICE AND PRIVACY POLICIES OF ANY THIRD-PARTY WEBSITES OR SERVICES THAT YOU VISIT.<\\/p>\\r\\n\\r\\n<p><b><br><\\/b><\\/p>\\r\\n\\r\\n<p><b>Disclaimer Of Warranty<\\/b><\\/p>\\r\\n\\r\\n<p>THESE SERVICES ARE PROVIDED BY COMPANY ON AN \\\"AS IS\\\" AND \\\"AS AVAILABLE\\\" BASIS. COMPANY MAKES NO REPRESENTATIONS OR WARRANTIES OF ANY KIND, EXPRESS OR IMPLIED, AS TO THE OPERATION OF THEIR SERVICES, OR THE INFORMATION, CONTENT OR MATERIALS INCLUDED THEREIN. YOU EXPRESSLY AGREE THAT YOUR USE OF THESE SERVICES, THEIR CONTENT, AND ANY SERVICES OR ITEMS OBTAINED FROM US IS AT YOUR SOLE RISK.<\\/p>\\r\\n\\r\\n<p>NEITHER COMPANY NOR ANY PERSON ASSOCIATED WITH COMPANY MAKES ANY WARRANTY OR REPRESENTATION WITH RESPECT TO THE COMPLETENESS, SECURITY, RELIABILITY, QUALITY, ACCURACY, OR AVAILABILITY OF THE SERVICES. WITHOUT LIMITING THE FOREGOING, NEITHER COMPANY NOR ANYONE ASSOCIATED WITH COMPANY REPRESENTS OR WARRANTS THAT THE SERVICES, THEIR CONTENT, OR ANY SERVICES OR ITEMS OBTAINED THROUGH THE SERVICES WILL BE ACCURATE, RELIABLE, ERROR-FREE, OR UNINTERRUPTED, THAT DEFECTS WILL BE CORRECTED, THAT THE SERVICES OR THE SERVER THAT MAKES IT AVAILABLE ARE FREE OF VIRUSES OR OTHER HARMFUL COMPONENTS OR THAT THE SERVICES OR ANY SERVICES OR ITEMS OBTAINED THROUGH THE SERVICES WILL OTHERWISE MEET YOUR NEEDS OR EXPECTATIONS.<\\/p>\\r\\n\\r\\n<p>COMPANY HEREBY DISCLAIMS ALL WARRANTIES OF ANY KIND, WHETHER EXPRESS OR IMPLIED, STATUTORY, OR OTHERWISE, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OF MERCHANTABILITY, NON-INFRINGEMENT, AND FITNESS FOR PARTICULAR PURPOSE.<\\/p>\\r\\n\\r\\n<p>THE FOREGOING DOES NOT AFFECT ANY WARRANTIES WHICH CANNOT BE EXCLUDED OR LIMITED UNDER APPLICABLE LAW.<\\/p>\\r\\n\\r\\n<p><b><br><\\/b><\\/p>\\r\\n\\r\\n<p><b>Limitation Of Liability<\\/b><\\/p>\\r\\n\\r\\n<p>EXCEPT AS PROHIBITED BY LAW, YOU WILL HOLD US AND OUR OFFICERS, DIRECTORS, EMPLOYEES, AND AGENTS HARMLESS FOR ANY INDIRECT, PUNITIVE, SPECIAL, INCIDENTAL, OR CONSEQUENTIAL DAMAGE, HOWEVER IT ARISES (INCLUDING ATTORNEYS\\u2019 FEES AND ALL RELATED COSTS AND EXPENSES OF LITIGATION AND ARBITRATION, OR AT TRIAL OR ON APPEAL, IF ANY, WHETHER OR NOT LITIGATION OR ARBITRATION IS INSTITUTED), WHETHER IN AN ACTION OF CONTRACT, NEGLIGENCE, OR OTHER TORTIOUS ACTION, OR ARISING OUT OF OR IN CONNECTION WITH THIS AGREEMENT, INCLUDING WITHOUT LIMITATION ANY CLAIM FOR PERSONAL INJURY OR PROPERTY DAMAGE, ARISING FROM THIS AGREEMENT AND ANY VIOLATION BY YOU OF ANY FEDERAL, STATE, OR LOCAL LAWS, STATUTES, RULES, OR REGULATIONS, EVEN IF COMPANY HAS BEEN PREVIOUSLY ADVISED OF THE POSSIBILITY OF SUCH DAMAGE. EXCEPT AS PROHIBITED BY LAW, IF THERE IS LIABILITY FOUND ON THE PART OF THE COMPANY, IT WILL BE LIMITED TO THE AMOUNT PAID FOR THE PRODUCTS AND\\/OR SERVICES, AND UNDER NO CIRCUMSTANCES WILL THERE BE CONSEQUENTIAL OR PUNITIVE DAMAGES. SOME STATES DO NOT ALLOW THE EXCLUSION OR LIMITATION OF PUNITIVE, INCIDENTAL OR CONSEQUENTIAL DAMAGES, SO THE PRIOR LIMITATION OR EXCLUSION MAY NOT APPLY TO YOU.<\\/p>\\r\\n\\r\\n<p><b><br><\\/b><\\/p>\\r\\n\\r\\n<p><b>Termination<\\/b><\\/p>\\r\\n\\r\\n<p>We may terminate or suspend your account and bar access to Service immediately, without prior notice or liability, under our sole discretion, for any reason whatsoever and without limitation, including but not limited to a breach of Terms.<\\/p>\\r\\n\\r\\n<p>If you wish to terminate your account, you may simply discontinue using Service.<\\/p>\\r\\n\\r\\n<p>All provisions of Terms which by their nature should survive termination shall survive termination, including, without limitation, ownership provisions, warranty disclaimers, indemnity and limitations of liability.<\\/p>\\r\\n\\r\\n<p><b><br><\\/b><\\/p>\\r\\n\\r\\n<p><b>Governing Law<\\/b><\\/p>\\r\\n\\r\\n<p>These Terms shall be governed and construed in accordance with the laws of Bangladesh, which governing law applies to the agreement without regard to its conflict of law provisions.<\\/p>\\r\\n\\r\\n<p>Our failure to enforce any right or provision of these Terms will not be considered a waiver of those rights. If any provision of these Terms is held to be invalid or unenforceable by a court, the remaining provisions of these Terms will remain in effect. These Terms constitute the entire agreement between us regarding our Service and supersede and replace any prior agreements we might have had between us regarding Service.<\\/p>\\r\\n\\r\\n<p><b><br><\\/b><\\/p>\\r\\n\\r\\n<p><b>Changes To Service<\\/b><\\/p>\\r\\n\\r\\n<p>We reserve the right to withdraw or amend our Service, and any service or material we provide via Service, in our sole discretion without notice. We will not be liable if for any reason all or any part of Service is unavailable at any time or for any period. From time to time, we may restrict access to some parts of Service, or the entire Service, to users, including registered users.<\\/p>\\r\\n\\r\\n<p><b><br><\\/b><\\/p>\\r\\n\\r\\n<p><b>Amendments To Terms<\\/b><\\/p>\\r\\n\\r\\n<p>We may amend Terms at any time by posting the amended terms on this site. It is your responsibility to review these Terms periodically.<\\/p>\\r\\n\\r\\n<p>Your continued use of the Platform following the posting of revised Terms means that you accept and agree to the changes. You are expected to check this page frequently so you are aware of any changes, as they are binding on you.<\\/p>\\r\\n\\r\\n<p>By continuing to access or use our Service after any revisions become effective, you agree to be bound by the revised terms. If you do not agree to the new terms, you are no longer authorized to use Service.<\\/p>\\r\\n\\r\\n<p><b><br><\\/b><\\/p>\\r\\n\\r\\n<p><b>Waiver And Severability<\\/b><\\/p>\\r\\n\\r\\n<p>No waiver by Company of any term or condition set forth in Terms shall be deemed a further or continuing waiver of such term or condition or a waiver of any other term or condition, and any failure of Company to assert a right or provision under Terms shall not constitute a waiver of such right or provision.<\\/p>\\r\\n\\r\\n<p>If any provision of Terms is held by a court or other tribunal of competent jurisdiction to be invalid, illegal or unenforceable for any reason, such provision shall be eliminated or limited to the minimum extent such that the remaining provisions of Terms will continue in full force and effect.<\\/p>\\r\\n\\r\\n<p><b><br><\\/b><\\/p>\\r\\n\\r\\n<p><b>Acknowledgement<\\/b><\\/p>\\r\\n\\r\\n<p>BY USING SERVICE OR OTHER SERVICES PROVIDED BY US, YOU ACKNOWLEDGE THAT YOU HAVE READ THESE TERMS OF SERVICE AND AGREE TO BE BOUND BY THEM.<\\/p>\\r\\n\\r\\n<p><b><br><\\/b><\\/p>\\r\\n\\r\\n<p><b>Contact Us<\\/b><\\/p>\\r\\n\\r\\n<p>Please send your feedback, comments, requests for technical support by submitting this <a href=\\\"http:\\/\\/gamkon.tdevs.co\\/contact\\\">Contact Us<\\/a><\\/p>\\r\\n\\r\\n<p>This Terms and Condition page has been generated by Newisty using <b><a href=\\\"https:\\/\\/newisty.com\\/terms-and-condition-generator\\\">Free Terms and Conditions Generator<\\/a><\\/b> tool<\\/p>\",\"files\":\"global\\/images\\/1gcQReqxFvALwGLLItbu.jpg\",\"meta_keywords\":\"Terms and Conditions\",\"meta_description\":\"Terms and Conditions\"}', 'static', 1, NULL, '2025-12-09 09:20:12', 'en', 'terms-and-conditions'),
(369, 'Login', 'login', 'accxone', '{\"title\":\"Welcome Back!\",\"right_image\":\"global\\/images\\/Me40aMCHeicgRlKoz4ZT.png\",\"description\":\"Access your account to browse, purchase, and manage your digital products with ease. Log in to continue where you left off.\"}', 'static', 1, NULL, '2025-12-09 10:46:35', 'en', '/login'),
(370, 'Registration', 'registration', 'accxone', '{\"title\":\"Create an Account\",\"bottom_text\":\"Register\",\"right_image\":\"global\\/images\\/9Oy67BM0zJCGiVqPZ27D.png\",\"description\":\"Join us today! Create an account to explore, buy, and enjoy a seamless experience with our exclusive digital products. Signing up is quick and easy!\"}', 'static', 1, NULL, '2025-12-09 10:46:43', 'en', '/register'),
(371, 'Forgot Password', 'forgetpassword', 'accxone', '{\"title\":\"Password Reset\",\"bottom_text\":\"Reset your Password\",\"right_image\":\"global\\/images\\/EhpsF2HVDbbSumTM1AsO.png\",\"description\":\"Enter your registered email address, and we\'ll send you a link to reset your password.\"}', 'static', 1, NULL, '2025-12-09 10:46:53', 'en', '/forgot-password'),
(372, 'Seller Subcription', 'seller-subcription', 'accxone', '{\"title\":\"Seller Subscription\",\"plan_choose_title\":\"Choose Your Right Plan\",\"meta_keywords\":\"Plans\",\"meta_description\":\"Plans\"}', 'static', 1, NULL, '2025-08-20 11:41:10', 'en', 'seller-subscription'),
(373, 'Seller Rules', 'seller-rules', 'accxone', '{\"title\":\"Seller Rules\",\"category_text\":\"Choose the type of product or service you want to list, and start reaching buyers today! Whether it\'s game items, accounts, or gift cards, we\'ve got the perfect marketplace for you.\",\"meta_keywords\":\"What I can do\",\"meta_description\":\"What I can do\",\"right_image\":\"global\\/images\\/gqSMGjCHN0dwpU0YuPpZ.png\"}', 'static', 1, '2025-03-07 19:58:35', '2025-08-23 05:56:39', 'en', 'seller-rules'),
(374, 'Payment Successful', 'payment-successful', 'accxone', '{\"title\":\"Payment Successful\",\"bottom_text\":\"Thank you for your purchase! We are delighted to inform you that your payment has been successfully processed. Your transaction has been completed without any issues, and we truly appreciate your trust in us.\",\"image\":\"global\\/images\\/yOk21gAofvfPhk0rqA3o.png\",\"category_text\":\"1Thank you for your purchase! We are delighted to inform you that your payment has been successfully processed. Your transaction has been completed without any issues, and we truly appreciate your trust in us.\"}', 'static', 1, '2025-03-07 19:58:35', '2025-06-30 10:19:25', 'en', 'payment-successful'),
(375, 'FAQ', 'faq', 'accxone', '{\"title\":\"FAQ\",\"meta_keywords\":\"All FAQ\",\"meta_description\":\"All FAQ\"}', 'static', 1, NULL, '2025-08-20 11:40:49', 'en', 'faq'),
(376, 'Refund Policy', 'refund-policy', 'accxone', '{\"section_id\":\"[]\",\"meta_keywords\":null,\"meta_description\":null,\"content\":\"<h3>Refund Policy<\\/h3>\\r\\n\\r\\n<p>\\r\\n               <strong>Date: <span style=\\\"color:#FF5463;\\\">22 March, 2025<\\/span><\\/strong>\\r\\n               <br>\\r\\n               <br>\\r\\n               \\r\\n               <\\/p>\\r\\n\\r\\n<p>\\r\\n                  At <strong>Accxone<\\/strong>, accessible from\\r\\n                  <a href=\\\"http:\\/\\/accxone.tdevs.co\\/\\\">http:\\/\\/accxone.tdevs.co\\/<\\/a>, we strive to provide the best\\r\\n                  digital marketplace experience for buying and selling gaming accounts. This Refund Policy outlines\\r\\n                  the terms and conditions for refunds on our platform.\\r\\n               <\\/p>\\r\\n\\r\\n               <p>\\r\\n                  If you have questions about our Refund Policy, please \\r\\n                  <a href=\\\"#\\\">Contact Us<\\/a> for assistance.<\\/p>\\r\\n\\r\\n<p><br><\\/p>\\r\\n\\r\\n\\r\\n\\r\\n               <h4>Digital Products Policy<\\/h4>\\r\\n\\r\\n\\r\\n\\r\\n<p>\\r\\n                  Due to the nature of digital gaming accounts and virtual products, all sales are generally considered\\r\\n                  final. However, we understand that certain circumstances may warrant a refund consideration.\\r\\n               <\\/p>\\r\\n\\r\\n               <h4><br><\\/h4>\\r\\n\\r\\n<h4>Eligible Refund Scenarios<\\/h4>\\r\\n\\r\\n\\r\\n\\r\\n<ul>\\r\\n                  <li>Account credentials provided are incorrect or non-functional<\\/li>\\r\\n                  <li>Account description significantly misrepresents the actual account<\\/li>\\r\\n                  <li>Account has been banned or suspended before delivery<\\/li>\\r\\n                  <li>Technical issues preventing account access within 24 hours of purchase<\\/li>\\r\\n                  <li>Seller fails to deliver the account within the specified timeframe<\\/li>\\r\\n               <\\/ul>\\r\\n\\r\\n               <h4><br><\\/h4>\\r\\n\\r\\n<h4>Refund Request Process<\\/h4>\\r\\n\\r\\n\\r\\n\\r\\n<p>\\r\\n                  To request a refund, you must:\\r\\n               <\\/p>\\r\\n               <ul>\\r\\n                  <li>Submit a refund request within 48 hours of purchase<\\/li>\\r\\n                  <li>Provide detailed explanation of the issue<\\/li>\\r\\n                  <li>Include screenshots or evidence supporting your claim<\\/li>\\r\\n                  <li>Allow our team to investigate the matter<\\/li>\\r\\n               <\\/ul>\\r\\n\\r\\n               <h4><br><\\/h4>\\r\\n\\r\\n<h4><span style=\\\"font-size:1.5rem;\\\">Non-Refundable Situations<\\/span><\\/h4>\\r\\n\\r\\n\\r\\n\\r\\n<ul>\\r\\n                  <li>Change of mind after successful account delivery<\\/li>\\r\\n                  <li>Account suspension due to buyer\'s actions after purchase<\\/li>\\r\\n                  <li>Failure to follow account security guidelines<\\/li>\\r\\n                  <li>Requests made after 48 hours of purchase<\\/li>\\r\\n                  <li>Accounts that have been accessed and used successfully<\\/li>\\r\\n               <\\/ul>\\r\\n\\r\\n               <h4><br><\\/h4>\\r\\n\\r\\n<h4>Processing Time<\\/h4>\\r\\n\\r\\n\\r\\n\\r\\n<p>\\r\\n                  Approved refunds will be processed within 5-10 business days. Refunds will be issued to the original\\r\\n                  payment method used for the purchase.\\r\\n               <\\/p>\\r\\n\\r\\n               <h4><br><\\/h4>\\r\\n\\r\\n<h4>Seller Refund Obligations<\\/h4>\\r\\n\\r\\n\\r\\n\\r\\n<p>\\r\\n                  Sellers are responsible for providing accurate account information and ensuring account functionality.\\r\\n                  Repeated refund requests due to seller negligence may result in account suspension.\\r\\n               <\\/p>\\r\\n\\r\\n               <h4><br><\\/h4>\\r\\n\\r\\n<h4>Dispute Resolution<\\/h4>\\r\\n\\r\\n\\r\\n\\r\\n<p>\\r\\n                  In case of disputes between buyers and sellers, Accxone will mediate and make the final decision\\r\\n                  based on evidence provided by both parties.\\r\\n               <\\/p>\\r\\n\\r\\n               <h4><br><\\/h4>\\r\\n\\r\\n<h4>Platform Fees<\\/h4>\\r\\n\\r\\n\\r\\n\\r\\n<p>\\r\\n                  Processing fees and platform charges are non-refundable, even in cases where the product purchase\\r\\n                  is refunded.\\r\\n               <\\/p>\\r\\n\\r\\n               <h4><br><\\/h4>\\r\\n\\r\\n<h4>Contact Information<\\/h4>\\r\\n\\r\\n\\r\\n\\r\\n<p>\\r\\n                  For refund requests or questions about this policy, please <a href=\\\"#\\\">Contact Us<\\/a> through our\\r\\n                  support system or customer service channels.\\r\\n               <\\/p>\\r\\n\\r\\n               <h4><br><\\/h4>\\r\\n\\r\\n<h4>Policy Updates<\\/h4>\\r\\n\\r\\n\\r\\n\\r\\n<p>\\r\\n                  We reserve the right to update this Refund Policy at any time. Changes will be effective immediately\\r\\n                  upon posting on our website. Please review this policy regularly.<\\/p>\\r\\n\\r\\n<p><br><\\/p>\"}', 'dynamic', 1, '2025-12-10 05:19:43', '2025-12-10 05:21:28', 'en', '/page/refund-policy');

-- --------------------------------------------------------

--
-- Table structure for table `page_settings`
--

CREATE TABLE `page_settings` (
  `id` bigint UNSIGNED NOT NULL,
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `page_settings`
--

INSERT INTO `page_settings` (`id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 'breadcrumb', 'global/images/Besk4s2BOj8eqLu78vcW.jpg', NULL, '2024-03-18 21:54:54'),
(2, 'basic_page_background', '#1bb12c', NULL, '2022-10-25 08:27:37'),
(3, 'username_show', '1', '2023-05-24 11:46:21', '2025-03-23 09:16:57'),
(4, 'phone_show', '1', '2023-05-24 11:46:21', '2025-06-16 06:32:52'),
(5, 'country_show', '1', '2023-05-24 11:46:21', '2025-06-16 06:32:52'),
(6, 'referral_code_show', '1', '2023-05-24 11:46:21', '2024-06-11 23:23:59'),
(7, 'branch_show', '0', '2024-03-18 21:45:16', '2024-06-12 05:24:08'),
(8, 'username_validation', '1', '2024-03-20 02:58:39', '2025-03-23 09:18:12'),
(9, 'phone_validation', '0', '2024-03-20 02:58:39', '2024-03-20 03:10:28'),
(10, 'country_validation', '1', '2024-03-20 02:58:39', '2024-03-20 03:09:03'),
(11, 'referral_code_validation', '0', '2024-03-20 02:58:39', '2024-03-20 03:33:37'),
(12, 'branch_validation', '1', '2024-03-20 02:58:39', '2024-03-20 03:06:01'),
(13, 'gender_show', '1', '2024-03-20 03:13:18', '2024-03-20 03:13:18'),
(14, 'gender_validation', '1', '2024-03-20 03:13:18', '2024-03-20 03:27:14'),
(15, 'kyc_deposit', '1', '2024-03-20 23:02:36', '2024-03-20 23:28:06'),
(16, 'kyc_fund_transfer', '0', '2024-03-20 23:02:36', '2024-03-20 23:14:43'),
(17, 'kyc_dps', '0', '2024-03-20 23:02:36', '2024-03-20 23:11:58'),
(18, 'kyc_fdr', '1', '2024-03-20 23:02:36', '2024-03-20 23:02:36'),
(19, 'kyc_loan', '0', '2024-03-20 23:02:36', '2024-03-20 23:11:58'),
(20, 'kyc_pay_bill', '1', '2024-03-20 23:02:36', '2024-03-20 23:02:36'),
(21, 'kyc_withdraw', '1', '2024-03-20 23:13:27', '2024-03-20 23:13:27'),
(22, 'shape_one', 'global/images/GKPNOU5otSe9YA6RXfpt.png', '2024-05-07 03:44:04', '2024-05-07 03:44:04'),
(23, 'shape_two', 'global/images/duzccq7xClIcJHDTiqWA.png', '2024-05-07 03:44:04', '2024-05-07 03:44:04'),
(24, 'shape_three', 'global/images/8BgmBm6QXIO08yowcDVy.png', '2024-05-07 03:44:04', '2024-05-07 03:44:04'),
(25, 'first_name_show', '1', '2025-04-07 05:55:36', '2025-04-08 11:16:58'),
(26, 'first_name_validation', '1', '2025-04-07 05:55:36', '2025-04-07 06:07:27'),
(27, 'last_name_show', '1', '2025-04-07 05:55:36', '2025-04-07 05:55:36'),
(28, 'last_name_validation', '1', '2025-04-07 05:55:36', '2025-04-07 06:07:27'),
(29, 'seller_first_name_show', '1', '2025-07-31 05:28:01', '2025-07-31 05:28:01'),
(30, 'seller_first_name_validation', '0', '2025-07-31 05:28:01', '2025-07-31 05:28:01'),
(31, 'seller_last_name_show', '1', '2025-07-31 05:28:01', '2025-07-31 05:28:01'),
(32, 'seller_last_name_validation', '0', '2025-07-31 05:28:01', '2025-07-31 05:28:01'),
(33, 'seller_phone_show', '1', '2025-07-31 05:28:01', '2025-07-31 05:28:01'),
(34, 'seller_phone_validation', '0', '2025-07-31 05:28:01', '2025-07-31 05:28:01'),
(35, 'seller_country_show', '0', '2025-07-31 05:28:01', '2025-12-18 10:10:18'),
(36, 'seller_country_validation', '0', '2025-07-31 05:28:01', '2025-07-31 05:28:01'),
(37, 'seller_referral_code_show', '0', '2025-07-31 05:28:01', '2025-12-20 05:53:20'),
(38, 'seller_referral_code_validation', '0', '2025-07-31 05:28:01', '2025-07-31 05:28:01'),
(39, 'seller_gender_show', '1', '2025-07-31 05:28:01', '2025-07-31 05:28:01'),
(40, 'seller_gender_validation', '0', '2025-07-31 05:28:01', '2025-07-31 05:28:01');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `category` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `category`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Statistics Management', 'total-users', 'admin', '2024-10-19 09:47:31', '2024-10-19 09:47:31'),
(2, 'Statistics Management', 'active-users', 'admin', '2024-10-19 09:47:31', '2024-10-19 09:47:31'),
(3, 'Statistics Management', 'disabled-users', 'admin', '2024-10-19 09:47:31', '2024-10-19 09:47:31'),
(4, 'Statistics Management', 'total-staff', 'admin', '2024-10-19 09:47:31', '2024-10-19 09:47:31'),
(5, 'Statistics Management', 'total-deposits', 'admin', '2024-10-19 09:47:31', '2024-10-19 09:47:31'),
(6, 'Statistics Management', 'total-withdraw', 'admin', '2024-10-19 09:47:31', '2024-10-19 09:47:31'),
(7, 'Statistics Management', 'total-referral', 'admin', '2024-10-19 09:47:31', '2024-10-19 09:47:31'),
(8, 'Statistics Management', 'total-fund-transfer', 'admin', '2024-10-19 09:47:31', '2024-10-19 09:47:31'),
(11, 'Statistics Management', 'total-automatic-gateway', 'admin', '2024-10-19 09:47:31', '2024-10-19 09:47:31'),
(12, 'Statistics Management', 'total-ticket', 'admin', '2024-10-19 09:47:31', '2024-10-19 09:47:31'),
(13, 'Statistics Management', 'site-statistics-chart', 'admin', '2024-10-19 09:47:31', '2024-10-19 09:47:31'),
(14, 'Statistics Management', 'fund-transfer-statistics', 'admin', '2024-10-19 09:47:31', '2024-10-19 09:47:31'),
(15, 'Statistics Management', 'top-country-statistics', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(16, 'Statistics Management', 'top-browser-statistics', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(17, 'Statistics Management', 'top-os-statistics', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(18, 'Statistics Management', 'latest-users', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(19, 'Customer Management', 'customer-list', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(20, 'Customer Management', 'customer-login', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(21, 'Customer Management', 'customer-mail-send', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(22, 'Customer Management', 'customer-basic-manage', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(23, 'Customer Management', 'customer-balance-add-or-subtract', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(24, 'Customer Management', 'customer-change-password', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(25, 'Customer Management', 'all-type-status', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(26, 'Kyc Management', 'kyc-list', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(27, 'Kyc Management', 'kyc-action', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(28, 'Kyc Management', 'kyc-form-manage', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(29, 'Role Management', 'role-list', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(30, 'Role Management', 'role-create', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(31, 'Role Management', 'role-edit', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(32, 'Staff Management', 'staff-list', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(33, 'Staff Management', 'staff-create', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(34, 'Staff Management', 'staff-edit', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(35, 'Transaction Management', 'transaction-list', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(36, 'Subscription Plan Management', 'plan-list', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(37, 'Subscription Plan Management', 'plan-create', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(38, 'Subscription Plan Management', 'plan-edit', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(39, 'Subscription Plan Management', 'plan-delete', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(53, 'Deposit Management', 'automatic-gateway-manage', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(54, 'Deposit Management', 'manual-gateway-manage', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(55, 'Deposit Management', 'deposit-list', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(56, 'Deposit Management', 'deposit-action', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(57, 'Withdraw Management', 'withdraw-list', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(58, 'Withdraw Management', 'withdraw-method-manage', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(59, 'Withdraw Management', 'withdraw-action', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(60, 'Withdraw Management', 'withdraw-schedule', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(61, 'Referral Management', 'manage-referral', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(62, 'Referral Management', 'referral-create', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(63, 'Referral Management', 'referral-edit', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(64, 'Referral Management', 'referral-delete', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(65, 'Frontend Management', 'landing-page-manage', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(66, 'Frontend Management', 'page-manage', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(67, 'Frontend Management', 'footer-manage', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(68, 'Frontend Management', 'navigation-manage', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(69, 'Frontend Management', 'custom-css', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(70, 'Subscriber Management', 'subscriber-list', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(71, 'Subscriber Management', 'subscriber-mail-send', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(72, 'Support Ticket Management', 'support-ticket-list', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(73, 'Support Ticket Management', 'support-ticket-action', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(74, 'Setting Management', 'site-setting', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(75, 'Setting Management', 'email-setting', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(76, 'Setting Management', 'plugin-setting', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(77, 'Setting Management', 'language-setting', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(78, 'Setting Management', 'page-setting', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(79, 'Setting Management', 'sms-setting', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(80, 'Setting Management', 'push-notification-setting', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(81, 'Setting Management', 'notification-tune-setting', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(82, 'Template Management', 'sms-template', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(83, 'Template Management', 'email-template', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(84, 'Template Management', 'push-notification-template', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(85, 'System Management', 'manage-cron-job', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(86, 'System Management', 'cron-job-create', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(87, 'System Management', 'cron-job-edit', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(88, 'System Management', 'cron-job-delete', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(89, 'System Management', 'cron-job-logs', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(90, 'System Management', 'cron-job-run', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(91, 'System Management', 'clear-cache', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(92, 'System Management', 'application-details', 'admin', '2024-10-19 09:47:32', '2024-10-19 09:47:32'),
(93, 'Category Management', 'category-list', 'admin', '2025-02-25 03:56:54', '2025-02-25 03:56:54'),
(94, 'Category Management', 'category-create', 'admin', '2025-02-25 03:56:54', '2025-02-25 03:56:54'),
(95, 'Category Management', 'category-edit', 'admin', '2025-02-25 03:56:54', '2025-02-25 03:56:54'),
(96, 'Category Management', 'category-delete', 'admin', '2025-02-25 03:56:54', '2025-02-25 03:56:54'),
(98, 'Listing Management', 'listing-delete', 'admin', '2025-02-25 05:29:41', '2025-02-25 05:29:41'),
(99, 'Listing Management', 'listing-edit', 'admin', '2025-02-25 05:29:42', '2025-02-25 05:29:42'),
(100, 'Listing Management', 'listing-create', 'admin', '2025-02-25 05:29:43', '2025-02-25 05:29:43'),
(101, 'Listing Management', 'listing-list', 'admin', '2025-02-25 05:29:43', '2025-02-25 05:29:43'),
(102, 'Coupon Management', 'coupon-list', 'admin', '2025-03-08 04:56:01', '2025-03-08 04:56:01'),
(103, 'Coupon Management', 'coupon-create', 'admin', '2025-03-08 04:56:01', '2025-03-08 04:56:01'),
(104, 'Coupon Management', 'coupon-edit', 'admin', '2025-03-08 04:56:01', '2025-03-08 04:56:01'),
(105, 'Coupon Management', 'coupon-delete', 'admin', '2025-03-08 04:56:01', '2025-03-08 04:56:01'),
(106, 'Portfolio Management', 'manage-portfolio', 'admin', '2024-04-29 09:22:50', '2024-04-29 09:22:50'),
(107, 'Portfolio Management', 'portfolio-create', 'admin', '2024-04-29 09:22:50', '2024-04-29 09:22:50'),
(108, 'Portfolio Management', 'portfolio-edit', 'admin', '2024-04-29 09:22:50', '2024-04-29 09:22:50'),
(109, 'Order Management', 'order-view', 'admin', '2024-04-29 09:22:50', '2024-04-29 09:22:50'),
(110, 'Order Management', 'order-update', 'admin', '2024-04-29 09:22:50', '2024-04-29 09:22:50');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `plan_histories`
--

CREATE TABLE `plan_histories` (
  `id` bigint UNSIGNED NOT NULL,
  `plan_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `referral_level` int NOT NULL DEFAULT '0',
  `withdraw_limit` float(10,2) NOT NULL DEFAULT '0.00',
  `listing_limit` int NOT NULL DEFAULT '0',
  `flash_sale_limit` int NOT NULL,
  `amount` decimal(8,2) NOT NULL,
  `validity_at` timestamp NOT NULL,
  `status` enum('active','expired','cancelled') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `charge_type` enum('percentage','amount') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'amount',
  `charge_value` float(10,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `plugins`
--

CREATE TABLE `plugins` (
  `id` bigint UNSIGNED NOT NULL,
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'system',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(196) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `plugins`
--

INSERT INTO `plugins` (`id`, `icon`, `type`, `name`, `description`, `data`, `status`, `created_at`, `updated_at`) VALUES
(1, 'global/plugin/tawk.png', 'system', 'Tawk Chat', 'Free Instant Messaging system\n\n', '{\"widget_id\":\"1ggi9vm2o\",\"property_id\":\"635d5805b0d6371309cc36aa\"}', 0, NULL, '2023-09-02 11:27:02'),
(2, 'global/plugin/reCaptcha.png', 'system', 'Google reCaptcha', 'reCAPTCHA protects your website from fraud and abuse without creating friction\r\n\r\n\r\n\r\n', '{\"site_key\":\"6Lfp1VkqAAAAAIdfY1q4-bshFR2MhCqwkDv6Cq6t\",\"secret_key\":\"6Lfp1VkqAAAAAEf76eZlYMZw1iL7hvtpuGWrhy6J\"}', 0, NULL, '2025-12-20 05:17:01'),
(3, 'global/plugin/analytics.png', 'system', 'Google Analytics', 'Analytics will help you to collect data for your website\r\n\r\n\r\n\r\n', '{\"app_id\":\"G-XXXXXXXX\"}', 0, NULL, '2022-10-30 11:07:21'),
(4, 'global/plugin/fb.png', 'system', 'Facebook Messenger', 'Messenger is a proprietary instant messaging app and platform developed by Meta\n\n\n', '{\"page_id\":\"990335491009901\"}', 0, NULL, '2023-02-09 16:53:13'),
(5, 'global/plugin/vonage.png', 'sms', 'Vonage', 'Programmatically send and receive high volumes of SMS globally\n\n\n', '{\"from\":\"8801887094529\",\"api_key\":\"d67bcc94\",\"api_secret\":\"Gu5QVwrCZRSORjOs\"}', 0, NULL, '2023-12-26 00:56:45'),
(6, 'global/plugin/twilio.png', 'sms', 'Twilio', 'Build agility into your customer engagement\r\n\r\n\r\n', '{\"twilio_sid\":\"AC9620e699606601c99d920d795d053d83\",\"twilio_auth_token\":\"7b97976578e99b93d1dd1a0f2fbf0849\",\"twilio_phone\":\"+19292426081\"}', 0, NULL, '2023-12-31 04:26:09'),
(7, 'global/plugin/pusher.png', 'notification', 'Pusher', 'Leader In Realtime Technologies\r\n\r\n\r\n', '{\"pusher_app_id\":\"1989906\",\"pusher_app_key\":\"8fd704a774088f873495\",\"pusher_app_secret\":\"a86f810c7d6414196ec0\",\"pusher_app_cluster\":\"mt1\"}', 1, NULL, '2025-07-10 04:41:18');

-- --------------------------------------------------------

--
-- Table structure for table `portfolios`
--

CREATE TABLE `portfolios` (
  `id` bigint UNSIGNED NOT NULL,
  `level` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `portfolio_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `minimum_transactions` int NOT NULL,
  `bonus` int NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `push_notification_templates`
--

CREATE TABLE `push_notification_templates` (
  `id` bigint UNSIGNED NOT NULL,
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `for` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'User',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message_body` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `short_codes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `push_notification_templates`
--

INSERT INTO `push_notification_templates` (`id`, `icon`, `name`, `code`, `for`, `title`, `message_body`, `short_codes`, `status`, `created_at`, `updated_at`) VALUES
(1, 'user-plus', 'New User', 'new_user', 'Admin', 'New account registered.', '[[message]]', '[\"[[full_name]]\",\"[[message]]\"]', 1, NULL, '2024-04-07 18:40:50'),
(3, 'newspaper', 'Manual Payment request', 'manual_payment_request', 'Admin', 'Manual Payment request', 'The manual payment request details:<br />\r\n[[txn]]<br />\r\n[[gateway_name]]<br />\r\n[[payment_amount]]', '[\"[[txn]]\",\"[[gateway_name]]\",\"[[payment_amount]]\"]', 1, NULL, NULL),
(4, 'wallet', 'Withdraw Request', 'withdraw_request ', 'Admin', 'Withdraw Request', 'New withdraw requested.', '[\"[[txn]]\",\"[[method_name]]\",\"[[withdraw_amount]]\"]', 1, NULL, NULL),
(5, 'check-circle', 'KYC Request', 'kyc_request', 'Admin', 'Kyc request from [[full_name]]', 'Kyc requested from\n[[full_name]].\n', '[\"[[full_name]]\",\"[[email]]\",\"[[kyc_type]]\"]', 1, NULL, NULL),
(6, 'check-circle', 'KYC Action', 'kyc_action', 'User', 'Your kyc request is [[status]].', 'Kyc request is [[status]].', '[\"[[status]]\"]', 1, NULL, NULL),
(10, 'wallet', 'Withdraw Request Action', 'withdraw_request_user', 'User', 'Withdraw request is\n[[status]].', 'Withdraw request is\n[[status]].', '[\"[[full_name]]\",\"[[message]]\",\"[[txn]]\",\"[[method_name]]\",\"[[withdraw_amount]]\",\"[[status]]\"]', 1, NULL, NULL),
(11, 'newspaper', 'Manual Payment request Action', 'user_manual_payment_request', 'User', 'Your payment is [[status]].', 'The manual payment request details:<br />\r\n[[message]]\r\n[[txn]]<br />\r\n[[gateway_name]]<br />\r\n[[payment_amount]]\r\n[[status]]\r\n', '[\"[[full_name]]\",\"[[message]]\",\"[[txn]]\",\"[[gateway_name]]\",\"[[payment_amount]]\",\"[[status]]\"]', 1, NULL, NULL),
(13, 'user-plus', 'New User', 'new_user', 'User', 'Account created successfully.', 'Thanks for joining us.<br />\r\n<br />\r\n[[message]]', '[\"[[full_name]]\",\"[[message]]\"]', 1, NULL, '2024-04-07 18:32:30'),
(42, 'message-circle', 'Support Ticket Created', 'support_ticket_created', 'Admin', '[[full_name]] \'s open a support ticket.', '[[full_name]] \'s open a support ticket.', '[\"[[full_name]]\"]', 1, NULL, NULL),
(43, 'message-circle', 'Support Ticket Reply', 'support_ticket_reply', 'Admin', '[[full_name]] \'s reply a ticket.', '[[full_name]] \'s reply a ticket.', '[\"[[full_name]]\"]', 1, NULL, NULL),
(44, 'message-circle', 'Support Ticket Reply', 'support_ticket_reply', 'User', 'Reply to \"[[title]]\" ticket.', 'Reply to \"[[title]]\" ticket.', '[\"[[title]]\"]', 1, NULL, NULL),
(45, 'gift', 'Plan Subscribed', 'plan_subscribed', 'User', 'Success! You\'ve subscribed to [[plan_name]].\r\n', 'Success! You\'ve subscribed to [[plan_name]].\r\n', '[\"[[username]]\",\"[[plan_name]]\",\"[[amount]]\",\"[[subscribed_at]]\"]', 1, NULL, NULL),
(46, 'gift', 'Plan Subscribed', 'plan_subscribed', 'Admin', '\"[[username]]\"\'s subscribed to \"[[plan_name]]\" plan. ', '\"[[username]]\"\'s subscribed to \"[[plan_name]]\" plan. ', '[\"[[username]]\",\"[[plan_name]]\",\"[[amount]]\",\"[[subscribed_at]]\"]', 1, NULL, NULL),
(47, 'gift', 'Plan Expired', 'plan_expired', 'User', 'Your [[plan_name]] subscription has expired. Reactivate your plan now.', 'Your [[plan_name]] subscription has expired. Reactivate your plan now.', '[\"[[plan_name]]\",\"[[expired_at]]\"]', 1, NULL, NULL),
(50, 'shopping-cart', 'Order Payment Completed', 'order_payment_completed', 'User', 'Payment Successful - Order [[order_number]]', 'Your payment for order [[order_number]] has been successfully completed. Thank you for shopping with us!', '[\"[[order_number]]\",\"[[payment_date]]\",\"[[payment_amount]]\"]', 1, '2025-03-15 02:01:21', '2025-03-15 02:01:21'),
(51, 'package', 'Waiting for Delivery - Seller', 'waiting_for_delivery_seller', 'User', 'Action Required: Add Delivery Items for Order [[order_number]]', 'The order [[order_number]] is waiting for delivery. Please add the necessary delivery items to complete the process.', '[\"[[order_number]]\",\"[[update_items_link]]\"]', 1, '2025-03-20 02:51:14', '2025-03-20 02:51:14'),
(52, 'user-plus', 'Referral Bonus', 'referral_bonus', 'User', '[[full_name]] accepted your referral invitation.', 'You have received  [[currency]][[bonus_amount]]', '[\"[[full_name]]\",\"[[bonus_amount]]\",\"[[currency]]\"]', 1, NULL, '2024-04-07 18:32:30');

-- --------------------------------------------------------

--
-- Table structure for table `recent_searches`
--

CREATE TABLE `recent_searches` (
  `id` int NOT NULL,
  `query` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `count` int NOT NULL DEFAULT '0',
  `user_id` int DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `referral_links`
--

CREATE TABLE `referral_links` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `referral_program_id` int UNSIGNED NOT NULL,
  `code` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `referral_programs`
--

CREATE TABLE `referral_programs` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `uri` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `lifetime_minutes` int NOT NULL DEFAULT '10080',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `referral_programs`
--

INSERT INTO `referral_programs` (`id`, `name`, `uri`, `lifetime_minutes`, `created_at`, `updated_at`) VALUES
(1, 'sign_up_referral', 'register', 10080, '2022-10-09 19:59:56', '2022-10-09 19:59:56');

-- --------------------------------------------------------

--
-- Table structure for table `referral_relationships`
--

CREATE TABLE `referral_relationships` (
  `id` int UNSIGNED NOT NULL,
  `referral_link_id` int NOT NULL,
  `user_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Super-Admin', 'admin', '2024-04-28 22:59:41', '2024-04-28 22:59:41');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `val` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` char(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'string',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `name`, `val`, `type`, `created_at`, `updated_at`) VALUES
(1, 'currency_symbol', '$', 'string', '2022-08-24 04:01:01', '2024-02-13 04:08:39'),
(2, 'site_title', 'Gamkon', 'string', '2022-08-24 04:01:01', '2025-07-08 08:48:01'),
(3, 'site_email', 'test@mail.com', 'string', '2022-08-24 04:01:01', '2023-03-28 15:50:43'),
(4, 'copyright_text', 'All rights reserved @tdevs 2022', 'string', '2022-08-24 04:01:01', '2022-08-24 04:01:01'),
(5, 'site_currency', 'USD', 'string', '2022-08-24 04:01:08', '2024-02-13 04:08:39'),
(6, 'login_bg', 'global/images/ho8rd8T2dhyve7GH1eMF.jpg', 'string', '2022-08-27 20:25:00', '2025-08-27 11:18:51'),
(7, 'site_logo', 'global/images/pz2qlLtDZ4GEgKcTlchk.svg', 'string', '2022-08-27 20:25:14', '2025-12-08 06:37:14'),
(8, 'site_favicon', 'global/images/9fJTejpVfj594n60OTmE.svg', 'string', '2022-08-27 20:25:14', '2025-12-08 06:36:57'),
(9, 'maintenance_mode', '0', 'boolean', '2022-09-20 08:29:38', '2025-08-02 04:09:45'),
(10, 'maintenance_title', 'Site is not under maintenance for big update with big price', 'string', '2022-09-20 08:29:38', '2023-07-31 22:58:23'),
(11, 'maintenance_text', 'Sorry for interrupting! The site will be live soon.', 'string', '2022-09-20 08:29:38', '2022-09-20 09:04:34'),
(16, 'referral_commission', '21', 'double', '2022-10-09 22:34:02', '2022-10-09 22:34:02'),
(17, 'referral_bonus', '10', 'double', '2022-10-10 08:17:10', '2022-11-10 18:56:34'),
(18, 'signup_bonus', '8', 'double', '2022-10-10 08:17:10', '2023-07-16 06:07:22'),
(19, 'email_verification', '0', 'boolean', '2022-10-11 23:14:39', '2025-12-22 05:23:38'),
(20, 'kyc_verification', '0', 'boolean', '2022-10-11 23:14:39', '2025-12-29 10:06:53'),
(21, 'fa_verification', '1', 'boolean', '2022-10-11 23:14:39', '2025-05-11 06:08:27'),
(22, 'account_creation', '1', 'boolean', '2022-10-11 23:14:39', '2025-08-20 11:25:26'),
(23, 'user_deposit', '1', 'boolean', '2022-10-11 23:14:39', '2024-02-12 23:31:47'),
(24, 'user_withdraw', '1', 'boolean', '2022-10-11 23:14:39', '2024-02-13 01:10:22'),
(25, 'sign_up_referral', '1', 'boolean', '2022-10-11 23:14:39', '2024-02-13 00:09:27'),
(26, 'referral_signup_bonus', '1', 'boolean', '2022-10-11 23:14:39', '2025-08-04 05:25:49'),
(28, 'deposit_referral_bounty', '1', 'boolean', '2022-10-11 23:14:39', '2024-02-13 01:10:25'),
(29, 'email_from_name', 'Gamkon', 'string', '2022-10-29 08:11:51', '2025-03-23 05:26:44'),
(30, 'email_from_address', 'tdevs.official@gmail.com', 'string', '2022-10-29 08:11:51', '2023-04-09 10:39:44'),
(31, 'email_footer', 'Best Regard, \r\nTeam of  [[msg]]', 'string', '2022-10-29 08:11:51', '2022-10-29 10:15:30'),
(32, 'mailing_driver', 'smtp', 'string', '2022-10-29 08:11:51', '2022-10-29 08:50:36'),
(33, 'mail_host', 'localhost', 'string', '2022-10-29 08:11:51', '2025-07-26 06:11:45'),
(34, 'mail_port', '1025', 'integer', '2022-10-29 08:11:51', '2025-07-26 06:11:45'),
(35, 'mail_secure', 'tls', 'string', '2022-10-29 08:11:51', '2023-02-15 05:26:49'),
(36, 'mail_username', '69fa361cf9c51d', 'string', '2022-10-29 09:05:23', '2025-04-15 10:39:27'),
(37, 'mail_password', '62858a49eddb2f', 'string', '2022-10-29 09:05:23', '2025-04-15 10:39:27'),
(38, 'site_animation', '0', 'boolean', '2022-11-06 04:24:22', '2025-07-13 11:36:41'),
(39, 'support_email', 'test@mail.com', 'string', '2022-11-07 02:29:03', '2023-03-28 15:50:43'),
(42, 'secret_key', '1212secret', 'string', '2022-11-13 19:32:48', '2023-07-28 09:30:45'),
(43, 'transfer_status', '1', 'boolean', '2022-11-16 02:16:07', '2024-02-13 01:10:24'),
(44, 'back_to_top', '1', 'boolean', '2022-11-16 02:16:07', '2025-07-08 06:22:03'),
(45, 'referral_deposit_bonus', '2.4', 'double', '2023-02-03 21:39:35', '2023-02-03 21:39:35'),
(46, 'site_timezone', 'Asia/Dhaka', 'string', '2023-02-15 02:26:05', '2023-02-17 20:41:46'),
(47, 'debug_mode', '0', 'boolean', '2023-02-15 08:07:46', '2025-12-08 06:37:47'),
(50, 'deposit_level', '1', 'boolean', NULL, '2024-03-07 00:16:51'),
(53, 'home_redirect', '/', 'string', '2023-05-21 02:16:02', '2023-05-24 05:10:49'),
(55, 'send_money_day_limit', '14', 'int', '2023-05-24 05:07:21', '2023-05-24 05:07:21'),
(56, 'withdraw_day_limit', '500', 'int', '2023-05-24 05:07:21', '2023-07-20 10:42:42'),
(58, 'referral_code_limit', '10', 'integer', '2023-06-11 14:56:07', '2023-06-11 14:56:07'),
(59, 'site_currency_type', 'fiat', 'string', '2023-07-20 06:18:23', '2023-08-13 09:38:25'),
(60, 'primary_color', '#ff5463', 'string', NULL, '2025-12-08 06:58:19'),
(61, 'secondary_color', '#28042f', 'string', NULL, '2023-12-06 03:48:42'),
(63, 'language_switcher', '1', 'boolean', '2023-12-11 21:22:54', '2025-04-06 10:42:54'),
(64, 'default_mode', 'light', 'string', '2023-12-11 21:38:04', '2024-08-07 22:06:45'),
(68, 'inactive_account_disabled', '1', 'string', '2023-12-20 03:31:58', '2023-12-20 03:31:58'),
(69, 'inactive_days', '30', 'string', '2023-12-20 03:31:58', '2023-12-20 03:31:58'),
(70, 'inactive_account_fees', '0', 'string', '2023-12-20 03:31:58', '2023-12-20 03:32:25'),
(71, 'fee_amount', '5', 'string', '2023-12-20 03:31:58', '2023-12-20 03:31:58'),
(72, 'otp_verification', '0', 'boolean', '2023-12-26 01:14:10', '2024-10-12 08:57:29'),
(81, 'referral_rules', '[{\"icon\":\"fa-copy\",\"title\":\"Copy the Link\",\"description\":\"Copy the link and Send it to whoever you want to invite\"},{\"icon\":\"fa-paper-plane\",\"title\":\"Send Invitation\",\"description\":\"Send your referral link to friends and tell them how useful is!\"},{\"icon\":\"fa-user-plus\",\"title\":\"Registration\",\"description\":\"Let your friends register to our services using your personal referral code!\"},{\"icon\":\"fa-gift\",\"title\":\"Get your Reward\",\"description\":\"Invite your friends, When they sign up you will get bonus.\"}]', 'json', '2022-08-24 04:01:01', '2024-09-23 06:08:55'),
(83, 'subscription_plan_level', '1', 'boolean', NULL, '2024-08-14 04:58:55'),
(85, 'site_logo_height', '36', 'string', '2024-03-18 04:16:41', '2025-08-03 05:45:12'),
(86, 'site_logo_width', '133', 'string', '2024-03-18 04:16:41', '2025-08-03 05:45:03'),
(87, 'site_admin_prefix', 'admin', 'string', '2024-03-18 04:16:41', '2024-06-06 22:32:54'),
(96, 'kyc_deposit', '1', 'boolean', '2024-03-31 00:12:50', '2025-04-07 04:31:20'),
(97, 'kyc_fund_transfer', '1', 'boolean', '2024-03-31 00:12:50', '2024-10-15 11:39:10'),
(102, 'kyc_withdraw', '1', 'boolean', '2024-03-31 00:12:50', '2024-10-15 11:39:10'),
(103, 'referral_rules_visibility', '1', 'string', '2024-05-16 04:54:52', '2024-09-23 05:55:54'),
(104, 'gdpr_status', '1', 'boolean', '2024-05-18 04:57:09', '2025-12-08 08:10:28'),
(105, 'gdpr_text', 'Please allow us to collect data to improve our website.', 'string', '2024-05-18 04:57:09', '2025-07-10 04:05:12'),
(106, 'gdpr_button_label', 'Learn More', 'string', '2024-05-18 04:57:10', '2024-05-18 04:57:10'),
(107, 'gdpr_button_url', '/privacy-policy', 'string', '2024-05-18 04:57:10', '2024-05-18 04:57:10'),
(108, 'session_lifetime', '120', 'string', '2024-05-19 11:19:39', '2024-05-19 21:41:01'),
(110, 'meta_title', 'Digi Bank', 'string', '2024-05-31 21:55:49', '2024-05-31 21:55:49'),
(111, 'meta_description', 'Discover Gamkon - The premier marketplace for gamers to buy, sell, and trade gaming products with secure payment options. Connect with fellow gamers, find rare items, and stay updated with the latest gaming trends all in one trusted platform.', 'string', '2024-05-31 21:55:49', '2025-04-07 03:37:38'),
(112, 'meta_keywords', 'game, digital marketplace', 'string', '2024-05-31 21:55:49', '2025-04-07 03:37:38'),
(113, 'ads_system', '0', 'boolean', '2024-08-07 21:57:49', '2024-08-07 21:57:49'),
(114, 'link_ads_price', '1.50', 'double', '2024-09-24 02:33:54', '2024-09-24 02:33:54'),
(115, 'image_ads_price', '2.50', 'double', '2024-09-24 02:33:54', '2024-09-24 02:33:54'),
(116, 'script_ads_price', '3.50', 'double', '2024-09-24 02:33:54', '2024-09-24 02:33:54'),
(117, 'youtube_ads_price', '4.25', 'double', '2024-09-24 02:33:54', '2024-09-24 02:33:54'),
(118, 'link_ads_amount', '1.51', 'double', '2024-09-24 02:33:54', '2024-09-24 02:33:54'),
(119, 'image_ads_amount', '1.52', 'double', '2024-09-24 02:33:54', '2024-09-24 02:33:54'),
(120, 'script_ads_amount', '1.53', 'double', '2024-09-24 02:33:54', '2024-09-24 02:33:54'),
(121, 'youtube_ads_amount', '1.54', 'double', '2024-09-24 02:33:54', '2024-09-24 02:33:54'),
(122, 'user_ads_post', '1', 'boolean', '2024-09-24 02:39:16', '2024-09-24 08:59:17'),
(123, 'ads_auto_approval', '1', 'boolean', '2024-09-24 02:39:16', '2024-09-24 02:39:16'),
(124, 'account_number_prefix', 'DGB', 'string', '2024-10-06 12:15:18', '2024-10-06 12:15:18'),
(125, 'kyc_ads', '1', 'boolean', '2024-10-10 06:49:25', '2024-10-15 11:39:10'),
(126, 'ads_bonus_system', '0', 'boolean', '2024-10-12 10:45:21', '2024-10-12 11:14:19'),
(127, 'ads_bonus_delay_days', '2', 'double', '2024-10-12 10:45:21', '2024-10-12 10:45:21'),
(128, 'ads_bonus_delay_hours', '48', 'double', '2024-10-12 10:46:48', '2024-10-12 10:47:12'),
(129, 'delivery_method', '[\"auto\",\"manual\"]', 'json', NULL, '2025-07-28 09:57:53'),
(130, 'delivery_speed', 'instant', 'string', NULL, '2025-04-08 11:49:29'),
(131, 'is_flash_sale', '1', 'int', '2025-03-05 09:12:25', '2025-03-05 09:18:33'),
(132, 'flash_sale_date', '2025-03-31', 'date', '2025-03-05 09:18:33', '2025-03-05 09:18:49'),
(133, 'coupon_approval', '0', 'boolean', '2025-03-05 09:18:33', '2025-04-07 03:43:33'),
(135, 'flash_sale_status', '1', 'string', '2025-03-16 06:16:07', '2025-08-04 05:05:08'),
(136, 'flash_sale_start_date', '2025-07-08T12:16', 'string', '2025-03-16 06:16:07', '2025-07-08 10:27:57'),
(137, 'flash_sale_end_date', '2026-01-09T12:21', 'string', '2025-03-16 06:16:07', '2025-12-24 04:25:30'),
(138, 'site_logo_dark', 'global/images/HBvCIMacePA1AqwYJGad.svg', 'string', '2022-08-27 20:25:14', '2025-12-08 06:37:14'),
(139, 'subscribed_user_first_order_bonus', '1', 'boolean', '2025-04-05 04:32:20', '2025-08-14 09:54:36'),
(140, 'subscribed_user_first_order_bonus_type', 'fixed', 'double', '2025-04-05 04:32:20', '2025-04-05 04:33:29'),
(141, 'subscribed_user_first_order_bonus_amount', '10', 'double', '2025-04-05 04:32:20', '2025-04-07 04:22:07'),
(142, 'referral_level_free_user', '1', 'double', '2025-04-05 04:32:20', '2025-04-05 04:32:20'),
(143, 'subscribed_user_first_order_bonus_message', 'Join our email list and be first to know about exciting sales, the best in books, gifting and more\r\n\r\n                        Plus get 10% off your next purchase.', 'string', '2025-04-05 04:56:50', '2025-04-07 04:22:07'),
(144, 'subscribed_user_first_order_bonus_title', 'Subscribe & Enjoy', 'string', '2025-04-07 04:08:27', '2025-04-07 04:22:07'),
(145, 'subscribed_user_first_order_bonus_header', '10% off', 'string', '2025-04-07 04:08:27', '2025-04-07 04:22:07'),
(146, 'site_dark_logo', 'global/images/Zq7dLBAxaq13yeqpxEUM.png', 'string', '2022-08-27 20:25:14', '2025-03-25 05:12:54'),
(147, 'listing_approval', '0', 'boolean', '2025-04-13 09:41:56', '2025-07-15 11:21:01'),
(148, 'kyc_purchase', '1', 'boolean', '2025-04-17 04:05:32', '2025-06-16 06:41:55'),
(149, 'google_secret_key', '', 'string', '2025-06-18 05:30:32', '2025-06-18 05:30:32'),
(150, 'google_client_id', '', 'string', '2025-06-18 05:30:32', '2025-06-18 05:30:32'),
(151, 'facebook_secret_key', 'secret', 'string', '2025-06-18 05:30:32', '2025-06-18 05:30:32'),
(152, 'facebook_client_id', 'secret', 'string', '2025-06-18 05:30:32', '2025-06-18 05:30:32'),
(153, 'twitter_secret_key', 'secret', 'string', '2025-06-18 05:30:32', '2025-06-18 05:30:32'),
(154, 'twitter_client_id', 'secret', 'string', '2025-06-18 05:30:32', '2025-06-18 05:30:32'),
(155, 'preload', '1', 'boolean', '2025-06-19 04:55:31', '2025-06-19 04:55:31'),
(156, 'preloader_status', '1', 'boolean', '2025-06-19 04:56:11', '2025-07-08 06:21:01'),
(158, 'product_order_level', '1', 'boolean', '2025-06-29 09:15:35', '2025-06-29 09:15:44'),
(159, 'seller_register_kyc', '0', 'boolean', '2025-07-23 12:07:46', '2025-12-29 10:07:19'),
(160, 'order_review_approval', '0', 'boolean', '2025-07-26 05:23:58', '2025-07-26 05:30:20'),
(161, 'google_social_login', '1', 'boolean', '2025-08-02 03:48:30', '2025-12-09 11:28:16'),
(162, 'facebook_social_login', '1', 'boolean', '2025-08-02 03:48:30', '2025-12-09 11:28:16'),
(163, 'kyc_buyer_deposit', '0', 'boolean', '2025-08-19 10:03:26', '2025-08-19 10:03:26'),
(164, 'kyc_seller_deposit', '1', 'boolean', '2025-08-19 10:03:27', '2025-08-19 10:07:05'),
(165, 'kyc_seller_withdraw', '1', 'boolean', '2025-08-19 10:03:27', '2025-12-29 10:08:33'),
(166, 'kyc_buyer_withdraw', '0', 'boolean', '2025-08-19 10:03:27', '2025-08-19 10:03:27'),
(167, 'buyer_withdraw', '1', 'boolean', '2025-08-21 08:05:44', '2025-08-21 08:52:21'),
(168, 'seller_withdraw', '1', 'boolean', '2025-08-21 08:05:44', '2025-08-21 08:06:14'),
(169, 'buyer_deposit', '1', 'boolean', '2025-08-21 08:41:36', '2025-12-20 05:07:05'),
(170, 'seller_deposit', '1', 'boolean', '2025-08-21 08:41:36', '2025-08-21 08:52:21'),
(171, 'sitemap_enable', '1', 'boolean', '2025-12-18 10:47:08', '2025-12-18 10:47:38');

-- --------------------------------------------------------

--
-- Table structure for table `set_tunes`
--

CREATE TABLE `set_tunes` (
  `id` bigint UNSIGNED NOT NULL,
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tune` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `set_tunes`
--

INSERT INTO `set_tunes` (`id`, `icon`, `name`, `tune`, `status`, `created_at`, `updated_at`) VALUES
(1, 'global/tune-icon/bewitched.png', 'Bewitched', 'global/tune/bewitched.mp3', 1, NULL, '2023-05-26 05:37:38'),
(2, 'global/tune-icon/crunchy.png', 'Crunchy', 'global/tune/crunchy.mp3', 0, NULL, '2023-05-26 05:37:38'),
(3, 'global/tune-icon/expert_notification.png', 'Expert Notification', 'global/tune/expert_notification.mp3', 0, NULL, '2023-05-26 05:37:38'),
(4, 'global/tune-icon/knock_knock.png', 'knock knock', 'global/tune/knock_knock.mp3', 0, NULL, '2023-05-26 05:37:38'),
(5, 'global/tune-icon/silencer.png', 'Silencer', 'global/tune/silencer.mp3', 0, NULL, '2023-05-26 05:37:38'),
(6, 'global/tune-icon/sticky.png', 'Sticky', 'global/tune/sticky.mp3', 0, NULL, '2023-05-26 05:37:38'),
(7, 'global/tune-icon/vopvoopvooop.png', 'Vopvoopvooop', 'global/tune/vopvoopvooop.mp3', 0, NULL, '2023-05-26 05:37:38');

-- --------------------------------------------------------

--
-- Table structure for table `sms_templates`
--

CREATE TABLE `sms_templates` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `for` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'User',
  `message_body` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `short_codes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sms_templates`
--

INSERT INTO `sms_templates` (`id`, `name`, `code`, `for`, `message_body`, `short_codes`, `status`, `created_at`, `updated_at`) VALUES
(1, 'New User', 'new_user', 'Admin', 'Thanks for joining us  [[full_name]]<br />\r\n [[message]]', '[\"[[full_name]]\",\"[[message]]\"]', 1, NULL, '2023-05-21 03:17:51'),
(3, 'User Account Disabled', 'user_account_disabled', 'Admin', 'Your account is disabled for a serious cause. Sorry! you\'re unable to use your account again.', '[]', 1, NULL, NULL),
(4, 'Manual Deposit request', 'manual_deposit_request', 'User', 'The manual deposit request details:<br />\r\n[[txn]]<br />\r\n[[gateway_name]]<br />\r\n[[deposit_amount]]', '[\"[[full_name]]\",\"[[txn]]\",\"[[gateway_name]]\",\"[[deposit_amount]]\",\"[[site_title]]\"]', 1, NULL, NULL),
(5, 'Withdraw Request', 'withdraw_request ', 'User', 'Withdraw Request details:<br />\r\n[[txn]]<br />\r\n[[method_name]]<br />\r\n[[withdraw_amount]]', '[\"[[full_name]]\",\"[[txn]]\",\"[[method_name]]\",\"[[withdraw_amount]]\",\"[[site_title]]\"]', 1, NULL, NULL),
(6, 'KYC Request', 'kyc_request', 'User', 'Thanks for joining our platform! ---  [[site_title]]<br />\n<br />\n[[full_name]]<br />\n[[email]]<br />\n<br />\nAs a member of our platform, you can mange your account, buy or sell cryptocurrency, invest and earn profits.<br />\n<br />\nFind out more about in - [[site_url]]', '[\"[[site_url]]\",\"[[site_title]]\",\"[[full_name]]\",\"[[email]]\",\"[[kyc_type]]\"]', 1, NULL, NULL),
(7, 'KYC Action', 'kyc_action', 'User', 'Thanks for joining our platform! ---  [[site_title]]<br />\r\n<br />\r\n[[message]]<br />\r\n[[full_name]]<br />\r\n[[email]]<br />\r\n<br />\r\nAs a member of our platform, you can mange your account, buy or sell cryptocurrency, invest and earn profits.<br />\r\n<br />\r\nFind out more about in - [[site_url]]', '[\"[[site_url]]\",\"[[site_title]]\",\"[[full_name]]\",\"[[email]]\",\"[[message]]\",\"[[kyc_type]]\"]', 1, NULL, NULL),
(10, 'Withdraw Request Action', 'withdraw_request_user', 'User', 'Withdraw Request details:<br />\r\n[[message]]<br />\r\n[[txn]]<br />\r\n[[method_name]]<br />\r\n[[withdraw_amount]]<br />\r\n[[status]]', '[\"[[full_name]]\",\"[[message]]\",\"[[txn]]\",\"[[method_name]]\",\"[[withdraw_amount]]\",\"[[site_title]]\",\"[[site_url]]\",\"[[status]]\"]', 1, NULL, NULL),
(11, 'Manual Deposit request Action', 'user_manual_deposit_request', 'User', 'The manual deposit request details:<br />\r\n[[message]]\r\n[[txn]]<br />\r\n[[gateway_name]]<br />\r\n[[deposit_amount]]\r\n[[status]]\r\n', '[\"[[full_name]]\",\"[[message]]\",\"[[txn]]\",\"[[gateway_name]]\",\"[[deposit_amount]]\",\"[[site_title]]\",\"[[site_url]]\",\"[[status]]\"]', 1, NULL, NULL),
(12, 'Otp Send', 'otp', 'User', 'Your OTP is  [[otp_code]]', '[\"[[otp_code]]\"]', 1, '2023-12-26 02:36:19', '2023-12-26 02:36:19'),
(13, 'Fund Transfer Request', 'fund_transfer_request', 'User', 'Your fund transfer request is [[status]]', '[\"[[full_name]]\",\"[[charge]]\",\"[[amount]]\",\"[[total_amount]]\",\"[[receiver_name]]\"]', 1, '2024-04-28 08:22:42', '2024-04-28 08:22:42'),
(27, 'Plan Subscribed', 'plan_subscribed', 'User', 'Your [[plan_name]] subscription has expired. Reactivate your plan now.', '[\"[[full_name]]\",\"[[status]]\",\"[[plan_name]]\",\"[[amount]]\",\"[[subscribed_at]]\"]', 1, '2024-04-28 08:22:42', '2024-04-28 08:22:42'),
(28, 'Ads Post', 'ads_post', 'User', 'Your ads is [[status]].', '[\"[[full_name]]\",\"[[ads_title]]\",\"[[status]]\"]', 1, '2024-04-28 08:22:42', '2024-04-28 08:22:42');

-- --------------------------------------------------------

--
-- Table structure for table `socials`
--

CREATE TABLE `socials` (
  `id` bigint UNSIGNED NOT NULL,
  `icon_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `class_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `position` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subscriptions`
--

CREATE TABLE `subscriptions` (
  `id` bigint UNSIGNED NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subscription_plans`
--

CREATE TABLE `subscription_plans` (
  `id` bigint UNSIGNED NOT NULL,
  `name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(8,2) NOT NULL,
  `flash_sale_limit` int NOT NULL,
  `validity` int NOT NULL,
  `listing_limit` int NOT NULL DEFAULT '0',
  `referral_level` int NOT NULL DEFAULT '0',
  `badge` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_featured` tinyint(1) NOT NULL,
  `features` json NOT NULL,
  `withdraw_limit` float(10,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `charge_type` enum('percentage','amount') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `charge_value` decimal(10,2) DEFAULT '0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `designation` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `picture` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `star` float(5,1) NOT NULL DEFAULT '0.0',
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `locale_id` int NOT NULL DEFAULT '0',
  `locale` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `themes`
--

CREATE TABLE `themes` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('landing','site') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'landing',
  `status` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `themes`
--

INSERT INTO `themes` (`id`, `name`, `type`, `status`, `created_at`, `updated_at`) VALUES
(14, 'default', 'site', 1, '2023-07-04 12:47:28', '2025-12-29 03:48:34'),
(15, 'accxone', 'site', 0, '2023-07-04 12:47:28', '2025-12-29 03:48:34');

-- --------------------------------------------------------

--
-- Table structure for table `tickets`
--

CREATE TABLE `tickets` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `attachments` json DEFAULT NULL,
  `priority` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'low',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `is_resolved` tinyint(1) NOT NULL DEFAULT '0',
  `is_locked` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `from_user_id` int UNSIGNED DEFAULT NULL,
  `order_id` int DEFAULT NULL,
  `plan_id` bigint DEFAULT NULL,
  `from_model` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'User',
  `target_id` int DEFAULT NULL,
  `target_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_level` tinyint(1) DEFAULT '0',
  `tnx` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `charge` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `final_amount` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `method` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pay_currency` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pay_amount` double DEFAULT NULL,
  `manual_field_data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `approval_cause` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `avatar` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_type` enum('seller','buyer') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'buyer',
  `plan_id` bigint DEFAULT NULL,
  `validity_at` timestamp NULL DEFAULT NULL,
  `first_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `gender` enum('male','female','other','') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `city` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `zip_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `balance` float(10,2) NOT NULL DEFAULT '0.00',
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `close_reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `ref_id` int DEFAULT NULL,
  `kyc` tinyint(1) NOT NULL DEFAULT '0',
  `google2fa_secret` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `two_fa` tinyint(1) NOT NULL DEFAULT '0',
  `deposit_status` tinyint(1) NOT NULL DEFAULT '1',
  `withdraw_status` tinyint(1) NOT NULL DEFAULT '1',
  `transfer_status` tinyint(1) NOT NULL DEFAULT '1',
  `otp_status` tinyint(1) NOT NULL DEFAULT '1',
  `referral_status` tinyint(1) NOT NULL DEFAULT '1',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone_verified` tinyint(1) NOT NULL DEFAULT '0',
  `otp` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `total_sold` int DEFAULT '0',
  `total_purchased` int DEFAULT '0',
  `total_amount_sold` decimal(10,2) DEFAULT '0.00',
  `total_amount_purchased` decimal(10,2) DEFAULT '0.00',
  `total_reviews` int DEFAULT '0',
  `avg_rating` decimal(3,1) DEFAULT '0.0',
  `show_following_follower_list` tinyint(1) DEFAULT '1',
  `accept_profile_chat` tinyint(1) DEFAULT '1',
  `topup_balance` float(10,2) NOT NULL DEFAULT '0.00',
  `current_plan_id` int DEFAULT NULL,
  `portfolio_id` int DEFAULT NULL,
  `portfolios` json DEFAULT NULL,
  `about` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `is_popular` tinyint NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_kycs`
--

CREATE TABLE `user_kycs` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `kyc_id` bigint UNSIGNED NOT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_valid` tinyint(1) NOT NULL DEFAULT '0',
  `status` enum('pending','approved','rejected') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_navigations`
--

CREATE TABLE `user_navigations` (
  `id` bigint UNSIGNED NOT NULL,
  `visible_to` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `position` int DEFAULT '0',
  `translation` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_navigations`
--

INSERT INTO `user_navigations` (`id`, `visible_to`, `url`, `type`, `name`, `position`, `translation`, `created_at`, `updated_at`) VALUES
(1, 'seller', NULL, 'dashboard', 'Dashboard', 1, NULL, '2025-08-14 04:22:06', '2025-08-14 11:38:59'),
(2, 'seller', NULL, 'listing_manage', 'Listing', 2, NULL, '2025-08-14 04:22:06', '2025-08-14 11:38:59'),
(3, 'seller', NULL, 'sold_items', 'Sold Items', 3, NULL, '2025-08-14 04:22:06', '2025-08-14 11:38:50'),
(4, 'buyer', NULL, 'purchased_items', 'Purchased Items', 121, NULL, '2025-08-14 04:22:06', '2025-08-14 04:22:06'),
(5, 'seller', NULL, 'history_manage', 'History', 4, NULL, '2025-08-14 04:22:06', '2025-08-14 11:38:50'),
(6, 'seller', NULL, 'referral_manage', 'Referral', 5, NULL, '2025-08-14 04:22:06', '2025-08-14 11:38:50'),
(7, 'seller', NULL, 'subscription_history', 'Subscription History', 7, NULL, '2025-08-14 04:22:06', '2025-08-14 11:42:01'),
(8, 'seller', 'seller-subscription', 'packages', 'Seller Subscription', 6, NULL, '2025-08-14 04:22:06', '2025-08-21 06:35:24'),
(9, 'seller', NULL, 'payout_manage', 'Payout', 8, NULL, '2025-08-14 04:22:06', '2025-08-14 11:38:50'),
(10, 'seller', NULL, 'settings_manage', 'Settings', 9, NULL, '2025-08-14 04:22:06', '2025-08-14 11:38:50'),
(11, 'seller', NULL, 'followers', 'Followers', 10, NULL, '2025-08-14 04:22:06', '2025-08-14 11:38:50'),
(12, 'seller', NULL, 'wishlist', 'Wishlist', 11, NULL, '2025-08-14 04:22:06', '2025-08-14 11:38:50'),
(13, 'seller', NULL, 'following', 'Following', 12, NULL, '2025-08-14 04:22:06', '2025-08-14 11:38:50'),
(14, 'seller', NULL, 'support_ticket', 'Support Ticket', 13, NULL, '2025-08-14 04:22:06', '2025-08-14 11:38:50'),
(15, 'seller', NULL, 'logout', 'Logout', 14, NULL, '2025-08-14 04:22:06', '2025-08-14 11:38:50'),
(16, 'buyer', NULL, 'dashboard', 'Dashboard', 1, NULL, '2025-08-14 04:22:06', '2025-08-14 04:22:06'),
(17, 'buyer', NULL, 'history_manage', 'History', 200, NULL, '2025-08-14 04:22:06', '2025-08-14 04:22:06'),
(18, 'buyer', NULL, 'referral_manage', 'Referral', 300, NULL, '2025-08-14 04:22:06', '2025-08-14 04:22:06'),
(19, 'buyer', NULL, 'payout_manage', 'Payout', 400, NULL, '2025-08-14 04:22:06', '2025-08-14 04:22:06'),
(20, 'buyer', NULL, 'settings_manage', 'Settings', 500, NULL, '2025-08-14 04:22:06', '2025-08-14 11:39:35'),
(21, 'buyer', NULL, 'support_ticket', 'Support Ticket', 800, NULL, '2025-08-14 04:22:06', '2025-08-14 04:22:06');

-- --------------------------------------------------------

--
-- Table structure for table `withdrawal_schedules`
--

CREATE TABLE `withdrawal_schedules` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `withdrawal_schedules`
--

INSERT INTO `withdrawal_schedules` (`id`, `name`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Sunday', 1, NULL, '2023-06-23 14:22:05'),
(2, 'Monday', 1, NULL, '2023-06-23 14:22:05'),
(3, 'Tuesday', 1, NULL, '2023-06-23 14:22:05'),
(4, 'Wednesday', 1, NULL, '2023-06-23 14:22:05'),
(5, 'Thursday', 1, NULL, '2023-06-23 14:22:05'),
(6, 'Friday', 1, NULL, '2023-06-23 14:22:05'),
(7, 'Saturday', 1, NULL, '2023-06-23 14:22:05');

-- --------------------------------------------------------

--
-- Table structure for table `withdraw_accounts`
--

CREATE TABLE `withdraw_accounts` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `withdraw_method_id` bigint UNSIGNED NOT NULL,
  `method_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `credentials` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `withdraw_methods`
--

CREATE TABLE `withdraw_methods` (
  `id` bigint UNSIGNED NOT NULL,
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'manual',
  `gateway_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `rate` double NOT NULL,
  `required_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `required_time_format` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `charge` double NOT NULL,
  `charge_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `min_withdraw` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `max_withdraw` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `fields` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admins_email_unique` (`email`);

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `chats`
--
ALTER TABLE `chats`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `cron_jobs`
--
ALTER TABLE `cron_jobs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cron_job_logs`
--
ALTER TABLE `cron_job_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `custom_css`
--
ALTER TABLE `custom_css`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `delivery_items`
--
ALTER TABLE `delivery_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `deposit_methods`
--
ALTER TABLE `deposit_methods`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `email_templates`
--
ALTER TABLE `email_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email_templates_code_unique` (`code`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `favorite_seller`
--
ALTER TABLE `favorite_seller`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `followers`
--
ALTER TABLE `followers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gateways`
--
ALTER TABLE `gateways`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `gateways_gateway_code_unique` (`gateway_code`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `kycs`
--
ALTER TABLE `kycs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kycs_name_unique` (`name`);

--
-- Indexes for table `landing_contents`
--
ALTER TABLE `landing_contents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `landing_pages`
--
ALTER TABLE `landing_pages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `languages`
--
ALTER TABLE `languages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `languages_locale_unique` (`locale`);

--
-- Indexes for table `level_referrals`
--
ALTER TABLE `level_referrals`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `listings`
--
ALTER TABLE `listings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `listing_analysis`
--
ALTER TABLE `listing_analysis`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `listing_galleries`
--
ALTER TABLE `listing_galleries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `listing_reviews`
--
ALTER TABLE `listing_reviews`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `login_activities`
--
ALTER TABLE `login_activities`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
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
-- Indexes for table `navigations`
--
ALTER TABLE `navigations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `page_settings`
--
ALTER TABLE `page_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `page_settings_key_unique` (`key`);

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
-- Indexes for table `plan_histories`
--
ALTER TABLE `plan_histories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `plugins`
--
ALTER TABLE `plugins`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `portfolios`
--
ALTER TABLE `portfolios`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `push_notification_templates`
--
ALTER TABLE `push_notification_templates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `recent_searches`
--
ALTER TABLE `recent_searches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `referral_links`
--
ALTER TABLE `referral_links`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `referral_links_referral_program_id_user_id_unique` (`referral_program_id`,`user_id`),
  ADD KEY `referral_links_code_index` (`code`);

--
-- Indexes for table `referral_programs`
--
ALTER TABLE `referral_programs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `referral_relationships`
--
ALTER TABLE `referral_relationships`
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
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `set_tunes`
--
ALTER TABLE `set_tunes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sms_templates`
--
ALTER TABLE `sms_templates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `socials`
--
ALTER TABLE `socials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `subscriptions_email_unique` (`email`);

--
-- Indexes for table `subscription_plans`
--
ALTER TABLE `subscription_plans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `themes`
--
ALTER TABLE `themes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `transactions_tnx_unique` (`tnx`),
  ADD KEY `transactions_user_id_index` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_username_unique` (`username`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `user_kycs`
--
ALTER TABLE `user_kycs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_navigations`
--
ALTER TABLE `user_navigations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `withdrawal_schedules`
--
ALTER TABLE `withdrawal_schedules`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `withdraw_accounts`
--
ALTER TABLE `withdraw_accounts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `withdraw_methods`
--
ALTER TABLE `withdraw_methods`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `chats`
--
ALTER TABLE `chats`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cron_jobs`
--
ALTER TABLE `cron_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `cron_job_logs`
--
ALTER TABLE `cron_job_logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `custom_css`
--
ALTER TABLE `custom_css`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `delivery_items`
--
ALTER TABLE `delivery_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `deposit_methods`
--
ALTER TABLE `deposit_methods`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `email_templates`
--
ALTER TABLE `email_templates`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `followers`
--
ALTER TABLE `followers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `gateways`
--
ALTER TABLE `gateways`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kycs`
--
ALTER TABLE `kycs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `landing_contents`
--
ALTER TABLE `landing_contents`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=679;

--
-- AUTO_INCREMENT for table `landing_pages`
--
ALTER TABLE `landing_pages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=307;

--
-- AUTO_INCREMENT for table `languages`
--
ALTER TABLE `languages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `level_referrals`
--
ALTER TABLE `level_referrals`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `listings`
--
ALTER TABLE `listings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `listing_analysis`
--
ALTER TABLE `listing_analysis`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `listing_galleries`
--
ALTER TABLE `listing_galleries`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `listing_reviews`
--
ALTER TABLE `listing_reviews`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `login_activities`
--
ALTER TABLE `login_activities`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `navigations`
--
ALTER TABLE `navigations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=70;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pages`
--
ALTER TABLE `pages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=377;

--
-- AUTO_INCREMENT for table `page_settings`
--
ALTER TABLE `page_settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=111;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `plan_histories`
--
ALTER TABLE `plan_histories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `plugins`
--
ALTER TABLE `plugins`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `portfolios`
--
ALTER TABLE `portfolios`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `push_notification_templates`
--
ALTER TABLE `push_notification_templates`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `recent_searches`
--
ALTER TABLE `recent_searches`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `referral_links`
--
ALTER TABLE `referral_links`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `referral_programs`
--
ALTER TABLE `referral_programs`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `referral_relationships`
--
ALTER TABLE `referral_relationships`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=172;

--
-- AUTO_INCREMENT for table `set_tunes`
--
ALTER TABLE `set_tunes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `sms_templates`
--
ALTER TABLE `sms_templates`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `socials`
--
ALTER TABLE `socials`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `subscriptions`
--
ALTER TABLE `subscriptions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `subscription_plans`
--
ALTER TABLE `subscription_plans`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `themes`
--
ALTER TABLE `themes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `tickets`
--
ALTER TABLE `tickets`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_kycs`
--
ALTER TABLE `user_kycs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_navigations`
--
ALTER TABLE `user_navigations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `withdrawal_schedules`
--
ALTER TABLE `withdrawal_schedules`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `withdraw_accounts`
--
ALTER TABLE `withdraw_accounts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `withdraw_methods`
--
ALTER TABLE `withdraw_methods`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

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
