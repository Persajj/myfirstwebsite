-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 13, 2026 at 06:52 AM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sti_queue_management_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `offices`
--

CREATE TABLE `offices` (
  `id` int(11) NOT NULL,
  `office_name` varchar(100) NOT NULL,
  `status` enum('active','inactive') DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `offices`
--

INSERT INTO `offices` (`id`, `office_name`, `status`) VALUES
(1, 'Registrar', 'active'),
(2, 'Cashier', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `queues`
--

CREATE TABLE `queues` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `office_id` int(11) NOT NULL,
  `transaction_id` int(11) NOT NULL,
  `queue_number` varchar(20) NOT NULL,
  `queue_date` date NOT NULL,
  `status` enum('waiting','serving','completed','cancelled') DEFAULT 'waiting',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `called_at` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `queues`
--

INSERT INTO `queues` (`id`, `user_id`, `office_id`, `transaction_id`, `queue_number`, `queue_date`, `status`, `created_at`, `called_at`, `completed_at`) VALUES
(10, 1, 2, 5, '0', '2026-11-12', 'completed', '2026-11-12 11:12:55', '2026-11-12 19:13:23', '2026-11-12 19:15:12'),
(11, 1, 1, 1, '0', '2026-11-12', 'cancelled', '2026-11-12 11:13:05', NULL, NULL),
(12, 1, 2, 5, 'C1', '2026-11-12', 'completed', '2026-11-12 11:15:56', '2026-11-12 19:16:15', '2026-11-12 19:16:28'),
(13, 1, 2, 5, 'C2', '2026-11-12', 'cancelled', '2026-11-12 11:16:54', '2026-11-12 19:17:43', NULL),
(14, 1, 1, 1, 'R1', '2026-11-12', 'cancelled', '2026-11-12 13:51:47', '2026-11-12 22:05:49', NULL),
(15, 1, 2, 4, 'C3', '2026-11-24', 'waiting', '2026-11-24 08:32:36', NULL, NULL),
(16, 1, 2, 5, 'C4', '2026-12-12', 'waiting', '2026-12-12 10:25:19', NULL, NULL),
(17, 1, 1, 2, 'R2', '2026-12-12', 'waiting', '2026-12-12 10:25:45', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` int(11) NOT NULL,
  `office_id` int(11) NOT NULL,
  `transaction_name` varchar(150) NOT NULL,
  `status` enum('active','inactive') DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `office_id`, `transaction_name`, `status`) VALUES
(1, 1, 'Certificate of Registration (COR)', 'active'),
(2, 1, 'Transcript of Records (TOR)', 'active'),
(3, 1, 'School Records Request', 'active'),
(4, 2, 'Tuition Fee Payment', 'active'),
(5, 2, 'Other School Payments', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `school_id` varchar(50) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('student','staff','admin') NOT NULL,
  `office_id` int(11) DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `school_id`, `username`, `email`, `password`, `role`, `office_id`, `status`, `created_at`) VALUES
(1, 'jasper', '123456789', 'testsub1', 'admin@gmail.com', '$2y$12$qQ9jOGaZuaAcmySPmQa7xe9kedWziyDrZRDpJGC.uyHfRWjWHz.4O', 'student', NULL, 'active', '2026-11-12 04:29:49'),
(4, 'System Administrator', 'ADMIN001', 'admin', 'admin@sti.edu', '$2y$12$6esZEqNyLjJYs.triqwz7uKlQef4FKtOuc3K3AjReOWSlB1hwQDCq', 'admin', NULL, 'active', '2026-11-12 08:56:04'),
(5, 'teststaff', '111111', 'teststaff', 'teststaff@gmail.com', '$2y$12$mFUsHfuHIU8WFvGfHDkEIO/IoyAGMHDSNgE0hSvZsNXHxhd.33yp.', 'staff', NULL, 'active', '2026-11-12 08:58:49'),
(6, 'teststaff2', 'teststaff2', 'teststaff2', 'teststaff2@gmail.com', '$2y$12$pXKQHkkiZwKVHN9LIvxoMe5xJ/ar0txoBHwUp/aJCB1IMb7.CPWFO', 'staff', NULL, 'active', '2026-11-12 12:33:56');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `offices`
--
ALTER TABLE `offices`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `queues`
--
ALTER TABLE `queues`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `office_id` (`office_id`),
  ADD KEY `transaction_id` (`transaction_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `office_id` (`office_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `school_id` (`school_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `offices`
--
ALTER TABLE `offices`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `queues`
--
ALTER TABLE `queues`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `queues`
--
ALTER TABLE `queues`
  ADD CONSTRAINT `queues_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `queues_ibfk_2` FOREIGN KEY (`office_id`) REFERENCES `offices` (`id`),
  ADD CONSTRAINT `queues_ibfk_3` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`);

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`office_id`) REFERENCES `offices` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
