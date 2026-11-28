-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.45 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for psu_payment_release_db
CREATE DATABASE IF NOT EXISTS `psu_payment_release_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `psu_payment_release_db`;

-- Dumping structure for table psu_payment_release_db.academic_term
CREATE TABLE IF NOT EXISTS `academic_term` (
  `TermID` int NOT NULL AUTO_INCREMENT,
  `Semester` varchar(30) NOT NULL,
  `SchoolYear` varchar(20) NOT NULL,
  PRIMARY KEY (`TermID`),
  UNIQUE KEY `UQ_ACADEMIC_TERM` (`Semester`,`SchoolYear`),
  CONSTRAINT `CHK_TERM_SEMESTER` CHECK ((`Semester` in (_utf8mb4'1st Semester',_utf8mb4'2nd Semester',_utf8mb4'Summer')))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table psu_payment_release_db.academic_term: ~3 rows (approximately)
INSERT INTO `academic_term` (`TermID`, `Semester`, `SchoolYear`) VALUES
	(1, '1st Semester', '2025-2026'),
	(3, '1st Semester', '2026-2027'),
	(2, '2nd Semester', '2025-2026');

-- Dumping structure for table psu_payment_release_db.cashier
CREATE TABLE IF NOT EXISTS `cashier` (
  `CashierID` int NOT NULL AUTO_INCREMENT,
  `FirstName` varchar(50) NOT NULL,
  `LastName` varchar(50) NOT NULL,
  `PasswordHash` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`CashierID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table psu_payment_release_db.cashier: ~2 rows (approximately)
INSERT INTO `cashier` (`CashierID`, `FirstName`, `LastName`, `PasswordHash`) VALUES
	(1, 'Juan', 'Cashier', '$2y$10$QQ7wgSV877iv65dTqZ5PQu0dRRxBnAwqYYAuMOuq9kT/ar3ZTgRXu'),
	(2, 'Maria', 'Cashier', '$2y$10$QQ7wgSV877iv65dTqZ5PQu0dRRxBnAwqYYAuMOuq9kT/ar3ZTgRXu');

