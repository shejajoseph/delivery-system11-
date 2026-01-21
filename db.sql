-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mer. 21 jan. 2026 à 21:08
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `deliverysystem`
--

-- --------------------------------------------------------

--
-- Structure de la table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` int(11) NOT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `action` varchar(255) DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `admin_users`
--

CREATE TABLE `admin_users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `admin_users`
--

INSERT INTO `admin_users` (`id`, `name`, `email`, `password`) VALUES
(1, 'Admin One', 'admin1@deliverysystem.rw', '$2y$10$d.yhvK5Yq48a7IUnIR53euyQzyfkazJIB093AfiMOUW7gOawRPZAa'),
(2, 'Admin Two', 'admin2@deliverysystem.rw', '$2y$10$P.cBcD11Mdl4W4.wQL4AP.g2w2c6.cSiCxIlFtcIgeNPW/biAVYTq');

-- --------------------------------------------------------

--
-- Structure de la table `clients`
--

CREATE TABLE `clients` (
  `user_id` int(11) NOT NULL,
  `address` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `clients`
--

INSERT INTO `clients` (`user_id`, `address`) VALUES
(7, 'KG 123 Street, Nyarugenge, Kigali'),
(8, 'KN 456 Avenue, Gasabo, Kigali'),
(9, 'KD 789 Road, Kicukiro, Kigali');

-- --------------------------------------------------------

--
-- Structure de la table `customer_preferences`
--

CREATE TABLE `customer_preferences` (
  `id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `delivery_time_slot` varchar(50) DEFAULT NULL,
  `contactless` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `customer_preferences`
--

INSERT INTO `customer_preferences` (`id`, `client_id`, `delivery_time_slot`, `contactless`) VALUES
(1, 7, '09:00-12:00', 1),
(2, 8, '14:00-17:00', 0),
(3, 9, '08:00-11:00', 1);

-- --------------------------------------------------------

--
-- Structure de la table `delivery_metrics`
--

CREATE TABLE `delivery_metrics` (
  `id` int(11) NOT NULL,
  `driver_id` int(11) DEFAULT NULL,
  `orders_completed` int(11) DEFAULT NULL,
  `average_delivery_time` decimal(5,2) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `drivers`
--

CREATE TABLE `drivers` (
  `user_id` int(11) NOT NULL,
  `vehicle_type` varchar(50) DEFAULT NULL,
  `license_number` varchar(50) DEFAULT NULL,
  `availability` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `drivers`
--

INSERT INTO `drivers` (`user_id`, `vehicle_type`, `license_number`, `availability`) VALUES
(5, 'Motorcycle', 'DL-RW-2024-001', 1),
(6, 'Car (Sedan)', 'DL-RW-2024-002', 1);

-- --------------------------------------------------------

--
-- Structure de la table `driver_locations`
--

CREATE TABLE `driver_locations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `driver_id` bigint(20) UNSIGNED NOT NULL,
  `lat` double NOT NULL,
  `lng` double NOT NULL,
  `ts` int(10) UNSIGNED NOT NULL,
  `meta` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`meta`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `driver_shifts`
--

CREATE TABLE `driver_shifts` (
  `id` int(11) NOT NULL,
  `driver_id` int(11) NOT NULL,
  `shift_start` datetime DEFAULT NULL,
  `shift_end` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `driver_tracking`
--

CREATE TABLE `driver_tracking` (
  `id` int(11) NOT NULL,
  `driver_id` int(11) NOT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `timestamp` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `driver_tracking`
--

INSERT INTO `driver_tracking` (`id`, `driver_id`, `latitude`, `longitude`, `timestamp`) VALUES
(1, 5, -1.9526000, 30.0673000, '2025-12-31 17:50:14'),
(2, 5, -1.9383000, 30.0630000, '2025-12-31 17:55:14'),
(3, 5, -1.9434000, 30.0632000, '2025-12-31 18:00:14'),
(4, 5, -1.9436000, 30.0558000, '2025-12-31 18:05:14'),
(5, 5, -1.9427000, 30.0691000, '2025-12-31 18:10:14'),
(6, 6, -1.9429000, 30.0579000, '2025-12-31 17:50:14'),
(7, 6, -1.9392000, 30.0703000, '2025-12-31 17:55:14'),
(8, 6, -1.9537000, 30.0521000, '2025-12-31 18:00:14'),
(9, 6, -1.9533000, 30.0568000, '2025-12-31 18:05:14'),
(10, 6, -1.9374000, 30.0710000, '2025-12-31 18:10:14');

-- --------------------------------------------------------

--
-- Structure de la table `earnings`
--

CREATE TABLE `earnings` (
  `id` int(11) NOT NULL,
  `driver_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `date` date DEFAULT curdate(),
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `handover_tokens`
--

CREATE TABLE `handover_tokens` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `token` varchar(50) NOT NULL,
  `used` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `incidents`
--

CREATE TABLE `incidents` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `driver_id` int(11) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `status` enum('open','resolved') DEFAULT 'open',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `inventory`
--

CREATE TABLE `inventory` (
  `id` int(11) NOT NULL,
  `store_id` int(11) NOT NULL,
  `item_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `quantity` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `inventory`
--

INSERT INTO `inventory` (`id`, `store_id`, `item_name`, `description`, `price`, `quantity`) VALUES
(1, 3, 'Fresh Tomatoes (kg)', 'Locally grown, organic tomatoes', 2500.00, 50),
(2, 3, 'Onions (kg)', 'Golden onions, premium quality', 1500.00, 80),
(3, 3, 'Lettuce (head)', 'Fresh crisp lettuce', 1000.00, 40),
(4, 3, 'Potatoes (kg)', 'White potatoes for cooking', 1200.00, 100),
(5, 3, 'Carrots (kg)', 'Orange carrots, sweet and crunchy', 1800.00, 35),
(6, 4, 'Salt (1kg)', 'Refined cooking salt', 800.00, 200),
(7, 4, 'Sugar (1kg)', 'White granulated sugar', 2000.00, 150),
(8, 4, 'Flour (2kg)', 'Wheat flour for baking', 3500.00, 60),
(9, 4, 'Rice (5kg)', 'Long grain white rice', 8000.00, 40),
(10, 4, 'Oil (1L)', 'Cooking oil, vegetable blend', 5000.00, 30),
(11, 4, 'Beans (1kg)', 'Dried beans, red variety', 3000.00, 50),
(12, 3, 'LSD', 'Drug', 500.00, 100);

-- --------------------------------------------------------

--
-- Structure de la table `languages`
--

CREATE TABLE `languages` (
  `id` int(11) NOT NULL,
  `code` varchar(10) NOT NULL,
  `name` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `legal_documents`
--

CREATE TABLE `legal_documents` (
  `id` int(11) NOT NULL,
  `title` varchar(100) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `type` enum('terms','privacy','policy') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `store_id` int(11) NOT NULL,
  `driver_id` int(11) DEFAULT NULL,
  `status` enum('pending','assigned','in_transit','delivered','cancelled') DEFAULT 'pending',
  `payment_status` varchar(50) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `delivery_lat` double DEFAULT NULL,
  `delivery_lng` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `orders`
--

INSERT INTO `orders` (`id`, `client_id`, `store_id`, `driver_id`, `status`, `payment_status`, `total_amount`, `created_at`, `updated_at`, `delivery_lat`, `delivery_lng`) VALUES
(1, 7, 3, NULL, 'pending', NULL, 15000.00, '2025-12-31 17:10:14', '2025-12-31 17:10:14', NULL, NULL),
(2, 8, 3, 5, 'assigned', NULL, 8500.00, '2025-12-31 17:10:14', '2025-12-31 17:10:14', NULL, NULL),
(3, 9, 3, 5, 'in_transit', NULL, 12000.00, '2025-12-31 17:10:14', '2025-12-31 17:10:14', NULL, NULL),
(4, 7, 3, 6, 'delivered', NULL, 9500.00, '2025-12-31 17:10:14', '2025-12-31 17:10:14', NULL, NULL),
(5, 8, 3, 6, 'delivered', NULL, 18500.00, '2025-12-31 17:10:14', '2025-12-31 17:10:14', NULL, NULL),
(6, 9, 3, NULL, 'pending', NULL, 2200.00, '2026-01-10 17:57:14', '2026-01-10 17:57:14', NULL, NULL),
(7, 9, 3, NULL, 'pending', NULL, 1500.00, '2026-01-10 19:29:32', '2026-01-10 19:29:32', NULL, NULL),
(8, 8, 3, NULL, 'assigned', NULL, 2000.00, '2026-01-17 10:38:49', '2026-01-21 19:37:26', NULL, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `inventory_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `inventory_id`, `quantity`, `price`) VALUES
(1, 1, 3, 5, 1000.00),
(2, 1, 5, 3, 1800.00),
(3, 2, 9, 4, 8000.00),
(4, 2, 6, 3, 800.00),
(5, 3, 10, 5, 5000.00),
(6, 3, 5, 1, 1800.00),
(7, 3, 7, 3, 2000.00),
(8, 4, 5, 1, 1800.00),
(9, 4, 4, 3, 1200.00),
(10, 4, 9, 3, 8000.00),
(11, 4, 2, 4, 1500.00),
(12, 5, 5, 5, 1800.00),
(13, 5, 4, 3, 1200.00),
(14, 6, 4, 1, 1200.00),
(15, 6, 3, 1, 1000.00),
(16, 7, 2, 1, 1500.00),
(17, 8, 12, 1, 500.00),
(18, 8, 2, 1, 1500.00);

-- --------------------------------------------------------

--
-- Structure de la table `order_meta`
--

CREATE TABLE `order_meta` (
  `order_id` int(11) NOT NULL,
  `delivery_start` datetime DEFAULT NULL,
  `delivery_end` datetime DEFAULT NULL,
  `payment_type` varchar(50) DEFAULT NULL,
  `payment_status` varchar(50) DEFAULT NULL,
  `payment_amount` decimal(10,2) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `qr_token_hash` varchar(64) DEFAULT NULL,
  `qr_issued_at` datetime DEFAULT NULL,
  `qr_used_at` datetime DEFAULT NULL,
  `confirm_otp_code` varchar(10) DEFAULT NULL,
  `confirm_otp_hash` varchar(64) DEFAULT NULL,
  `confirm_otp_issued_at` datetime DEFAULT NULL,
  `confirm_otp_confirmed_at` datetime DEFAULT NULL,
  `confirm_qr_token` varchar(64) DEFAULT NULL,
  `confirm_qr_token_hash` varchar(64) DEFAULT NULL,
  `confirm_qr_issued_at` datetime DEFAULT NULL,
  `confirm_qr_confirmed_at` datetime DEFAULT NULL,
  `delivered_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `order_meta`
--

INSERT INTO `order_meta` (`order_id`, `delivery_start`, `delivery_end`, `payment_type`, `payment_status`, `payment_amount`, `notes`, `qr_token_hash`, `qr_issued_at`, `qr_used_at`, `confirm_otp_code`, `confirm_otp_hash`, `confirm_otp_issued_at`, `confirm_otp_confirmed_at`, `confirm_qr_token`, `confirm_qr_token_hash`, `confirm_qr_issued_at`, `confirm_qr_confirmed_at`, `delivered_at`) VALUES
(6, NULL, NULL, NULL, NULL, NULL, NULL, '197b16ea073d0bb5090a1d0dd3e476194e3cd33cf09ca0363c2bb00d10104fe9', '2026-01-10 21:24:29', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(7, NULL, NULL, NULL, NULL, NULL, NULL, 'fc7632f209f7fa2d865255fb8fcd403aa21bd7488449139af0b55f0706761779', '2026-01-10 21:29:37', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(8, NULL, NULL, NULL, NULL, NULL, NULL, 'a0dd448e91a124d819d0033ef7da6b73db8a107d27bb5c4bf6f84a345c6f457f', '2026-01-21 21:37:32', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `payment_methods`
--

CREATE TABLE `payment_methods` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `type` enum('mobile_money','card','cash') NOT NULL,
  `details` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `payment_methods`
--

INSERT INTO `payment_methods` (`id`, `user_id`, `type`, `details`) VALUES
(1, 7, 'mobile_money', '+250788333001'),
(2, 7, 'cash', 'Cash on delivery'),
(3, 8, 'mobile_money', '+250788333002'),
(4, 8, 'cash', 'Cash on delivery'),
(5, 9, 'mobile_money', '+250788333003'),
(6, 9, 'cash', 'Cash on delivery');

-- --------------------------------------------------------

--
-- Structure de la table `permissions`
--

CREATE TABLE `permissions` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `ratings`
--

CREATE TABLE `ratings` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `driver_id` int(11) DEFAULT NULL,
  `store_id` int(11) DEFAULT NULL,
  `rating` int(11) NOT NULL CHECK (`rating` between 1 and 5),
  `feedback` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `roles`
--

INSERT INTO `roles` (`id`, `name`) VALUES
(1, 'admin'),
(4, 'client'),
(3, 'driver'),
(2, 'store');

-- --------------------------------------------------------

--
-- Structure de la table `role_permissions`
--

CREATE TABLE `role_permissions` (
  `id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `site_content`
--

CREATE TABLE `site_content` (
  `id` int(11) NOT NULL,
  `content_key` varchar(120) NOT NULL,
  `content_value` text NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `site_content`
--

INSERT INTO `site_content` (`id`, `content_key`, `content_value`, `updated_at`) VALUES
(1, 'marketplace_hero_title', 'Marketplace', '2026-01-17 11:25:38'),
(2, 'marketplace_hero_subtitle', 'Choose a store and get fast delivery in Kigali.', '2026-01-17 11:25:38'),
(3, 'marketplace_delivery_title', 'Delivery Options', '2026-01-17 11:25:38'),
(4, 'marketplace_delivery_subtitle', 'Flexible delivery that fits your day.', '2026-01-17 11:25:38'),
(5, 'marketplace_stores_title', 'Stores', '2026-01-17 11:25:38'),
(6, 'marketplace_products_title', 'Platform Products', '2026-01-17 11:25:38');

-- --------------------------------------------------------

--
-- Structure de la table `stores`
--

CREATE TABLE `stores` (
  `user_id` int(11) NOT NULL,
  `store_name` varchar(100) NOT NULL,
  `business_number` varchar(50) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `latitude` double DEFAULT NULL,
  `longitude` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `stores`
--

INSERT INTO `stores` (`user_id`, `store_name`, `business_number`, `address`, `latitude`, `longitude`) VALUES
(3, 'Kigali Fresh Market', 'BN-2024-001', 'KG 456 Street, Kigali City Center', NULL, NULL),
(4, 'Mama\'s Kitchen Supply', 'BN-2024-002', 'KN 67 Avenue, Kimironko, Kigali', NULL, NULL),
(10, 'KicuStyle', '024478552', 'Kicukiro', NULL, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `support_comments`
--

CREATE TABLE `support_comments` (
  `id` int(11) NOT NULL,
  `ticket_id` int(11) NOT NULL,
  `author` varchar(50) DEFAULT NULL,
  `message` text NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `support_tickets`
--

CREATE TABLE `support_tickets` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'open',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `transactions`
--

CREATE TABLE `transactions` (
  `id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `currency` varchar(10) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `type` enum('payment','refund','wallet_credit','wallet_debit','topup') NOT NULL,
  `status` enum('pending','completed','failed') DEFAULT 'pending',
  `external_reference` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `transactions`
--

INSERT INTO `transactions` (`id`, `order_id`, `user_id`, `amount`, `currency`, `payment_method`, `type`, `status`, `external_reference`, `created_at`, `updated_at`) VALUES
(1, 1, 7, 15000.00, NULL, NULL, 'payment', 'completed', NULL, '2025-12-31 17:10:14', NULL),
(2, 2, 8, 8500.00, NULL, NULL, 'payment', 'completed', NULL, '2025-12-31 17:10:14', NULL),
(3, 3, 9, 12000.00, NULL, NULL, 'payment', 'completed', NULL, '2025-12-31 17:10:14', NULL),
(4, 4, 7, 9500.00, NULL, NULL, 'payment', 'completed', NULL, '2025-12-31 17:10:14', NULL),
(5, 5, 8, 18500.00, NULL, NULL, 'payment', 'completed', NULL, '2025-12-31 17:10:14', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `role_id`, `name`, `email`, `phone`, `password`, `created_at`, `updated_at`) VALUES
(1, 1, 'Admin One', 'admin1@deliverysystem.rw', NULL, '$2y$10$d.yhvK5Yq48a7IUnIR53euyQzyfkazJIB093AfiMOUW7gOawRPZAa', '2025-12-31 17:10:13', '2025-12-31 17:10:13'),
(2, 1, 'Admin Two', 'admin2@deliverysystem.rw', NULL, '$2y$10$P.cBcD11Mdl4W4.wQL4AP.g2w2c6.cSiCxIlFtcIgeNPW/biAVYTq', '2025-12-31 17:10:13', '2025-12-31 17:10:13'),
(3, 2, 'Kigali Fresh Market', 'store1@deliverysystem.rw', '+250788111001', '$2y$10$9Cfez9BaJEM9qj5.K7ZENOHCX51A1Fuf/JImyO0kMIx4dEr/iY1SO', '2025-12-31 17:10:13', '2025-12-31 17:10:13'),
(4, 2, 'Mama\'s Kitchen Supply', 'store2@deliverysystem.rw', '+250788111002', '$2y$10$mMw5FiuoLUIpa.Dym4Y7A.fmYZJVxCJ21DUSTUngc6ExPJ3mq4MPa', '2025-12-31 17:10:13', '2025-12-31 17:10:13'),
(5, 3, 'Jean Mukama', 'driver1@deliverysystem.rw', '+250788222001', '$2y$10$Svo./fbGp.orZN5eY5N3Ied1SaZ4HxIwUG4pa/1m3inS4fdjp7x3O', '2025-12-31 17:10:13', '2025-12-31 17:10:13'),
(6, 3, 'Marie Kubwimana', 'driver2@deliverysystem.rw', '+250788222002', '$2y$10$8227.GpOVYuL515annlMqOkbgbZKxO39WIoxV/9M3JSeZw1s..qpm', '2025-12-31 17:10:13', '2025-12-31 17:10:13'),
(7, 4, 'Patrick Habimana', 'client1@deliverysystem.rw', '07855421410', '$2y$10$iU5rrji9oYv8ImFwd9jOo.GOocAJCVI1ogSiMj8zcNlN4KemeOuS.', '2025-12-31 17:10:13', '2026-01-08 19:06:38'),
(8, 4, 'Grace Umutoni', 'client2@deliverysystem.rw', '+250788333002', '$2y$10$NQdOx/xzj.3tSbI9kSJA7OehK2acIUawG0CiH67najuL8f5BmyMPK', '2025-12-31 17:10:13', '2025-12-31 17:10:13'),
(9, 4, 'Emmanuel Niyigena', 'client3@deliverysystem.rw', '+250788333003', '$2y$10$CnyTHUf4.EtcfjJ8ZdxsOOTcw00WHMAtVr40tjRBWabpUdQULkTFa', '2025-12-31 17:10:13', '2025-12-31 17:10:13'),
(10, 2, 'Mwambutsa Davis Cyusa', 'mwambutsadavis2@gmail.com', '0784347503', '$2y$10$BgYltYDNlh9Z9R1FkNSTLO8NauO09Kj9fXn7B0yXykx752Fez1FRW', '2026-01-08 20:09:14', '2026-01-08 20:09:14');

-- --------------------------------------------------------

--
-- Structure de la table `user_consents`
--

CREATE TABLE `user_consents` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `document_id` int(11) NOT NULL,
  `accepted` tinyint(1) DEFAULT 0,
  `accepted_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `wallets`
--

CREATE TABLE `wallets` (
  `user_id` int(11) NOT NULL,
  `balance` decimal(10,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `wallets`
--

INSERT INTO `wallets` (`user_id`, `balance`) VALUES
(5, 153668.00),
(6, 247648.00),
(7, 88410.00),
(8, 97859.00),
(9, 77685.00);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Index pour la table `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Index pour la table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`user_id`);

--
-- Index pour la table `customer_preferences`
--
ALTER TABLE `customer_preferences`
  ADD PRIMARY KEY (`id`),
  ADD KEY `client_id` (`client_id`);

--
-- Index pour la table `delivery_metrics`
--
ALTER TABLE `delivery_metrics`
  ADD PRIMARY KEY (`id`),
  ADD KEY `driver_id` (`driver_id`);

--
-- Index pour la table `drivers`
--
ALTER TABLE `drivers`
  ADD PRIMARY KEY (`user_id`);

--
-- Index pour la table `driver_locations`
--
ALTER TABLE `driver_locations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `driver_id` (`driver_id`),
  ADD KEY `ts` (`ts`);

--
-- Index pour la table `driver_shifts`
--
ALTER TABLE `driver_shifts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `driver_id` (`driver_id`);

--
-- Index pour la table `driver_tracking`
--
ALTER TABLE `driver_tracking`
  ADD PRIMARY KEY (`id`),
  ADD KEY `driver_id` (`driver_id`);

--
-- Index pour la table `earnings`
--
ALTER TABLE `earnings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `driver_id` (`driver_id`);

--
-- Index pour la table `handover_tokens`
--
ALTER TABLE `handover_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`);

--
-- Index pour la table `incidents`
--
ALTER TABLE `incidents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `driver_id` (`driver_id`);

--
-- Index pour la table `inventory`
--
ALTER TABLE `inventory`
  ADD PRIMARY KEY (`id`),
  ADD KEY `store_id` (`store_id`);

--
-- Index pour la table `languages`
--
ALTER TABLE `languages`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `legal_documents`
--
ALTER TABLE `legal_documents`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `client_id` (`client_id`),
  ADD KEY `store_id` (`store_id`),
  ADD KEY `driver_id` (`driver_id`);

--
-- Index pour la table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `inventory_id` (`inventory_id`);

--
-- Index pour la table `order_meta`
--
ALTER TABLE `order_meta`
  ADD PRIMARY KEY (`order_id`);

--
-- Index pour la table `payment_methods`
--
ALTER TABLE `payment_methods`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Index pour la table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Index pour la table `ratings`
--
ALTER TABLE `ratings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `client_id` (`client_id`),
  ADD KEY `driver_id` (`driver_id`),
  ADD KEY `store_id` (`store_id`);

--
-- Index pour la table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Index pour la table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `role_id` (`role_id`),
  ADD KEY `permission_id` (`permission_id`);

--
-- Index pour la table `site_content`
--
ALTER TABLE `site_content`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `content_key` (`content_key`);

--
-- Index pour la table `stores`
--
ALTER TABLE `stores`
  ADD PRIMARY KEY (`user_id`);

--
-- Index pour la table `support_comments`
--
ALTER TABLE `support_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_support_comments_ticket_id` (`ticket_id`);

--
-- Index pour la table `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_support_tickets_user_id` (`user_id`);

--
-- Index pour la table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `role_id` (`role_id`);

--
-- Index pour la table `user_consents`
--
ALTER TABLE `user_consents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `document_id` (`document_id`);

--
-- Index pour la table `wallets`
--
ALTER TABLE `wallets`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `customer_preferences`
--
ALTER TABLE `customer_preferences`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `delivery_metrics`
--
ALTER TABLE `delivery_metrics`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `driver_locations`
--
ALTER TABLE `driver_locations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `driver_shifts`
--
ALTER TABLE `driver_shifts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `driver_tracking`
--
ALTER TABLE `driver_tracking`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT pour la table `earnings`
--
ALTER TABLE `earnings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `handover_tokens`
--
ALTER TABLE `handover_tokens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `incidents`
--
ALTER TABLE `incidents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `inventory`
--
ALTER TABLE `inventory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT pour la table `languages`
--
ALTER TABLE `languages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `legal_documents`
--
ALTER TABLE `legal_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT pour la table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT pour la table `payment_methods`
--
ALTER TABLE `payment_methods`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pour la table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `ratings`
--
ALTER TABLE `ratings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `role_permissions`
--
ALTER TABLE `role_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `site_content`
--
ALTER TABLE `site_content`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pour la table `support_comments`
--
ALTER TABLE `support_comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `support_tickets`
--
ALTER TABLE `support_tickets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT pour la table `user_consents`
--
ALTER TABLE `user_consents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `admin_users` (`id`);

--
-- Contraintes pour la table `clients`
--
ALTER TABLE `clients`
  ADD CONSTRAINT `clients_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Contraintes pour la table `customer_preferences`
--
ALTER TABLE `customer_preferences`
  ADD CONSTRAINT `customer_preferences_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `clients` (`user_id`);

--
-- Contraintes pour la table `delivery_metrics`
--
ALTER TABLE `delivery_metrics`
  ADD CONSTRAINT `delivery_metrics_ibfk_1` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`user_id`);

--
-- Contraintes pour la table `drivers`
--
ALTER TABLE `drivers`
  ADD CONSTRAINT `drivers_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Contraintes pour la table `driver_shifts`
--
ALTER TABLE `driver_shifts`
  ADD CONSTRAINT `driver_shifts_ibfk_1` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`user_id`);

--
-- Contraintes pour la table `driver_tracking`
--
ALTER TABLE `driver_tracking`
  ADD CONSTRAINT `driver_tracking_ibfk_1` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`user_id`);

--
-- Contraintes pour la table `earnings`
--
ALTER TABLE `earnings`
  ADD CONSTRAINT `earnings_ibfk_1` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`user_id`);

--
-- Contraintes pour la table `handover_tokens`
--
ALTER TABLE `handover_tokens`
  ADD CONSTRAINT `handover_tokens_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`);

--
-- Contraintes pour la table `incidents`
--
ALTER TABLE `incidents`
  ADD CONSTRAINT `incidents_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `incidents_ibfk_2` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`user_id`);

--
-- Contraintes pour la table `inventory`
--
ALTER TABLE `inventory`
  ADD CONSTRAINT `inventory_ibfk_1` FOREIGN KEY (`store_id`) REFERENCES `stores` (`user_id`);

--
-- Contraintes pour la table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `clients` (`user_id`),
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`store_id`) REFERENCES `stores` (`user_id`),
  ADD CONSTRAINT `orders_ibfk_3` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`user_id`);

--
-- Contraintes pour la table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`inventory_id`) REFERENCES `inventory` (`id`);

--
-- Contraintes pour la table `payment_methods`
--
ALTER TABLE `payment_methods`
  ADD CONSTRAINT `payment_methods_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Contraintes pour la table `ratings`
--
ALTER TABLE `ratings`
  ADD CONSTRAINT `ratings_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `ratings_ibfk_2` FOREIGN KEY (`client_id`) REFERENCES `clients` (`user_id`),
  ADD CONSTRAINT `ratings_ibfk_3` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`user_id`),
  ADD CONSTRAINT `ratings_ibfk_4` FOREIGN KEY (`store_id`) REFERENCES `stores` (`user_id`);

--
-- Contraintes pour la table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD CONSTRAINT `role_permissions_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`),
  ADD CONSTRAINT `role_permissions_ibfk_2` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`);

--
-- Contraintes pour la table `stores`
--
ALTER TABLE `stores`
  ADD CONSTRAINT `stores_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Contraintes pour la table `support_comments`
--
ALTER TABLE `support_comments`
  ADD CONSTRAINT `support_comments_fk_ticket` FOREIGN KEY (`ticket_id`) REFERENCES `support_tickets` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD CONSTRAINT `support_tickets_fk_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `transactions_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Contraintes pour la table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`);

--
-- Contraintes pour la table `user_consents`
--
ALTER TABLE `user_consents`
  ADD CONSTRAINT `user_consents_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `user_consents_ibfk_2` FOREIGN KEY (`document_id`) REFERENCES `legal_documents` (`id`);

--
-- Contraintes pour la table `wallets`
--
ALTER TABLE `wallets`
  ADD CONSTRAINT `wallets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
