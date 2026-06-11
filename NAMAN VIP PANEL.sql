-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 24, 2024 at 01:40 AM
-- Server version: 10.6.17-MariaDB-cll-lve
-- PHP Version: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `database_username`
--

-- --------------------------------------------------------

--
-- Table structure for table `files`
--

CREATE TABLE `files` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `path` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `files`
--

INSERT INTO `files` (`id`, `name`, `path`, `created_at`, `updated_at`) VALUES
(1, 'libpl_droidsonroids_gif.so', 'public/file/libpl_droidsonroids_gif.so', '2024-05-22 03:27:15', '2024-05-22 15:43:28');

-- --------------------------------------------------------

--
-- Table structure for table `function_code`
--

CREATE TABLE `function_code` (
  `id_path` int(11) NOT NULL,
  `NAMAN_SINGH` varchar(15) NOT NULL,
  `Online` varchar(5) NOT NULL,
  `Bullet` varchar(5) DEFAULT NULL,
  `Esp` varchar(5) DEFAULT NULL,
  `Aimbot` varchar(5) DEFAULT NULL,
  `Memory` varchar(5) DEFAULT NULL,
  `ModName` varchar(123) DEFAULT NULL,
  `Maintenance` varchar(250) DEFAULT NULL,
  `ftext` varchar(250) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `item` varchar(6) DEFAULT NULL,
  `SilentAim` varchar(6) DEFAULT NULL,
  `Setting` varchar(6) DEFAULT NULL,
  `Hrs5` varchar(15) DEFAULT NULL,
  `Days1` varchar(15) DEFAULT NULL,
  `Days7` varchar(15) DEFAULT NULL,
  `Days15` varchar(15) DEFAULT NULL,
  `Days30` varchar(15) DEFAULT NULL,
  `Days60` varchar(15) DEFAULT NULL,
  `Currency` varchar(15) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `function_code`
--

INSERT INTO `function_code` (`id_path`, `NAMAN_SINGH`, `Online`, `Bullet`, `Esp`, `Aimbot`, `Memory`, `ModName`, `Maintenance`, `ftext`, `status`, `item`, `SilentAim`, `Setting`, `Hrs5`, `Days1`, `Days7`, `Days15`, `Days30`, `Days60`, `Currency`, `created_at`, `updated_at`) VALUES
(1, 'NAMAN_SINGH', 'false', 'false', 'false', 'true', 'false', 'NAMAN SINGH MOD OP', '', 'PLEASE BE SAFE', 'Anti-Cheat Is High...!', 'false', 'false', 'false', '100', '259', '450', '750', '699', '8', '₹', '2024-05-23 17:08:56', '2024-06-15 03:58:29');

-- --------------------------------------------------------

--
-- Table structure for table `history`
--

CREATE TABLE `history` (
  `id_history` int(11) NOT NULL,
  `keys_id` varchar(33) DEFAULT NULL,
  `user_do` varchar(33) DEFAULT NULL,
  `info` mediumtext NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `history`
--

INSERT INTO `history` (`id_history`, `keys_id`, `user_do`, `info`, `created_at`, `updated_at`) VALUES
(1, '1', 'Shiva', 'PUBG|4wJTN|5|1', '2024-06-16 02:08:16', '2024-06-16 02:08:16'),
(2, '2', 'Shiva', 'PUBG|VMqGO|5|1', '2024-06-16 02:08:16', '2024-06-16 02:08:16');

-- --------------------------------------------------------

--
-- Table structure for table `keys_code`
--

CREATE TABLE `keys_code` (
  `id_keys` int(11) NOT NULL,
  `game` varchar(32) NOT NULL,
  `user_key` varchar(32) DEFAULT NULL,
  `duration` int(11) DEFAULT NULL,
  `expired_date` datetime DEFAULT NULL,
  `max_devices` int(11) DEFAULT NULL,
  `devices` mediumtext DEFAULT NULL,
  `status` tinyint(1) DEFAULT 1,
  `registrator` varchar(32) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `key_reset_time` varchar(1) DEFAULT NULL,
  `key_reset_token` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `keys_code`
--

INSERT INTO `keys_code` (`id_keys`, `game`, `user_key`, `duration`, `expired_date`, `max_devices`, `devices`, `status`, `registrator`, `created_at`, `updated_at`, `key_reset_time`, `key_reset_token`) VALUES
(1, 'PUBG', '4wJTNu0aKQ', 5, NULL, 1, NULL, 1, 'Shiva', '2024-06-16 02:08:16', '2024-06-16 02:08:16', '3', 'ahQEC7MYiADW3L1kG9K5yjmppVmZPoGwC3xZdkyNntW26eT9uIswecRThnrz5BdxXU82F'),
(2, 'PUBG', 'VMqGOnTPot', 5, NULL, 1, NULL, 1, 'Shiva', '2024-06-16 02:08:16', '2024-06-16 02:08:16', '3', 'OaRQjdiMj7BtDvp0SK72b2uX3gHNGUewxfRHs5E4VWO1yITkerQK19m5hzZpicLSI08AL');

-- --------------------------------------------------------

--
-- Table structure for table `referral_code`
--

CREATE TABLE `referral_code` (
  `id_reff` int(11) NOT NULL,
  `code` varchar(128) DEFAULT NULL,
  `Ucode` varchar(101) DEFAULT NULL,
  `set_saldo` int(11) DEFAULT NULL,
  `set_level` int(2) DEFAULT NULL,
  `used_limit` int(4) DEFAULT NULL,
  `max_limit` int(3) DEFAULT NULL,
  `used_by` varchar(66) DEFAULT NULL,
  `created_by` varchar(66) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `referral_code`
--

INSERT INTO `referral_code` (`id_reff`, `code`, `Ucode`, `set_saldo`, `set_level`, `used_limit`, `max_limit`, `used_by`, `created_by`, `created_at`, `updated_at`) VALUES
(2, '272331da10b2e17d1be5dfc49b5a1965', 'RwCMY', 100, 1, NULL, 1, NULL, 'Shiva', '2024-06-16 02:12:50', '2024-06-16 02:12:50');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_users` int(11) NOT NULL,
  `fullname` varchar(155) DEFAULT NULL,
  `username` varchar(66) NOT NULL,
  `level` int(11) DEFAULT 2,
  `saldo` int(11) DEFAULT NULL,
  `status` tinyint(1) DEFAULT 1,
  `uplink` varchar(66) DEFAULT NULL,
  `password` varchar(155) NOT NULL,
  `image` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `loginDevices` varchar(150) DEFAULT NULL,
  `loginRsetTime` varchar(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_users`, `fullname`, `username`, `level`, `saldo`, `status`, `uplink`, `password`, `image`, `created_at`, `updated_at`, `loginDevices`, `loginRsetTime`) VALUES
(1, 'SHIVA Verma', 'NAMAN', 1, 2146377707, 1, 'NAMAN', '$2y$08$sL/kvJeCw0w7cz8Ct62T6OQsYlD1b4BZojsU.KcfRDiuf2h2zmRjm', 'IMG_20240515_013509_657.jpg', '2024-05-27 15:02:30', '2024-06-15 02:43:48', 'Linux-Android10-K', '3');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `files`
--
ALTER TABLE `files`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `function_code`
--
ALTER TABLE `function_code`
  ADD PRIMARY KEY (`id_path`),
  ADD UNIQUE KEY `NAMAN_SINGH` (`NAMAN_SINGH`);

--
-- Indexes for table `history`
--
ALTER TABLE `history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indexes for table `keys_code`
--
ALTER TABLE `keys_code`
  ADD PRIMARY KEY (`id_keys`),
  ADD UNIQUE KEY `user_key` (`user_key`);

--
-- Indexes for table `referral_code`
--
ALTER TABLE `referral_code`
  ADD PRIMARY KEY (`id_reff`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_users`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `files`
--
ALTER TABLE `files`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

--
-- AUTO_INCREMENT for table `history`
--
ALTER TABLE `history`
  MODIFY `id_history` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `keys_code`
--
ALTER TABLE `keys_code`
  MODIFY `id_keys` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `referral_code`
--
ALTER TABLE `referral_code`
  MODIFY `id_reff` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_users` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
