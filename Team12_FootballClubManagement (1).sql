-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jul 16, 2025 at 01:31 AM
-- Server version: 10.11.13-MariaDB-0ubuntu0.24.04.1
-- PHP Version: 8.3.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `Team12_FootballClubManagement`
--

-- --------------------------------------------------------

--
-- Table structure for table `attends`
--

CREATE TABLE `attends` (
  `player_id` int(11) NOT NULL,
  `session_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attends`
--

INSERT INTO `attends` (`player_id`, `session_id`) VALUES
(1, 1),
(1, 6),
(2, 1),
(2, 6),
(3, 2),
(3, 7),
(4, 2),
(4, 7),
(5, 1),
(5, 6),
(6, 1),
(6, 6),
(7, 1),
(7, 6),
(8, 1),
(8, 2),
(8, 6),
(8, 7),
(9, 2),
(9, 3),
(9, 7),
(9, 8),
(10, 2),
(10, 3),
(10, 7),
(10, 8),
(11, 2),
(11, 7),
(12, 3),
(12, 8),
(13, 4),
(13, 9),
(14, 4),
(14, 9),
(15, 4),
(15, 9),
(17, 5),
(17, 10),
(18, 5),
(18, 10),
(19, 5),
(19, 10),
(20, 5),
(20, 10);

-- --------------------------------------------------------

--
-- Table structure for table `coach`
--

CREATE TABLE `coach` (
  `coach_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `coach`
--

INSERT INTO `coach` (`coach_id`, `name`, `email`) VALUES
(1, 'John Smith', 'john.smith@email.com'),
(2, 'Sarah Johnson', 'sarah.johnson@email.com'),
(3, 'Mike Brown', 'mike.brown@email.com'),
(4, 'Roberto Martinez', 'roberto.martinez@email.com'),
(5, 'Emma Thompson', 'emma.thompson@email.com'),
(6, 'Carlos Rodriguez', 'carlos.rodriguez@email.com'),
(7, 'Lisa Anderson', 'lisa.anderson@email.com'),
(8, 'David Kumar', 'david.kumar@email.com');

-- --------------------------------------------------------

--
-- Table structure for table `equipment`
--

CREATE TABLE `equipment` (
  `equipment_id` int(11) NOT NULL,
  `date_added` date NOT NULL,
  `name` varchar(100) NOT NULL,
  `equipment_condition` enum('excellent','good','fair','poor','damaged') DEFAULT 'good',
  `quantity` int(11) NOT NULL DEFAULT 1,
  `staff_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `equipment`
--

INSERT INTO `equipment` (`equipment_id`, `date_added`, `name`, `equipment_condition`, `quantity`, `staff_id`) VALUES
(1, '2024-01-15', 'Football Boots', 'excellent', 20, 1),
(2, '2024-01-20', 'Training Cones', 'good', 50, 1),
(3, '2024-02-01', 'Footballs', 'good', 15, 1),
(4, '2024-02-05', 'First Aid Kit', 'excellent', 3, 2),
(5, '2024-01-10', 'Goal Posts', 'excellent', 4, 1),
(6, '2024-01-12', 'Corner Flags', 'good', 8, 1),
(7, '2024-01-18', 'Training Bibs', 'good', 30, 1),
(8, '2024-01-25', 'Water Bottles', 'excellent', 25, 2),
(9, '2024-02-03', 'Stretchers', 'good', 2, 2),
(10, '2024-02-08', 'Whistles', 'excellent', 10, 3),
(11, '2024-02-10', 'Stopwatches', 'good', 5, 3),
(12, '2024-02-15', 'Agility Ladders', 'excellent', 6, 1),
(13, '2024-02-20', 'Goalkeeper Gloves', 'good', 12, 1),
(14, '2024-02-25', 'Shin Guards', 'excellent', 25, 1);

-- --------------------------------------------------------

--
-- Table structure for table `goals`
--

CREATE TABLE `goals` (
  `goal_id` int(11) NOT NULL,
  `minutes` int(11) NOT NULL,
  `match_id` int(11) DEFAULT NULL,
  `player_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `goals`
--

INSERT INTO `goals` (`goal_id`, `minutes`, `match_id`, `player_id`) VALUES
(1, 25, 1, 1),
(2, 67, 1, 5),
(3, 82, 1, 8),
(4, 15, 3, 1),
(5, 34, 3, 5),
(6, 56, 3, 2),
(7, 78, 3, 17),
(8, 89, 5, 13);

-- --------------------------------------------------------

--
-- Table structure for table `match_table`
--

CREATE TABLE `match_table` (
  `match_id` int(11) NOT NULL,
  `date` date NOT NULL,
  `home_team_id` int(11) DEFAULT NULL,
  `away_team_id` int(11) DEFAULT NULL,
  `home_score` int(11) DEFAULT 0,
  `away_score` int(11) DEFAULT 0,
  `status` enum('scheduled','in_progress','completed','cancelled','postponed') DEFAULT 'scheduled'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `match_table`
--

INSERT INTO `match_table` (`match_id`, `date`, `home_team_id`, `away_team_id`, `home_score`, `away_score`, `status`) VALUES
(1, '2024-03-01', 1, 2, 2, 1, 'completed'),
(2, '2024-03-05', 3, 4, 0, 0, 'completed'),
(3, '2024-03-10', 5, 1, 1, 3, 'completed'),
(4, '2024-03-15', 2, 3, 2, 2, 'completed'),
(5, '2024-03-20', 4, 5, 1, 0, 'completed'),
(6, '2024-07-25', 1, 3, 0, 0, 'scheduled'),
(7, '2024-07-30', 2, 4, 0, 0, 'scheduled'),
(8, '2024-08-05', 5, 3, 0, 0, 'scheduled'),
(9, '2024-08-10', 1, 4, 0, 0, 'scheduled'),
(10, '2024-08-15', 2, 5, 0, 0, 'scheduled');

-- --------------------------------------------------------

--
-- Table structure for table `pass`
--

CREATE TABLE `pass` (
  `pass_id` int(11) NOT NULL,
  `minutes` int(11) NOT NULL,
  `match_id` int(11) DEFAULT NULL,
  `player_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pass`
--

INSERT INTO `pass` (`pass_id`, `minutes`, `match_id`, `player_id`) VALUES
(1, 5, 1, 2),
(2, 12, 1, 6),
(3, 18, 1, 9),
(4, 23, 1, 10),
(5, 28, 1, 7),
(6, 35, 1, 11),
(7, 41, 1, 5),
(8, 47, 1, 8),
(9, 52, 1, 1),
(10, 58, 1, 2),
(11, 8, 2, 13),
(12, 15, 2, 10),
(13, 22, 2, 14),
(14, 29, 2, 11),
(15, 36, 2, 15),
(16, 43, 2, 9),
(17, 50, 2, 13),
(18, 57, 2, 10),
(19, 64, 2, 14),
(20, 71, 2, 9);

-- --------------------------------------------------------

--
-- Table structure for table `player`
--

CREATE TABLE `player` (
  `player_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `availability` enum('available','injured','suspended','unavailable') DEFAULT 'available',
  `position` varchar(50) NOT NULL,
  `team_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `player`
--

INSERT INTO `player` (`player_id`, `name`, `email`, `availability`, `position`, `team_id`) VALUES
(1, 'David Wilson', 'david.wilson@email.com', 'available', 'Forward', 1),
(2, 'Emma Davis', 'emma.davis@email.com', 'available', 'Midfielder', 1),
(3, 'James Miller', 'james.miller@email.com', 'injured', 'Defender', 2),
(4, 'Lisa Garcia', 'lisa.garcia@email.com', 'available', 'Goalkeeper', 2),
(5, 'Marcus Johnson', 'marcus.johnson@email.com', 'available', 'Forward', 1),
(6, 'Sophie Chen', 'sophie.chen@email.com', 'available', 'Midfielder', 1),
(7, 'Robert Taylor', 'robert.taylor@email.com', 'available', 'Defender', 1),
(8, 'Maria Santos', 'maria.santos@email.com', 'available', 'Goalkeeper', 1),
(9, 'Alex Thompson', 'alex.thompson@email.com', 'available', 'Forward', 2),
(10, 'Isabella Rodriguez', 'isabella.rodriguez@email.com', 'suspended', 'Midfielder', 2),
(11, 'Connor Williams', 'connor.williams@email.com', 'available', 'Defender', 2),
(12, 'Olivia Brown', 'olivia.brown@email.com', 'available', 'Midfielder', 2),
(13, 'Ethan Davis', 'ethan.davis@email.com', 'available', 'Forward', 3),
(14, 'Ava Wilson', 'ava.wilson@email.com', 'available', 'Midfielder', 3),
(15, 'Noah Martinez', 'noah.martinez@email.com', 'injured', 'Defender', 3),
(16, 'Chloe Anderson', 'chloe.anderson@email.com', 'available', 'Goalkeeper', 3),
(17, 'Liam Garcia', 'liam.garcia@email.com', 'available', 'Forward', 4),
(18, 'Mia Johnson', 'mia.johnson@email.com', 'available', 'Midfielder', 4),
(19, 'Owen Taylor', 'owen.taylor@email.com', 'available', 'Defender', 4),
(20, 'Zoe Miller', 'zoe.miller@email.com', 'unavailable', 'Goalkeeper', 4),
(21, 'Lucas Brown', 'lucas.brown@email.com', 'available', 'Forward', 5),
(22, 'Emma Wilson', 'emma.wilson@email.com', 'available', 'Midfielder', 5),
(23, 'Jack Davis', 'jack.davis@email.com', 'available', 'Defender', 5),
(24, 'Grace Martinez', 'grace.martinez@email.com', 'available', 'Goalkeeper', 5);

-- --------------------------------------------------------

--
-- Table structure for table `saves`
--

CREATE TABLE `saves` (
  `save_id` int(11) NOT NULL,
  `minutes` int(11) NOT NULL,
  `match_id` int(11) DEFAULT NULL,
  `player_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `saves`
--

INSERT INTO `saves` (`save_id`, `minutes`, `match_id`, `player_id`) VALUES
(1, 30, 1, 8),
(2, 45, 1, 4),
(3, 75, 1, 8),
(4, 22, 2, 12),
(5, 38, 2, 16),
(6, 67, 2, 12),
(7, 84, 2, 16),
(8, 42, 3, 19),
(9, 58, 3, 8),
(10, 73, 3, 19);

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `staff_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `contact` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`staff_id`, `name`, `contact`) VALUES
(1, 'Equipment Manager Tom', 'tom@email.com'),
(2, 'Medical Staff Jane', 'jane@email.com'),
(3, 'Assistant Coach Bob', 'bob@email.com'),
(4, 'Physiotherapist Alex', 'alex.physio@email.com'),
(5, 'Kit Manager Sarah', 'sarah.kit@email.com'),
(6, 'Groundskeeper Mike', 'mike.grounds@email.com'),
(7, 'Security Chief Paul', 'paul.security@email.com'),
(8, 'Media Officer Jenny', 'jenny.media@email.com');

-- --------------------------------------------------------

--
-- Table structure for table `team`
--

CREATE TABLE `team` (
  `team_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `team`
--

INSERT INTO `team` (`team_id`, `name`) VALUES
(1, 'Main Team'),
(2, 'Reserve Team A'),
(3, 'Youth Team 1'),
(4, 'Youth Team 2'),
(5, 'Reserve Team B'),
(6, 'U21 Team'),
(7, 'U18 Team'),
(8, 'U16 Team');

-- --------------------------------------------------------

--
-- Table structure for table `team_coach`
--

CREATE TABLE `team_coach` (
  `team_id` int(11) NOT NULL,
  `coach_id` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `role` varchar(50) DEFAULT 'head_coach'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `team_coach`
--

INSERT INTO `team_coach` (`team_id`, `coach_id`, `start_date`, `end_date`, `role`) VALUES
(1, 1, '2024-01-01', NULL, 'head_coach'),
(1, 6, '2024-01-15', NULL, 'assistant_coach'),
(2, 2, '2024-01-01', NULL, 'head_coach'),
(2, 7, '2024-01-15', NULL, 'assistant_coach'),
(3, 3, '2024-01-01', NULL, 'head_coach'),
(3, 8, '2024-01-15', NULL, 'assistant_coach'),
(4, 4, '2024-01-01', NULL, 'head_coach'),
(5, 5, '2024-01-01', NULL, 'head_coach');

-- --------------------------------------------------------

--
-- Table structure for table `training_session`
--

CREATE TABLE `training_session` (
  `session_id` int(11) NOT NULL,
  `date` date NOT NULL,
  `time` time NOT NULL,
  `team_id` int(11) DEFAULT NULL,
  `coach_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `training_session`
--

INSERT INTO `training_session` (`session_id`, `date`, `time`, `team_id`, `coach_id`) VALUES
(1, '2024-07-08', '09:00:00', 1, 1),
(2, '2024-07-08', '10:30:00', 2, 2),
(3, '2024-07-08', '14:00:00', 3, 3),
(4, '2024-07-09', '09:00:00', 4, 4),
(5, '2024-07-09', '10:30:00', 5, 5),
(6, '2024-07-10', '09:00:00', 1, 6),
(7, '2024-07-10', '14:00:00', 2, 7),
(8, '2024-07-11', '09:00:00', 3, 8),
(9, '2024-07-11', '10:30:00', 4, 4),
(10, '2024-07-12', '09:00:00', 5, 5);

-- --------------------------------------------------------

--
-- Table structure for table `uses`
--

CREATE TABLE `uses` (
  `player_id` int(11) NOT NULL,
  `equipment_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `uses`
--

INSERT INTO `uses` (`player_id`, `equipment_id`) VALUES
(1, 1),
(1, 3),
(1, 7),
(1, 8),
(1, 14),
(2, 1),
(2, 3),
(2, 7),
(2, 8),
(2, 14),
(3, 1),
(3, 8),
(3, 14),
(4, 1),
(4, 8),
(4, 13),
(4, 14),
(5, 1),
(5, 3),
(5, 7),
(5, 8),
(5, 14),
(6, 1),
(6, 3),
(6, 7),
(6, 8),
(6, 14),
(7, 1),
(7, 7),
(7, 8),
(7, 14),
(8, 1),
(8, 3),
(8, 7),
(8, 8),
(8, 13),
(8, 14),
(9, 1),
(9, 3),
(9, 7),
(9, 8),
(9, 14),
(10, 1),
(10, 3),
(10, 7),
(10, 8),
(10, 14),
(11, 1),
(11, 3),
(11, 7),
(11, 8),
(11, 14),
(12, 1),
(12, 7),
(12, 8),
(12, 13),
(12, 14),
(13, 1),
(13, 3),
(13, 7),
(13, 8),
(13, 14),
(14, 1),
(14, 3),
(14, 7),
(14, 8),
(14, 14),
(15, 1),
(15, 7),
(15, 8),
(15, 14),
(16, 1),
(16, 8),
(16, 13),
(16, 14),
(17, 1),
(17, 3),
(17, 7),
(17, 8),
(17, 14),
(18, 1),
(18, 3),
(18, 7),
(18, 8),
(18, 14),
(19, 1),
(19, 7),
(19, 8),
(19, 13),
(19, 14),
(20, 1),
(20, 7),
(20, 8),
(20, 14);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attends`
--
ALTER TABLE `attends`
  ADD PRIMARY KEY (`player_id`,`session_id`),
  ADD KEY `session_id` (`session_id`);

--
-- Indexes for table `coach`
--
ALTER TABLE `coach`
  ADD PRIMARY KEY (`coach_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `equipment`
--
ALTER TABLE `equipment`
  ADD PRIMARY KEY (`equipment_id`),
  ADD KEY `staff_id` (`staff_id`);

--
-- Indexes for table `goals`
--
ALTER TABLE `goals`
  ADD PRIMARY KEY (`goal_id`),
  ADD KEY `match_id` (`match_id`),
  ADD KEY `player_id` (`player_id`);

--
-- Indexes for table `match_table`
--
ALTER TABLE `match_table`
  ADD PRIMARY KEY (`match_id`),
  ADD KEY `home_team_id` (`home_team_id`),
  ADD KEY `away_team_id` (`away_team_id`);

--
-- Indexes for table `pass`
--
ALTER TABLE `pass`
  ADD PRIMARY KEY (`pass_id`),
  ADD KEY `match_id` (`match_id`),
  ADD KEY `player_id` (`player_id`);

--
-- Indexes for table `player`
--
ALTER TABLE `player`
  ADD PRIMARY KEY (`player_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `team_id` (`team_id`);

--
-- Indexes for table `saves`
--
ALTER TABLE `saves`
  ADD PRIMARY KEY (`save_id`),
  ADD KEY `match_id` (`match_id`),
  ADD KEY `player_id` (`player_id`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`staff_id`);

--
-- Indexes for table `team`
--
ALTER TABLE `team`
  ADD PRIMARY KEY (`team_id`);

--
-- Indexes for table `team_coach`
--
ALTER TABLE `team_coach`
  ADD PRIMARY KEY (`team_id`,`coach_id`),
  ADD KEY `coach_id` (`coach_id`);

--
-- Indexes for table `training_session`
--
ALTER TABLE `training_session`
  ADD PRIMARY KEY (`session_id`),
  ADD KEY `team_id` (`team_id`),
  ADD KEY `coach_id` (`coach_id`);

--
-- Indexes for table `uses`
--
ALTER TABLE `uses`
  ADD PRIMARY KEY (`player_id`,`equipment_id`),
  ADD KEY `equipment_id` (`equipment_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `coach`
--
ALTER TABLE `coach`
  MODIFY `coach_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `equipment`
--
ALTER TABLE `equipment`
  MODIFY `equipment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `goals`
--
ALTER TABLE `goals`
  MODIFY `goal_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `match_table`
--
ALTER TABLE `match_table`
  MODIFY `match_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `pass`
--
ALTER TABLE `pass`
  MODIFY `pass_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `player`
--
ALTER TABLE `player`
  MODIFY `player_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `saves`
--
ALTER TABLE `saves`
  MODIFY `save_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `staff_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `team`
--
ALTER TABLE `team`
  MODIFY `team_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `training_session`
--
ALTER TABLE `training_session`
  MODIFY `session_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `attends`
--
ALTER TABLE `attends`
  ADD CONSTRAINT `attends_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `player` (`player_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `attends_ibfk_2` FOREIGN KEY (`session_id`) REFERENCES `training_session` (`session_id`) ON DELETE CASCADE;

--
-- Constraints for table `equipment`
--
ALTER TABLE `equipment`
  ADD CONSTRAINT `equipment_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`) ON DELETE SET NULL;

--
-- Constraints for table `goals`
--
ALTER TABLE `goals`
  ADD CONSTRAINT `goals_ibfk_1` FOREIGN KEY (`match_id`) REFERENCES `match_table` (`match_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `goals_ibfk_2` FOREIGN KEY (`player_id`) REFERENCES `player` (`player_id`) ON DELETE CASCADE;

--
-- Constraints for table `match_table`
--
ALTER TABLE `match_table`
  ADD CONSTRAINT `match_table_ibfk_1` FOREIGN KEY (`home_team_id`) REFERENCES `team` (`team_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `match_table_ibfk_2` FOREIGN KEY (`away_team_id`) REFERENCES `team` (`team_id`) ON DELETE SET NULL;

--
-- Constraints for table `pass`
--
ALTER TABLE `pass`
  ADD CONSTRAINT `pass_ibfk_1` FOREIGN KEY (`match_id`) REFERENCES `match_table` (`match_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pass_ibfk_2` FOREIGN KEY (`player_id`) REFERENCES `player` (`player_id`) ON DELETE CASCADE;

--
-- Constraints for table `player`
--
ALTER TABLE `player`
  ADD CONSTRAINT `player_ibfk_1` FOREIGN KEY (`team_id`) REFERENCES `team` (`team_id`) ON DELETE SET NULL;

--
-- Constraints for table `saves`
--
ALTER TABLE `saves`
  ADD CONSTRAINT `saves_ibfk_1` FOREIGN KEY (`match_id`) REFERENCES `match_table` (`match_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `saves_ibfk_2` FOREIGN KEY (`player_id`) REFERENCES `player` (`player_id`) ON DELETE CASCADE;

--
-- Constraints for table `team_coach`
--
ALTER TABLE `team_coach`
  ADD CONSTRAINT `team_coach_ibfk_1` FOREIGN KEY (`team_id`) REFERENCES `team` (`team_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `team_coach_ibfk_2` FOREIGN KEY (`coach_id`) REFERENCES `coach` (`coach_id`) ON DELETE CASCADE;

--
-- Constraints for table `training_session`
--
ALTER TABLE `training_session`
  ADD CONSTRAINT `training_session_ibfk_1` FOREIGN KEY (`team_id`) REFERENCES `team` (`team_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `training_session_ibfk_2` FOREIGN KEY (`coach_id`) REFERENCES `coach` (`coach_id`) ON DELETE SET NULL;

--
-- Constraints for table `uses`
--
ALTER TABLE `uses`
  ADD CONSTRAINT `uses_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `player` (`player_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `uses_ibfk_2` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