-- Dumping structure for table psu_payment_release_db.cashier_audit_log
CREATE TABLE IF NOT EXISTS `cashier_audit_log` (
  `CashierLogID` int NOT NULL AUTO_INCREMENT,
  `CashierID` int NOT NULL,
  `TransactionID` int DEFAULT NULL,
  `ActionType` varchar(30) NOT NULL,
  `Description` varchar(255) NOT NULL,
  `ActionDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`CashierLogID`),
  KEY `IDX_CASHIER_LOG_CASHIER_DATE` (`CashierID`,`ActionDate`),
  KEY `IDX_CASHIER_LOG_TRANSACTION` (`TransactionID`),
  CONSTRAINT `FK_CASHIER_LOG_CASHIER` FOREIGN KEY (`CashierID`) REFERENCES `cashier` (`CashierID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `FK_CASHIER_LOG_TRANSACTION` FOREIGN KEY (`TransactionID`) REFERENCES `payment_transaction` (`TransactionID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `CHK_CASHIER_LOG_ACTION` CHECK ((`ActionType` in (_utf8mb4'CONFIRM_PAYMENT',_utf8mb4'UPDATE_TRANSACTION',_utf8mb4'ISSUE_RECEIPT',_utf8mb4'CORRECT_RECORD',_utf8mb4'PRINT_LOG')))
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table psu_payment_release_db.cashier_audit_log: ~13 rows (approximately)
INSERT INTO `cashier_audit_log` (`CashierLogID`, `CashierID`, `TransactionID`, `ActionType`, `Description`, `ActionDate`) VALUES
	(1, 1, 1, 'CONFIRM_PAYMENT', 'Confirmed cash payment of PHP 10.00', '2026-09-01 09:03:00'),
	(2, 1, 1, 'ISSUE_RECEIPT', 'Issued receipt OR-2026-0001', '2026-09-01 09:05:00'),
	(3, 2, 2, 'CONFIRM_PAYMENT', 'Confirmed cash payment of PHP 10.00', '2026-09-01 09:18:00'),
	(4, 2, 2, 'ISSUE_RECEIPT', 'Issued receipt OR-2026-0002', '2026-09-01 09:20:00'),
	(5, 1, 3, 'CONFIRM_PAYMENT', 'Confirmed cash payment of PHP 10.00', '2026-09-02 10:03:00'),
	(6, 1, 3, 'ISSUE_RECEIPT', 'Issued receipt OR-2026-0003', '2026-09-02 10:05:00'),
	(7, 1, 5, 'CONFIRM_PAYMENT', 'Confirmed cash payment of PHP 10.00', '2026-09-03 11:03:00'),
	(8, 1, 5, 'ISSUE_RECEIPT', 'Issued receipt OR-2026-0005', '2026-09-03 11:05:00'),
	(9, 2, 6, 'CONFIRM_PAYMENT', 'Confirmed cash payment of PHP 10.00', '2026-09-03 11:33:00'),
	(10, 2, 6, 'ISSUE_RECEIPT', 'Issued receipt OR-2026-0006', '2026-09-03 11:35:00'),
	(11, 1, 8, 'CONFIRM_PAYMENT', 'Confirmed cash payment of PHP 10.00', '2026-09-04 09:13:00'),
	(12, 1, 8, 'ISSUE_RECEIPT', 'Issued receipt OR-2026-0008', '2026-09-04 09:15:00'),
	(13, 1, NULL, 'PRINT_LOG', 'Printed Cashier log for BSIT 3A', '2026-09-01 16:00:00'),
	(14, 1, 9, 'CONFIRM_PAYMENT', 'Confirmed cash payment of PHP 10.00', '2026-11-19 22:34:31'),
	(15, 1, 9, 'ISSUE_RECEIPT', 'Issued receipt OR-2026-0009', '2026-11-19 22:34:31');

-- Dumping structure for table psu_payment_release_db.cashier_counter
CREATE TABLE IF NOT EXISTS `cashier_counter` (
  `CounterID` int NOT NULL AUTO_INCREMENT,
  `CounterNumber` int NOT NULL,
  `Status` varchar(20) NOT NULL DEFAULT 'ACTIVE',
  PRIMARY KEY (`CounterID`),
  UNIQUE KEY `UQ_COUNTER_NUMBER` (`CounterNumber`),
  CONSTRAINT `CHK_COUNTER_NUMBER` CHECK ((`CounterNumber` > 0)),
  CONSTRAINT `CHK_COUNTER_STATUS` CHECK ((`Status` in (_utf8mb4'ACTIVE',_utf8mb4'INACTIVE')))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table psu_payment_release_db.cashier_counter: ~2 rows (approximately)
INSERT INTO `cashier_counter` (`CounterID`, `CounterNumber`, `Status`) VALUES
	(1, 1, 'ACTIVE'),
	(2, 2, 'ACTIVE');

-- Dumping structure for table psu_payment_release_db.department
CREATE TABLE IF NOT EXISTS `department` (
  `DepartmentID` int NOT NULL AUTO_INCREMENT,
  `DepartmentName` varchar(100) NOT NULL,
  PRIMARY KEY (`DepartmentID`),
  UNIQUE KEY `UQ_DEPARTMENT_NAME` (`DepartmentName`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table psu_payment_release_db.department: ~3 rows (approximately)
INSERT INTO `department` (`DepartmentID`, `DepartmentName`) VALUES
	(3, 'College of Business Management'),
	(1, 'College of Computer Studies'),
	(2, 'College of Education');

-- Dumping structure for table psu_payment_release_db.document_release
CREATE TABLE IF NOT EXISTS `document_release` (
  `ReleaseID` int NOT NULL AUTO_INCREMENT,
  `TransactionID` int NOT NULL,
  `RegistrarID` int NOT NULL,
  `WindowID` int NOT NULL,
  `ReleaseDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `SchoolIDVerified` varchar(30) NOT NULL,
  PRIMARY KEY (`ReleaseID`),
  UNIQUE KEY `UQ_RELEASE_TRANSACTION` (`TransactionID`),
  KEY `FK_RELEASE_REGISTRAR` (`RegistrarID`),
  KEY `FK_RELEASE_WINDOW` (`WindowID`),
  KEY `FK_RELEASE_SCHOOL_ID` (`SchoolIDVerified`),
  CONSTRAINT `FK_RELEASE_REGISTRAR` FOREIGN KEY (`RegistrarID`) REFERENCES `registrar` (`RegistrarID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `FK_RELEASE_SCHOOL_ID` FOREIGN KEY (`SchoolIDVerified`) REFERENCES `student` (`SchoolID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `FK_RELEASE_TRANSACTION` FOREIGN KEY (`TransactionID`) REFERENCES `payment_transaction` (`TransactionID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `FK_RELEASE_WINDOW` FOREIGN KEY (`WindowID`) REFERENCES `registrar_window` (`WindowID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table psu_payment_release_db.document_release: ~2 rows (approximately)
INSERT INTO `document_release` (`ReleaseID`, `TransactionID`, `RegistrarID`, `WindowID`, `ReleaseDate`, `SchoolIDVerified`) VALUES
	(1, 3, 1, 2, '2026-09-02 10:30:00', '2024-0003'),
	(2, 6, 2, 2, '2026-09-03 13:00:00', '2024-0006'),
	(3, 9, 1, 3, '2026-11-19 22:35:08', '2024-0001');

-- Dumping structure for table psu_payment_release_db.payment_purpose
CREATE TABLE IF NOT EXISTS `payment_purpose` (
  `PurposeID` int NOT NULL AUTO_INCREMENT,
  `PurposeName` varchar(100) NOT NULL,
  `Amount` decimal(10,2) NOT NULL,
  PRIMARY KEY (`PurposeID`),
  UNIQUE KEY `UQ_PAYMENT_PURPOSE_NAME` (`PurposeName`),
  CONSTRAINT `CHK_PAYMENT_AMOUNT` CHECK ((`Amount` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table psu_payment_release_db.payment_purpose: ~2 rows (approximately)
INSERT INTO `payment_purpose` (`PurposeID`, `PurposeName`, `Amount`) VALUES
	(1, 'Certificate of Enrollment', 10.00),
	(2, 'Student Sticker', 10.00);

-- Dumping structure for table psu_payment_release_db.payment_receipt
CREATE TABLE IF NOT EXISTS `payment_receipt` (
  `ReceiptID` int NOT NULL AUTO_INCREMENT,
  `TransactionID` int NOT NULL,
  `ReceiptNumber` varchar(50) NOT NULL,
  `IssuedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ReceiptID`),
  UNIQUE KEY `UQ_RECEIPT_NUMBER` (`ReceiptNumber`),
  UNIQUE KEY `UQ_RECEIPT_TRANSACTION` (`TransactionID`),
  CONSTRAINT `FK_RECEIPT_TRANSACTION` FOREIGN KEY (`TransactionID`) REFERENCES `payment_transaction` (`TransactionID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table psu_payment_release_db.payment_receipt: ~6 rows (approximately)
INSERT INTO `payment_receipt` (`ReceiptID`, `TransactionID`, `ReceiptNumber`, `IssuedAt`) VALUES
	(1, 1, 'OR-2026-0001', '2026-09-01 09:05:00'),
	(2, 2, 'OR-2026-0002', '2026-09-01 09:20:00'),
	(3, 3, 'OR-2026-0003', '2026-09-02 10:05:00'),
	(4, 5, 'OR-2026-0005', '2026-09-03 11:05:00'),
	(5, 6, 'OR-2026-0006', '2026-09-03 11:35:00'),
	(6, 8, 'OR-2026-0008', '2026-09-04 09:15:00'),
	(7, 9, 'OR-2026-0009', '2026-11-19 22:34:31');

-- Dumping structure for table psu_payment_release_db.payment_transaction
CREATE TABLE IF NOT EXISTS `payment_transaction` (
  `TransactionID` int NOT NULL AUTO_INCREMENT,
  `TransactionReference` varchar(50) NOT NULL,
  `StudentID` int NOT NULL,
  `TermID` int NOT NULL,
  `PurposeID` int NOT NULL,
  `CashierID` int DEFAULT NULL,
  `CounterID` int DEFAULT NULL,
  `TransactionDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `TransactionStatus` varchar(20) NOT NULL DEFAULT 'PENDING',
  PRIMARY KEY (`TransactionID`),
  UNIQUE KEY `UQ_TRANSACTION_REFERENCE` (`TransactionReference`),
  UNIQUE KEY `UQ_STUDENT_TERM_PURPOSE` (`StudentID`,`TermID`,`PurposeID`),
  KEY `FK_TRANSACTION_TERM` (`TermID`),
  KEY `FK_TRANSACTION_PURPOSE` (`PurposeID`),
  KEY `FK_TRANSACTION_CASHIER` (`CashierID`),
  KEY `FK_TRANSACTION_COUNTER` (`CounterID`),
  CONSTRAINT `FK_TRANSACTION_CASHIER` FOREIGN KEY (`CashierID`) REFERENCES `cashier` (`CashierID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `FK_TRANSACTION_COUNTER` FOREIGN KEY (`CounterID`) REFERENCES `cashier_counter` (`CounterID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `FK_TRANSACTION_PURPOSE` FOREIGN KEY (`PurposeID`) REFERENCES `payment_purpose` (`PurposeID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `FK_TRANSACTION_STUDENT` FOREIGN KEY (`StudentID`) REFERENCES `student` (`StudentID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `FK_TRANSACTION_TERM` FOREIGN KEY (`TermID`) REFERENCES `academic_term` (`TermID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `CHK_TRANSACTION_STATUS` CHECK ((`TransactionStatus` in (_utf8mb4'PENDING',_utf8mb4'PAID',_utf8mb4'RELEASED')))
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table psu_payment_release_db.payment_transaction: ~9 rows (approximately)
INSERT INTO `payment_transaction` (`TransactionID`, `TransactionReference`, `StudentID`, `TermID`, `PurposeID`, `CashierID`, `CounterID`, `TransactionDate`, `TransactionStatus`) VALUES
	(1, 'TXN-2026-0001', 1, 3, 1, 1, 1, '2026-09-01 09:00:00', 'PAID'),
	(2, 'TXN-2026-0002', 2, 3, 1, 2, 2, '2026-09-01 09:15:00', 'PAID'),
	(3, 'TXN-2026-0003', 3, 3, 1, 1, 1, '2026-09-02 10:00:00', 'RELEASED'),
	(4, 'TXN-2026-0004', 4, 3, 2, NULL, NULL, '2026-09-02 10:30:00', 'PENDING'),
	(5, 'TXN-2026-0005', 5, 3, 1, 1, 1, '2026-09-03 11:00:00', 'PAID'),
	(6, 'TXN-2026-0006', 6, 3, 1, 2, 2, '2026-09-03 11:30:00', 'RELEASED'),
	(7, 'TXN-2026-0007', 7, 3, 1, NULL, NULL, '2026-09-04 08:30:00', 'PENDING'),
	(8, 'TXN-2026-0008', 8, 3, 2, 1, 1, '2026-09-04 09:10:00', 'PAID'),
	(9, 'TXN-2026-0009', 1, 3, 2, 1, 1, '2026-11-19 22:33:46', 'RELEASED');

-- Dumping structure for table psu_payment_release_db.program
CREATE TABLE IF NOT EXISTS `program` (
  `ProgramID` int NOT NULL AUTO_INCREMENT,
  `ProgramCode` varchar(20) NOT NULL,
  `ProgramName` varchar(150) NOT NULL,
  `DepartmentID` int NOT NULL,
  `WindowID` int NOT NULL,
  PRIMARY KEY (`ProgramID`),
  UNIQUE KEY `UQ_PROGRAM_CODE` (`ProgramCode`),
  KEY `FK_PROGRAM_DEPARTMENT` (`DepartmentID`),
  KEY `FK_PROGRAM_WINDOW` (`WindowID`),
  CONSTRAINT `FK_PROGRAM_DEPARTMENT` FOREIGN KEY (`DepartmentID`) REFERENCES `department` (`DepartmentID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `FK_PROGRAM_WINDOW` FOREIGN KEY (`WindowID`) REFERENCES `registrar_window` (`WindowID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table psu_payment_release_db.program: ~4 rows (approximately)
INSERT INTO `program` (`ProgramID`, `ProgramCode`, `ProgramName`, `DepartmentID`, `WindowID`) VALUES
	(1, 'BSIT', 'Bachelor of Science in Information Technology', 1, 3),
	(2, 'BSED', 'Bachelor of Secondary Education', 2, 2),
	(3, 'BSBA', 'Bachelor of Science in Business Administration', 3, 2),
	(4, 'BSCS', 'Bachelor of Science in Computer Science', 1, 3);

-- Dumping structure for table psu_payment_release_db.registrar
CREATE TABLE IF NOT EXISTS `registrar` (
  `RegistrarID` int NOT NULL AUTO_INCREMENT,
  `FirstName` varchar(50) NOT NULL,
  `LastName` varchar(50) NOT NULL,
  `PasswordHash` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`RegistrarID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table psu_payment_release_db.registrar: ~2 rows (approximately)
INSERT INTO `registrar` (`RegistrarID`, `FirstName`, `LastName`, `PasswordHash`) VALUES
	(1, 'Ana', 'Registrar', '$2y$10$Lq1duZ03dFes3/m7sMZ3wOuZOY1inxjCkAMfQAAPFNdffo89uesuW'),
	(2, 'Maria', 'Registrar', '$2y$10$Lq1duZ03dFes3/m7sMZ3wOuZOY1inxjCkAMfQAAPFNdffo89uesuW');

-- Dumping structure for table psu_payment_release_db.registrar_audit_log
CREATE TABLE IF NOT EXISTS `registrar_audit_log` (
  `RegistrarLogID` int NOT NULL AUTO_INCREMENT,
  `RegistrarID` int NOT NULL,
  `ReleaseID` int DEFAULT NULL,
  `ActionType` varchar(30) NOT NULL,
  `Description` varchar(255) NOT NULL,
  `ActionDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`RegistrarLogID`),
  KEY `IDX_REGISTRAR_LOG_REGISTRAR_DATE` (`RegistrarID`,`ActionDate`),
  KEY `IDX_REGISTRAR_LOG_RELEASE` (`ReleaseID`),
  CONSTRAINT `FK_REGISTRAR_LOG_REGISTRAR` FOREIGN KEY (`RegistrarID`) REFERENCES `registrar` (`RegistrarID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `FK_REGISTRAR_LOG_RELEASE` FOREIGN KEY (`ReleaseID`) REFERENCES `document_release` (`ReleaseID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `CHK_REGISTRAR_LOG_ACTION` CHECK ((`ActionType` in (_utf8mb4'VERIFY_SCHOOL_ID',_utf8mb4'RELEASE_DOCUMENT',_utf8mb4'UPDATE_RELEASE',_utf8mb4'RECORD_RELEASE_ACTION',_utf8mb4'PRINT_LOG')))
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table psu_payment_release_db.registrar_audit_log: ~7 rows (approximately)
INSERT INTO `registrar_audit_log` (`RegistrarLogID`, `RegistrarID`, `ReleaseID`, `ActionType`, `Description`, `ActionDate`) VALUES
	(1, 1, 1, 'VERIFY_SCHOOL_ID', 'Verified School ID before release', '2026-09-02 10:29:00'),
	(2, 1, 1, 'RELEASE_DOCUMENT', 'Released Certificate of Enrollment', '2026-09-02 10:30:00'),
	(3, 2, 2, 'VERIFY_SCHOOL_ID', 'Verified School ID before release', '2026-09-03 12:59:00'),
	(4, 2, 2, 'RELEASE_DOCUMENT', 'Released Certificate of Enrollment', '2026-09-03 13:00:00'),
	(5, 1, NULL, 'PRINT_LOG', 'Printed Registrar log for BSED 2B', '2026-09-03 15:00:00'),
	(6, 1, 3, 'VERIFY_SCHOOL_ID', 'Verified School ID before release', '2026-11-19 22:35:08'),
	(7, 1, 3, 'RELEASE_DOCUMENT', 'Released COE and student sticker', '2026-11-19 22:35:08');

-- Dumping structure for table psu_payment_release_db.registrar_window
CREATE TABLE IF NOT EXISTS `registrar_window` (
  `WindowID` int NOT NULL AUTO_INCREMENT,
  `WindowNumber` int NOT NULL,
  `Status` varchar(20) NOT NULL DEFAULT 'ACTIVE',
  PRIMARY KEY (`WindowID`),
  UNIQUE KEY `UQ_WINDOW_NUMBER` (`WindowNumber`),
  CONSTRAINT `CHK_WINDOW_NUMBER` CHECK ((`WindowNumber` > 0)),
  CONSTRAINT `CHK_WINDOW_STATUS` CHECK ((`Status` in (_utf8mb4'ACTIVE',_utf8mb4'INACTIVE')))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table psu_payment_release_db.registrar_window: ~2 rows (approximately)
INSERT INTO `registrar_window` (`WindowID`, `WindowNumber`, `Status`) VALUES
	(1, 1, 'ACTIVE'),
	(2, 2, 'ACTIVE'),
	(3, 3, 'ACTIVE');

-- Dumping structure for table psu_payment_release_db.student
CREATE TABLE IF NOT EXISTS `student` (
  `StudentID` int NOT NULL AUTO_INCREMENT,
  `SchoolID` varchar(30) NOT NULL,
  `FirstName` varchar(50) NOT NULL,
  `MiddleName` varchar(50) DEFAULT NULL,
  `LastName` varchar(50) NOT NULL,
  `ProgramID` int NOT NULL,
  `Section` varchar(20) NOT NULL,
  `PasswordHash` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`StudentID`),
  UNIQUE KEY `UQ_STUDENT_SCHOOL_ID` (`SchoolID`),
  KEY `IDX_STUDENT_PROGRAM_SECTION` (`ProgramID`,`Section`),
  CONSTRAINT `FK_STUDENT_PROGRAM` FOREIGN KEY (`ProgramID`) REFERENCES `program` (`ProgramID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table psu_payment_release_db.student: ~9 rows (approximately)
INSERT INTO `student` (`StudentID`, `SchoolID`, `FirstName`, `MiddleName`, `LastName`, `ProgramID`, `Section`, `PasswordHash`) VALUES
	(1, '2024-0001', 'Juan', 'Dela', 'Cruz', 1, '3A', '$2y$10$h/RZJJtmhFyNvJBVo63gEOQ9SfjX.JN7mVhI01VfZJegpM22l0tuu'),
	(2, '2024-0002', 'Maria', NULL, 'Santos', 1, '3A', '$2y$10$h/RZJJtmhFyNvJBVo63gEOQ9SfjX.JN7mVhI01VfZJegpM22l0tuu'),
	(3, '2024-0003', 'Pedro', NULL, 'Reyes', 2, '2B', '$2y$10$h/RZJJtmhFyNvJBVo63gEOQ9SfjX.JN7mVhI01VfZJegpM22l0tuu'),
	(4, '2024-0004', 'Ana', NULL, 'Garcia', 3, '1A', '$2y$10$h/RZJJtmhFyNvJBVo63gEOQ9SfjX.JN7mVhI01VfZJegpM22l0tuu'),
	(5, '2024-0005', 'Carlo', NULL, 'Mendoza', 1, '3B', '$2y$10$h/RZJJtmhFyNvJBVo63gEOQ9SfjX.JN7mVhI01VfZJegpM22l0tuu'),
	(6, '2024-0006', 'Liza', NULL, 'Ramos', 2, '2B', '$2y$10$h/RZJJtmhFyNvJBVo63gEOQ9SfjX.JN7mVhI01VfZJegpM22l0tuu'),
	(7, '2024-0007', 'Mark', NULL, 'Villanueva', 3, '1A', '$2y$10$h/RZJJtmhFyNvJBVo63gEOQ9SfjX.JN7mVhI01VfZJegpM22l0tuu'),
	(8, '2024-0008', 'Joy', NULL, 'Navarro', 1, '3B', '$2y$10$h/RZJJtmhFyNvJBVo63gEOQ9SfjX.JN7mVhI01VfZJegpM22l0tuu'),
	(9, '2024-0101', 'Test', NULL, 'Bscs', 4, '3A', '$2y$10$h/RZJJtmhFyNvJBVo63gEOQ9SfjX.JN7mVhI01VfZJegpM22l0tuu');

-- Dumping structure for view psu_payment_release_db.v_item_claimed_by
-- Creating temporary table to overcome VIEW dependency errors
CREATE TABLE `v_item_claimed_by` (
	`TransactionID` INT NOT NULL,
	`TransactionReference` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_0900_ai_ci',
	`StudentID` INT NOT NULL,
	`SchoolID` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_0900_ai_ci',
	`FirstName` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_0900_ai_ci',
	`MiddleName` VARCHAR(1) NULL COLLATE 'utf8mb4_0900_ai_ci',
	`LastName` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_0900_ai_ci',
	`TransactionStatus` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_0900_ai_ci'
) ENGINE=MyISAM;

-- Dumping structure for trigger psu_payment_release_db.trg_pt_before_insert
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER `trg_pt_before_insert` BEFORE INSERT ON `payment_transaction` FOR EACH ROW BEGIN
  IF NEW.TransactionStatus = 'RELEASED' THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'A new transaction cannot start as RELEASED.';
  END IF;
  IF NEW.TransactionStatus = 'PAID'
     AND (NEW.CashierID IS NULL OR NEW.CounterID IS NULL) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'A PAID transaction must record the Cashier and the counter.';
  END IF;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger psu_payment_release_db.trg_pt_before_update
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER `trg_pt_before_update` BEFORE UPDATE ON `payment_transaction` FOR EACH ROW BEGIN
  IF NEW.TransactionStatus <> OLD.TransactionStatus
     AND NOT ((OLD.TransactionStatus = 'PENDING' AND NEW.TransactionStatus = 'PAID')
           OR (OLD.TransactionStatus = 'PAID'    AND NEW.TransactionStatus = 'RELEASED')) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Invalid status change. Allowed: PENDING to PAID, PAID to RELEASED.';
  END IF;
  IF NEW.TransactionStatus IN ('PAID','RELEASED')
     AND (NEW.CashierID IS NULL OR NEW.CounterID IS NULL) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'A PAID or RELEASED transaction must record the Cashier and the counter.';
  END IF;
  IF OLD.TransactionStatus = 'PAID' AND NEW.TransactionStatus = 'RELEASED'
     AND NOT EXISTS (SELECT 1 FROM document_release WHERE TransactionID = OLD.TransactionID) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'A transaction becomes RELEASED only after a document release is recorded.';
  END IF;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger psu_payment_release_db.trg_receipt_before_insert
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER `trg_receipt_before_insert` BEFORE INSERT ON `payment_receipt` FOR EACH ROW BEGIN
  DECLARE v_status VARCHAR(20);
  SELECT TransactionStatus INTO v_status
    FROM payment_transaction WHERE TransactionID = NEW.TransactionID;
  IF v_status IS NULL OR v_status NOT IN ('PAID','RELEASED') THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'A receipt can only be issued for a cashier-confirmed (PAID) transaction.';
  END IF;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger psu_payment_release_db.trg_release_after_insert
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER `trg_release_after_insert` AFTER INSERT ON `document_release` FOR EACH ROW BEGIN
  UPDATE payment_transaction
     SET TransactionStatus = 'RELEASED'
   WHERE TransactionID = NEW.TransactionID;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger psu_payment_release_db.trg_release_before_insert
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER `trg_release_before_insert` BEFORE INSERT ON `document_release` FOR EACH ROW BEGIN
  DECLARE v_status    VARCHAR(20);
  DECLARE v_school_id VARCHAR(30);
  DECLARE v_window_id INT;
  SELECT pt.TransactionStatus, s.SchoolID, p.WindowID INTO v_status, v_school_id, v_window_id
    FROM payment_transaction pt
    JOIN student s ON s.StudentID = pt.StudentID
    JOIN program p ON p.ProgramID = s.ProgramID
   WHERE pt.TransactionID = NEW.TransactionID;
  IF v_status IS NULL OR v_status <> 'PAID' THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Only a PAID transaction can be released.';
  END IF;
  IF NEW.SchoolIDVerified <> v_school_id THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'The verified School ID does not match the student of this transaction.';
  END IF;
  IF NEW.WindowID <> v_window_id THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'The release must go through the window assigned to the student''s program.';
  END IF;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Removing temporary table and create final VIEW structure
DROP TABLE IF EXISTS `v_item_claimed_by`;
CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `v_item_claimed_by` AS select `pt`.`TransactionID` AS `TransactionID`,`pt`.`TransactionReference` AS `TransactionReference`,`s`.`StudentID` AS `StudentID`,`s`.`SchoolID` AS `SchoolID`,`s`.`FirstName` AS `FirstName`,`s`.`MiddleName` AS `MiddleName`,`s`.`LastName` AS `LastName`,`pt`.`TransactionStatus` AS `TransactionStatus` from (`payment_transaction` `pt` join `student` `s` on((`pt`.`StudentID` = `s`.`StudentID`))) where (`pt`.`TransactionStatus` = 'RELEASED');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
