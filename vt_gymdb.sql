-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: May 05, 2026 at 07:40 AM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `vt_gymdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `branches`
--

DROP TABLE IF EXISTS `branches`;
CREATE TABLE IF NOT EXISTS `branches` (
  `BranchID` int NOT NULL AUTO_INCREMENT,
  `BranchName` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CreatedAt` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`BranchID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `branches`
--

INSERT INTO `branches` (`BranchID`, `BranchName`, `Address`, `Phone`, `CreatedAt`) VALUES
(1, 'VT Gym Q1', '123 Lê Lợi', '0901', '2026-04-13 02:21:09'),
(2, 'VT Gym Q7', '456 Nguyễn Thị Thập', '0902', '2026-04-13 02:21:09');

-- --------------------------------------------------------

--
-- Table structure for table `equipment`
--

DROP TABLE IF EXISTS `equipment`;
CREATE TABLE IF NOT EXISTS `equipment` (
  `EquipmentID` int NOT NULL AUTO_INCREMENT,
  `EquipmentName` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Quantity` int DEFAULT NULL,
  `PurchaseDate` date DEFAULT NULL,
  `Status` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `BranchID` int DEFAULT NULL,
  PRIMARY KEY (`EquipmentID`),
  KEY `BranchID` (`BranchID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `equipment`
--

INSERT INTO `equipment` (`EquipmentID`, `EquipmentName`, `Quantity`, `PurchaseDate`, `Status`, `BranchID`) VALUES
(1, 'Treadmill', 5, NULL, NULL, 1),
(2, 'Dumbbell', 20, NULL, NULL, 2);

-- --------------------------------------------------------

--
-- Table structure for table `equipmentmaintenance`
--

DROP TABLE IF EXISTS `equipmentmaintenance`;
CREATE TABLE IF NOT EXISTS `equipmentmaintenance` (
  `MaintenanceID` int NOT NULL AUTO_INCREMENT,
  `EquipmentID` int DEFAULT NULL,
  `MaintenanceDate` date DEFAULT NULL,
  `Description` text COLLATE utf8mb4_unicode_ci,
  `Cost` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`MaintenanceID`),
  KEY `EquipmentID` (`EquipmentID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `facecheckins`
--

DROP TABLE IF EXISTS `facecheckins`;
CREATE TABLE IF NOT EXISTS `facecheckins` (
  `CheckinID` int NOT NULL AUTO_INCREMENT,
  `Phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `DeviceID` int DEFAULT NULL,
  `CheckinTime` datetime DEFAULT CURRENT_TIMESTAMP,
  `Confidence` float DEFAULT NULL,
  `ImagePath` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`CheckinID`),
  KEY `Phone` (`Phone`),
  KEY `DeviceID` (`DeviceID`)
) ENGINE=InnoDB AUTO_INCREMENT=364 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `facecheckins`
--

INSERT INTO `facecheckins` (`CheckinID`, `Phone`, `DeviceID`, `CheckinTime`, `Confidence`, `ImagePath`) VALUES
(338, '0339570150', 1, '2026-04-15 15:34:42', 0.0654962, NULL),
(339, '0339570150', 1, '2026-04-15 15:34:44', 0.102003, NULL),
(340, '0339570150', 1, '2026-04-15 15:34:46', 0.0332353, NULL),
(341, '0339570150', 1, '2026-04-15 15:34:48', 0.0893425, NULL),
(342, '0339570150', 1, '2026-04-15 15:34:50', 0.100997, NULL),
(343, '0339570150', 1, '2026-04-15 15:34:52', 0.0809817, NULL),
(344, '0339570150', 1, '2026-04-15 15:36:28', 0.0124764, NULL),
(345, '0339570150', 1, '2026-04-15 15:36:30', 0.0822758, NULL),
(346, '0339570150', 1, '2026-04-15 15:36:32', 0.105506, NULL),
(347, '0339570150', 1, '2026-04-15 15:41:05', 0.112387, NULL),
(348, '0339570150', 1, '2026-04-15 15:41:07', 0.0500209, NULL),
(349, '0339570150', 1, '2026-04-15 15:45:12', 0.0968671, NULL),
(350, '0339570150', 1, '2026-04-15 15:49:40', 0.0827397, NULL),
(351, '999999', 1, '2026-04-15 15:56:23', 0.0762113, NULL),
(352, '999999', 1, '2026-04-15 15:57:28', 0.0410126, NULL),
(353, '0339570150', 1, '2026-05-05 14:33:28', 0.0428559, NULL),
(354, '0339570150', 1, '2026-05-05 14:33:31', 0.0792245, NULL),
(355, '999999', 1, '2026-05-05 14:33:36', 0.0486777, NULL),
(356, '999999', 1, '2026-05-05 14:33:38', 0.0785391, NULL),
(357, '0339570150', 1, '2026-05-05 14:33:40', 0.0344917, NULL),
(358, '0339570150', 1, '2026-05-05 14:33:42', 0.0272841, NULL),
(359, '0339570150', 1, '2026-05-05 14:33:44', 0.0602102, NULL),
(360, '999999', 1, '2026-05-05 14:33:49', 0.117488, NULL),
(361, '999999', 1, '2026-05-05 14:33:51', 0.0990812, NULL),
(362, '0339570150', 1, '2026-05-05 14:33:53', 0.110018, NULL),
(363, '0339570150', 1, '2026-05-05 14:33:58', 0.0371062, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `facedevices`
--

DROP TABLE IF EXISTS `facedevices`;
CREATE TABLE IF NOT EXISTS `facedevices` (
  `DeviceID` int NOT NULL AUTO_INCREMENT,
  `DeviceName` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Location` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `BranchID` int DEFAULT NULL,
  `Status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'ACTIVE',
  `InstalledDate` date DEFAULT NULL,
  PRIMARY KEY (`DeviceID`),
  KEY `BranchID` (`BranchID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `facedevices`
--

INSERT INTO `facedevices` (`DeviceID`, `DeviceName`, `Location`, `BranchID`, `Status`, `InstalledDate`) VALUES
(1, 'Camera Q1', 'Entrance', 1, 'ACTIVE', NULL),
(2, 'Camera Q7', 'Entrance', 2, 'ACTIVE', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `incidentassignments`
--

DROP TABLE IF EXISTS `incidentassignments`;
CREATE TABLE IF NOT EXISTS `incidentassignments` (
  `AssignmentID` int NOT NULL AUTO_INCREMENT,
  `IncidentID` int NOT NULL,
  `TechnicianPhone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `AssignedBy` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `AssignedAt` datetime DEFAULT CURRENT_TIMESTAMP,
  `Status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'ASSIGNED',
  `CompletedAt` datetime DEFAULT NULL,
  PRIMARY KEY (`AssignmentID`),
  KEY `IncidentID` (`IncidentID`),
  KEY `TechnicianPhone` (`TechnicianPhone`),
  KEY `AssignedBy` (`AssignedBy`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `incidentassignments`
--

INSERT INTO `incidentassignments` (`AssignmentID`, `IncidentID`, `TechnicianPhone`, `AssignedBy`, `AssignedAt`, `Status`, `CompletedAt`) VALUES
(1, 1, '0912', '0911', '2026-04-13 02:21:09', 'ASSIGNED', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `incidentimages`
--

DROP TABLE IF EXISTS `incidentimages`;
CREATE TABLE IF NOT EXISTS `incidentimages` (
  `ImageID` int NOT NULL AUTO_INCREMENT,
  `IncidentID` int NOT NULL,
  `ImagePath` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `UploadedAt` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ImageID`),
  KEY `IncidentID` (`IncidentID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `incidentreports`
--

DROP TABLE IF EXISTS `incidentreports`;
CREATE TABLE IF NOT EXISTS `incidentreports` (
  `IncidentID` int NOT NULL AUTO_INCREMENT,
  `Title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Description` text COLLATE utf8mb4_unicode_ci,
  `ReportedBy` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `BranchID` int DEFAULT NULL,
  `Priority` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'MEDIUM',
  `Status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'PENDING',
  `CreatedAt` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`IncidentID`),
  KEY `ReportedBy` (`ReportedBy`),
  KEY `BranchID` (`BranchID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `incidentreports`
--

INSERT INTO `incidentreports` (`IncidentID`, `Title`, `Description`, `ReportedBy`, `BranchID`, `Priority`, `Status`, `CreatedAt`) VALUES
(1, 'Broken Machine', NULL, '0911', 1, 'MEDIUM', 'PENDING', '2026-04-13 02:21:09');

-- --------------------------------------------------------

--
-- Table structure for table `incidentstatushistory`
--

DROP TABLE IF EXISTS `incidentstatushistory`;
CREATE TABLE IF NOT EXISTS `incidentstatushistory` (
  `HistoryID` int NOT NULL AUTO_INCREMENT,
  `IncidentID` int NOT NULL,
  `Status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `UpdatedBy` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `UpdatedAt` datetime DEFAULT CURRENT_TIMESTAMP,
  `Note` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`HistoryID`),
  KEY `IncidentID` (`IncidentID`),
  KEY `UpdatedBy` (`UpdatedBy`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `members`
--

DROP TABLE IF EXISTS `members`;
CREATE TABLE IF NOT EXISTS `members` (
  `Phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `FullName` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Gender` enum('MALE','FEMALE','OTHER') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `BranchID` int NOT NULL,
  `JoinDate` datetime DEFAULT CURRENT_TIMESTAMP,
  `Status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'ACTIVE',
  `FaceImagePath` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CreatedAt` datetime DEFAULT CURRENT_TIMESTAMP,
  `FaceEncoding` longblob,
  PRIMARY KEY (`Phone`),
  KEY `BranchID` (`BranchID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `members`
--

INSERT INTO `members` (`Phone`, `FullName`, `Gender`, `BranchID`, `JoinDate`, `Status`, `FaceImagePath`, `CreatedAt`, `FaceEncoding`) VALUES
('0339570150', 'Nguyễn Văn Trường', 'MALE', 1, '2026-04-15 00:00:00', 'Active', '/images/0339570150_639118640490288466.jpg', '2026-04-15 15:34:09', 0x7e320d3c045547be6d882f3e6ceaa4bd3b3afa3d3db7163eb17227bcaf2d1bbcf34a153edec3c1bc2c0b5ebd8d6576bd46f3a73d4e42b1bd8d1bdbbd80be89bdc950943dab59e13c16aaeb3d689963bdbde6203ecbc5d53d100ad63d5dd7b2ba7236043d0de1b03d689fd13dfe2e45bb595400be251d06be7db0c13958d8c83d5a1b843df10addbce6a4b6bdecb6f03dda516ebd7f1e0fbd3d4e833db0eda43c6befb83c5c803cbdcc14e03ce2ec2bbbd626083dca54dabdb72c683d33d6243da142553d1255173ef0ed8ebdbd5fa8bd2a5eb3bd0bca2abe8454c13cc307ebbd4fbbcebd99e48c3c82504b3e5e52f73d9b54a7bd9fb5c03d90839b3d846f9b3dbb4415bd1871173eccd1e6bdeee6d2bd77b9db3c9a92f53dd107483d848942bdaaedee3dc36443bd9d1ced3d80b0913dfe8fc6bdcb011f3ea4d3873d24b3323c2b4c05bec6e91a3e50c08d3c5d098a3bdb0e683d0b96f73cb2ac3a3ee64993bc5cbb9b3dd10eab3df514813df3c26bbde91b033e7ea0c7bcda9e10bdcd8cc53cef64e8bbe53b23befb0d26bdb74fa83db7e8913dbe1a26be092d923d9953af3c3412543d1b6844bd0dc0afbd1d9478bd017febbc9d0426be3306d13da95bc73dbc52893d331ce53ccb36d93c1035d73c256e8e3cd34918be3393383dc0aca53dc9f8af3c64ce8c3ccb3194bd965f87bc7a59aabde21ec8bc413926be1bdd53bc),
('0908', 'Trần Thị B', 'FEMALE', 1, '2026-04-13 02:21:09', 'ACTIVE', NULL, '2026-04-13 02:21:09', NULL),
('0909', 'Nguyễn Văn A', 'MALE', 1, '2026-04-13 02:21:09', 'ACTIVE', NULL, '2026-04-13 02:21:09', NULL),
('999999', 'Thầy', 'MALE', 1, '2026-04-15 00:00:00', 'Active', '/images/999999_639118653276859688.jpg', '2026-04-15 15:55:28', 0x009607bb45ab50be7c8d1b3ed802b3bd4613ee3d4fb91a3ed99dacbc32be333b0780123e8ca288bc7a419cbda4cf51bd4fffbf3db3545bbdb468c8bd15a3b9bdd23c6e3d478fd73af551a33d7b3385bd71b0313e78dbbd3d2a259e3d2693173cb13dc03c9f0aeb3d2208e53d1da9bebc9e4de8bd8de7d2bdf60eafbc5c90813da8e72a3da10fa8bcc855c7bd5756d23d200029bd8655e9bc23f7aa3df47a31bcbe64b03ca0b045bd5d82523dd32074bca1c2573d78bbbebd42f4943d82bc8d3dc140173c2ee3063e9dae96bd5681cdbd4dc19fbd0db516be8c9d6b3cff91f1bdea94b0bdb7e3253d778d313e4f51023e4fa784bdd9bdc43db9dadc3dd58c9c3db1f051bda76a203e9dc1d0bd40d8e0bd5da93e3d95f0cb3dc1a5723d63499cbdf2480b3e70e069bd19de023e5dea673d67cdcfbd939d1a3ebc2a6e3d1539c1bc73d302be51b8363e46c22d3d90c4cbbc44339a3d8ca5533d494e3d3eb7e4ffba31a2be3d6993663d178f883db72500bd3551fb3df2289c3ba0da05bd2d07823ddca6b73cc45215bea57191bd7bbdf23dbb56443d7a5a05bee004ae3dc75ba1bbfae89c3df02be0bc81a24bbda7f00dbd0b224dbd681137bef90ab23d25a1873d5197783d8a649a3c09e9043ac30b09bcc5d498bbc7f5efbd15b8dc3c03b8da3dd583003de5fe5c3d0f78b8bdc5193ebd1096fabd6c3e5dbc423f36be3def80bd);

-- --------------------------------------------------------

--
-- Table structure for table `membershippackages`
--

DROP TABLE IF EXISTS `membershippackages`;
CREATE TABLE IF NOT EXISTS `membershippackages` (
  `PackageID` int NOT NULL AUTO_INCREMENT,
  `PackageName` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `DurationDays` int NOT NULL,
  `Price` decimal(10,2) NOT NULL,
  `Description` text COLLATE utf8mb4_unicode_ci,
  `CreatedAt` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`PackageID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `membershippackages`
--

INSERT INTO `membershippackages` (`PackageID`, `PackageName`, `DurationDays`, `Price`, `Description`, `CreatedAt`) VALUES
(1, '1 Month', 30, 300000.00, NULL, '2026-04-13 02:21:09'),
(2, '3 Months', 90, 800000.00, NULL, '2026-04-13 02:21:09');

-- --------------------------------------------------------

--
-- Table structure for table `membersubscriptions`
--

DROP TABLE IF EXISTS `membersubscriptions`;
CREATE TABLE IF NOT EXISTS `membersubscriptions` (
  `SubscriptionID` int NOT NULL AUTO_INCREMENT,
  `Phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `PackageID` int NOT NULL,
  `StartDate` date NOT NULL,
  `EndDate` date NOT NULL,
  `Status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'ACTIVE',
  `CreatedAt` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`SubscriptionID`),
  KEY `Phone` (`Phone`),
  KEY `PackageID` (`PackageID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `membersubscriptions`
--

INSERT INTO `membersubscriptions` (`SubscriptionID`, `Phone`, `PackageID`, `StartDate`, `EndDate`, `Status`, `CreatedAt`) VALUES
(1, '0909', 1, '2026-01-01', '2026-01-30', 'ACTIVE', '2026-04-13 02:21:09'),
(2, '0908', 2, '2026-01-01', '2026-04-01', 'ACTIVE', '2026-04-13 02:21:09');

-- --------------------------------------------------------

--
-- Table structure for table `paymenttransactions`
--

DROP TABLE IF EXISTS `paymenttransactions`;
CREATE TABLE IF NOT EXISTS `paymenttransactions` (
  `TransactionID` int NOT NULL AUTO_INCREMENT,
  `Phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `PackageID` int NOT NULL,
  `Amount` decimal(10,2) DEFAULT NULL,
  `PaymentGateway` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `TransactionCode` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CreatedAt` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`TransactionID`),
  KEY `Phone` (`Phone`),
  KEY `PackageID` (`PackageID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `paymenttransactions`
--

INSERT INTO `paymenttransactions` (`TransactionID`, `Phone`, `PackageID`, `Amount`, `PaymentGateway`, `TransactionCode`, `Status`, `CreatedAt`) VALUES
(1, '0909', 1, 300000.00, 'MOMO', NULL, 'SUCCESS', '2026-04-13 02:21:09'),
(2, '0908', 2, 800000.00, 'VNPAY', NULL, 'SUCCESS', '2026-04-13 02:21:09');

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
CREATE TABLE IF NOT EXISTS `staff` (
  `Phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `FullName` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Username` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PasswordHash` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Role` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `BranchID` int DEFAULT NULL,
  `Status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'ACTIVE',
  `CreatedAt` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`Phone`),
  UNIQUE KEY `Username` (`Username`),
  KEY `BranchID` (`BranchID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`Phone`, `FullName`, `Username`, `PasswordHash`, `Role`, `BranchID`, `Status`, `CreatedAt`) VALUES
('0911', 'Admin', 'admin', '123', 'ADMIN', 1, 'ACTIVE', '2026-04-13 02:21:09'),
('0912', 'Tech', 'tech', '123', 'TECH', 1, 'ACTIVE', '2026-04-13 02:21:09');

--
-- Constraints for dumped tables
--

--
-- Constraints for table `equipment`
--
ALTER TABLE `equipment`
  ADD CONSTRAINT `equipment_ibfk_1` FOREIGN KEY (`BranchID`) REFERENCES `branches` (`BranchID`);

--
-- Constraints for table `equipmentmaintenance`
--
ALTER TABLE `equipmentmaintenance`
  ADD CONSTRAINT `equipmentmaintenance_ibfk_1` FOREIGN KEY (`EquipmentID`) REFERENCES `equipment` (`EquipmentID`);

--
-- Constraints for table `facecheckins`
--
ALTER TABLE `facecheckins`
  ADD CONSTRAINT `facecheckins_ibfk_1` FOREIGN KEY (`Phone`) REFERENCES `members` (`Phone`),
  ADD CONSTRAINT `facecheckins_ibfk_2` FOREIGN KEY (`DeviceID`) REFERENCES `facedevices` (`DeviceID`);

--
-- Constraints for table `facedevices`
--
ALTER TABLE `facedevices`
  ADD CONSTRAINT `facedevices_ibfk_1` FOREIGN KEY (`BranchID`) REFERENCES `branches` (`BranchID`);

--
-- Constraints for table `incidentassignments`
--
ALTER TABLE `incidentassignments`
  ADD CONSTRAINT `incidentassignments_ibfk_1` FOREIGN KEY (`IncidentID`) REFERENCES `incidentreports` (`IncidentID`),
  ADD CONSTRAINT `incidentassignments_ibfk_2` FOREIGN KEY (`TechnicianPhone`) REFERENCES `staff` (`Phone`),
  ADD CONSTRAINT `incidentassignments_ibfk_3` FOREIGN KEY (`AssignedBy`) REFERENCES `staff` (`Phone`);

--
-- Constraints for table `incidentimages`
--
ALTER TABLE `incidentimages`
  ADD CONSTRAINT `incidentimages_ibfk_1` FOREIGN KEY (`IncidentID`) REFERENCES `incidentreports` (`IncidentID`);

--
-- Constraints for table `incidentreports`
--
ALTER TABLE `incidentreports`
  ADD CONSTRAINT `incidentreports_ibfk_1` FOREIGN KEY (`ReportedBy`) REFERENCES `staff` (`Phone`),
  ADD CONSTRAINT `incidentreports_ibfk_2` FOREIGN KEY (`BranchID`) REFERENCES `branches` (`BranchID`);

--
-- Constraints for table `incidentstatushistory`
--
ALTER TABLE `incidentstatushistory`
  ADD CONSTRAINT `incidentstatushistory_ibfk_1` FOREIGN KEY (`IncidentID`) REFERENCES `incidentreports` (`IncidentID`),
  ADD CONSTRAINT `incidentstatushistory_ibfk_2` FOREIGN KEY (`UpdatedBy`) REFERENCES `staff` (`Phone`);

--
-- Constraints for table `members`
--
ALTER TABLE `members`
  ADD CONSTRAINT `members_ibfk_1` FOREIGN KEY (`BranchID`) REFERENCES `branches` (`BranchID`);

--
-- Constraints for table `membersubscriptions`
--
ALTER TABLE `membersubscriptions`
  ADD CONSTRAINT `membersubscriptions_ibfk_1` FOREIGN KEY (`Phone`) REFERENCES `members` (`Phone`),
  ADD CONSTRAINT `membersubscriptions_ibfk_2` FOREIGN KEY (`PackageID`) REFERENCES `membershippackages` (`PackageID`);

--
-- Constraints for table `paymenttransactions`
--
ALTER TABLE `paymenttransactions`
  ADD CONSTRAINT `paymenttransactions_ibfk_1` FOREIGN KEY (`Phone`) REFERENCES `members` (`Phone`),
  ADD CONSTRAINT `paymenttransactions_ibfk_2` FOREIGN KEY (`PackageID`) REFERENCES `membershippackages` (`PackageID`);

--
-- Constraints for table `staff`
--
ALTER TABLE `staff`
  ADD CONSTRAINT `staff_ibfk_1` FOREIGN KEY (`BranchID`) REFERENCES `branches` (`BranchID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
