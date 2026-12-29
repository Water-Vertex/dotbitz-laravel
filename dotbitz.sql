-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 17, 2026 at 09:48 AM
-- Server version: 10.11.19-MariaDB-cll-lve
-- PHP Version: 8.4.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dotbitz`
--

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` longtext NOT NULL,
  `announced_by` varchar(255) DEFAULT NULL,
  `announced_by_id` bigint(20) UNSIGNED NOT NULL,
  `status` enum('draft','sent','scheduled') NOT NULL DEFAULT 'draft',
  `priority` enum('low','normal','high') NOT NULL DEFAULT 'normal',
  `target_type` varchar(255) DEFAULT NULL,
  `scheduled_at` timestamp NULL DEFAULT NULL,
  `sent_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `course_id` bigint(20) UNSIGNED DEFAULT NULL,
  `batch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `target_instructor_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`target_instructor_ids`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `announcements`
--

INSERT INTO `announcements` (`id`, `title`, `message`, `announced_by`, `announced_by_id`, `status`, `priority`, `target_type`, `scheduled_at`, `sent_at`, `created_at`, `updated_at`, `course_id`, `batch_id`, `target_instructor_ids`) VALUES
(1, 'new announcment', 'new announcment new announcment', 'admin', 1, 'sent', 'normal', 'course_batch', NULL, '2026-04-04 00:30:49', '2026-04-04 00:30:48', '2026-04-04 00:30:49', NULL, NULL, NULL),
(2, 'classes by 10th', 'hello testing', 'Muneeb  Ullah', 1, 'sent', 'normal', NULL, NULL, '2026-04-22 18:16:41', '2026-04-22 18:16:41', '2026-04-22 18:16:41', 15, 5, NULL),
(4, 'testest', 'testest testest testest testest', 'Muneeb Ullah', 1, 'sent', 'normal', NULL, NULL, '2026-04-27 23:22:41', '2026-04-27 23:22:39', '2026-04-27 23:22:41', 15, 5, NULL),
(5, 'Test', 'Test', 'admin', 1, 'sent', 'high', 'overall', NULL, '2026-06-22 14:22:12', '2026-06-22 14:22:03', '2026-06-22 14:22:12', NULL, NULL, '[]');

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `message` varchar(255) DEFAULT NULL,
  `appointment_date` varchar(255) DEFAULT NULL,
  `appointment_time` varchar(255) DEFAULT NULL,
  `course_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`id`, `name`, `email`, `phone`, `message`, `appointment_date`, `appointment_time`, `course_id`, `created_at`, `updated_at`) VALUES
(8, 'Syed Muneebullah', 'syedmuneebullah2@gmail.com', '03170122167', 'Dolor omnis quibusda', '04-22-2026', '11:30 AM', '10', '2026-04-14 23:24:01', '2026-04-14 23:24:01'),
(9, 'Fauzia', 'quickrepairservice33@gmail.com', '3216549778', 'hi', '04-28-2026', '01:00 PM', '10', '2026-04-28 22:36:05', '2026-04-28 22:36:05'),
(10, 'Medha Ehsan.', 'midhaahsan896@gmail.com', '03308110723', 'db check', '05-22-2026', '11:00 AM', '19', '2026-05-21 18:27:56', '2026-05-21 18:27:56'),
(11, 'Medha Ehsan.', 'midhaahsan896@gmail.com', '03308110723', 'angular testing', '05-22-2026', '11:30 AM', '13', '2026-05-21 20:35:14', '2026-05-21 20:35:14'),
(12, 'Priyanshi', 'priyanshigandhi891@gmail.com', '9974660574', NULL, '08-03-2026', '11:00 AM', '10', '2026-08-02 16:28:37', '2026-08-02 16:28:37'),
(13, 'SYED MUNEEB ULLAH', 'syedmuneebullah01@gmail.com', '03170122167', NULL, '11-12-2026', '12:30 PM', '12', '2026-11-11 22:17:42', '2026-11-11 22:17:42');

-- --------------------------------------------------------

--
-- Table structure for table `assessments`
--

CREATE TABLE `assessments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `assessment_title` varchar(255) NOT NULL,
  `total_marks` int(11) NOT NULL DEFAULT 0,
  `due_date` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `assessments`
--

INSERT INTO `assessments` (`id`, `course_id`, `assessment_title`, `total_marks`, `due_date`, `created_at`, `updated_at`) VALUES
(14, 15, 'Assessment 101', 12, NULL, '2026-04-09 18:25:07', '2026-04-09 18:25:07'),
(15, 11, 'Assessment 102', 4, NULL, '2026-04-09 18:28:12', '2026-04-09 18:28:12'),
(16, 10, 'testing assessment', 7, NULL, '2026-04-15 05:20:05', '2026-04-15 05:20:05'),
(17, 10, 'test question', 30, '2026-04-16T00:00:00.000Z', '2026-04-15 06:22:14', '2026-04-15 06:22:14'),
(18, 12, 'junior track 101', 6, NULL, '2026-04-17 23:22:08', '2026-04-17 23:22:08'),
(19, 12, 'testing 101 for guest side', 7, '2026-04-22T00:00:00.000Z', '2026-04-23 00:30:03', '2026-04-23 00:30:03'),
(20, 13, 'test', 7, '2026-06-25T00:00:00.000Z', '2026-06-24 19:54:21', '2026-06-24 19:54:21');

-- --------------------------------------------------------

--
-- Table structure for table `assessment_attempts`
--

CREATE TABLE `assessment_attempts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED DEFAULT NULL,
  `guest_id` varchar(100) DEFAULT NULL,
  `assign_assessment_id` bigint(20) UNSIGNED NOT NULL,
  `status` enum('pending','completed','time_up') NOT NULL DEFAULT 'pending',
  `obtained_marks` decimal(8,2) NOT NULL DEFAULT 0.00,
  `remarks` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `assessment_attempts`
--

INSERT INTO `assessment_attempts` (`id`, `student_id`, `guest_id`, `assign_assessment_id`, `status`, `obtained_marks`, `remarks`, `created_at`, `updated_at`) VALUES
(85, NULL, 'midhaahsan896@gmail.com', 105, 'completed', 6.00, 'Submitted by guest', '2026-04-23 00:32:37', '2026-04-23 00:33:47'),
(86, NULL, 'midhaahsan896@gmail.com', 107, 'completed', 2.00, 'Submitted by guest', '2026-04-23 00:38:56', '2026-04-23 00:42:35'),
(95, NULL, 'midhaahsan896@gmail.com', 112, 'completed', 0.00, 'Submitted by guest', '2026-04-24 23:31:14', '2026-04-24 23:34:57'),
(100, 1, NULL, 118, 'completed', 7.40, 'Submitted by student', '2026-04-27 22:43:43', '2026-04-27 22:54:27'),
(101, NULL, 'midhaahsan896@gmail.com', 116, 'completed', 5.30, 'Submitted by guest', '2026-04-28 01:15:41', '2026-04-28 01:16:52'),
(103, 2, NULL, 121, 'completed', 4.00, 'Submitted by student', '2026-05-19 21:28:19', '2026-05-19 21:29:25'),
(105, 1, NULL, 46, 'time_up', 0.00, 'Auto-submitted', '2026-06-22 19:58:00', '2026-06-23 22:16:47'),
(106, 17, NULL, 122, 'completed', 0.00, 'Submitted by student', '2026-07-08 23:28:43', '2026-07-08 23:29:00');

-- --------------------------------------------------------

--
-- Table structure for table `assessment_attempt_answers`
--

CREATE TABLE `assessment_attempt_answers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `assessment_attempt_id` bigint(20) UNSIGNED NOT NULL,
  `question_id` bigint(20) UNSIGNED NOT NULL,
  `student_answer` text DEFAULT NULL,
  `is_correct` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `obtained_marks` decimal(8,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `assessment_attempt_answers`
--

INSERT INTO `assessment_attempt_answers` (`id`, `assessment_attempt_id`, `question_id`, `student_answer`, `is_correct`, `created_at`, `updated_at`, `obtained_marks`) VALUES
(174, 85, 40, 'checking', 1, '2026-04-23 00:32:44', '2026-04-23 00:33:47', NULL),
(175, 85, 41, 'checking', 4, '2026-04-23 00:32:44', '2026-04-23 00:33:47', NULL),
(176, 86, 40, 'checking', 1, '2026-04-23 00:39:09', '2026-04-23 00:42:35', NULL),
(177, 86, 41, 'i dont know', 0, '2026-04-23 00:39:09', '2026-04-23 00:42:35', NULL),
(194, 95, 40, 'reading', 0, '2026-04-24 23:31:29', '2026-04-24 23:34:56', NULL),
(195, 95, 41, 'reading', 0, '2026-04-24 23:31:31', '2026-04-24 23:34:57', NULL),
(204, 100, 29, 'mcq1', 0, '2026-04-27 22:43:55', '2026-04-27 22:54:24', NULL),
(205, 100, 30, 'dfgjgzhks', 0, '2026-04-27 22:43:56', '2026-04-27 22:54:25', 5.40),
(206, 100, 31, 'ans 2', 1, '2026-04-27 22:43:58', '2026-04-27 22:54:26', NULL),
(207, 101, 40, 'checking', 1, '2026-04-28 01:15:54', '2026-04-28 01:16:50', NULL),
(208, 101, 41, 'checkkhfsf djkfhauyfiabi', 0, '2026-04-28 01:15:55', '2026-04-28 01:16:51', 3.30),
(211, 103, 32, 'ans 1', 1, '2026-05-19 21:28:35', '2026-05-19 21:29:25', NULL),
(212, 103, 33, 'ans 1', 1, '2026-05-19 21:28:36', '2026-05-19 21:29:25', NULL),
(215, 105, 32, '', 0, '2026-06-23 22:16:47', '2026-06-23 22:16:47', NULL),
(216, 105, 33, '', 0, '2026-06-23 22:16:47', '2026-06-23 22:16:47', NULL),
(217, 106, 34, 'Multiple Choice Question', 0, '2026-07-08 23:28:58', '2026-07-08 23:28:58', NULL),
(218, 106, 35, 'test', 0, '2026-07-08 23:28:59', '2026-07-08 23:28:59', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `assessment_queries`
--

CREATE TABLE `assessment_queries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `message` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `assessment_queries`
--

INSERT INTO `assessment_queries` (`id`, `full_name`, `email`, `phone`, `course_id`, `message`, `created_at`, `updated_at`) VALUES
(3, 'SYED MUNEEB ULLAH', 'syedmuneebullah01@gmail.com', '03170122167', 11, 'test', '2026-04-07 21:52:49', '2026-04-07 21:52:49'),
(7, 'SYED MUNEEB ULLAH', 'syedmuneebullah2@gmail.com', '03170122167', 11, 'test', '2026-04-08 16:40:04', '2026-04-08 16:40:04'),
(9, 'SYED MUNEEB ULLAH', 'syedmuneebullah01@gmail.com', '03170122167', 15, 'test', '2026-04-09 18:30:09', '2026-04-09 18:30:09'),
(10, 'Fauzia Adnan', 'seo.watervertex0013@gmail.com', '03477332466', 14, 'Hi', '2026-04-14 20:47:37', '2026-04-14 20:47:37'),
(11, 'Fauzia Adnan', 'seo.watervertex0013@gmail.com', '03477332466', 10, 'Test', '2026-04-14 20:55:44', '2026-04-14 20:55:44'),
(12, 'SYED MUNEEB ULLAH', 'syedmuneebullah01@gmail.com', '03170122167', 10, NULL, '2026-04-14 23:51:26', '2026-04-14 23:51:26'),
(13, 'SYED MUNEEB ULLAH', 'syedmuneebullah01@gmail.com', '03170122167', 10, NULL, '2026-04-14 23:51:57', '2026-04-14 23:51:57'),
(14, 'SYED MUNEEB ULLAH', 'syedmuneebullah01@gmail.com', '03170122167', 11, NULL, '2026-04-14 23:52:21', '2026-04-14 23:52:21'),
(18, 'fizza', 'fizzasardar689@gmail.com', '03308110999', 11, 'test', '2026-04-15 19:48:40', '2026-04-15 19:48:40'),
(22, 'fizza batool', 'fizzasardar689@gmail.com', '0315 3757113', 15, 'career acceleration', '2026-04-16 18:00:02', '2026-04-16 18:00:02'),
(34, 'Medha Ehsan.(guest)', 'midhaahsan896@gmail.com', '7534785378', 12, 'testing 1', '2026-04-23 00:27:38', '2026-04-23 00:27:38'),
(35, 'Medha Ehsan(guest)', 'midhaahsan896@gmail.com', '7534785378', 11, 'test2', '2026-04-23 00:28:07', '2026-04-23 00:28:07'),
(36, 'Medha Ehsan-guest', 'midhaahsan896@gmail.com', '7534785378', 12, 'test3', '2026-04-23 00:34:40', '2026-04-23 00:34:40'),
(39, 'Medha Ehsan.-guest', 'midhaahsan896@gmail.com', '7534785378', 12, 'yj', '2026-04-24 23:29:03', '2026-04-24 23:29:03'),
(40, 'Medha Ehsan.', 'midhaahsan896@gmail.com', '7534785378', 12, NULL, '2026-04-25 21:40:21', '2026-04-25 21:40:21'),
(42, 'fizza -student', 'fizzasardar689@gmail.com', '7534785378', 15, 'student', '2026-04-27 22:37:17', '2026-04-27 22:37:17'),
(43, 'Medha Ehsan.', 'midhaahsan896@gmail.com', 'guest', 15, NULL, '2026-04-28 01:14:12', '2026-04-28 01:14:12'),
(44, 'SYED MUNEEB ULLAH', 'syedmuneebullah01@gmail.com', '03170122167', 10, 'test', '2026-05-01 18:34:03', '2026-05-01 18:34:03'),
(46, 'Medha ehsan', 'medha.ehsan2021@gmail.com', '03308110723', 11, 'testestes', '2026-05-19 21:23:51', '2026-05-19 21:23:51'),
(47, 'IFRAH ASHFAQ', 'ifrahashfaq29@gmail.com', '03170122167', 10, 'testing', '2026-07-08 23:24:27', '2026-07-08 23:24:27'),
(48, 'Syed Muneebullah', 'syedmuneebullah01@gmail.com', '03170122167', 12, 'test', '2026-11-11 22:18:55', '2026-11-11 22:18:55');

-- --------------------------------------------------------

--
-- Table structure for table `assessment_questions`
--

CREATE TABLE `assessment_questions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `assessment_id` bigint(20) UNSIGNED NOT NULL,
  `question` varchar(255) NOT NULL,
  `answer` text NOT NULL,
  `marks` varchar(50) DEFAULT '0',
  `options` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`options`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `assessment_type` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `is_single` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `assessment_questions`
--

INSERT INTO `assessment_questions` (`id`, `assessment_id`, `question`, `answer`, `marks`, `options`, `created_at`, `updated_at`, `assessment_type`, `status`, `is_single`) VALUES
(29, 14, 'mcq question 1', 'mcq2', '3', '[\"mcq1\",\"mcq2\"]', '2026-04-09 18:25:08', '2026-04-09 18:25:08', 'mcqs', 'active', 1),
(30, 14, 'question 1', 'answer 1', '8', '[]', '2026-04-09 18:25:08', '2026-04-09 18:25:08', 'q-a', 'active', 1),
(31, 14, 'mcq question 2', 'ans 2', '2', '[\"ans 1\",\"ans 2\"]', '2026-04-09 18:25:09', '2026-04-09 18:25:09', 'mcqs', 'active', 1),
(32, 15, 'mcq question 1', 'ans 2', '1.5', '[\"ans 1\",\"ans 2\"]', '2026-04-09 18:28:13', '2026-04-09 18:28:13', 'mcqs', 'active', 1),
(33, 15, 'mcq question 2', 'ans 1', '2.5', '[\"ans 1\",\"ans 2\"]', '2026-04-09 18:28:13', '2026-04-09 18:28:13', 'mcqs', 'active', 1),
(34, 16, 'MCQ Stands for?', 'Multiple Choice Question', '2', '[\"Multiple Choice Question\",\"Multilevel Choice Question\"]', '2026-04-15 05:20:06', '2026-04-15 05:20:06', 'mcqs', 'active', 1),
(35, 16, 'What is Dotbitz?', 'Dotbitz is an online course selling platform', '5', '[]', '2026-04-15 05:20:06', '2026-04-15 05:20:06', 'q-a', 'active', 1),
(36, 17, 'test question', 'test', '10', '[]', '2026-04-15 06:22:15', '2026-04-15 06:22:15', 'q-a', 'active', 1),
(37, 17, 'testing question', 'testing', '20', '[]', '2026-04-15 06:22:16', '2026-04-15 06:22:16', 'q-a', 'active', 1),
(38, 18, 'write 5 important steps of problem solving', 'identifty,planning, structure, solution then implement', '5', '[]', '2026-04-17 23:22:09', '2026-04-17 23:22:09', 'q-a', 'active', 1),
(39, 18, 'what contain diagram flow', 'flowchart', '1', '[\"flowchart\",\"Algorithm\"]', '2026-04-17 23:22:09', '2026-04-17 23:22:09', 'mcqs', 'active', 1),
(40, 19, 'what is testing', 'checking', '2', '[\"checking\",\"reading\"]', '2026-04-23 00:30:03', '2026-04-23 00:30:03', 'mcqs', 'active', 1),
(41, 19, 'what is testing', 'checking', '5', '[]', '2026-04-23 00:30:03', '2026-04-23 00:30:03', 'q-a', 'active', 1),
(42, 20, 'hd hfkh shdkfh', 'dad', '7', '[]', '2026-06-24 19:54:21', '2026-06-24 19:54:21', 'q-a', 'active', 1);

-- --------------------------------------------------------

--
-- Table structure for table `assignments`
--

CREATE TABLE `assignments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `assignment_file` varchar(255) DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `total_marks` int(11) NOT NULL DEFAULT 100,
  `uploaded_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `active_status` tinyint(1) NOT NULL DEFAULT 1,
  `description` text DEFAULT NULL,
  `batch_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `assignments`
--

INSERT INTO `assignments` (`id`, `course_id`, `title`, `assignment_file`, `due_date`, `total_marks`, `uploaded_at`, `created_at`, `updated_at`, `start_date`, `active_status`, `description`, `batch_id`) VALUES
(4, 15, 'assignment 3', '1776170786_sardar-sheet.pdf', '2026-04-16', 19, '2026-04-15 00:46:26', '2026-04-15 00:46:26', '2026-04-15 00:46:26', '2026-04-14', 1, NULL, NULL),
(5, 15, 'ass-1', '1776172981_sardar-sheet.pdf', '2026-04-24', 5, '2026-04-15 01:23:01', '2026-04-15 01:23:01', '2026-04-15 01:23:01', '2026-04-14', 1, NULL, NULL),
(12, 15, 'ass-2', '1776178487_sardar-sheet.pdf', '2026-04-21', 3, '2026-04-15 02:54:47', '2026-04-15 02:54:47', '2026-04-15 02:54:47', '2026-04-14', 1, '<p>testing</p>', NULL),
(13, 15, 'test3', '1776178626_sardar-sheet.docx', '2026-04-15', 5, '2026-04-15 02:57:06', '2026-04-15 02:57:06', '2026-04-22 18:20:49', '2026-04-14', 0, NULL, 5),
(14, 15, 'ass-5', '1776254525_courses.docx', '2026-04-16', 10, '2026-04-16 00:02:05', '2026-04-16 00:02:05', '2026-04-16 00:02:05', '2026-04-15', 1, NULL, 5),
(16, 15, 'live testting', '1776857957_sardar-sheet.docx', '2026-04-24', 20, '2026-04-22 18:39:17', '2026-04-22 18:39:17', '2026-04-22 18:39:17', '2026-04-23', 1, NULL, 5),
(17, 15, 'testing live instructor', '1776858075_sardar-sheet.pdf', '2026-04-26', 20, '2026-04-22 23:41:15', '2026-04-22 23:41:16', '2026-04-24 02:14:32', '2026-04-24', 1, NULL, 5),
(18, 15, 'assignment 22', NULL, '2026-04-30', 40, NULL, '2026-04-22 23:25:23', '2026-04-22 23:25:23', '2026-04-08', 1, 'testing', 5);

-- --------------------------------------------------------

--
-- Table structure for table `assignment_attempts`
--

CREATE TABLE `assignment_attempts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `assignment_id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `doc_file` varchar(255) DEFAULT NULL,
  `submitted_at` datetime DEFAULT NULL,
  `marks` varchar(255) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `is_late` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `assignment_attempts`
--

INSERT INTO `assignment_attempts` (`id`, `assignment_id`, `student_id`, `doc_file`, `submitted_at`, `marks`, `remarks`, `is_late`, `created_at`, `updated_at`) VALUES
(2, 13, 2, '1776254237_2_sardar sheet.pdf', '2026-04-15 16:57:17', '5', 'good work', 1, '2026-04-15 23:57:17', '2026-04-24 22:56:36'),
(3, 14, 2, '1776254720_2_chat.pdf', '2026-04-15 17:05:20', '9', 'excellent', 0, '2026-04-16 00:05:20', '2026-06-22 19:22:25');

-- --------------------------------------------------------

--
-- Table structure for table `assign_assessments`
--

CREATE TABLE `assign_assessments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `appointment_id` bigint(20) UNSIGNED NOT NULL,
  `assessment_id` bigint(20) UNSIGNED NOT NULL,
  `time_to_complete` int(11) NOT NULL,
  `total_marks` int(11) NOT NULL,
  `obtain_marks` decimal(8,2) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `status` enum('pending','marked') NOT NULL DEFAULT 'pending',
  `due_date` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `assign_assessments`
--

INSERT INTO `assign_assessments` (`id`, `appointment_id`, `assessment_id`, `time_to_complete`, `total_marks`, `obtain_marks`, `remarks`, `status`, `due_date`, `created_at`, `updated_at`) VALUES
(39, 9, 14, 30, 12, 10.00, NULL, 'marked', NULL, '2026-04-09 19:03:57', '2026-04-09 19:13:29'),
(40, 3, 15, 10, 4, 3.00, 'one correct one wrong', 'marked', NULL, '2026-04-09 19:06:22', '2026-04-09 19:11:36'),
(41, 14, 15, 30, 4, 0.00, NULL, 'marked', NULL, '2026-04-14 23:52:51', '2026-04-15 06:30:17'),
(42, 13, 16, 30, 7, 6.00, NULL, 'marked', NULL, '2026-04-15 05:21:43', '2026-04-15 05:41:21'),
(43, 12, 17, 30, 30, 3.00, NULL, 'marked', NULL, '2026-04-15 10:15:14', '2026-04-15 10:16:41'),
(46, 18, 15, 20, 4, NULL, NULL, 'pending', NULL, '2026-04-15 19:56:14', '2026-04-15 19:56:14'),
(86, 22, 14, 30, 12, NULL, NULL, 'pending', '2026-04-19 00:00:00', '2026-04-17 23:57:56', '2026-04-17 23:57:56'),
(105, 34, 19, 1, 7, 6.00, 'your test is pass', 'marked', '2026-04-23 00:00:00', '2026-04-23 00:30:21', '2026-04-23 00:33:47'),
(107, 36, 19, 2, 7, 2.00, 'fail', 'marked', '2026-04-22 00:00:00', '2026-04-23 00:37:26', '2026-04-23 00:42:35'),
(112, 39, 19, 1, 7, 0.00, 'fail', 'marked', '2026-04-24 00:00:00', '2026-04-24 23:30:15', '2026-04-24 23:34:58'),
(116, 40, 19, 2, 7, 5.30, 'pass', 'marked', '2026-04-27 00:00:00', '2026-04-27 21:46:09', '2026-04-28 01:16:53'),
(118, 42, 14, 5, 12, 7.40, 'mehnat kro fizza', 'marked', '2026-04-27 00:00:00', '2026-04-27 22:39:25', '2026-04-27 22:54:28'),
(119, 43, 14, 3, 12, NULL, NULL, 'pending', '2026-04-27 00:00:00', '2026-04-28 01:14:51', '2026-04-28 01:14:51'),
(121, 46, 15, 2, 4, 4.00, 'pass but can re aattempt', 'marked', '2026-05-20 00:00:00', '2026-05-19 21:26:05', '2026-05-19 21:29:25'),
(122, 47, 16, 30, 7, NULL, NULL, 'pending', '2026-07-08 00:00:00', '2026-07-08 23:27:59', '2026-07-08 23:27:59');

-- --------------------------------------------------------

--
-- Table structure for table `batches`
--

CREATE TABLE `batches` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `instructor_id` bigint(20) UNSIGNED NOT NULL,
  `start_date` datetime DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `students` text DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `batches`
--

INSERT INTO `batches` (`id`, `name`, `slug`, `course_id`, `instructor_id`, `start_date`, `end_date`, `description`, `students`, `status`, `created_at`, `updated_at`) VALUES
(5, 'batch 20206', 'batch-20206', 15, 1, '2026-04-06 00:00:00', '2026-06-06 00:00:00', NULL, '12', 'completed', '2026-04-07 15:58:44', '2026-04-24 12:01:45'),
(6, 'founcation-1', 'founcation-1', 10, 1, '2026-04-07 00:00:00', '2026-04-23 00:00:00', 'abc', '4', 'active', '2026-04-07 18:45:08', '2026-04-07 18:45:08'),
(7, 'test', 'test', 19, 1, '2026-06-22 00:00:00', '2026-06-25 00:00:00', 'test', '2', 'active', '2026-06-22 19:26:40', '2026-06-22 19:26:40');

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `image` longtext DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `meta_title` text DEFAULT NULL,
  `meta_keywords` text DEFAULT NULL,
  `meta_tags` text DEFAULT NULL,
  `page_schemas` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blogs`
--

INSERT INTO `blogs` (`id`, `name`, `slug`, `description`, `image`, `meta_description`, `meta_title`, `meta_keywords`, `meta_tags`, `page_schemas`, `created_at`, `updated_at`) VALUES
(5, 'Why Enrolling in an Online Coding School Is the Smartest Career Move in 2026', 'why-enrolling-in-an-online-coding-school-is-the-smartest-career-move-in-2026', '<h3>Summary</h3><p>Technology remains to alter every industry, making coding one of the most valuable skills in today\'s job market. Accepting <strong>Why Enrolling in an Online Coding School</strong> can assistance your future is important if you want to stay modest in 2026. Whether you\'re a student, working professional, parent or entrepreneur online coding education by <strong>DotBitz&nbsp;</strong>delivers flexible, reasonable, and career-focused learning prospects that can open doors to high-paying jobs and exciting career paths.</p><h2>Why Enrolling in an Online Coding School Is the Best Decision for Your Future</h2><p>The demand for software developers, web designers, app creators, data analysts and cyber security professionals continues to grow worldwide. Outdated education can be costly and time-consuming, while an <strong>Online Coding School</strong> provides students to learn practical skills from anywhere.</p><p>Companies are progressively hiring candidates based on their skills rather than just their degrees. This shift has made coding education more accessible and valuable than ever before.</p><h3>Learn at Your Own Pace</h3><p>One of the biggest advantages of a <strong>coding school online</strong> is flexibility. Students can access lessons, coding projects and live classes from home without disrupting their current schedules.</p><p>Benefits include:</p><ul><li>Study anytime and anywhere</li><li>Balance work and education</li><li>Learn from industry experts</li><li>Access recorded lessons for revision</li><li>Progress at your own speed</li></ul><p>This flexibility makes online learning ideal for both beginners and experienced professionals.</p><h2>Why Enrolling in an Online Coding School Helps You Access High-Demand Careers</h2><p>The technology sector offers some of the fastest-growing and highest-paying careers globally. Completing programs through a reputable <strong>coding school</strong> can prepare you for roles such as:</p><figure class=\"table\"><table><tbody><tr><td><strong>Career Path</strong></td><td><strong>Average Demand</strong></td><td><strong>Growth Potential</strong></td></tr><tr><td>Web Developer</td><td>High</td><td>Excellent</td></tr><tr><td>Software Engineer</td><td>Very High</td><td>Excellent</td></tr><tr><td>Mobile App Developer</td><td>High</td><td>Strong</td></tr><tr><td>Data Analyst</td><td>High</td><td>Strong</td></tr><tr><td>Cybersecurity Specialist</td><td>Very High</td><td>Excellent</td></tr><tr><td>AI &amp; Machine Learning Developer</td><td>Rapidly Growing</td><td>Outstanding</td></tr></tbody></table></figure><p>Many employers now prioritize coding skills, project portfolios and certifications over traditional educational backgrounds.</p><h2>Online Coding School Near Me: Why Location No Longer Matters</h2><p>Many people search for <strong>Online coding school near me</strong> but the reality is that location has become less important than quality education.</p><p>The best online schools provide:</p><ul><li>Live instructor-led classes</li><li>Interactive coding exercises</li><li>Real-world projects</li><li>Career mentorship</li><li>Job placement support</li></ul><p>Students can access world-class instructors regardless of where they live, eliminating geographical limitations.</p><h2>Why Enrolling in an Online Coding School Is Perfect for Different Age Groups</h2><p>&nbsp;</p><p>&nbsp;</p><p>&nbsp;</p><h3>Online Coding School for Kids</h3><p>Coding helps children develop logical thinking, creativity, and problem-solving skills. Early exposure to programming languages and coding concepts prepares kids for future careers in technology.</p><p>Benefits include:</p><ul><li>Improved critical thinking</li><li>Better mathematical reasoning</li><li>Enhanced creativity</li><li>Stronger digital literacy</li></ul><h3>Online Coding School for Teens</h3><p>Teenagers can gain practical coding skills that provide a competitive advantage before entering college or the workforce.</p><p>Key advantages:</p><ul><li>Build professional portfolios</li><li>Create apps and websites</li><li>Explore future tech careers</li><li>Earn certifications</li></ul><h3>Online Coding School for Adults</h3><p>Adults looking to switch careers or upgrade their skills can benefit significantly from online coding programs.</p><p>Reasons adults choose coding:</p><ul><li>Career advancement</li><li>Higher earning potential</li><li>Remote work opportunities</li><li>Freelancing possibilities</li><li>Entrepreneurial ventures</li></ul><h2>Build Real-World Skills Through Practical Projects</h2><p>Modern employers want candidates who can demonstrate their abilities. A quality <strong>Online Coding School</strong> focuses on project-based learning rather than just theory.</p><p>Students often create:</p><ul><li>Websites</li><li>Mobile applications</li><li>E-commerce platforms</li><li>Business software</li><li>Data analysis projects</li><li>AI-powered solutions</li></ul><p>These projects become valuable portfolio pieces that help graduates stand out in competitive job markets.</p><h2>Why Enrolling in an Online Coding School Can Increase Your Income</h2><p>Technology careers often offer salaries that exceed many traditional professions. Learning coding skills can significantly improve earning potential.</p><p>Some financial benefits include:</p><ul><li>Access to remote global jobs</li><li>Freelance development opportunities</li><li>Startup creation possibilities</li><li>Consulting work</li><li>Higher-paying technical positions</li></ul><p>As businesses continue to digitize operations, skilled developers and programmers remain in high demand across nearly every industry.</p><h2>Stay Relevant in a Technology-Driven World</h2><p>Artificial intelligence, cloud computing, automation, and digital transformation are reshaping businesses worldwide. Learning to code helps individuals remain adaptable and prepared for future technological changes.</p><p>Coding teaches more than programming—it develops analytical thinking, problem-solving abilities, and innovation skills that are valuable in virtually every profession.</p><h2>Conclusion</h2><p>Understanding <strong>Why Enrolling in an Online Coding School</strong> is essential for anyone looking to build a successful career in 2026. Whether you\'re looking for a new career path, higher income, remote work opportunities or valuable technical skills online coding education delivers a practical and flexible solution. From kids and teens to working adults, coding skills continue to offer tremendous personal and professional advantages. Investing in coding education today can create opportunities that last a lifetime.</p><h2>Start Your Coding Journey with DotBitz</h2><p>Ready to build in-demand tech skills and prepare for the future? Join <strong>DotBitz</strong> and gain access to expert-led coding courses, hands-on projects, career-focused training and flexible online learning programs designed for students of all ages. Start coding today and take the first step toward a rewarding technology career.</p><h2>Frequently Asked Questions</h2><h3>1. What is an Online Coding School?</h3><p>An Online Coding School is a digital learning platform that teaches programming, web development, software engineering and other technical skills through online classes and projects.</p><h3>2. Is coding a good career choice in 2026?</h3><p>Yes. Coding remains one of the most in-demand skills globally with strong job growth and excellent earning potential across multiple industries.</p><h3>3. Can beginners join a coding school online?</h3><p>Absolutely. Most online coding programs offer beginner-friendly courses that need no prior programming experience.</p><h3>4. Are online coding certifications valuable?</h3><p>Yes. Certifications, combined with practical projects and a strong portfolio can help show skills to employers.</p><h3>5. Who can benefit from an Online Coding School?</h3><p>Kids, teens, college students, professionals, entrepreneurs and career changers can all advantage from learning coding skills online.</p><p>&nbsp;</p>', '6a1dd3059280b.png', 'Why Enrolling in an Online Coding School in 2026 can boost your career, income, and tech skills. Start learning with DotBitz today.', 'Why Enrolling in an Online Coding School Is the Smartest', 'Why Enrolling in an Online Coding School, Why Enrolling in an Online Coding School Is the Smartest', 'Why Enrolling in an Online Coding School, Why Enrolling in an Online Coding School Is the Smartest', '<script type=\"application/ld+json\">\r\n{\r\n  \"@context\": \"https://schema.org\",\r\n  \"@type\": \"FAQPage\",\r\n  \"mainEntity\": [{\r\n    \"@type\": \"Question\",\r\n    \"name\": \"What is an Online Coding School?\",\r\n    \"acceptedAnswer\": {\r\n      \"@type\": \"Answer\",\r\n      \"text\": \"An Online Coding School is a digital learning platform that teaches programming, web development, software engineering and other technical skills through online classes and projects.\"\r\n    }\r\n  },{\r\n    \"@type\": \"Question\",\r\n    \"name\": \"Is coding a good career choice in 2026?\",\r\n    \"acceptedAnswer\": {\r\n      \"@type\": \"Answer\",\r\n      \"text\": \"Yes. Coding remains one of the most in-demand skills globally with strong job growth and excellent earning potential across multiple industries.\"\r\n    }\r\n  },{\r\n    \"@type\": \"Question\",\r\n    \"name\": \"Can beginners join a coding school online?\",\r\n    \"acceptedAnswer\": {\r\n      \"@type\": \"Answer\",\r\n      \"text\": \"Absolutely. Most online coding programs offer beginner-friendly courses that need no prior programming experience.\"\r\n    }\r\n  },{\r\n    \"@type\": \"Question\",\r\n    \"name\": \"Are online coding certifications valuable?\",\r\n    \"acceptedAnswer\": {\r\n      \"@type\": \"Answer\",\r\n      \"text\": \"Yes. Certifications, combined with practical projects and a strong portfolio can help show skills to employers.\"\r\n    }\r\n  },{\r\n    \"@type\": \"Question\",\r\n    \"name\": \"Who can benefit from an Online Coding School?\",\r\n    \"acceptedAnswer\": {\r\n      \"@type\": \"Answer\",\r\n      \"text\": \"Kids, teens, college students, professionals, entrepreneurs and career changers can all advantage from learning coding skills online.\"\r\n    }\r\n  }]\r\n}\r\n</script>\r\n\r\n<script type=\"application/ld+json\">\r\n{\r\n  \"@context\": \"https://schema.org\",\r\n  \"@type\": \"BlogPosting\",\r\n  \"mainEntityOfPage\": {\r\n    \"@type\": \"WebPage\",\r\n    \"@id\": \"https://dotbitz.com/blog/why-enrolling-in-an-online-coding-school-is-the-smartest-career-move-in-2026\"\r\n  },\r\n  \"headline\": \"Why Enrolling in an Online Coding School Is the Smartest Career Move in 2026\",\r\n  \"description\": \"Technology remains to alter every industry, making coding one of the most valuable skills in today\'s job market. Accepting Why Enrolling in an Online Coding School can assistance your future is important if you want to stay modest in 2026. Whether you\'re a student, working professional, parent or entrepreneur online coding education by DotBitz delivers flexible, reasonable, and career-focused learning prospects that can open doors to high-paying jobs and exciting career paths.\",\r\n  \"image\": \"https://dotbitz.com/public/assets/images/blogs/6a1dd3059280b.png\",  \r\n  \"author\": {\r\n    \"@type\": \"Organization\",\r\n    \"name\": \"DotBitz\",\r\n    \"url\": \"https://portal.dotbitz.com/\"\r\n  },  \r\n  \"publisher\": {\r\n    \"@type\": \"Organization\",\r\n    \"name\": \"DotBitz\",\r\n    \"logo\": {\r\n      \"@type\": \"ImageObject\",\r\n      \"url\": \"https://dotbitz.com/public/assets/settings/logo/1778450374_main_logo.png\"\r\n    }\r\n  },\r\n  \"datePublished\": \"2026-06-01\",\r\n  \"dateModified\": \"2026-06-01\"\r\n}\r\n</script>', '2026-05-11 04:55:44', '2026-06-02 01:54:32'),
(6, 'The Future of Artificial Intelligence in Everyday Life', 'the-future-of-artificial-intelligence-in-everyday-life', '<h2>Artificial Intelligence (AI)</h2><p>&nbsp;</p><h3>has become an important part of our daily lives. From virtual assistants and recommendation systems to smart home devices, AI is changing the way people interact with technology.</h3><p>&nbsp;</p><p>&nbsp;</p><p>&nbsp;</p><p>Businesses are using <strong>AI to automate repetitive tasks</strong>, improve customer experiences, and make better decisions through data analysis. In healthcare, <i>AI helps doctors detect diseases more accurately,</i> while in education it provides personalized learning experiences for students.</p><h4>Despite its many benefits, AI also brings challenges such as privacy concerns, ethical issues, and the need for responsible development.</h4><h4>&nbsp;</h4><p><i>&nbsp;Organizations must ensure that AI systems are transparent, secure, and fair.</i></p><p>As technology continues to evolve, AI will play an even greater role in shaping industries and improving productivity. Understanding<strong> its potential and limitations is essential for individuals and businesses alike.</strong></p>', '6a44f9a914a51.jpg', 'Discover how artificial intelligence is transforming daily life, businesses, healthcare, education, and the future of technology.', 'The Future of Artificial Intelligence in Everyday Life', 'artificial intelligence, AI, technology, machine learning, automation, future technology', 'AI, Technology, Innovation, Machine Learning, Future', '{\r\n  \"@context\": \"https://schema.org\",\r\n  \"@type\": \"BlogPosting\",\r\n  \"headline\": \"The Future of Artificial Intelligence in Everyday Life\",\r\n  \"description\": \"Discover how artificial intelligence is transforming daily life, businesses, healthcare, education, and the future of technology.\"\r\n}', '2026-07-01 18:27:37', '2026-07-01 18:37:00');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `class_schedules`
--

CREATE TABLE `class_schedules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `instructor_id` bigint(20) UNSIGNED NOT NULL,
  `batch_id` bigint(20) UNSIGNED NOT NULL,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `meeting_link` varchar(255) DEFAULT NULL,
  `day` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `google_event_id` varchar(255) DEFAULT NULL,
  `google_calendar_link` text DEFAULT NULL,
  `last_synced_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `class_schedules`
--

INSERT INTO `class_schedules` (`id`, `course_id`, `instructor_id`, `batch_id`, `start_time`, `end_time`, `meeting_link`, `day`, `status`, `note`, `google_event_id`, `google_calendar_link`, `last_synced_at`, `created_at`, `updated_at`) VALUES
(1, 15, 1, 5, '2026-04-10 22:36:00', '2026-04-28 01:39:00', 'https://teams.live.com/meet/9392639456122?p=AF8UN4auASjqeF86yT', 'monday', 'scheduled', NULL, NULL, NULL, NULL, '2026-04-08 00:38:00', '2026-04-08 00:38:00'),
(2, 14, 1, 5, '1982-10-27 23:47:00', '2015-02-13 06:26:00', 'https://www.domaky.us', 'monday', 'ongoing', 'Error incidunt officiis eveniet quasi eum et libero blanditiis doloremque voluptatem ex unde voluptatem alias enim et quibusdam voluptatem', NULL, NULL, NULL, '2026-04-08 01:21:30', '2026-04-08 01:21:30'),
(3, 14, 1, 5, '1982-10-27 23:47:00', '2015-02-13 06:26:00', 'https://www.domaky.us', 'tuesday', 'ongoing', 'Error incidunt officiis eveniet quasi eum et libero blanditiis doloremque voluptatem ex unde voluptatem alias enim et quibusdam voluptatem', NULL, NULL, NULL, '2026-04-08 01:21:30', '2026-04-08 01:21:30'),
(4, 14, 1, 5, '1982-10-27 23:47:00', '2015-02-13 06:26:00', 'https://www.domaky.us', 'wednesday', 'ongoing', 'Error incidunt officiis eveniet quasi eum et libero blanditiis doloremque voluptatem ex unde voluptatem alias enim et quibusdam voluptatem', NULL, NULL, NULL, '2026-04-08 01:21:30', '2026-04-08 01:21:30'),
(5, 14, 1, 5, '1982-10-27 23:47:00', '2015-02-13 06:26:00', 'https://www.domaky.us', 'thursday', 'ongoing', 'Error incidunt officiis eveniet quasi eum et libero blanditiis doloremque voluptatem ex unde voluptatem alias enim et quibusdam voluptatem', NULL, NULL, NULL, '2026-04-08 01:21:30', '2026-04-08 01:21:30'),
(6, 14, 1, 5, '1982-10-27 23:47:00', '2015-02-13 06:26:00', 'https://www.domaky.us', 'friday', 'ongoing', 'Error incidunt officiis eveniet quasi eum et libero blanditiis doloremque voluptatem ex unde voluptatem alias enim et quibusdam voluptatem', NULL, NULL, NULL, '2026-04-08 01:21:30', '2026-04-08 01:21:30'),
(7, 14, 1, 5, '1982-10-27 23:47:00', '2015-02-13 06:26:00', 'https://www.domaky.us', 'saturday', 'ongoing', 'Error incidunt officiis eveniet quasi eum et libero blanditiis doloremque voluptatem ex unde voluptatem alias enim et quibusdam voluptatem', NULL, NULL, NULL, '2026-04-08 01:21:30', '2026-04-08 01:21:30'),
(8, 14, 1, 5, '1982-10-27 23:47:00', '2015-02-13 06:26:00', 'https://www.domaky.us', 'sunday', 'ongoing', 'Error incidunt officiis eveniet quasi eum et libero blanditiis doloremque voluptatem ex unde voluptatem alias enim et quibusdam voluptatem', NULL, NULL, NULL, '2026-04-08 01:21:30', '2026-04-08 01:21:30'),
(9, 15, 1, 5, '1988-02-14 08:18:00', '2000-05-16 04:15:00', 'https://www.zufubaqosiqa.net', 'monday', 'completed', 'Veniam neque ut qui unde', NULL, NULL, NULL, '2026-04-08 01:56:04', '2026-04-08 01:56:04'),
(10, 15, 1, 5, '1988-02-14 08:18:00', '2000-05-16 04:15:00', 'https://www.zufubaqosiqa.net', 'monday', 'scheduled', 'Veniam neque ut qui unde', NULL, NULL, NULL, '2026-04-08 02:03:24', '2026-04-08 02:03:24');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `email`, `phone`, `subject`, `message`, `created_at`, `updated_at`) VALUES
(1, 'Fauzia Adnan', 'seo.watervertex0013@gmail.com', '03477332466', NULL, 'Test', '2026-04-14 20:53:01', '2026-04-14 20:53:01'),
(2, 'SYED MUNEEB ULLAH', 'syedmuneebullah01@gmail.com', '03170122167', NULL, 'test', '2026-04-14 23:24:38', '2026-04-14 23:24:38'),
(3, 'SYED MUNEEB ULLAH', 'syedmuneebullah01@gmail.com', '03170122167', NULL, 'test', '2026-04-14 23:24:54', '2026-04-14 23:24:54'),
(4, 'SYED MUNEEB ULLAH', 'syedmuneebullah01@gmail.com', '03170122167', NULL, 'test', '2026-04-15 10:10:16', '2026-04-15 10:10:16'),
(5, 'Rina Newman', 'zotul@mailinator.com', '+1 (693) 226-2075', NULL, 'Sint ut consectetur', '2026-04-16 00:38:19', '2026-04-16 00:38:19'),
(6, 'Medha Ehsan.', 'midhaahsan896@gmail.com', '0332 2685085', NULL, 'Responsiveness testing', '2026-06-22 13:31:24', '2026-06-22 13:31:24');

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(50) NOT NULL,
  `discount_amount` decimal(8,2) NOT NULL,
  `discount_type` enum('fixed','percentage') NOT NULL,
  `usage_limit` int(11) DEFAULT NULL,
  `used_count` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `description` text DEFAULT NULL,
  `valid_from` datetime DEFAULT NULL,
  `valid_until` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `coupons`
--

INSERT INTO `coupons` (`id`, `code`, `discount_amount`, `discount_type`, `usage_limit`, `used_count`, `is_active`, `description`, `valid_from`, `valid_until`, `created_at`, `updated_at`) VALUES
(2, 'honor100', 100.00, 'fixed', 100, 1, 1, 'Academic Excellence', '2026-05-01 00:00:00', '2026-06-01 00:00:00', '2026-05-03 16:31:34', '2026-05-03 17:32:53');

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `course_code` varchar(255) NOT NULL,
  `course_description` text DEFAULT NULL,
  `course_duration` int(11) DEFAULT NULL,
  `classes_per_week` int(11) DEFAULT NULL,
  `total_classes` int(11) DEFAULT NULL,
  `course_hours` varchar(255) DEFAULT NULL,
  `course_fee` decimal(8,2) DEFAULT NULL,
  `discounted_fee` decimal(8,2) DEFAULT NULL,
  `course_level` varchar(100) DEFAULT NULL,
  `start_date` varchar(50) DEFAULT NULL,
  `end_date` varchar(50) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `instructor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `thumbnail_image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `sorting_order` int(11) DEFAULT NULL,
  `age_limit` varchar(255) DEFAULT NULL,
  `benefits` text DEFAULT NULL,
  `short_description` text DEFAULT NULL,
  `assessment_exempted` int(20) DEFAULT NULL,
  `meta_title` text DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `meta_keyword` text DEFAULT NULL,
  `meta_tags` text DEFAULT NULL,
  `focus_keyword` varchar(255) DEFAULT NULL,
  `page_schema` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`id`, `course_name`, `slug`, `course_code`, `course_description`, `course_duration`, `classes_per_week`, `total_classes`, `course_hours`, `course_fee`, `discounted_fee`, `course_level`, `start_date`, `end_date`, `status`, `is_featured`, `instructor_id`, `thumbnail_image`, `created_at`, `updated_at`, `sorting_order`, `age_limit`, `benefits`, `short_description`, `assessment_exempted`, `meta_title`, `meta_description`, `meta_keyword`, `meta_tags`, `focus_keyword`, `page_schema`) VALUES
(10, 'DotStart – Code Foundation Program', 'dotstart-code-foundation-program', 'DS-01', '<h3><strong>DotStart – Code Foundation Program</strong></h3><p>DotStart is a carefully designed foundation program that builds essential computer literacy and early programming skills for young learners. Students develop strong proficiency in MS Office, professional emailing (Outlook), and typing efficiency, while gaining confidence in communication, problem explanation, and project presentation. The course also introduces HTML and CSS, enabling students to create their first real web projects—laying a solid foundation for future academic and career success.</p><h3><strong>Parent-Friendly Benefits</strong></h3><p>• Builds a strong foundation in computers and technology essential for today’s education</p><p>• Improves communication, presentation, and explanation skills for academic confidence</p><p>• Teaches professional emailing and digital etiquette from an early age</p><p>• Enhances typing speed and productivity, supporting school performance</p><p>• Introduces web coding (HTML &amp; CSS) through fun, hands-on projects</p><p>• Encourages problem-solving, creativity, and structured thinking</p><p>• Prepares students for advanced programming and future career pathways</p><p><br>&nbsp;</p>', 3, 3, 42, '126', 899.99, 749.99, 'Beginner', '2026-04-04', '2026-07-04', 'active', 1, 1, '6a0dc6f017880.png', '2026-04-04 21:21:49', '2026-05-20 21:36:32', 1, '9+', 'Computer foundation,\r\n        Communication skills,\r\n        Emailing skills,\r\n        Typing speed,\r\n        HTML & CSS basics', 'DotStart is a carefully designed foundation program that builds essential computer literacy and early programming skills for young learners. Students develop strong proficiency in MS Office, professional emailing (Outlook), and typing efficiency, while gaining confidence in communication, problem explanation, and project presentation. The course also introduces HTML and CSS, enabling students to create their first real web projects—laying a solid foundation for future academic and career success.', 0, NULL, NULL, NULL, NULL, NULL, NULL),
(11, 'DotSkill – Skills Growth Path', 'dotskill-skills-growth-path', 'DSK-01', '<p><strong>DotSkill&nbsp;–&nbsp;Skills&nbsp;Growth&nbsp;Path</strong></p><p>DotSkill&nbsp;is&nbsp;designed&nbsp;to&nbsp;strengthen&nbsp;practical&nbsp;programming&nbsp;and&nbsp;development&nbsp;expertise&nbsp;while&nbsp;preparing&nbsp;students&nbsp;for&nbsp;hands-on,&nbsp;real-world&nbsp;projects.&nbsp;The&nbsp;program&nbsp;covers&nbsp;end-to-end&nbsp;development,&nbsp;Python&nbsp;programming,&nbsp;and&nbsp;an&nbsp;introduction&nbsp;to&nbsp;Angular,&nbsp;alongside&nbsp;testing&nbsp;skills&nbsp;and&nbsp;working&nbsp;on&nbsp;testing&nbsp;scenarios.&nbsp;Students&nbsp;also&nbsp;gain&nbsp;experience&nbsp;in&nbsp;project&nbsp;management&nbsp;and&nbsp;development,&nbsp;building&nbsp;advanced&nbsp;problem-solving&nbsp;abilities&nbsp;and&nbsp;professional&nbsp;confidence.</p><p><strong>Parent-Friendly&nbsp;Benefits</strong></p><p>•&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Develop&nbsp;end-to-end&nbsp;project&nbsp;development&nbsp;skills&nbsp;from&nbsp;concept&nbsp;to&nbsp;deployment</p><p>•&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Learn&nbsp;Python&nbsp;programming&nbsp;and&nbsp;Angular&nbsp;fundamentals&nbsp;for&nbsp;modern&nbsp;applications</p><p>•&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Gain&nbsp;testing&nbsp;and&nbsp;quality&nbsp;assurance&nbsp;skills&nbsp;for&nbsp;reliable&nbsp;software</p><p>•&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Strengthen&nbsp;project&nbsp;management&nbsp;and&nbsp;team&nbsp;collaboration&nbsp;abilities</p><p>•&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Build&nbsp;critical&nbsp;problem-solving&nbsp;and&nbsp;analytical&nbsp;thinking&nbsp;skills</p><p>•&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Prepare&nbsp;for&nbsp;advanced&nbsp;coding&nbsp;projects&nbsp;and&nbsp;future&nbsp;tech&nbsp;careers</p>', 2, 3, 24, '48', 1099.00, 949.00, 'Advance', '2026-04-04', '2026-07-04', 'active', 1, 1, '6a0dc741ac075.png', '2026-04-04 21:47:36', '2026-06-02 17:27:38', 5, '17+', 'Python,Angular,Testing,Project management,Problem solving', 'Develops end-to-end project development skills with Python and Angular; enhances testing, project management, and problem-solving abilities; prepares students for advanced coding projects.', 1, NULL, NULL, NULL, NULL, NULL, NULL),
(12, 'DotGrow – Junior Developer Track', 'dotgrow-junior-developer-track', 'DG-01', '<p><strong>DotGrow&nbsp;–&nbsp;Junior&nbsp;Developer&nbsp;Track</strong></p><p>DotGrow&nbsp;is&nbsp;designed&nbsp;for&nbsp;students&nbsp;ready&nbsp;to&nbsp;move&nbsp;beyond&nbsp;the&nbsp;basics&nbsp;and&nbsp;begin&nbsp;thinking&nbsp;like&nbsp;junior&nbsp;developers.&nbsp;The&nbsp;program&nbsp;strengthens&nbsp;advanced&nbsp;HTML&nbsp;and&nbsp;CSS&nbsp;skills&nbsp;while&nbsp;introducing&nbsp;JavaScript&nbsp;and&nbsp;jQuery&nbsp;fundamentals.&nbsp;Students&nbsp;learn&nbsp;debugging&nbsp;and&nbsp;troubleshooting&nbsp;techniques,&nbsp;collaborate&nbsp;through&nbsp;team-based&nbsp;projects,&nbsp;and&nbsp;gain&nbsp;exposure&nbsp;to&nbsp;career&nbsp;meetings&nbsp;and&nbsp;future-focused&nbsp;discussions&nbsp;that&nbsp;support&nbsp;mindset&nbsp;development&nbsp;and&nbsp;long-term&nbsp;career&nbsp;awareness.</p><p><strong>Parent-Friendly&nbsp;Benefits</strong></p><p>•&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Advances&nbsp;web&nbsp;development&nbsp;skills&nbsp;with&nbsp;real-world&nbsp;coding&nbsp;practices</p><p>•&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Builds&nbsp;confidence&nbsp;through&nbsp;teamwork&nbsp;and&nbsp;collaborative&nbsp;projects</p><p>•&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Teaches&nbsp;structured&nbsp;debugging&nbsp;and&nbsp;problem-solving&nbsp;methods</p><p>•&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Introduces&nbsp;JavaScript&nbsp;logic&nbsp;in&nbsp;a&nbsp;guided,&nbsp;age-appropriate&nbsp;way</p><p>•&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Encourages&nbsp;career&nbsp;awareness&nbsp;and&nbsp;goal-setting&nbsp;at&nbsp;an&nbsp;early&nbsp;stage</p><p>•&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Develops&nbsp;a&nbsp;growth&nbsp;mindset&nbsp;for&nbsp;future&nbsp;academic&nbsp;and&nbsp;professional&nbsp;success</p>', 2, 3, 42, '84', 999.00, 849.00, 'Intermediate', '2026-04-04', '2026-07-04', 'active', 1, 1, '6a0dc7004d01c.png', '2026-04-04 21:52:28', '2026-06-02 17:02:28', 2, '12+', 'Advanced web dev,Teamwork,Debugging skills,JavaScript basics,Career awareness', 'Advances web development skills with real-world coding practices; builds confidence through teamwork and collaborative projects; introduces JavaScript in a guided, age-appropriate way.', 1, NULL, NULL, NULL, NULL, NULL, NULL),
(13, 'DotBuild – Software Builder Level', 'dotbuild-software-builder-level', 'DB-01', '<p><strong>DotBuild&nbsp;–&nbsp;Software&nbsp;Builder&nbsp;Level</strong></p><p>DotBuild&nbsp;takes&nbsp;students&nbsp;to&nbsp;the&nbsp;next&nbsp;stage&nbsp;of&nbsp;coding,&nbsp;focusing&nbsp;on&nbsp;object-oriented&nbsp;programming&nbsp;with&nbsp;a&nbsp;choice&nbsp;of&nbsp;C#&nbsp;or&nbsp;Java.&nbsp;The&nbsp;program&nbsp;introduces&nbsp;Git&nbsp;version&nbsp;control,&nbsp;reinforces&nbsp;debugging&nbsp;and&nbsp;troubleshooting&nbsp;techniques,&nbsp;and&nbsp;emphasizes&nbsp;teamwork&nbsp;through&nbsp;complex,&nbsp;project-based&nbsp;learning&nbsp;that&nbsp;builds&nbsp;on&nbsp;prior&nbsp;skills.&nbsp;Students&nbsp;also&nbsp;engage&nbsp;in&nbsp;career&nbsp;mentoring&nbsp;and&nbsp;future-focused&nbsp;discussions,&nbsp;nurturing&nbsp;a&nbsp;growth&nbsp;mindset&nbsp;and&nbsp;preparing&nbsp;them&nbsp;for&nbsp;advanced&nbsp;programming&nbsp;and&nbsp;real-world&nbsp;challenges.</p><p><strong>Parent-Friendly&nbsp;Benefits</strong></p><p>•&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Teaches&nbsp;object-oriented&nbsp;programming&nbsp;(C#&nbsp;or&nbsp;Java)&nbsp;for&nbsp;real-world&nbsp;application</p><p>•&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Builds&nbsp;proficiency&nbsp;in&nbsp;version&nbsp;control&nbsp;(Git),&nbsp;a&nbsp;key&nbsp;industry&nbsp;skill</p><p>•&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Strengthens&nbsp;teamwork&nbsp;and&nbsp;collaboration&nbsp;through&nbsp;advanced&nbsp;projects</p><p>•&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Reinforces&nbsp;debugging&nbsp;and&nbsp;problem-solving&nbsp;for&nbsp;higher-level&nbsp;coding&nbsp;confidence</p><p>•&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Provides&nbsp;career&nbsp;guidance&nbsp;and&nbsp;mindset&nbsp;development&nbsp;for&nbsp;future&nbsp;pathways</p><p>•&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Prepares&nbsp;students&nbsp;for&nbsp;advanced&nbsp;software&nbsp;development&nbsp;and&nbsp;professional&nbsp;opportunities</p>', 2, 3, 42, '84', 999.00, 849.00, 'Intermediate', '2026-04-04', '2026-07-04', 'active', 1, 1, '6a0dc714b474a.png', '2026-04-04 22:00:51', '2026-06-02 17:26:50', 3, '14+', 'OOP programming,Git version control,Team projects,Debugging,Career mentoring', 'Teaches object-oriented programming (C# or Java) and Git version control; strengthens teamwork, debugging, and problem-solving skills; provides career guidance for future pathways.', 1, NULL, NULL, NULL, NULL, NULL, NULL),
(14, 'DotAI – Advanced AI & Machine Learning Path', 'dotai-advanced-ai-machine-learning-path', 'DAI-01', '<p><strong>DotAI&nbsp;–&nbsp;Advanced&nbsp;AI&nbsp;&amp;&nbsp;Machine&nbsp;Learning&nbsp;Path</strong></p><p><em>(Formerly:&nbsp;Work&nbsp;with&nbsp;AI)</em></p><p>DotAI&nbsp;is&nbsp;designed&nbsp;for&nbsp;students&nbsp;who&nbsp;want&nbsp;to&nbsp;master&nbsp;artificial&nbsp;intelligence&nbsp;and&nbsp;cutting-edge&nbsp;programming.&nbsp;The&nbsp;program&nbsp;covers&nbsp;advanced&nbsp;Python&nbsp;programming,&nbsp;large&nbsp;language&nbsp;models&nbsp;(LLMs),&nbsp;machine&nbsp;learning&nbsp;fundamentals,&nbsp;data&nbsp;analysis,&nbsp;AI-driven&nbsp;project&nbsp;development,&nbsp;and&nbsp;algorithm&nbsp;optimization.&nbsp;Students&nbsp;also&nbsp;gain&nbsp;hands-on&nbsp;experience&nbsp;with&nbsp;real-world&nbsp;AI&nbsp;applications,&nbsp;automation&nbsp;tools,&nbsp;ethical&nbsp;AI&nbsp;practices,&nbsp;and&nbsp;problem-solving&nbsp;in&nbsp;AI-driven&nbsp;environments,&nbsp;preparing&nbsp;them&nbsp;for&nbsp;future&nbsp;careers&nbsp;in&nbsp;AI,&nbsp;data&nbsp;science,&nbsp;and&nbsp;technology&nbsp;innovation.</p><p></p><p><strong>Parent-Friendly&nbsp;Benefits</strong></p><ul><li>Master&nbsp;advanced&nbsp;Python&nbsp;programming&nbsp;for&nbsp;AI&nbsp;and&nbsp;machine&nbsp;learning</li><li>Understand&nbsp;and&nbsp;work&nbsp;with&nbsp;large&nbsp;language&nbsp;models&nbsp;(LLMs)&nbsp;and&nbsp;AI&nbsp;algorithms</li><li>Gain&nbsp;data&nbsp;analysis&nbsp;and&nbsp;predictive&nbsp;modeling&nbsp;skills</li><li>Learn&nbsp;to&nbsp;design&nbsp;and&nbsp;implement&nbsp;AI&nbsp;projects&nbsp;with&nbsp;real-world&nbsp;applications</li><li>Develop&nbsp;critical&nbsp;thinking,&nbsp;problem-solving,&nbsp;and&nbsp;ethical&nbsp;AI&nbsp;awareness</li><li>Build&nbsp;portfolio-ready&nbsp;AI&nbsp;projects,&nbsp;enhancing&nbsp;career&nbsp;readiness</li><li>Prepare&nbsp;for&nbsp;advanced&nbsp;STEM&nbsp;careers&nbsp;in&nbsp;AI,&nbsp;machine&nbsp;learning,&nbsp;and&nbsp;data&nbsp;science</li></ul><p></p>', 2, 3, 42, '84', 1199.00, 1049.00, 'Expert', '2026-04-04', '2026-08-04', 'active', 1, 1, '6a0dc775a7a54.png', '2026-04-04 22:11:03', '2026-06-02 17:28:16', 7, '20+', 'AI & ML,LLMs,Data analysis,Real projects,Career readiness', 'Masters advanced Python, AI, ML, and data analysis; learns to implement real-world AI projects; develops critical thinking, ethical AI awareness, and career-ready skills.', 1, NULL, NULL, NULL, NULL, NULL, NULL),
(15, 'DotCareer – Career Acceleration Program', 'dotcareer-career-acceleration-program', 'DC-01', '<h3>DotCareer – Career Acceleration Program</h3><p>&nbsp;</p><p>DotCareer is the flagship program in the DotBitz learning pathway, designed to bridge the gap between education and professional success. This comprehensive program empowers students to refine essential career development skills, including resume building, job applications, and interview preparation.</p><p>Throughout the program, students strengthen previously acquired programming and project-based skills while being introduced to mobile development. The curriculum also focuses on enhancing communication and professional competencies, ensuring that graduates are fully equipped to enter the tech industry with confidence.</p><p>&nbsp;</p><h3>Parent-Friendly Benefits</h3><p>&nbsp;</p><ul><li><strong>Real-World Career Preparation</strong> – Get ready for meaningful technology career opportunities</li><li><strong>Professional Portfolio Development</strong> – Build a standout resume and project portfolio</li><li><strong>Soft Skills Enhancement</strong> – Improve communication, presentation, and interview abilities</li><li><strong>Mobile Development Exposure</strong> – Apply coding knowledge to real mobile development projects</li><li><strong>Skill Reinforcement</strong> – Strengthen previously learned concepts for advanced problem-solving</li><li><strong>Career Readiness</strong> – Gain confidence for internships, freelance work, or full-time tech roles</li></ul>', 2, 3, 42, '84', 1099.00, 949.00, 'Advance', '2026-04-04', '2026-08-04', 'active', 1, 1, '6a0dc7605e5a3.png', '2026-04-04 22:24:36', '2026-06-02 17:27:59', 6, '18+', 'Resume building,Interview prep,Mobile dev,Portfolio,Career readiness', 'Prepares for real-world career opportunities in technology; builds professional resume and portfolio; enhances communication, presentation, and interview skills for tech readiness.', 1, NULL, NULL, NULL, NULL, NULL, NULL),
(19, 'DotPro – Professional Developer Path', 'dotpro-professional-developer-path', 'DP-01', '<p>DotPro is designed for students ready to advance into professional-level software development concepts and real-world engineering practices. The program focuses on advanced programming using either C# or Java, while introducing API development, database connectivity, algorithms, and data structures. Students experience a holistic software development environment through Agile teamwork, advanced debugging and troubleshooting, collaborative project development, and career-focused mentoring that prepares them for higher-level programming pathways and real-world tech careers.<br>&nbsp;</p><h3>Parent-Friendly Benefits<br>•&nbsp;&nbsp;&nbsp;&nbsp;Learn advanced programming concepts using C# or Java for real-world software development<br>•&nbsp;&nbsp;&nbsp;&nbsp;Understand APIs and database connections used in modern applications<br>•&nbsp;&nbsp;&nbsp;&nbsp;Gain exposure to Agile workflow and collaborative software development practices<br>•&nbsp;&nbsp;&nbsp;&nbsp;Develop strong problem-solving skills through algorithms and data structures<br>•&nbsp;&nbsp;&nbsp;&nbsp;Strengthen debugging and troubleshooting abilities for higher-level coding confidence<br>•&nbsp;&nbsp;&nbsp;&nbsp;Build professional communication, teamwork, and project management skills<br>•&nbsp;&nbsp;&nbsp;&nbsp;Prepare for advanced software engineering projects and future technology careers</h3>', 2, 3, 36, '72', 1099.00, 949.00, 'Advance', NULL, NULL, 'active', 0, 1, '6a0dc72871c6a.png', '2026-05-17 18:25:31', '2026-06-02 17:27:17', 4, '15+', NULL, 'DotPro is designed for students ready to advance into professional-level software development concepts and real-world engineering practices. The program focuses on advanced programming using either C# or Java, while introducing API development, database connectivity, algorithms, and data structures. Students experience a holistic software development environment through Agile teamwork, advanced debugging and troubleshooting, collaborative project development, and career-focused mentoring that prepares them for higher-level programming pathways and real-world tech careers.', 1, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `courses_by_students`
--

CREATE TABLE `courses_by_students` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `enrolled_at` datetime DEFAULT NULL,
  `status` enum('enrolled','completed','dropped','pending_payment') NOT NULL DEFAULT 'enrolled',
  `payment_status` varchar(255) DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `batch_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `courses_by_students`
--

INSERT INTO `courses_by_students` (`id`, `course_id`, `order_id`, `student_id`, `enrolled_at`, `status`, `payment_status`, `completed_at`, `created_at`, `updated_at`, `batch_id`) VALUES
(3, 15, NULL, 2, '2026-04-07 18:07:09', 'enrolled', NULL, NULL, '2026-04-08 01:07:09', '2026-04-08 01:07:09', 5),
(9, 10, NULL, 4, '2026-04-24 23:16:02', 'enrolled', NULL, NULL, '2026-04-25 06:16:02', '2026-04-25 06:16:02', 6),
(24, 10, 26, 17, '2026-07-09 16:29:22', 'enrolled', NULL, NULL, '2026-07-09 23:27:55', '2026-07-09 23:29:22', 6),
(25, 10, 27, 21, NULL, 'pending_payment', NULL, NULL, '2026-07-13 03:48:06', '2026-07-13 03:48:06', 6);

-- --------------------------------------------------------

--
-- Table structure for table `course_curricula`
--

CREATE TABLE `course_curricula` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `type` varchar(50) DEFAULT NULL,
  `duration` varchar(255) DEFAULT NULL,
  `sorting_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `documents` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `course_curricula`
--

INSERT INTO `course_curricula` (`id`, `course_id`, `title`, `description`, `type`, `duration`, `sorting_order`, `created_at`, `updated_at`, `documents`) VALUES
(1, 10, 'Digital Foundations & Discipline.', '<ol><li><span style=\"background-color: transparent; color: rgb(38, 38, 38);\">Computer&nbsp;basics&nbsp;(hardware&nbsp;+&nbsp;software)&nbsp;&nbsp;</span></li><li><span style=\"background-color: transparent; color: rgb(38, 38, 38);\">Proper&nbsp;posture&nbsp;&amp;&nbsp;workspace&nbsp;habits&nbsp;&nbsp;</span></li><li><span style=\"background-color: transparent; color: rgb(38, 38, 38);\">File&nbsp;management&nbsp;(folders,&nbsp;saving&nbsp;work,&nbsp;naming&nbsp;files)&nbsp;&nbsp;</span></li><li><span style=\"background-color: transparent; color: rgb(38, 38, 38);\">Internet&nbsp;safety&nbsp;basics&nbsp;&nbsp;(very&nbsp;important&nbsp;at&nbsp;this&nbsp;age)&nbsp;&nbsp;</span></li></ol>', 'assignment', '1', 0, '2026-04-21 08:50:11', '2026-05-15 19:19:06', NULL),
(2, 10, 'Typing & Productivity Skills', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Build&nbsp;speed&nbsp;and&nbsp;comfort&nbsp;using&nbsp;computers</span></p><p></p><ol><li><span style=\"color: rgb(38, 38, 38); background-color: transparent;\">Keyboard&nbsp;familiarity&nbsp;(touch&nbsp;typing&nbsp;basics)&nbsp;&nbsp;</span></li><li><span style=\"color: rgb(38, 38, 38); background-color: transparent;\">Typing&nbsp;practice&nbsp;(games&nbsp;+&nbsp;timed&nbsp;challenges)&nbsp;&nbsp;</span></li><li><span style=\"color: rgb(38, 38, 38); background-color: transparent;\">Short&nbsp;writing&nbsp;exercises&nbsp;&nbsp;</span></li></ol>', 'assignment', '2-3', 0, '2026-04-21 08:51:23', '2026-05-17 17:48:22', NULL),
(3, 10, 'MS Office Essentials', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Teach&nbsp;real-world&nbsp;productivity&nbsp;tools</span></p><p></p><p><strong style=\"color: rgb(38, 38, 38); background-color: transparent;\">Word</strong><span style=\"color: rgb(38, 38, 38); background-color: transparent;\">&nbsp;</span></p><ol><li><span style=\"color: rgb(38, 38, 38); background-color: transparent;\">Create&nbsp;simple&nbsp;documents&nbsp;&nbsp;</span></li><li><span style=\"color: rgb(38, 38, 38); background-color: transparent;\">Formatting&nbsp;(font,&nbsp;headings,&nbsp;images)&nbsp;&nbsp;</span></li><li><span style=\"color: rgb(38, 38, 38); background-color: transparent;\">Writing&nbsp;a&nbsp;mini&nbsp;report&nbsp;&nbsp;</span></li></ol><p><strong style=\"color: rgb(38, 38, 38); background-color: transparent;\">Excel</strong><span style=\"color: rgb(38, 38, 38); background-color: transparent;\">&nbsp;</span></p><ol><li><span style=\"color: rgb(38, 38, 38); background-color: transparent;\">Basic&nbsp;tables&nbsp;&nbsp;</span></li><li><span style=\"color: rgb(38, 38, 38); background-color: transparent;\">Simple&nbsp;formulas&nbsp;(SUM,&nbsp;averages)&nbsp;&nbsp;</span></li><li><span style=\"color: rgb(38, 38, 38); background-color: transparent;\">Project&nbsp;Planning&nbsp;&nbsp;</span></li></ol><p><strong style=\"color: rgb(38, 38, 38); background-color: transparent;\">PowerPoint</strong><span style=\"color: rgb(38, 38, 38); background-color: transparent;\">&nbsp;</span></p><ol><li><span style=\"color: rgb(38, 38, 38); background-color: transparent;\">Slide&nbsp;creation&nbsp;&nbsp;</span></li><li><span style=\"color: rgb(38, 38, 38); background-color: transparent;\">Visual&nbsp;storytelling&nbsp;&nbsp;</span></li><li><span style=\"color: rgb(38, 38, 38); background-color: transparent;\">Presenting&nbsp;confidently</span></li></ol>', 'assignment', '4-6', 0, '2026-04-21 08:52:58', '2026-05-17 17:48:52', NULL),
(4, 10, 'Communication & Email Skills', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Introduce&nbsp;professional&nbsp;communication</span></p><p></p><ol><li><span style=\"background-color: transparent; color: rgb(38, 38, 38);\">What&nbsp;is&nbsp;email&nbsp;&amp;&nbsp;why&nbsp;it&nbsp;matters&nbsp;&nbsp;</span></li><li><span style=\"background-color: transparent; color: rgb(38, 38, 38);\">Writing&nbsp;a&nbsp;proper&nbsp;email&nbsp;(subject,&nbsp;greeting,&nbsp;body)&nbsp;&nbsp;</span></li><li><span style=\"background-color: transparent; color: rgb(38, 38, 38);\">Replying&nbsp;&amp;&nbsp;basic&nbsp;etiquette&nbsp;&nbsp;</span></li><li><span style=\"background-color: transparent; color: rgb(38, 38, 38);\">Intro&nbsp;to&nbsp;calendar</span></li></ol>', 'assignment', '7', 0, '2026-04-21 08:53:42', '2026-05-17 17:50:06', NULL),
(31, 10, 'Communication & Teamwork', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Build&nbsp;confidence&nbsp;and&nbsp;collaboration</span></p><p></p><ul><li><span style=\"color: rgb(38, 38, 38);\">Speaking&nbsp;in&nbsp;front&nbsp;of&nbsp;others&nbsp;</span></li><li><span style=\"color: rgb(38, 38, 38);\">Pair&nbsp;programming&nbsp;basics&nbsp;</span></li><li><span style=\"color: rgb(38, 38, 38);\">Giving&nbsp;and&nbsp;receiving&nbsp;feedback&nbsp;</span></li><li><span style=\"color: rgb(38, 38, 38);\">Team&nbsp;roles&nbsp;(leader,&nbsp;designer,&nbsp;coder)&nbsp;</span></li></ul><p><span style=\"color: rgb(38, 38, 38);\">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span></p>', NULL, '8', 1, '2026-05-17 17:46:42', '2026-05-18 16:54:02', NULL),
(32, 10, 'Introduction to Coding', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Build&nbsp;first&nbsp;real&nbsp;coding&nbsp;experience</span></p><p></p><p><strong style=\"color: rgb(38, 38, 38);\">HTML</strong></p><ul><li><span style=\"color: rgb(38, 38, 38);\">Structure&nbsp;of&nbsp;a&nbsp;webpage&nbsp;</span></li><li><span style=\"color: rgb(38, 38, 38);\">Headings,&nbsp;paragraphs,&nbsp;images,&nbsp;links&nbsp;</span></li></ul><p><strong style=\"color: rgb(38, 38, 38);\">CSS</strong></p><ul><li><span style=\"color: rgb(38, 38, 38);\">Colors,&nbsp;fonts,&nbsp;layouts&nbsp;</span></li><li><span style=\"color: rgb(38, 38, 38);\">Styling&nbsp;their&nbsp;own&nbsp;webpage&nbsp;</span></li></ul><p><strong style=\"color: rgb(38, 38, 38);\">JAVASCRIPT</strong></p><ul><li><span style=\"color: rgb(38, 38, 38);\">What&nbsp;is&nbsp;JavaScript?&nbsp;</span></li></ul><p><span style=\"color: rgb(38, 38, 38);\">Simple&nbsp;interactions&nbsp;on&nbsp;page.</span></p>', NULL, '9-12', 2, '2026-05-17 17:46:42', '2026-05-17 17:46:42', NULL),
(33, 10, 'Final Capstone Project', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Learn&nbsp;industry&nbsp;workflow&nbsp;by&nbsp;tie&nbsp;everything&nbsp;together</span></p><p></p><ul><li><span style=\"color: rgb(38, 38, 38);\">Plan&nbsp;a&nbsp;website&nbsp;(use&nbsp;Excel&nbsp;for&nbsp;planning)&nbsp;</span></li><li><span style=\"color: rgb(38, 38, 38);\">Create&nbsp;content&nbsp;(Word)&nbsp;</span></li><li><span style=\"color: rgb(38, 38, 38);\">Build&nbsp;website&nbsp;(HTML&nbsp;+&nbsp;CSS)&nbsp;</span></li><li><span style=\"color: rgb(38, 38, 38);\">Present&nbsp;using&nbsp;PowerPoint&nbsp;</span></li></ul><p></p>', NULL, '13-14', 3, '2026-05-17 17:46:42', '2026-05-17 17:46:42', NULL),
(34, 12, 'Developer Mindset & Program Foundations', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:&nbsp;</strong><span style=\"color: rgb(38, 38, 38);\">Introduce&nbsp;students&nbsp;to&nbsp;the&nbsp;junior&nbsp;developer&nbsp;journey&nbsp;and&nbsp;build&nbsp;confidence&nbsp;in&nbsp;teamwork&nbsp;and&nbsp;communication</span></p><p></p><ul><li><span style=\"color: rgb(38, 38, 38);\">Introduction&nbsp;to&nbsp;DotGrow&nbsp;program</span></li><li><span style=\"color: rgb(38, 38, 38);\">What&nbsp;junior&nbsp;developers&nbsp;do</span></li><li><span style=\"color: rgb(38, 38, 38);\">Growth&nbsp;mindset&nbsp;&amp;&nbsp;goal&nbsp;setting</span></li><li><span style=\"color: rgb(38, 38, 38);\">Communication&nbsp;skills&nbsp;in&nbsp;tech</span></li><li><span style=\"color: rgb(38, 38, 38);\">Team&nbsp;collaboration&nbsp;basics</span></li></ul><p></p>', NULL, '1', 1, '2026-05-17 17:56:12', '2026-05-17 17:56:12', NULL),
(35, 12, 'UI/UX Design & Website Planning', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Teach&nbsp;students&nbsp;how&nbsp;websites&nbsp;are&nbsp;designed&nbsp;before&nbsp;development&nbsp;begins</span></p><p></p><ul><li><span style=\"color: rgb(38, 38, 38);\">What&nbsp;is&nbsp;UI/UX?</span></li><li><span style=\"color: rgb(38, 38, 38);\">Website&nbsp;layouts&nbsp;&amp;&nbsp;user&nbsp;experience</span></li><li><span style=\"color: rgb(38, 38, 38);\">Color&nbsp;theory&nbsp;&amp;&nbsp;typography</span></li><li><span style=\"color: rgb(38, 38, 38);\">Wireframing&nbsp;basics</span></li><li><span style=\"color: rgb(38, 38, 38);\">Problem&nbsp;statement&nbsp;introduction</span></li></ul>', NULL, '2', 2, '2026-05-17 17:56:12', '2026-05-17 17:56:12', NULL),
(36, 12, 'Advanced HTML Development', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Build&nbsp;structured&nbsp;and&nbsp;professional&nbsp;webpages&nbsp;using&nbsp;HTML</span></p><p></p><ul><li><span style=\"color: rgb(38, 38, 38);\">Semantic&nbsp;HTML</span></li><li><span style=\"color: rgb(38, 38, 38);\">Website&nbsp;structure</span></li><li><span style=\"color: rgb(38, 38, 38);\">Forms&nbsp;&amp;&nbsp;accessibility&nbsp;basics</span></li><li><span style=\"color: rgb(38, 38, 38);\">Multi-page&nbsp;websites&nbsp;</span></li></ul><p></p>', NULL, '3-4', 3, '2026-05-17 17:56:12', '2026-05-17 17:56:12', NULL),
(37, 12, 'Advanced CSS & Responsive Design', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Design&nbsp;modern&nbsp;responsive&nbsp;websites</span></p><ul><li><span style=\"color: rgb(38, 38, 38);\">CSS&nbsp;layouts</span></li><li><span style=\"color: rgb(38, 38, 38);\">Flexbox&nbsp;&amp;&nbsp;Grid</span></li><li><span style=\"color: rgb(38, 38, 38);\">Responsive&nbsp;design&nbsp;principles</span></li><li><span style=\"color: rgb(38, 38, 38);\">Mobile-first&nbsp;development</span></li><li><span style=\"color: rgb(38, 38, 38);\">Animations&nbsp;&amp;&nbsp;transitions&nbsp;</span></li></ul><p></p><p></p>', NULL, '5-6', 4, '2026-05-17 17:56:12', '2026-05-17 17:56:12', NULL),
(38, 12, 'JavaScript Fundamentals', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:&nbsp;</strong><span style=\"color: rgb(38, 38, 38);\">Introduce&nbsp;programming&nbsp;logic&nbsp;and&nbsp;website&nbsp;interactivity</span></p><p></p><ul><li><span style=\"color: rgb(38, 38, 38);\">Variables&nbsp;&amp;&nbsp;functions</span></li><li><span style=\"color: rgb(38, 38, 38);\">Events&nbsp;&amp;&nbsp;DOM&nbsp;interaction</span></li><li><span style=\"color: rgb(38, 38, 38);\">Conditionals&nbsp;&amp;&nbsp;loops</span></li><li><span style=\"color: rgb(38, 38, 38);\">Problem-solving&nbsp;logic&nbsp;</span></li></ul><p></p>', NULL, '7-8', 5, '2026-05-17 17:56:12', '2026-05-17 17:56:12', NULL),
(39, 12, 'jQuery Integration & Dynamic Websites', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Teach&nbsp;students&nbsp;how&nbsp;to&nbsp;create&nbsp;dynamic&nbsp;website&nbsp;experiences</span></p><p></p><ul><li><span style=\"color: rgb(38, 38, 38);\">Introduction&nbsp;to&nbsp;jQuery</span></li><li><span style=\"color: rgb(38, 38, 38);\">DOM&nbsp;manipulation</span></li><li><span style=\"color: rgb(38, 38, 38);\">Animations&nbsp;&amp;&nbsp;effects</span></li><li><span style=\"color: rgb(38, 38, 38);\">Interactive&nbsp;UI&nbsp;components&nbsp;</span></li></ul><p></p>', NULL, '9-10', 6, '2026-05-17 17:56:12', '2026-05-17 18:00:00', NULL),
(41, 12, 'Debugging, Troubleshooting & Git Version Control', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Develop&nbsp;professional&nbsp;coding&nbsp;workflows&nbsp;and&nbsp;problem-solving&nbsp;skills</span></p><p></p><ul><li><span style=\"color: rgb(38, 38, 38);\">Debugging&nbsp;techniques</span></li><li><span style=\"color: rgb(38, 38, 38);\">Browser&nbsp;developer&nbsp;tools</span></li><li><span style=\"color: rgb(38, 38, 38);\">Finding&nbsp;&amp;&nbsp;fixing&nbsp;errors</span></li><li><span style=\"color: rgb(38, 38, 38);\">Git&nbsp;&amp;&nbsp;version&nbsp;control&nbsp;basics</span></li><li><span style=\"color: rgb(38, 38, 38);\">Team&nbsp;collaboration&nbsp;workflow&nbsp;</span></li></ul><p></p>', NULL, '11', 1, '2026-05-17 17:59:48', '2026-05-17 17:59:48', NULL),
(42, 12, 'Career Development & Communication Skills', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Build&nbsp;confidence,&nbsp;leadership,&nbsp;and&nbsp;future&nbsp;career&nbsp;awareness</span></p><p></p><ul><li><span style=\"color: rgb(38, 38, 38);\">Career&nbsp;pathways&nbsp;in&nbsp;technology</span></li><li><span style=\"color: rgb(38, 38, 38);\">Presentation&nbsp;&amp;&nbsp;communication&nbsp;skills</span></li><li><span style=\"color: rgb(38, 38, 38);\">Team&nbsp;roles&nbsp;in&nbsp;development</span></li><li><span style=\"color: rgb(38, 38, 38);\">Growth&nbsp;mindset&nbsp;&amp;&nbsp;future&nbsp;planning&nbsp;</span></li></ul><p></p>', NULL, '12', 2, '2026-05-17 17:59:48', '2026-05-17 17:59:48', NULL),
(43, 12, 'Final Capstone Website Project', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Apply&nbsp;all&nbsp;learned&nbsp;skills&nbsp;through&nbsp;a&nbsp;real-world&nbsp;team&nbsp;project</span></p><p></p><ul><li><span style=\"color: rgb(38, 38, 38);\">Project&nbsp;planning&nbsp;&amp;&nbsp;wireframing</span></li><li><span style=\"color: rgb(38, 38, 38);\">Website&nbsp;development&nbsp;workflow</span></li><li><span style=\"color: rgb(38, 38, 38);\">Team&nbsp;collaboration</span></li><li><span style=\"color: rgb(38, 38, 38);\">Final&nbsp;presentation&nbsp;preparation&nbsp;</span></li></ul><p></p>', NULL, '13-14', 3, '2026-05-17 17:59:48', '2026-05-17 17:59:48', NULL),
(44, 13, 'Advanced Developer Mindset & Team Collaboration', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:&nbsp;</strong><span style=\"color: rgb(38, 38, 38);\">Prepare&nbsp;students&nbsp;for&nbsp;real-world&nbsp;software&nbsp;development&nbsp;environments</span></p><p></p><ul><li><span style=\"color: rgb(38, 38, 38);\">Introduction&nbsp;to&nbsp;DotBuild&nbsp;program</span></li><li><span style=\"color: rgb(38, 38, 38);\">Importance&nbsp;of&nbsp;teamwork&nbsp;in&nbsp;software&nbsp;development</span></li><li><span style=\"color: rgb(38, 38, 38);\">Communication&nbsp;&amp;&nbsp;collaboration&nbsp;skills</span></li><li><span style=\"color: rgb(38, 38, 38);\">Growth&nbsp;mindset&nbsp;&amp;&nbsp;leadership&nbsp;habits</span></li></ul><p></p>', NULL, '1', 1, '2026-05-17 18:07:08', '2026-05-17 18:07:08', NULL),
(45, 13, 'Career Development & Communication Skills', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Build&nbsp;confidence&nbsp;and&nbsp;professional&nbsp;communication&nbsp;skills</span></p><p></p><ul><li><span style=\"color: rgb(38, 38, 38);\">Public&nbsp;speaking&nbsp;&amp;&nbsp;confidence&nbsp;building</span></li><li><span style=\"color: rgb(38, 38, 38);\">Technical&nbsp;communication&nbsp;basics</span></li><li><span style=\"color: rgb(38, 38, 38);\">Career&nbsp;pathways&nbsp;in&nbsp;programming</span></li><li><span style=\"color: rgb(38, 38, 38);\">Goal&nbsp;setting&nbsp;&amp;&nbsp;future&nbsp;planning</span></li></ul><p></p>', NULL, '2', 2, '2026-05-17 18:07:08', '2026-05-17 18:07:08', NULL),
(46, 13, 'Advanced Git & Team Workflow', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Teach&nbsp;professional&nbsp;collaboration&nbsp;and&nbsp;version&nbsp;control&nbsp;workflows</span></p><p></p><ul><li><span style=\"color: rgb(38, 38, 38);\">Git&nbsp;review&nbsp;&amp;&nbsp;advanced&nbsp;commands</span></li><li><span style=\"color: rgb(38, 38, 38);\">Branching&nbsp;&amp;&nbsp;merging</span></li><li><span style=\"color: rgb(38, 38, 38);\">Team&nbsp;collaboration&nbsp;workflow</span></li><li><span style=\"color: rgb(38, 38, 38);\">Managing&nbsp;code&nbsp;versions&nbsp;</span></li></ul><p></p>', NULL, '3', 3, '2026-05-17 18:07:08', '2026-05-17 18:07:08', NULL),
(47, 13, 'Team-Based Software Development', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Simulate&nbsp;real-world&nbsp;software&nbsp;development&nbsp;teamwork</span></p><p></p><ul><li><span style=\"color: rgb(38, 38, 38);\">Agile-style&nbsp;collaboration</span></li><li><span style=\"color: rgb(38, 38, 38);\">Team&nbsp;roles&nbsp;&amp;&nbsp;responsibilities</span></li><li><span style=\"color: rgb(38, 38, 38);\">Planning&nbsp;software&nbsp;projects</span></li><li><span style=\"color: rgb(38, 38, 38);\">Communication&nbsp;during&nbsp;development&nbsp;</span></li></ul><p></p>', NULL, '4', 4, '2026-05-17 18:07:08', '2026-05-17 18:07:08', NULL),
(48, 13, 'Debugging & Troubleshooting Techniques', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Strengthen&nbsp;problem-solving&nbsp;and&nbsp;debugging&nbsp;confidence</span></p><p></p><ul><li><span style=\"color: rgb(38, 38, 38);\">Debugging&nbsp;mindset</span></li><li><span style=\"color: rgb(38, 38, 38);\">Reading&nbsp;error&nbsp;messages</span></li><li><span style=\"color: rgb(38, 38, 38);\">Troubleshooting&nbsp;workflows</span></li><li><span style=\"color: rgb(38, 38, 38);\">Testing&nbsp;applications</span></li></ul><p><span style=\"color: rgb(38, 38, 38);\">&nbsp;</span></p>', NULL, '5', 5, '2026-05-17 18:07:08', '2026-05-17 18:07:08', NULL),
(49, 13, 'Introduction to Programming & OOP Fundamentals (JAVA or C# Track)', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:&nbsp;</strong><span style=\"color: rgb(38, 38, 38);\">Introduce&nbsp;programming&nbsp;logic&nbsp;and&nbsp;object-oriented&nbsp;programming&nbsp;concepts</span></p><p></p><ul><li><span style=\"color: rgb(38, 38, 38);\">What&nbsp;is&nbsp;programming?</span></li><li><span style=\"color: rgb(38, 38, 38);\">Variables&nbsp;&amp;&nbsp;data&nbsp;types</span></li><li><span style=\"color: rgb(38, 38, 38);\">Methods/functions</span></li><li><span style=\"color: rgb(38, 38, 38);\">Introduction&nbsp;to&nbsp;OOP</span></li><li><span style=\"color: rgb(38, 38, 38);\">Classes&nbsp;&amp;&nbsp;objects</span></li></ul><p></p>', NULL, '6', 6, '2026-05-17 18:07:08', '2026-05-17 18:07:08', NULL),
(50, 13, 'Core OOP Concepts (JAVA or C# Track)', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Develop&nbsp;strong&nbsp;object-oriented&nbsp;programming&nbsp;foundations</span></p><p></p><ul><li><span style=\"color: rgb(38, 38, 38);\">Encapsulation</span></li><li><span style=\"color: rgb(38, 38, 38);\">Inheritance</span></li><li><span style=\"color: rgb(38, 38, 38);\">Polymorphism</span></li><li><span style=\"color: rgb(38, 38, 38);\">Abstraction</span></li><li><span style=\"color: rgb(38, 38, 38);\">Real-world&nbsp;software&nbsp;structure</span></li></ul><p><span style=\"color: rgb(38, 38, 38);\">&nbsp;</span></p>', NULL, '7-8', 7, '2026-05-17 18:07:08', '2026-05-17 18:07:08', NULL),
(51, 13, 'Java Development Track (Option)', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Allow&nbsp;students&nbsp;choosing&nbsp;Java&nbsp;to&nbsp;focus&nbsp;on&nbsp;Java&nbsp;application&nbsp;development</span></p><p></p><ul><li><span style=\"color: rgb(38, 38, 38);\">Java&nbsp;syntax&nbsp;&amp;&nbsp;structure</span></li><li><span style=\"color: rgb(38, 38, 38);\">Java&nbsp;classes&nbsp;&amp;&nbsp;methods</span></li><li><span style=\"color: rgb(38, 38, 38);\">Java&nbsp;collections&nbsp;basics</span></li><li><span style=\"color: rgb(38, 38, 38);\">Java&nbsp;project&nbsp;organization</span></li></ul><p></p>', NULL, '9', 8, '2026-05-17 18:07:08', '2026-05-17 18:07:08', NULL),
(52, 13, 'C# Development Track (Option)', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Allow&nbsp;students&nbsp;choosing&nbsp;C#&nbsp;to&nbsp;focus&nbsp;on&nbsp;C#&nbsp;application&nbsp;development</span></p><p></p><ul><li><span style=\"color: rgb(38, 38, 38);\">C#&nbsp;syntax&nbsp;&amp;&nbsp;structure</span></li><li><span style=\"color: rgb(38, 38, 38);\">C#&nbsp;classes&nbsp;&amp;&nbsp;methods</span></li><li><span style=\"color: rgb(38, 38, 38);\">Collections&nbsp;&amp;&nbsp;properties</span></li><li><span style=\"color: rgb(38, 38, 38);\">C#&nbsp;project&nbsp;organization&nbsp;</span></li></ul>', NULL, '10', 9, '2026-05-17 18:07:08', '2026-05-17 18:07:08', NULL),
(53, 13, 'Introduction to Python', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Expose&nbsp;students&nbsp;to&nbsp;Python&nbsp;basics&nbsp;and&nbsp;future&nbsp;programming&nbsp;pathways</span></p><p></p><ul><li><span style=\"color: rgb(38, 38, 38);\">Python&nbsp;syntax&nbsp;basics</span></li><li><span style=\"color: rgb(38, 38, 38);\">Variables&nbsp;&amp;&nbsp;loops</span></li><li><span style=\"color: rgb(38, 38, 38);\">Functions&nbsp;&amp;&nbsp;simple&nbsp;logic</span></li><li><span style=\"color: rgb(38, 38, 38);\">Comparing&nbsp;Python&nbsp;with&nbsp;Java/C#&nbsp;</span></li></ul><p></p>', NULL, '11', 10, '2026-05-17 18:07:08', '2026-05-17 18:07:08', NULL),
(54, 13, 'Advanced Software Project Development', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Apply&nbsp;OOP,&nbsp;teamwork,&nbsp;Git,&nbsp;and&nbsp;debugging&nbsp;through&nbsp;real-world&nbsp;development</span></p><p></p><ul><li><span style=\"color: rgb(38, 38, 38);\">Software&nbsp;development&nbsp;workflow</span></li><li><span style=\"color: rgb(38, 38, 38);\">Team&nbsp;coding&nbsp;practices</span></li><li><span style=\"color: rgb(38, 38, 38);\">Debugging&nbsp;&amp;&nbsp;testing&nbsp;applications</span></li><li><span style=\"color: rgb(38, 38, 38);\">Code&nbsp;review&nbsp;practices&nbsp;</span></li></ul><p></p>', NULL, '12-13', 11, '2026-05-17 18:07:08', '2026-05-17 18:07:08', NULL),
(55, 13, 'Final Presentation & Future Pathways', '<p><strong style=\"color: rgb(38, 38, 38);\">Objective:</strong><span style=\"color: rgb(38, 38, 38);\">&nbsp;Showcase&nbsp;technical&nbsp;growth&nbsp;and&nbsp;prepare&nbsp;students&nbsp;for&nbsp;advanced&nbsp;programming</span></p><p></p><ul><li><span style=\"color: rgb(38, 38, 38);\">Project&nbsp;presentation&nbsp;skills</span></li><li><span style=\"color: rgb(38, 38, 38);\">Reflection&nbsp;on&nbsp;teamwork&nbsp;&amp;&nbsp;growth</span></li><li><span style=\"color: rgb(38, 38, 38);\">Future&nbsp;learning&nbsp;pathways</span></li><li><span style=\"color: rgb(38, 38, 38);\">Advanced&nbsp;software&nbsp;development&nbsp;opportunities&nbsp;</span></li></ul><p></p>', NULL, '14', 12, '2026-05-17 18:07:08', '2026-05-17 18:07:08', NULL),
(56, 19, 'Professional Developer Mindset & Agile Foundations', 'Objective: Introduce students to real-world software engineering environments\n\nDetails:\n• Introduction to DotPro\n• Agile workflow & Scrum basics\n• Roles in software teams\n• Communication & collaboration skills\n• Growth mindset in technology\n\nActivities:\n• Agile team activities\n• Sprint planning simulation\n• Team communication exercises', NULL, '1', 1, '2026-05-18 16:01:05', '2026-05-18 16:09:25', NULL),
(57, 19, 'Advanced Git & Collaborative Development', 'Objective: Strengthen professional version control and collaboration practices\n\nDetails:\n• Advanced Git workflows\n• Branching & merging strategies\n• Pull requests & collaboration\n• Code review basics\n\nActivities:\n• Team repository setup\n• Merge conflict exercises\n• Collaborative coding practice', NULL, '2', 2, '2026-05-18 16:01:08', '2026-05-18 16:13:21', NULL),
(58, 19, 'Advanced OOP Development (C# / Java)', 'Objective: Strengthen software development fundamentals using object-oriented programming\n\nDetails:\n• Advanced classes & objects\n• Interfaces & abstract classes\n• Exception handling\n• File handling basics\n• Application structure\n\nActivities:\n• Build advanced console applications\n• OOP coding exercises', NULL, '3-4', 3, '2026-05-18 16:01:08', '2026-05-18 16:13:50', NULL),
(59, 19, 'Java Specialization Track', 'Objective: Allow Java students to focus on advanced Java application development\n\nDetails:\n• Java collections\n• Object relationships\n• Java application architecture\n• Best coding practices in Java\n\nActivities:\n• Build Java-based application modules\n• Java coding challenges', NULL, '5', 4, '2026-05-18 16:01:09', '2026-05-18 16:14:24', NULL),
(60, 19, 'C# Specialization Track', 'Objective: Allow C# students to focus on advanced C# application development\n\nDetails:\n• C# collections & properties\n• Object relationships\n• C# application architecture\n• Best coding practices in C#\n\nActivities:\n• Build C#-based application modules\n• C# coding challenges', NULL, '6', 5, '2026-05-18 16:01:10', '2026-05-18 16:14:38', NULL),
(61, 19, 'API Development & Integration', 'Objective: Teach students how modern applications communicate with APIs\n\nDetails:\n• What is an API?\n• REST API basics\n• Sending & receiving data\n• API integration workflow\n\nActivities:\n• Connect application to a public API\n• Build API request projects', NULL, '7 – 8', 6, '2026-05-18 16:01:10', '2026-05-18 16:15:17', NULL),
(62, 19, 'Database Fundamentals & Connectivity', 'Objective: Introduce data storage and database integration\n\nDetails:\n• Introduction to databases\n• Tables & relationships\n• CRUD operations\n• Connecting applications to databases\n\nActivities:\n• Build database-connected applications\n• Store & retrieve project data', NULL, '9', 7, '2026-05-18 16:01:11', '2026-05-18 16:15:33', NULL),
(63, 19, 'Algorithms & Problem Solving', 'Objective: Develop analytical thinking and programming efficiency\n\nDetails:\n• What are algorithms?\n• Searching & sorting basics\n• Problem-solving strategies\n• Writing efficient code\n\nActivities:\n• Coding problem challenges\n• Algorithm practice exercises', NULL, '10', 8, '2026-05-18 16:01:12', '2026-05-18 16:15:49', NULL),
(64, 19, 'Data Structures Fundamentals', 'Objective: Teach core programming structures used in software engineering\n\nDetails:\n• Arrays & lists\n• Stacks & queues\n• Dictionaries/maps\n• Choosing the right data structure\n\nActivities:\n• Data structure implementation exercises\n• Real-world coding scenarios', NULL, '11', 9, '2026-05-18 16:01:12', '2026-05-18 16:16:04', NULL),
(65, 19, 'Debugging, Testing & Troubleshooting', 'Objective: Strengthen professional software troubleshooting skills\n\nDetails:\n• Advanced debugging techniques\n• Reading stack traces\n• Testing workflows\n• Improving code quality\n\nActivities:\n• Debugging challenges\n• Pair-programming troubleshooting activities', NULL, '12', 10, '2026-05-18 16:01:13', '2026-05-18 16:16:22', NULL),
(66, 19, 'Capstone Project Development', 'Objective: Apply all learned concepts in a real-world software project\n\nDetails:\n• Agile project workflow\n• API & database integration\n• Team collaboration\n• Project management\n\nActivities:\n• Team-based software development project\n• Sprint reviews & instructor feedback', NULL, '13', 11, '2026-05-18 16:01:14', '2026-05-18 16:16:40', NULL),
(67, 19, 'Final Presentation & Career Pathways', 'Objective: Showcase technical growth and prepare students for future opportunities\n\nDetails:\n• Technical presentations\n• Career mentoring discussion\n• Software engineering pathways\n• Reflection & future planning\n\nActivities:\n• Final software project demo\n• Team presentations\n• Career discussion session', NULL, '14', 12, '2026-05-18 16:01:14', '2026-05-18 16:14:57', NULL),
(68, 11, 'Full-Stack Developer Mindset & Project Workflow', 'Objective: Introduce students to real-world software development processes\n\nDetails:\n• Introduction to DotSkill\n• End-to-end development lifecycle\n• Agile workflow & collaboration\n• Communication & project planning\n• Professional developer mindset\n\nActivities:\n• Agile sprint simulation\n• Team planning activities\n• Development workflow discussion', NULL, '1', 1, '2026-05-18 16:07:04', '2026-05-18 16:17:22', NULL),
(69, 11, 'Advanced Python Programming Foundations', 'Objective: Strengthen advanced programming and software development skills using Python\n\nDetails:\n• Advanced Python syntax\n• Functions & modules\n• Object-oriented programming in Python\n• Exception handling\n• File handling & automation\n\nActivities:\n• Build Python applications\n• Advanced coding exercises', NULL, '2 – 3', 2, '2026-05-18 16:07:07', '2026-05-18 16:23:18', NULL),
(70, 11, 'Database Integration with Python', 'Objective: Teach students how applications store and manage data\n\nDetails:\n• Database fundamentals\n• SQL basics\n• CRUD operations\n• Connecting Python with databases\n• Managing application data\n\nActivities:\n• Build database-connected Python applications\n• Create data management systems', NULL, '4', 3, '2026-05-18 16:07:07', '2026-05-18 16:23:57', NULL),
(71, 11, 'API Development with Python', 'Objective: Introduce backend API development and integration\n\nDetails:\n• What is an API?\n• REST API fundamentals\n• Sending & receiving JSON data\n• Building APIs with Python\n• API testing basics\n\nActivities:\n• Create Python APIs\n• Connect applications with APIs', NULL, '5 – 6', 4, '2026-05-18 16:07:08', '2026-05-18 16:24:21', NULL),
(72, 11, 'End-to-End Application Development', 'Objective: Combine frontend, backend, API, and database workflows\n\nDetails:\n• Full-stack architecture\n• Frontend & backend communication\n• Authentication basics\n• Application deployment concepts\n\nActivities:\n• Build complete end-to-end applications\n• Team collaboration exercises', NULL, '7', 5, '2026-05-18 16:07:08', '2026-05-18 16:24:37', NULL),
(73, 11, 'Angular Development Fundamentals', 'Objective: Introduce modern frontend development using Angular\n\nDetails:\n• Introduction to Angular\n• Components & modules\n• Routing basics\n• Services & API integration\n• Dynamic user interfaces\n\nActivities:\n• Build Angular frontend applications\n• Connect Angular with APIs', NULL, '8 – 9', 6, '2026-05-18 16:07:09', '2026-05-18 16:24:55', NULL),
(74, 11, 'Testing & Quality Assurance Skills', 'Objective: Teach students software testing and quality assurance practices\n\nDetails:\n• Importance of testing\n• Manual testing concepts\n• Testing scenarios & bug reporting\n• Unit testing basics\n• Debugging workflows\n\nActivities:\n• Testing application features\n• Bug tracking exercises\n• QA testing scenarios', NULL, '10', 7, '2026-05-18 16:07:10', '2026-05-18 16:25:12', NULL),
(75, 11, 'Mobile Development Fundamentals', 'Objective: Introduce students to modern mobile application development concepts\n\nDetails:\n• Introduction to mobile development\n• Mobile UI/UX basics\n• Responsive applications\n• Mobile app architecture concepts\n\nActivities:\n• Build simple mobile-friendly applications\n• Mobile design exercises', NULL, '11', 8, '2026-05-18 16:07:10', '2026-05-18 16:25:30', NULL),
(76, 11, 'Advanced Project Management & Collaboration', 'Objective: Strengthen teamwork and real-world software project experience\n\nDetails:\n• Agile project management\n• Sprint planning\n• Team collaboration\n• Task tracking & communication\n\nActivities:\n• Team stand-up meetings\n• Collaborative development activities', NULL, '12', 9, '2026-05-18 16:07:11', '2026-05-18 16:25:46', NULL),
(77, 11, 'Capstone Project Development', 'Objective: Apply all learned skills through a real-world software project\n\nDetails:\n• Full-stack application development\n• API & database integration\n• Angular frontend implementation\n• Testing & deployment workflow\n\nActivities:\n• Team-based capstone project\n• Instructor code reviews & feedback', NULL, '13', 10, '2026-05-18 16:07:11', '2026-05-18 16:26:09', NULL),
(78, 11, 'Final Presentation & Career Pathways', 'Objective: Showcase technical growth and prepare students for future careers\n\nDetails:\n• Technical presentations\n• Career mentoring discussion\n• Software engineering pathways\n• Reflection & future planning\n\nActivities:\n• Final project demo\n• Team presentations\n• Career discussion session', NULL, '14', 11, '2026-05-18 16:07:12', '2026-05-18 16:26:26', NULL),
(79, 15, 'Professional Mindset & Career Foundations', 'Objective: Prepare students for professional expectations in the technology industry\n\nDetails:\n• Introduction to DotCareer\n• Understanding tech career pathways\n• Workplace professionalism\n• Growth mindset & confidence building\n• Goal setting for future careers\n\nActivities:\n• Career discussion session\n• Personal development planning\n• Professional behavior workshop', NULL, '1', 1, '2026-05-18 16:20:13', '2026-05-18 16:20:13', NULL),
(80, 15, 'Meet & Greet Networking Session', 'Objective: Build networking confidence and professional relationship skills\n\nDetails:\n• Introduction to professional networking\n• Building confidence in conversations\n• Industry introductions\n• Professional etiquette\n\nActivities:\n• Meet & greet with mentors/industry guests\n• Networking activities\n• Student introductions & discussions', NULL, '2', 2, '2026-05-18 16:20:15', '2026-05-18 16:20:15', NULL),
(81, 15, 'Communication & Professional Skills', 'Objective: Strengthen communication and presentation confidence\n\nDetails:\n• Verbal communication skills\n• Professional email etiquette\n• Public speaking & confidence building\n• Team communication in workplaces\n• Presentation techniques\n\nActivities:\n• Mock team meetings\n• Professional communication exercises\n• Presentation activities', NULL, '3', 3, '2026-05-18 16:20:15', '2026-05-18 16:20:15', NULL),
(82, 15, 'Resume Building & Portfolio Development', 'Objective: Help students create professional resumes and showcase their skills\n\nDetails:\n• Resume writing fundamentals\n• Highlighting technical projects\n• Building a professional portfolio\n• Writing project descriptions\n• Personal branding basics\n\nActivities:\n• Create professional resumes\n• Build/update student portfolios\n• Peer resume review sessions', NULL, '4-5', 4, '2026-05-18 16:20:16', '2026-05-18 16:20:16', NULL),
(83, 15, 'LinkedIn & Professional Online Presence', 'Objective: Prepare students to build professional online profiles and networking skills\n\nDetails:\n• Setting up LinkedIn profiles\n• Professional profile optimization\n• Networking basics\n• Job search platforms & opportunities\n• Online professionalism\n\nActivities:\n• Create/update LinkedIn accounts\n• Build professional profiles\n• Networking practice activities', NULL, '6', 5, '2026-05-18 16:20:16', '2026-05-18 16:20:16', NULL),
(84, 15, 'Programming Skills Refresher', 'Objective: Reinforce previously learned technical and problem-solving skills\n\nDetails:\n• Reviewing programming fundamentals\n• Problem-solving exercises\n• Debugging & troubleshooting review\n• Real-world coding scenarios\n• Project optimization techniques\n\nActivities:\n• Coding challenges\n• Pair-programming exercises\n• Debugging activities', NULL, '7-8', 6, '2026-05-18 16:20:17', '2026-05-18 16:20:17', NULL),
(85, 15, 'Mobile Development Fundamentals', 'Objective: Introduce mobile development concepts and application design\n\nDetails:\n• Introduction to mobile app development\n• Mobile UI/UX basics\n• Responsive application concepts\n• Mobile project workflows\n\nActivities:\n• Build simple mobile-friendly applications\n• Mobile design exercises', NULL, '9', 7, '2026-05-18 16:20:17', '2026-05-18 16:20:17', NULL),
(86, 15, 'Job Applications & Career Preparation', 'Objective: Teach students how to search and apply for opportunities professionally\n\nDetails:\n• How to search for jobs & internships\n• Understanding job descriptions\n• Writing professional applications\n• Internship & freelance opportunities\n\nActivities:\n• Apply to mock job postings\n• Review real-world job listings\n• Career preparation exercises', NULL, '10', 8, '2026-05-18 16:20:18', '2026-05-18 16:20:18', NULL),
(87, 15, 'Interview Preparation & Mock Interviews', 'Objective: Build confidence for technical and professional interviews\n\nDetails:\n• Interview etiquette\n• Technical interview basics\n• Behavioral interview questions\n• Confidence & communication during interviews\n\nActivities:\n• Mock interviews\n• Peer feedback sessions\n• Technical Q&A practice', NULL, '11-12', 9, '2026-05-18 16:20:18', '2026-05-18 16:20:18', NULL),
(88, 15, 'Professional Project Development', 'Objective: Strengthen teamwork and project presentation skills\n\nDetails:\n• Team collaboration workflows\n• Project planning & management\n• Presenting technical projects professionally\n• Client-focused communication\n\nActivities:\n• Team-based project activities\n• Professional project presentations', NULL, '13', 10, '2026-05-18 16:20:19', '2026-05-18 16:20:19', NULL),
(89, 15, 'Career Mentorship, Final Showcase & Reflection', 'Objective: Demonstrate professional growth and prepare students for future opportunities\n\nDetails:\n• Career mentoring discussions\n• Industry expectations\n• Reflection on growth & achievements\n• Future learning & career planning\n\nActivities:\n• Final presentations\n• Resume & portfolio showcase\n• Graduation & networking session', NULL, '14', 11, '2026-05-18 16:20:19', '2026-05-18 16:20:19', NULL),
(90, 14, 'AI Foundations & Future of Technology', 'Objective: Introduce students to artificial intelligence, machine learning, and modern AI careers\n\nDetails:\n• Introduction to DotAI\n• What is AI & Machine Learning?\n• AI in real-world industries\n• Future careers in AI & data science\n• Ethical AI and responsible technology\n\nActivities:\n• AI discussion workshop\n• Real-world AI exploration\n• Career pathway discussion', NULL, '1', 1, '2026-05-18 16:22:37', '2026-05-18 16:22:37', NULL),
(91, 14, 'Advanced Python for AI Development', 'Objective: Strengthen advanced Python programming skills for AI applications\n\nDetails:\n• Advanced Python concepts\n• Functions & modules\n• Object-oriented programming\n• File handling & automation\n• AI development best practices\n\nActivities:\n• Advanced Python coding\n• Automation exercises', NULL, '2-3', 2, '2026-05-18 16:22:39', '2026-05-18 16:22:39', NULL),
(92, 14, 'Python Libraries for AI & Data Science', 'Objective: Introduce industry-standard AI and data analysis libraries\n\nDetails:\n• NumPy fundamentals\n• Pandas for data analysis\n• Matplotlib visualization\n• Dataset handling\n• Data cleaning techniques\n\nActivities:\n• Dataset analysis projects\n• Data visualization tasks', NULL, '4', 3, '2026-05-18 16:22:39', '2026-05-18 16:22:39', NULL),
(93, 14, 'Large Language Models (LLMs) Fundamentals', 'Objective: Teach students how modern AI language models work\n\nDetails:\n• What are LLMs?\n• Prompt engineering basics\n• Generative AI concepts\n• AI applications\n• AI response handling\n\nActivities:\n• AI chat experiments\n• Prompt creation exercises', NULL, '5', 4, '2026-05-18 16:22:40', '2026-05-18 16:22:40', NULL),
(94, 14, 'Connecting Python with AI & LLM APIs', 'Objective: Teach students AI integration using Python APIs\n\nDetails:\n• AI API integration\n• Sending requests to models\n• Processing AI responses\n• Automation workflows\n• AI-powered tools\n\nActivities:\n• Build AI API applications\n• Create automation tools', NULL, '6-7', 5, '2026-05-18 16:22:40', '2026-05-18 16:22:40', NULL),
(95, 14, 'AI Project Development & Real-World Applications', 'Objective: Build practical AI-powered projects\n\nDetails:\n• AI project planning\n• Chatbot development\n• Recommendation systems\n• Problem-solving with AI\n• AI workflows\n\nActivities:\n• AI chatbot project\n• Team AI brainstorming', NULL, '8', 6, '2026-05-18 16:22:41', '2026-05-18 16:22:41', NULL),
(96, 14, 'Machine Learning Fundamentals', 'Objective: Introduce machine learning concepts and predictive systems\n\nDetails:\n• Supervised vs unsupervised learning\n• Training models\n• Prediction systems\n• Data evaluation basics\n\nActivities:\n• ML model building\n• Prediction exercises', NULL, '9', 7, '2026-05-18 16:22:41', '2026-05-18 16:22:41', NULL),
(97, 14, 'Algorithms & AI Optimization', 'Objective: Improve AI problem-solving and efficiency skills\n\nDetails:\n• AI algorithms basics\n• Data structures for AI\n• Optimization techniques\n• Performance improvement\n\nActivities:\n• Coding challenges\n• Algorithm optimization tasks', NULL, '10', 8, '2026-05-18 16:22:42', '2026-05-18 16:22:42', NULL),
(98, 14, 'AI Tools & Industrial Workflow', 'Objective: Teach industry AI tools and workflows\n\nDetails:\n• AI coding assistants\n• Productivity tools\n• Automation workflows\n• AI in industry applications\n\nActivities:\n• AI tool practice\n• Productivity challenges', NULL, '11', 9, '2026-05-18 16:22:42', '2026-05-18 16:22:42', NULL),
(99, 14, 'AI Ethics, Security & Responsible Development', 'Objective: Build responsible AI development mindset\n\nDetails:\n• Ethical AI principles\n• Bias in AI systems\n• Privacy & security\n• Responsible development\n\nActivities:\n• Case study discussions\n• Ethics workshops', NULL, '12', 10, '2026-05-18 16:22:43', '2026-05-18 16:22:43', NULL),
(100, 14, 'Capstone AI Project Development', 'Objective: Build complete AI-based real-world project\n\nDetails:\n• AI application development\n• Data integration\n• Automation workflows\n• Testing AI systems\n• Deployment basics\n\nActivities:\n• Team AI project\n• Portfolio development', NULL, '13', 11, '2026-05-18 16:22:44', '2026-05-18 16:22:44', NULL),
(101, 14, 'Final AI Showcase & Career Pathways', 'Objective: Present AI skills and prepare for career growth\n\nDetails:\n• AI project presentation\n• Career mentoring\n• Future AI pathways\n• Portfolio review\n\nActivities:\n• Final demo presentation\n• Career networking session', NULL, '14', 12, '2026-05-18 16:22:44', '2026-05-18 16:22:44', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `course_exemptions`
--

CREATE TABLE `course_exemptions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `is_exempted` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `course_exemptions`
--

INSERT INTO `course_exemptions` (`id`, `course_id`, `student_id`, `is_exempted`, `created_at`, `updated_at`) VALUES
(2, 15, 1, 1, '2026-05-19 20:56:11', '2026-05-19 20:56:11'),
(4, 11, 2, 1, '2026-05-19 21:32:12', '2026-05-19 21:32:12');

-- --------------------------------------------------------

--
-- Table structure for table `course_instructor`
--

CREATE TABLE `course_instructor` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `instructor_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `course_instructor`
--

INSERT INTO `course_instructor` (`id`, `course_id`, `instructor_id`, `created_at`, `updated_at`) VALUES
(1, 15, 1, '2026-04-08 00:34:12', '2026-04-08 00:34:12'),
(2, 14, 1, '2026-04-08 01:12:03', '2026-04-08 01:12:03'),
(3, 15, 2, '2026-04-17 04:37:47', '2026-04-17 04:37:47'),
(7, 19, 1, '2026-05-18 16:30:14', '2026-05-18 16:30:14'),
(8, 10, 1, '2026-05-18 18:39:38', '2026-05-18 18:39:38');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `start_time` datetime NOT NULL,
  `end_time` datetime DEFAULT NULL,
  `date` date NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive','cancelled') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `name`, `description`, `location`, `start_time`, `end_time`, `date`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'orientation', 'course brief', 'main hall room 300', '2026-05-15 21:00:00', '2026-05-15 22:00:00', '2026-05-15', 'event_1778752195.png', 'active', '2026-05-13 20:03:18', '2026-05-14 16:49:55');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `question` varchar(255) NOT NULL,
  `answer` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `faqs`
--

INSERT INTO `faqs` (`id`, `question`, `answer`, `created_at`, `updated_at`) VALUES
(1, 'What is dotbitz?', 'dotbitz is an online learning institute that teaches programming and career-ready skills to students aged 9 and above. Our programs combine technical education with essential professional skills such as communication, teamwork, and career guidance.', '2026-04-03 22:03:23', '2026-04-03 22:03:23'),
(2, 'What age group are your programs designed for?', 'Our programs are designed for students starting from age 9. Courses are divided into age-appropriate and skill-based levels to ensure students learn at a pace that suits their development and experience.', '2026-04-03 22:03:23', '2026-04-03 22:03:23'),
(3, 'Does my child need prior coding experience?', 'No prior coding experience is required. Beginner-level courses are designed for students with no background in programming. More advanced students are placed into suitable levels based on their skills and age.', '2026-04-03 22:03:23', '2026-04-03 22:03:23'),
(4, 'How are classes conducted?', 'All classes are conducted online through live, interactive sessions. Students learn through guided lessons, hands-on practice, projects, and collaboration with instructors and peers.', '2026-04-03 22:03:23', '2026-04-03 22:03:23'),
(5, 'What programming languages or skills will my child learn?', 'The skills taught depend on the student’s age and level. Younger students start with foundational coding concepts and logical thinking, while older students progress to text-based programming, real-world projects, and software development practices.', '2026-04-03 22:03:23', '2026-04-03 22:03:23'),
(6, 'How is dotbitz different from other coding classes?', 'dotbitz goes beyond teaching coding alone. We focus on long-term development by integrating career guidance, teamwork, communication skills, resume building, mock interviews, and real-world practices into the learning journey.', '2026-04-03 22:03:23', '2026-04-03 22:03:23'),
(7, 'How does dotbitz help with my child’s future career?', 'Our programs are designed to help students explore career paths in technology early, build relevant skills over time, and gain confidence in professional environments.', '2026-04-03 22:03:23', '2026-04-03 22:03:23'),
(8, 'Will my child receive individual attention?', 'Yes. We maintain structured class sizes and provide continuous feedback. Optional one-on-one mentorship and personalized guidance are also available.', '2026-04-03 22:03:23', '2026-04-03 22:03:23'),
(9, 'How do you ensure the content is age-appropriate?', 'Courses are carefully designed based on age groups and learning levels. Teaching methods, project complexity, and expectations are adjusted to ensure students learn comfortably and confidently.', '2026-04-03 22:03:23', '2026-04-03 22:03:23'),
(10, 'How can parents track their child’s progress?', 'Parents receive regular updates on their child’s progress, skill development, and learning milestones.', '2026-04-03 22:03:23', '2026-04-03 22:03:23'),
(11, 'What skills will my child gain besides coding?', 'Students develop problem-solving, critical thinking, communication, teamwork, confidence, and professional etiquette.', '2026-04-03 22:03:23', '2026-04-03 22:03:23'),
(12, 'Is dotbitz suitable for beginners as well as advanced students?', 'Yes. dotbitz offers multiple levels, from beginner to advanced, ensuring that every student learns at the right pace.', '2026-04-03 22:03:23', '2026-04-03 22:03:23'),
(13, 'Are there trial or demo classes available?', 'Yes. We offer free demo or trial classes so parents and students can experience our teaching approach before enrolling.', '2026-04-03 22:03:23', '2026-04-03 22:03:23'),
(14, 'What equipment does my child need?', 'Students need a computer or laptop with a stable internet connection. Specific software requirements will be shared before classes begin.', '2026-04-03 22:03:23', '2026-04-03 22:03:23'),
(15, 'How do I enroll my child?', 'You can enroll by contacting us through our website, booking a free demo class, or speaking with our team.', '2026-04-03 22:03:23', '2026-04-03 22:03:23');

-- --------------------------------------------------------

--
-- Table structure for table `guardians`
--

CREATE TABLE `guardians` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `user_name` varchar(100) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `gender` enum('male','female','other') DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `zipcode` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `student_id` bigint(20) UNSIGNED DEFAULT NULL,
  `relationship` enum('parent','legal_guardian','sibling','other') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `guardians`
--

INSERT INTO `guardians` (`id`, `first_name`, `last_name`, `user_name`, `email`, `phone`, `gender`, `address`, `state`, `city`, `zipcode`, `password`, `status`, `created_at`, `updated_at`, `student_id`, `relationship`) VALUES
(1, 'sardar', 'zaidi', NULL, 'zaidisardar2@gmail.com', '03323220172', NULL, NULL, NULL, NULL, NULL, '$2y$12$fazRfqFi9yQ5dZ7my4WdtubU/0h/Ulsio4hjZ/wtkI2dwLGMek/Qy', NULL, '2026-04-08 00:42:20', '2026-04-08 00:42:20', 4, 'parent'),
(4, 'Muhammad', 'Ahmed', NULL, 'guardian@dotbitz.com', '03001234567', 'male', 'Karachi', 'Sindh', 'Karachi', '74000', '$2y$12$ZeFzv2aF5erlRM1UWEF5reHW8rDRyf/lUylX1.nm4bkuncKyEd6Le', NULL, '2026-04-20 17:57:20', '2026-07-07 01:14:52', 2, 'parent'),
(9, 'midha', 'ahsan', NULL, 'midha@gmail.com', '+929876543223', NULL, NULL, NULL, NULL, NULL, '$2y$12$2vzpVp.SRAde7cn3IF5TFuuOF2jAjJOAFRVNRYGBCVZh50T2XYMVG', NULL, '2026-05-06 16:45:17', '2026-05-06 16:45:17', 6, 'sibling'),
(10, 'Humaira', 'Faheem', NULL, 'myfimi@gmail.com', '6146803595', NULL, NULL, NULL, NULL, NULL, '$2y$12$fY7oXYWj/xERigN6HivW8e1KiYckIKWZekKqy55q59EP/j96jSYEW', NULL, '2026-06-20 22:40:41', '2026-06-20 22:40:41', 7, 'parent'),
(11, 'Test', 'Test', NULL, 'midhaahsan896@gmail.com', '0300256661', NULL, NULL, NULL, NULL, NULL, '$2y$12$azlF3Jz7hRju9hDoGi004O8u3.YDrDIUh/F6LDfmanAyJWTmXxhQa', NULL, '2026-06-22 13:36:16', '2026-06-23 13:37:44', 8, 'parent'),
(12, 'Anab', 'Mohamud', NULL, 'anabsahro@yahoo.com', '6143771606', NULL, NULL, NULL, NULL, NULL, '$2y$12$WpMlV41Wrh5O58dPc.XqHONQbI/HJCAfH6QQ0ParZQpp1IleUHglS', NULL, '2026-07-07 05:32:57', '2026-07-07 05:32:57', 9, 'parent'),
(13, 'Faheem', 'Ahmed', NULL, 'humifimi@gmail.com', '6146801470', NULL, NULL, NULL, NULL, NULL, '$2y$12$01oLMyXxQ7K8t3zIAxhq6uv7q2Wk584aXLKDfvvUexsao1U8s2lRa', NULL, '2026-07-07 10:44:39', '2026-07-07 10:44:39', 10, 'parent'),
(19, 'SYED', 'MUJEEB ULLAH', NULL, 'syedmuneebullah2@gmail.com', '03170122167', NULL, NULL, NULL, NULL, NULL, '$2y$12$tkHGTi53qSLc09qH9hxC/eA0C2PQ/Sn6r7DHKqfA5FKhuYyKgVrRa', NULL, '2026-07-08 23:10:22', '2026-07-08 23:10:22', NULL, 'parent'),
(20, 'SYED', 'MUNEEB ULLAH', NULL, 'syedmuneebullah01@gmail.com', '03170122167', NULL, NULL, NULL, NULL, NULL, '$2y$12$OqybUovXexlsyke3An59p.6ENs37iJel2S2rpFEUvRPTIyrU2M7gW', NULL, '2026-07-09 02:09:25', '2026-07-09 02:09:25', NULL, 'parent'),
(21, 'ali', 'khan', NULL, 'myfimi84@gmail.com', '6143325566', NULL, NULL, NULL, NULL, NULL, '$2y$12$lQkecwDVwXmWxbyI5la80.oFjds8qRmDHEQbWnFa6p8PL/xHvTfV2', NULL, '2026-07-13 03:11:30', '2026-07-13 03:11:30', NULL, 'parent');

-- --------------------------------------------------------

--
-- Table structure for table `guardian_password_resets`
--

CREATE TABLE `guardian_password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `guardian_password_resets`
--

INSERT INTO `guardian_password_resets` (`email`, `token`, `created_at`) VALUES
('midhaahsan896@gmail.com', '$2y$12$QQNbYyFO0sZdYokwOMX5aOuZ8OuFCO1tQRxxZHoDmyVT/1Ow4I8Ki', '2026-06-23 14:14:52'),
('humifimi@gmail.com', '$2y$12$atAhN.FHzhaylg0iEZrcvOxuT7BJ7qM44h7wfaxexZU6637wluLSa', '2026-07-07 10:53:05');

-- --------------------------------------------------------

--
-- Table structure for table `instructors`
--

CREATE TABLE `instructors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `instructor_uid` varchar(50) DEFAULT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `user_name` varchar(100) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `gender` enum('male','female','other') DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `zipcode` varchar(255) DEFAULT NULL,
  `work_experience` varchar(50) DEFAULT NULL,
  `salary` varchar(50) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `instructors`
--

INSERT INTO `instructors` (`id`, `instructor_uid`, `first_name`, `last_name`, `user_name`, `email`, `phone`, `gender`, `address`, `state`, `city`, `zipcode`, `work_experience`, `salary`, `password`, `status`, `created_at`, `updated_at`) VALUES
(1, NULL, 'Muneeb', 'Ullah', NULL, 'instructor@dotbitz.com', '03170122167', 'male', '10-C Rafah- e-Aam Society Malir Halt', 'Sindh', 'Karachi', '75210', '6', NULL, '$2y$12$dmwKsJH.nOCReKjya/HpGOAdZm9gzwL0Rja0myI7Xq386sGrX9.Ja', 'active', '2026-04-03 21:55:01', '2026-04-30 21:45:37'),
(2, 'DB-69e1536831382', 'Fauzia', 'Adnan', NULL, 'admin@dotbitz.com', '03477332466', NULL, '214, B.n.chambers, R.c.dutt Road,vadodara-07, Opp. Welcome Group, R.c.dutt Road,vadodara-07', 'FL', 'Karachi', '76700', 'ad', 'dsadsaa', '$2y$12$z3kXWPdzbY.Du0nDdluyVefO8lpmyElP688nqMoXOBcKcx5jdFmCm', 'active', '2026-04-17 04:23:52', '2026-06-23 13:46:31');

-- --------------------------------------------------------

--
-- Table structure for table `instructor_details`
--

CREATE TABLE `instructor_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `instructor_id` bigint(20) UNSIGNED NOT NULL,
  `institution` varchar(255) NOT NULL,
  `degree` varchar(255) NOT NULL,
  `field_of_study` varchar(255) DEFAULT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `is_current` tinyint(1) NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `instructor_details`
--

INSERT INTO `instructor_details` (`id`, `instructor_id`, `institution`, `degree`, `field_of_study`, `start_date`, `end_date`, `is_current`, `description`, `created_at`, `updated_at`) VALUES
(1, 2, 'dasd', 'asds', 'dasd', '2026-03-29', '2026-04-14', 0, NULL, '2026-04-17 04:23:52', '2026-04-17 04:23:52'),
(2, 1, 'Lincoln University Malaysia', 'BSIT (hons)', 'Information Technology', '2026-04-24', '2026-04-30', 0, NULL, '2026-04-24 03:59:56', '2026-04-24 03:59:56');

-- --------------------------------------------------------

--
-- Table structure for table `instructor_password_resets`
--

CREATE TABLE `instructor_password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mcqs`
--

CREATE TABLE `mcqs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `question` varchar(255) NOT NULL,
  `answer` text NOT NULL,
  `options` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`options`)),
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `marks` varchar(11) NOT NULL DEFAULT '1',
  `issingle` tinyint(1) NOT NULL DEFAULT 1,
  `is_single` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `mcqs`
--

INSERT INTO `mcqs` (`id`, `question`, `answer`, `options`, `course_id`, `status`, `marks`, `issingle`, `is_single`, `created_at`, `updated_at`) VALUES
(6, 'what did you learn?', 'skill', '[\"tech\",\"skill\"]', 15, 'active', '1', 1, 1, '2026-04-08 01:01:07', '2026-04-08 01:01:07'),
(7, 'which one is correct?', 'cap', '[\"cpp\",\"cap\"]', 15, 'active', '1', 1, 1, '2026-04-09 00:31:01', '2026-04-09 00:31:01'),
(8, 'what did you learn?', 'skill', '[\"tech\",\"skill\"]', 15, 'active', '1', 1, 1, '2026-04-09 00:31:06', '2026-04-09 00:31:06'),
(9, 'what is the objecttive?', 'learn', '[\"fun\",\"learn\"]', 15, 'active', '1', 1, 1, '2026-04-09 00:31:11', '2026-04-09 00:31:11'),
(10, 'main purpose?', 'experience', '[\"experience\",\"skills\"]', 15, 'active', '1', 1, 1, '2026-04-09 00:31:15', '2026-04-09 00:31:15'),
(11, 'Dolorem vel esse eve', 'abc', '[\"abc\",\"xyz\"]', 15, 'active', '5.5', 1, 1, '2026-04-09 16:31:10', '2026-04-09 16:38:14'),
(12, 'what is the correct one?', 'abc', '[\"abc\",\"xyz\"]', 15, 'active', '1', 1, 1, '2026-04-09 21:33:56', '2026-04-09 21:33:56'),
(13, 'what did you learn?', 'skills', '[\"fun\",\"skills\"]', 15, 'active', '1', 1, 1, '2026-04-10 04:07:49', '2026-04-10 04:07:49'),
(15, 'which one is correct', 'xyz', '[\"abc\",\"xyz\"]', 15, 'active', '4', 1, 1, '2026-04-22 23:33:25', '2026-04-22 23:33:25'),
(18, 'a b dh dhjk kadjh', 'test', '[\"test\",\"testestest\"]', 13, 'inactive', '1', 1, 1, '2026-06-23 18:58:15', '2026-06-23 18:58:15'),
(20, 'test test test test', 'test', '[\"test\",\"test2\"]', 14, 'active', '1', 1, 1, '2026-06-23 21:07:18', '2026-06-23 21:07:18');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_01_15_103348_create_guardians_table', 1),
(5, '2026_01_15_103718_create_students_table', 1),
(6, '2026_01_15_104048_create_student_details_table', 1),
(7, '2026_01_15_104323_create_instructors_table', 1),
(8, '2026_01_15_110828_create_instructor_details_table', 1),
(9, '2026_01_15_111236_create_courses_table', 1),
(10, '2026_01_15_111912_create_course_curricula_table', 1),
(11, '2026_01_15_112142_create_coupons_table', 1),
(12, '2026_01_15_112432_create_courses_by_students_table', 1),
(13, '2026_01_15_112646_create_orders_table', 1),
(14, '2026_01_15_113028_create_order_details_table', 1),
(15, '2026_01_15_113133_create_faqs_table', 1),
(16, '2026_01_16_125225_create_appointments_table', 1),
(17, '2026_01_19_191556_create_personal_access_tokens_table', 1),
(18, '2026_01_27_145051_create_add_age_limit_column_to_courses_table', 1),
(19, '2026_01_27_171257_create_contacts_table', 1),
(20, '2026_02_02_104637_create_policies_table', 1),
(21, '2026_02_02_141531_add_benefits_to_courses_table', 1),
(22, '2026_02_02_141635_add_benefits_to_courses_table', 1),
(23, '2026_02_02_153428_create_assessment_queries_table', 1),
(24, '2026_02_02_155649_add_short_description_to_courses_table', 1),
(25, '2026_02_03_060510_create_assessment_queries_table', 1),
(26, '2026_02_03_062330_add_columns_to_courses_table', 2),
(27, '2026_02_03_114851_add_documents_to_course_curricula_table', 2),
(28, '2026_02_03_163631_add_column_to_guardians_table', 2),
(29, '2026_02_04_111015_create_policies_table', 2),
(30, '2026_02_05_155017_create_assignments_table', 2),
(31, '2026_02_06_115127_add_columns_to_assignments_table', 3),
(32, '2026_02_06_115717_create_mcqs_table', 4),
(33, '2026_02_06_120822_add_uploaded_at_to_assignments_table', 5),
(34, '2026_02_10_175419_create_assessments_table', 5),
(35, '2026_02_11_090026_add_fields_to_assignments_table', 5),
(36, '2026_02_17_999999_add_active_status_to_users', 5),
(37, '2026_02_17_999999_add_avatar_to_users', 5),
(38, '2026_02_17_999999_add_dark_mode_to_users', 5),
(39, '2026_02_17_999999_add_messenger_color_to_users', 5),
(40, '2026_02_17_999999_create_chatify_favorites_table', 5),
(41, '2026_02_17_999999_create_chatify_messages_table', 5),
(42, '2026_02_19_105928_fix_guardian_id_nullable_in_orders_table', 5),
(43, '2026_02_26_155942_create_class_schedules_table', 6),
(44, '2026_03_03_145027_create_batches_table', 6),
(45, '2026_03_05_112241_create_announcements_table', 6),
(46, '2026_03_09_121053_add_course_id_and_batch_id_to_announcements_table', 6),
(47, '2026_03_30_100526_create_assessment_questions_table', 6),
(48, '2026_03_30_103329_update_assessments_table', 6),
(49, '2026_03_30_103411_update_assessment_questions_table', 6),
(50, '2026_03_30_111441_create_assign_assessments_table', 6),
(51, '2026_04_01_110047_add_status_to_assign_assessments_table', 6),
(52, '2026_04_02_155553_create_assessment_attempts_table', 7),
(53, '2026_04_02_155614_create_assessment_attempt_answers_table', 7),
(54, '2026_04_03_140647_add_batch_id_to_class_schedules_table', 8),
(55, '2026_04_03_172104_add_announced_by_to_announcements_table', 9),
(56, '2026_04_03_172845_add_missing_fields_to_announcements_table', 10),
(57, '2026_03_10_123231_add_target_fields_to_announcements_table', 11),
(58, '2026_03_16_155721_add_batch_id_to_courses_by_students_table', 11),
(59, '2026_03_26_202716_create_quizzes_table', 11),
(60, '2026_03_27_142029_create_quiz_mcqs_table', 12),
(61, '2026_03_30_154403_create_course_instructor_table', 12),
(62, '2026_04_01_164204_create_quiz_attempts_table', 12),
(63, '2026_04_01_164228_create_quiz_attempt_answers_table', 13),
(64, '2026_04_07_190527_add_status_to_quiz_attempt_answers_table', 14),
(65, '2026_04_08_153407_add_is_checked_to_quiz_attempts_table', 15),
(66, '2026_04_08_164540_add_marks_to_mcqs_table', 16),
(67, '2026_04_08_152703_add_marks_to_assessment_questions_table', 17),
(68, '2026_04_08_154444_add_total_marks_to_assessments_table', 18),
(69, '2026_04_11_172423_create_assignment_attempts_table', 19),
(70, '2026_04_11_172551_add_batch_id_to_assignments_table', 20),
(71, '2026_04_13_152408_add_is_overdue_to_quiz_attempts_table', 21),
(72, '2026_04_14_155448_add_start_date_to_quizzes_table', 22),
(73, '2026_04_14_160445_add_is_late_to_assignment_attempts_if_missing', 23),
(74, '2026_04_14_212247_add_expired_status_to_quiz_attempts', 24),
(75, '2026_04_15_214624_add_due_date_to_assign_assessments_table', 25),
(76, '2026_04_27_124730_add_guardian_id_to_students_table', 26),
(77, '2026_04_28_104836_add_google_calendar_fields_to_class_schedules_table', 27),
(78, '2026_04_28_130939_create_permission_tables', 28),
(79, '2026_04_29_103055_create_settings_table', 29),
(80, '2026_04_29_103059_create_seo_settings_table', 29),
(81, '2026_05_05_111639_add_seo_fields_to_courses_table', 30),
(82, '2026_05_05_114134_add_focus_keywords_to_seo_settings_table', 31),
(83, '2026_05_07_124230_create_programatic_seos_table', 32),
(84, '2026_05_12_181048_add_is_reattempt_to_quiz_attempts_table', 33),
(85, '2026_05_13_122531_create_events_table', 33),
(86, '2026_05_14_105201_create_support_tickets_table', 34),
(87, '2026_05_14_153717_create_ticket_replies_table', 35),
(88, '2026_05_14_153751_add_responded_status_to_support_tickets', 35),
(90, '2026_05_15_114948_add_course_hours_and_total_classes_to_course_curricula_table', 37),
(91, '2026_05_15_132012_add_calculator_fields_to_courses_table', 38),
(92, '2026_05_19_133707_create_course_exemptions_table', 39),
(93, '2026_04_29_183148_create_settings_table', 40),
(94, '2026_04_29_183200_create_seo_settings_table', 41),
(96, '2026_05_15_111152_create_reviews_table', 42),
(97, '2026_07_08_131511_create_students_by_guardians_table', 43);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 2),
(2, 'App\\Models\\User', 5),
(2, 'App\\Models\\User', 6),
(2, 'App\\Models\\User', 7),
(3, 'App\\Models\\User', 3),
(4, 'App\\Models\\User', 4);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_number` varchar(100) NOT NULL,
  `guardian_id` bigint(20) UNSIGNED DEFAULT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `sub_amount` decimal(10,2) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `status` varchar(255) NOT NULL,
  `ordered_at` datetime DEFAULT NULL,
  `is_financeed` tinyint(1) NOT NULL DEFAULT 0,
  `finance_id` varchar(100) DEFAULT NULL,
  `finance_provider` varchar(100) DEFAULT NULL,
  `discount` decimal(10,2) DEFAULT NULL,
  `coupon_code` varchar(50) DEFAULT NULL,
  `payment_method` varchar(50) NOT NULL,
  `payment_intent_id` varchar(255) DEFAULT NULL,
  `payment_status` varchar(20) DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `order_number`, `guardian_id`, `student_id`, `sub_amount`, `total_amount`, `status`, `ordered_at`, `is_financeed`, `finance_id`, `finance_provider`, `discount`, `coupon_code`, `payment_method`, `payment_intent_id`, `payment_status`, `note`, `paid_at`, `created_at`, `updated_at`) VALUES
(1, 'ORD-20260407-3SFIEO', NULL, 2, 300.00, 300.00, 'pending', '2026-04-07 11:34:11', 0, NULL, NULL, 0.00, NULL, 'cash', NULL, NULL, NULL, NULL, '2026-04-07 18:34:11', '2026-04-07 18:34:11'),
(5, 'ORD-20260407-Y0QTZU', NULL, 2, 300.00, 300.00, 'pending', '2026-04-07 18:07:09', 0, NULL, NULL, 0.00, NULL, 'cash', NULL, 'pending', NULL, NULL, '2026-04-08 01:07:09', '2026-04-08 01:07:09'),
(8, 'ORD-20260424-GPSYI4', 4, 2, 300.00, 300.00, 'pending', '2026-04-24 22:49:29', 0, NULL, NULL, 0.00, NULL, 'credit_card', NULL, 'pending', NULL, NULL, '2026-04-25 05:49:29', '2026-04-25 05:49:29'),
(9, 'ORD-20260424-K15QEA', 4, 2, 300.00, 300.00, 'pending', '2026-04-24 22:59:52', 0, NULL, NULL, 0.00, NULL, 'credit_card', NULL, 'pending', NULL, NULL, '2026-04-25 05:59:52', '2026-04-25 05:59:52'),
(10, 'ORD-20260424-G9RQYQ', 4, 2, 300.00, 300.00, 'pending', '2026-04-24 23:14:21', 0, NULL, NULL, 0.00, NULL, 'credit_card', NULL, 'pending', NULL, NULL, '2026-04-25 06:14:21', '2026-04-25 06:14:21'),
(11, 'ORD-20260424-YL1MIE', NULL, 4, 300.00, 300.00, 'pending', '2026-04-24 23:16:01', 0, NULL, NULL, 0.00, NULL, 'credit_card', NULL, 'pending', NULL, NULL, '2026-04-25 06:16:01', '2026-04-25 06:16:01'),
(13, 'ORD-20260424-8EYZAZ', 4, 2, 300.00, 300.00, 'pending', '2026-04-24 23:26:55', 0, NULL, NULL, 0.00, NULL, 'credit_card', NULL, 'pending', NULL, NULL, '2026-04-25 06:26:55', '2026-04-25 06:26:55'),
(14, 'ORD-20260424-4G61UA', 4, 2, 300.00, 300.00, 'pending', '2026-04-24 23:34:38', 0, NULL, NULL, 0.00, NULL, 'stripe', NULL, 'pending', NULL, NULL, '2026-04-25 06:34:38', '2026-04-25 06:34:38'),
(16, 'ORD-20260503-UL6BIN', 4, 2, 899.99, 799.99, 'pending', '2026-05-03 09:34:44', 0, NULL, NULL, 100.00, 'honor100', 'stripe', NULL, 'pending', NULL, NULL, '2026-05-03 16:34:44', '2026-05-03 16:34:44'),
(17, 'ORD-20260503-KQ9EEQ', 4, 2, 749.99, 749.99, 'pending', '2026-05-03 10:06:11', 0, NULL, NULL, 0.00, NULL, 'stripe', NULL, 'pending', NULL, NULL, '2026-05-03 17:06:11', '2026-05-03 17:06:11'),
(18, 'ORD-20260503-G6LRPV', 4, 2, 250.00, 250.00, 'pending', '2026-05-03 10:27:41', 0, NULL, NULL, 0.00, NULL, 'stripe', NULL, 'pending', NULL, NULL, '2026-05-03 17:27:41', '2026-05-03 17:27:41'),
(19, 'ORD-20260503-YL0S9D', 4, 2, 250.00, 250.00, 'paid', '2026-05-03 10:28:14', 0, NULL, NULL, 0.00, NULL, 'stripe', NULL, 'succeeded', NULL, '2026-05-03 17:30:42', '2026-05-03 17:28:14', '2026-05-03 17:30:42'),
(21, 'ORD-20260708-WLPJ1G', 19, 17, 749.99, 749.99, 'pending', '2026-07-08 17:16:56', 0, NULL, NULL, 0.00, NULL, 'stripe', NULL, 'pending', NULL, NULL, '2026-07-09 00:16:56', '2026-07-09 00:16:56'),
(22, 'ORD-20260708-CQHPH6', 19, 17, 749.99, 749.99, 'pending', '2026-07-08 19:10:54', 0, NULL, NULL, 0.00, NULL, 'stripe', NULL, 'pending', NULL, NULL, '2026-07-09 02:10:54', '2026-07-09 02:10:54'),
(23, 'ORD-20260709-1TJGLS', 19, 17, 749.99, 749.99, 'pending', '2026-07-09 15:01:27', 0, NULL, NULL, 0.00, NULL, 'stripe', NULL, 'pending', NULL, NULL, '2026-07-09 22:01:27', '2026-07-09 22:01:27'),
(24, 'ORD-20260709-0IZUIM', 19, 17, 749.99, 749.99, 'pending', '2026-07-09 15:02:23', 0, NULL, NULL, 0.00, NULL, 'stripe', NULL, 'pending', NULL, NULL, '2026-07-09 22:02:23', '2026-07-09 22:02:23'),
(25, 'ORD-20260709-FAXDL7', 19, 17, 749.99, 749.99, 'paid', '2026-07-09 15:12:00', 0, NULL, NULL, 0.00, NULL, 'stripe', 'pi_3TrJf8RzKUGRV6Pl0AAqWCE1', 'succeeded', NULL, '2026-07-09 22:35:19', '2026-07-09 22:12:00', '2026-07-09 22:35:19'),
(26, 'ORD-20260709-TU0VQL', 19, 17, 749.99, 749.99, 'paid', '2026-07-09 16:27:55', 0, NULL, NULL, 0.00, NULL, 'stripe', 'pi_3TrKoORzKUGRV6Pl0xCCKs34', 'succeeded', NULL, '2026-07-09 23:29:22', '2026-07-09 23:27:55', '2026-07-09 23:29:22'),
(27, 'ORD-20260712-DDM8KO', 21, 21, 749.99, 749.99, 'pending', '2026-07-12 20:48:06', 0, NULL, NULL, 0.00, NULL, 'stripe', NULL, 'pending', NULL, NULL, '2026-07-13 03:48:06', '2026-07-13 03:48:06');

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `price` decimal(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_details`
--

INSERT INTO `order_details` (`id`, `order_id`, `course_id`, `student_id`, `price`, `created_at`, `updated_at`) VALUES
(1, 1, 15, 2, 300.00, '2026-04-07 18:34:12', '2026-04-07 18:34:12'),
(5, 5, 15, 2, 300.00, '2026-04-08 01:07:09', '2026-04-08 01:07:09'),
(8, 8, 10, 2, 300.00, '2026-04-25 05:49:30', '2026-04-25 05:49:30'),
(9, 9, 10, 2, 300.00, '2026-04-25 05:59:52', '2026-04-25 05:59:52'),
(10, 10, 10, 2, 300.00, '2026-04-25 06:14:22', '2026-04-25 06:14:22'),
(11, 11, 10, 4, 300.00, '2026-04-25 06:16:01', '2026-04-25 06:16:01'),
(13, 13, 10, 2, 300.00, '2026-04-25 06:26:55', '2026-04-25 06:26:55'),
(14, 14, 10, 2, 300.00, '2026-04-25 06:34:39', '2026-04-25 06:34:39'),
(16, 16, 10, 2, 799.99, '2026-05-03 16:34:44', '2026-05-03 16:34:44'),
(17, 17, 10, 2, 749.99, '2026-05-03 17:06:11', '2026-05-03 17:06:11'),
(18, 18, 10, 2, 250.00, '2026-05-03 17:27:41', '2026-05-03 17:27:41'),
(19, 19, 10, 2, 250.00, '2026-05-03 17:28:14', '2026-05-03 17:28:14'),
(21, 21, 10, 17, 749.99, '2026-07-09 00:16:57', '2026-07-09 00:16:57'),
(22, 22, 10, 17, 749.99, '2026-07-09 02:10:54', '2026-07-09 02:10:54'),
(23, 23, 10, 17, 749.99, '2026-07-09 22:01:27', '2026-07-09 22:01:27'),
(24, 24, 10, 17, 749.99, '2026-07-09 22:02:23', '2026-07-09 22:02:23'),
(25, 25, 10, 17, 749.99, '2026-07-09 22:12:00', '2026-07-09 22:12:00'),
(26, 26, 10, 17, 749.99, '2026-07-09 23:27:55', '2026-07-09 23:27:55'),
(27, 27, 10, 21, 749.99, '2026-07-13 03:48:06', '2026-07-13 03:48:06');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'view_students', 'web', '2026-04-28 21:35:38', '2026-04-28 21:35:38'),
(2, 'create_students', 'web', '2026-04-28 21:35:40', '2026-04-28 21:35:40'),
(3, 'edit_students', 'web', '2026-04-28 21:35:41', '2026-04-28 21:35:41'),
(4, 'delete_students', 'web', '2026-04-28 21:35:43', '2026-04-28 21:35:43'),
(5, 'view_instructors', 'web', '2026-04-28 21:35:45', '2026-04-28 21:35:45'),
(6, 'create_instructors', 'web', '2026-04-28 21:35:47', '2026-04-28 21:35:47'),
(7, 'edit_instructors', 'web', '2026-04-28 21:35:49', '2026-04-28 21:35:49'),
(8, 'delete_instructors', 'web', '2026-04-28 21:35:51', '2026-04-28 21:35:51'),
(9, 'view_guardians', 'web', '2026-04-28 21:35:52', '2026-04-28 21:35:52'),
(10, 'create_guardians', 'web', '2026-04-28 21:35:54', '2026-04-28 21:35:54'),
(11, 'edit_guardians', 'web', '2026-04-28 21:35:56', '2026-04-28 21:35:56'),
(12, 'delete_guardians', 'web', '2026-04-28 21:35:58', '2026-04-28 21:35:58'),
(13, 'view_courses', 'web', '2026-04-28 21:35:59', '2026-04-28 21:35:59'),
(14, 'create_courses', 'web', '2026-04-28 21:36:01', '2026-04-28 21:36:01'),
(15, 'edit_courses', 'web', '2026-04-28 21:36:03', '2026-04-28 21:36:03'),
(16, 'delete_courses', 'web', '2026-04-28 21:36:05', '2026-04-28 21:36:05'),
(17, 'view_batches', 'web', '2026-04-28 21:36:06', '2026-04-28 21:36:06'),
(18, 'create_batches', 'web', '2026-04-28 21:36:08', '2026-04-28 21:36:08'),
(19, 'edit_batches', 'web', '2026-04-28 21:36:10', '2026-04-28 21:36:10'),
(20, 'delete_batches', 'web', '2026-04-28 21:36:12', '2026-04-28 21:36:12'),
(21, 'view_assignments', 'web', '2026-04-28 21:36:14', '2026-04-28 21:36:14'),
(22, 'create_assignments', 'web', '2026-04-28 21:36:16', '2026-04-28 21:36:16'),
(23, 'edit_assignments', 'web', '2026-04-28 21:36:18', '2026-04-28 21:36:18'),
(24, 'delete_assignments', 'web', '2026-04-28 21:36:19', '2026-04-28 21:36:19'),
(25, 'view_assessments', 'web', '2026-04-28 21:36:21', '2026-04-28 21:36:21'),
(26, 'create_assessments', 'web', '2026-04-28 21:36:23', '2026-04-28 21:36:23'),
(27, 'edit_assessments', 'web', '2026-04-28 21:36:25', '2026-04-28 21:36:25'),
(28, 'delete_assessments', 'web', '2026-04-28 21:36:27', '2026-04-28 21:36:27'),
(29, 'view_quizzes', 'web', '2026-04-28 21:36:29', '2026-04-28 21:36:29'),
(30, 'create_quizzes', 'web', '2026-04-28 21:36:30', '2026-04-28 21:36:30'),
(31, 'edit_quizzes', 'web', '2026-04-28 21:36:32', '2026-04-28 21:36:32'),
(32, 'delete_quizzes', 'web', '2026-04-28 21:36:34', '2026-04-28 21:36:34'),
(33, 'view_mcqs', 'web', '2026-04-28 21:36:36', '2026-04-28 21:36:36'),
(34, 'create_mcqs', 'web', '2026-04-28 21:36:38', '2026-04-28 21:36:38'),
(35, 'edit_mcqs', 'web', '2026-04-28 21:36:40', '2026-04-28 21:36:40'),
(36, 'delete_mcqs', 'web', '2026-04-28 21:36:42', '2026-04-28 21:36:42'),
(37, 'view_announcements', 'web', '2026-04-28 21:36:44', '2026-04-28 21:36:44'),
(38, 'create_announcements', 'web', '2026-04-28 21:36:45', '2026-04-28 21:36:45'),
(39, 'edit_announcements', 'web', '2026-04-28 21:36:47', '2026-04-28 21:36:47'),
(40, 'delete_announcements', 'web', '2026-04-28 21:36:49', '2026-04-28 21:36:49'),
(41, 'view_faqs', 'web', '2026-04-28 21:36:51', '2026-04-28 21:36:51'),
(42, 'create_faqs', 'web', '2026-04-28 21:36:53', '2026-04-28 21:36:53'),
(43, 'edit_faqs', 'web', '2026-04-28 21:36:55', '2026-04-28 21:36:55'),
(44, 'delete_faqs', 'web', '2026-04-28 21:36:56', '2026-04-28 21:36:56'),
(45, 'view_policies', 'web', '2026-04-28 21:36:58', '2026-04-28 21:36:58'),
(46, 'create_policies', 'web', '2026-04-28 21:37:01', '2026-04-28 21:37:01'),
(47, 'edit_policies', 'web', '2026-04-28 21:37:03', '2026-04-28 21:37:03'),
(48, 'delete_policies', 'web', '2026-04-28 21:37:05', '2026-04-28 21:37:05'),
(49, 'view_contacts', 'web', '2026-04-28 21:37:07', '2026-04-28 21:37:07'),
(50, 'create_contacts', 'web', '2026-04-28 21:37:08', '2026-04-28 21:37:08'),
(51, 'edit_contacts', 'web', '2026-04-28 21:37:10', '2026-04-28 21:37:10'),
(52, 'delete_contacts', 'web', '2026-04-28 21:37:12', '2026-04-28 21:37:12'),
(53, 'view_appointments', 'web', '2026-04-28 21:37:14', '2026-04-28 21:37:14'),
(54, 'create_appointments', 'web', '2026-04-28 21:37:16', '2026-04-28 21:37:16'),
(55, 'edit_appointments', 'web', '2026-04-28 21:37:18', '2026-04-28 21:37:18'),
(56, 'delete_appointments', 'web', '2026-04-28 21:37:19', '2026-04-28 21:37:19'),
(57, 'view_class_schedules', 'web', '2026-04-28 21:37:21', '2026-04-28 21:37:21'),
(58, 'create_class_schedules', 'web', '2026-04-28 21:37:23', '2026-04-28 21:37:23'),
(59, 'edit_class_schedules', 'web', '2026-04-28 21:37:25', '2026-04-28 21:37:25'),
(60, 'delete_class_schedules', 'web', '2026-04-28 21:37:27', '2026-04-28 21:37:27'),
(61, 'view_orders', 'web', '2026-04-28 21:37:29', '2026-04-28 21:37:29'),
(62, 'create_orders', 'web', '2026-04-28 21:37:31', '2026-04-28 21:37:31'),
(63, 'edit_orders', 'web', '2026-04-28 21:37:32', '2026-04-28 21:37:32'),
(64, 'delete_orders', 'web', '2026-04-28 21:37:34', '2026-04-28 21:37:34'),
(65, 'view_coupons', 'web', '2026-04-28 21:37:36', '2026-04-28 21:37:36'),
(66, 'create_coupons', 'web', '2026-04-28 21:37:38', '2026-04-28 21:37:38'),
(67, 'edit_coupons', 'web', '2026-04-28 21:37:40', '2026-04-28 21:37:40'),
(68, 'delete_coupons', 'web', '2026-04-28 21:37:42', '2026-04-28 21:37:42'),
(69, 'view_dashboard', 'web', '2026-04-28 21:37:45', '2026-04-28 21:37:45'),
(70, 'view_reports', 'web', '2026-04-28 21:37:47', '2026-04-28 21:37:47'),
(71, 'manage_roles', 'web', '2026-04-28 21:37:49', '2026-04-28 21:37:49'),
(72, 'view_course_instructors', 'web', '2026-04-29 18:49:57', '2026-04-29 18:49:57'),
(73, 'create_course_instructors', 'web', '2026-04-29 18:49:58', '2026-04-29 18:49:58'),
(74, 'edit_course_instructors', 'web', '2026-04-29 18:50:00', '2026-04-29 18:50:00'),
(75, 'delete_course_instructors', 'web', '2026-04-29 18:50:02', '2026-04-29 18:50:02'),
(76, 'view_course_curricula', 'web', '2026-04-29 18:50:04', '2026-04-29 18:50:04'),
(77, 'create_course_curricula', 'web', '2026-04-29 18:50:05', '2026-04-29 18:50:05'),
(78, 'edit_course_curricula', 'web', '2026-04-29 18:50:07', '2026-04-29 18:50:07'),
(79, 'delete_course_curricula', 'web', '2026-04-29 18:50:09', '2026-04-29 18:50:09'),
(80, 'view_assessment_queries', 'web', '2026-04-29 20:21:49', '2026-04-29 20:21:49'),
(81, 'create_assessment_queries', 'web', '2026-04-29 20:21:50', '2026-04-29 20:21:50'),
(82, 'edit_assessment_queries', 'web', '2026-04-29 20:21:52', '2026-04-29 20:21:52'),
(83, 'delete_assessment_queries', 'web', '2026-04-29 20:21:54', '2026-04-29 20:21:54'),
(84, 'view_assessment_attempts', 'web', '2026-04-29 20:37:52', '2026-04-29 20:37:52'),
(85, 'create_assessment_attempts', 'web', '2026-04-29 20:37:54', '2026-04-29 20:37:54'),
(86, 'edit_assessment_attempts', 'web', '2026-04-29 20:37:56', '2026-04-29 20:37:56'),
(87, 'delete_assessment_attempts', 'web', '2026-04-29 20:37:58', '2026-04-29 20:37:58'),
(88, 'create_reports', 'web', '2026-04-29 21:12:26', '2026-04-29 21:12:26'),
(89, 'edit_reports', 'web', '2026-04-29 21:12:28', '2026-04-29 21:12:28'),
(90, 'delete_reports', 'web', '2026-04-29 21:12:29', '2026-04-29 21:12:29'),
(91, 'view_roles', 'web', '2026-04-29 22:49:35', '2026-04-29 22:49:35'),
(92, 'create_roles', 'web', '2026-04-29 22:49:36', '2026-04-29 22:49:36'),
(93, 'edit_roles', 'web', '2026-04-29 22:49:38', '2026-04-29 22:49:38'),
(94, 'delete_roles', 'web', '2026-04-29 22:49:39', '2026-04-29 22:49:39'),
(95, 'view_settings', 'web', '2026-05-05 18:59:01', '2026-05-05 18:59:01'),
(96, 'create_settings', 'web', '2026-05-05 18:59:03', '2026-05-05 18:59:03'),
(97, 'edit_settings', 'web', '2026-05-05 18:59:05', '2026-05-05 18:59:05'),
(98, 'delete_settings', 'web', '2026-05-05 18:59:07', '2026-05-05 18:59:07'),
(99, 'view_seo_settings', 'web', '2026-05-05 18:59:09', '2026-05-05 18:59:09'),
(100, 'create_seo_settings', 'web', '2026-05-05 18:59:10', '2026-05-05 18:59:10'),
(101, 'edit_seo_settings', 'web', '2026-05-05 18:59:12', '2026-05-05 18:59:12'),
(102, 'delete_seo_settings', 'web', '2026-05-05 18:59:13', '2026-05-05 18:59:13'),
(103, 'view_sitemap', 'web', '2026-05-05 19:20:39', '2026-05-05 19:20:39'),
(104, 'create_sitemap', 'web', '2026-05-05 19:20:41', '2026-05-05 19:20:41'),
(105, 'edit_sitemap', 'web', '2026-05-05 19:20:43', '2026-05-05 19:20:43'),
(106, 'delete_sitemap', 'web', '2026-05-05 19:20:44', '2026-05-05 19:20:44');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'user_token', 'c13a31a49346d9de29317500937bdfdd76360078e035825d9ecbb2990ffa6bac', '[\"*\"]', '2026-04-03 21:57:50', NULL, '2026-04-03 21:57:19', '2026-04-03 21:57:50'),
(3, 'App\\Models\\User', 1, 'user_token', '2a2aecc444e56d75d80841572097afce27f1313511f7176500c27fe7acc5b12a', '[\"*\"]', '2026-04-03 22:53:24', NULL, '2026-04-03 22:43:11', '2026-04-03 22:53:24'),
(4, 'App\\Models\\Student', 1, 'student-auth-token', '937abcfe9dbce9a7a0d15441b5168f5434e41178911a5424a91d0aaeb7a83985', '[\"*\"]', NULL, NULL, '2026-04-03 22:46:14', '2026-04-03 22:46:14'),
(5, 'App\\Models\\Student', 2, 'student-auth-token', '7fcfb724cd1913e26b2fbbc9b3e0dce79b7b2224d531720ba421ce78809693b2', '[\"*\"]', NULL, NULL, '2026-04-03 22:48:36', '2026-04-03 22:48:36'),
(6, 'App\\Models\\Student', 3, 'student-auth-token', '54576989200a35fb63d25faa0f5b3accf5e7234a130c691557252fd48d6ffa0c', '[\"*\"]', NULL, NULL, '2026-04-03 22:52:53', '2026-04-03 22:52:53'),
(9, 'App\\Models\\User', 1, 'user_token', '78e8564eb3e7df6e44a172834b5a2363e9bee0b8b3bb08f5925635e882fe4402', '[\"*\"]', '2026-04-04 00:52:35', NULL, '2026-04-04 00:44:57', '2026-04-04 00:52:35'),
(10, 'App\\Models\\User', 1, 'user_token', '5a5e7913b1dc1fd1bbf74d6d512b144825f1553d31e2fda5e8a3c284373b5b2b', '[\"*\"]', '2026-04-04 00:56:35', NULL, '2026-04-04 00:46:14', '2026-04-04 00:56:35'),
(11, 'App\\Models\\Student', 2, 'student_token', 'c73a279d19d0aa92a2ef4bc3d323a0db4536e8470ae727a0cc3dd80aceac52a4', '[\"*\"]', '2026-04-04 01:07:37', NULL, '2026-04-04 01:05:53', '2026-04-04 01:07:37'),
(14, 'App\\Models\\Student', 2, 'student_token', '6b398effcac9486f21f80fb8be5b1753df3db015c5d2b5f4bea083d27e44c8e9', '[\"*\"]', '2026-04-04 01:58:14', NULL, '2026-04-04 01:29:23', '2026-04-04 01:58:14'),
(15, 'App\\Models\\User', 1, 'user_token', '696760ceda6952913b3bbca33d8db56dbcefe152b405aabd16407ff43c4be305', '[\"*\"]', '2026-04-04 02:07:58', NULL, '2026-04-04 01:58:49', '2026-04-04 02:07:58'),
(16, 'App\\Models\\Student', 2, 'student_token', '096f427b3b1b85ab1793c5e9c411a51c9e59c1a8693e24a6db208e0149a52a5f', '[\"*\"]', '2026-04-04 02:27:08', NULL, '2026-04-04 02:09:44', '2026-04-04 02:27:08'),
(17, 'App\\Models\\Student', 2, 'student_token', '6c2d9c7bae66511b3e3ce8b949578be17ce0215ef579192e5c881ce729b124a4', '[\"*\"]', '2026-04-04 03:02:00', NULL, '2026-04-04 02:27:52', '2026-04-04 03:02:00'),
(18, 'App\\Models\\User', 1, 'user_token', '1377ef1914a9866ba2af97ab4da2c4c1b5af12b30ceba36a4c21a110cb356520', '[\"*\"]', '2026-04-04 03:04:48', NULL, '2026-04-04 03:02:23', '2026-04-04 03:04:48'),
(19, 'App\\Models\\Student', 2, 'student_token', '839262494a28505ab94e343d7ce149a8d2750275c1e9b42c19a478c2136d2185', '[\"*\"]', '2026-04-04 03:22:55', NULL, '2026-04-04 03:05:24', '2026-04-04 03:22:55'),
(20, 'App\\Models\\User', 1, 'user_token', '93db6b7a3f39066f42123f249253493ebe1364de13a332759510bc4a0225e74f', '[\"*\"]', '2026-04-04 03:25:32', NULL, '2026-04-04 03:23:45', '2026-04-04 03:25:32'),
(23, 'App\\Models\\User', 1, 'user_token', '403beb59276725ff705063027d918bc1520f2956987901a374335cbfb2977d1d', '[\"*\"]', '2026-04-04 22:24:38', NULL, '2026-04-04 21:17:54', '2026-04-04 22:24:38'),
(24, 'App\\Models\\User', 1, 'user_token', 'a1b9d946cd826267bbdb34e7747c26098c5adde654a42623dfdba0118f8f9afe', '[\"*\"]', '2026-04-06 18:20:07', NULL, '2026-04-06 18:18:13', '2026-04-06 18:20:07'),
(26, 'App\\Models\\Student', 1, 'student_token', '42dfee8ac8fd64600c000a53f97956b1500569e6e30c4c570471e076d09b4ba7', '[\"*\"]', '2026-04-07 16:42:11', NULL, '2026-04-07 16:40:56', '2026-04-07 16:42:11'),
(27, 'App\\Models\\User', 1, 'user_token', 'fbdc619746926d81d5b45a0c60b3afa073231c446a0223df848bc27e34dcb4d6', '[\"*\"]', '2026-04-07 16:42:09', NULL, '2026-04-07 16:41:13', '2026-04-07 16:42:09'),
(28, 'App\\Models\\Student', 2, 'student_token', '10c938f7dcc237b4daf26b0c05a80de9aca6c3d16970417fcc4986508c703ad7', '[\"*\"]', '2026-04-07 16:53:17', NULL, '2026-04-07 16:43:44', '2026-04-07 16:53:17'),
(30, 'App\\Models\\User', 1, 'user_token', '23e6b8477cf983da12536219d4c7d4ab254cfd35c618412ede50d4d12fc21cf5', '[\"*\"]', '2026-04-07 17:10:07', NULL, '2026-04-07 17:09:15', '2026-04-07 17:10:07'),
(31, 'App\\Models\\User', 1, 'user_token', 'a931c169c6e061d3c3186ad3373a7180d75f5db5b3859328f7e35860040a81ce', '[\"*\"]', '2026-04-07 18:13:08', NULL, '2026-04-07 18:10:41', '2026-04-07 18:13:08'),
(33, 'App\\Models\\Student', 1, 'student_token', '3a0b34add54c546616623b9099dc9d740acd4d8394f58507641b8d240d4290d0', '[\"*\"]', '2026-04-07 23:38:17', NULL, '2026-04-07 23:28:01', '2026-04-07 23:38:17'),
(34, 'App\\Models\\Student', 2, 'student_token', '106ac2428b7b27ba35b81a7741b90a3c99251f792eed10df41d004791d1c7a9d', '[\"*\"]', '2026-04-07 18:41:50', NULL, '2026-04-07 18:29:21', '2026-04-07 18:41:50'),
(35, 'App\\Models\\Student', 2, 'student_token', '7c24b0d2b39a9c7c1605c4ab2113f1724ce43825fb4030851dc0a7d9299e2f30', '[\"*\"]', '2026-04-07 18:39:40', NULL, '2026-04-07 18:36:11', '2026-04-07 18:39:40'),
(36, 'App\\Models\\Student', 2, 'student_token', '3a9916100275c9e20ab91a0123ad1270d52f2235c0b355e01fd4b1bc748cdb85', '[\"*\"]', '2026-04-07 23:51:40', NULL, '2026-04-07 23:38:44', '2026-04-07 23:51:40'),
(38, 'App\\Models\\User', 1, 'user_token', '5ae743f36f0de2f6e64e595de8f705827760aeeb0a5e9a5bcb902cfd6d80fa22', '[\"*\"]', '2026-04-07 18:47:08', NULL, '2026-04-07 18:46:59', '2026-04-07 18:47:08'),
(40, 'App\\Models\\User', 1, 'user_token', '1dfc4ffdf4cddf48d58882d9caaf8b60bfcd8a18b2da3d85b1adea605fd88743', '[\"*\"]', '2026-04-07 19:50:07', NULL, '2026-04-07 19:50:05', '2026-04-07 19:50:07'),
(45, 'App\\Models\\Student', 2, 'student_token', '4f8382438906072fa589eb9bd4617ece54ab9a72e040fd3556b896ad98aa6fa1', '[\"*\"]', '2026-04-07 22:16:04', NULL, '2026-04-07 22:15:12', '2026-04-07 22:16:04'),
(46, 'App\\Models\\User', 1, 'user_token', '34b9c87d7301c0942c5364532ffc7ccb54a4cfaaf2c87860da4212c415124921', '[\"*\"]', '2026-04-07 23:13:26', NULL, '2026-04-07 22:16:21', '2026-04-07 23:13:26'),
(47, 'App\\Models\\Student', 2, 'student_token', '7cdb070b95aad282bc8f074486d8d05217a1af7588974ca25a3cf37eb49c32ba', '[\"*\"]', '2026-04-07 23:43:14', NULL, '2026-04-07 23:28:02', '2026-04-07 23:43:14'),
(49, 'App\\Models\\Student', 3, 'student_token', '89f966f695159651aef219fde364ee2ee8f585abf31de488d03082865e3bc479', '[\"*\"]', '2026-04-08 01:09:02', NULL, '2026-04-08 00:12:26', '2026-04-08 01:09:02'),
(50, 'App\\Models\\Student', 2, 'student_token', 'a374a79dd73d4914b683c4db5e1a210f3276d629a72fc549ac0381fa22cba769', '[\"*\"]', '2026-04-08 00:33:11', NULL, '2026-04-08 00:25:45', '2026-04-08 00:33:11'),
(51, 'App\\Models\\Instructor', 1, 'instructor_token', 'cb8bab3b179ddddc028dde80e87d5dbcb39f4b4be2134e7164e4540a78d3b2bb', '[\"*\"]', '2026-04-08 00:33:15', NULL, '2026-04-08 00:31:39', '2026-04-08 00:33:15'),
(53, 'App\\Models\\Student', 2, 'student_token', '41ebfdf3a7c327399951e7e158055d8041e0d03d24eb2170d27b38e611d5340f', '[\"*\"]', '2026-04-08 00:41:24', NULL, '2026-04-08 00:34:54', '2026-04-08 00:41:24'),
(54, 'App\\Models\\User', 1, 'user_token', '9bd4003035b9b054ca380f3773340d213618154e64c760dbabdd6fc66878137d', '[\"*\"]', '2026-04-08 00:43:15', NULL, '2026-04-08 00:41:30', '2026-04-08 00:43:15'),
(55, 'App\\Models\\Student', 4, 'student-auth-token', 'b51b57bb7a8855673d1aa7b34d4b7c45331dd951133cbee35dedd921bfbfe494', '[\"*\"]', NULL, NULL, '2026-04-08 00:42:21', '2026-04-08 00:42:21'),
(56, 'App\\Models\\Student', 2, 'student_token', '1deeabb53acbb800142fcf18d07d84c2d8aea50df17538809b1f29dc38f6d368', '[\"*\"]', '2026-04-08 01:07:15', NULL, '2026-04-08 00:44:32', '2026-04-08 01:07:15'),
(57, 'App\\Models\\User', 1, 'user_token', '5adc1d304889470dd461a07422dfac3c65ee02db295623eb7d1b48c3eecbb43a', '[\"*\"]', '2026-04-08 00:50:36', NULL, '2026-04-08 00:48:58', '2026-04-08 00:50:36'),
(58, 'App\\Models\\Student', 2, 'student_token', '4083399d2718ec5b5bbdd4632d94ead3b696d3303ea440cd1f8a21d8182ea10c', '[\"*\"]', '2026-04-08 01:32:05', NULL, '2026-04-08 00:55:57', '2026-04-08 01:32:05'),
(59, 'App\\Models\\Student', 3, 'student_token', '8b9cc37a0c2bc8753d6f3608558bff94df123a6cdef74e78ff19d7d8cfe8b12d', '[\"*\"]', '2026-04-08 01:10:23', NULL, '2026-04-08 01:09:40', '2026-04-08 01:10:23'),
(62, 'App\\Models\\User', 1, 'user_token', '1ace05930e7f585dd9ac15171e22f6ae39ed79178152dac94b12c0a0f40a3836', '[\"*\"]', '2026-04-08 01:37:56', NULL, '2026-04-08 01:35:40', '2026-04-08 01:37:56'),
(64, 'App\\Models\\Guardian', 1, 'guardian_token', 'ee3372384e25afa57355dbcda4e42927f94f3ba240880a70cf1cbaa9e2ec0f02', '[\"*\"]', '2026-04-08 03:46:11', NULL, '2026-04-08 02:21:11', '2026-04-08 03:46:11'),
(65, 'App\\Models\\Student', 2, 'student_token', '234cabe88624ad73bc7b443e9a2034b44c0b14aaf0837c3ac3cdaf2f43b4891b', '[\"*\"]', '2026-04-08 02:36:27', NULL, '2026-04-08 02:34:47', '2026-04-08 02:36:27'),
(67, 'App\\Models\\Student', 3, 'student_token', 'd35f9740826b480f32bf7dd68a2939dcf4052d57f4adde4d925ccd85bd656d77', '[\"*\"]', '2026-04-08 05:13:10', NULL, '2026-04-08 04:15:28', '2026-04-08 05:13:10'),
(69, 'App\\Models\\User', 1, 'user_token', 'ff5df28c08178563d38183cb199d779fff37301832b469106882b9731a6e191d', '[\"*\"]', '2026-04-08 15:46:57', NULL, '2026-04-08 15:45:15', '2026-04-08 15:46:57'),
(70, 'App\\Models\\Student', 2, 'student_token', '20e330b90a3b53db058c8a07c91dfbc1c1ef01dd055bf6b66ec976e5f94e2920', '[\"*\"]', '2026-04-08 15:49:29', NULL, '2026-04-08 15:47:23', '2026-04-08 15:49:29'),
(71, 'App\\Models\\User', 1, 'user_token', '44c039cf1c5fb556e15baea6e681de0c39a7616fef119eb0c8a5a6519aac1fc4', '[\"*\"]', '2026-04-08 16:06:25', NULL, '2026-04-08 15:49:43', '2026-04-08 16:06:25'),
(72, 'App\\Models\\Student', 3, 'student_token', '01251e288214a9bad0f2b77bd91d7909f59c90a29f5449d0b4cdc23bf2362642', '[\"*\"]', '2026-04-08 16:10:21', NULL, '2026-04-08 16:08:59', '2026-04-08 16:10:21'),
(73, 'App\\Models\\Student', 2, 'student_token', 'bab3500b1b9f13722fb55051f9fe9fddb1bf9b41d11acb94d397e2881e5ffe45', '[\"*\"]', '2026-04-08 16:10:48', NULL, '2026-04-08 16:09:04', '2026-04-08 16:10:48'),
(75, 'App\\Models\\User', 1, 'user_token', 'af19b6835bc273afee1734b5b6daa40daf31737dfb3d64927aa976b05dbb9dc9', '[\"*\"]', '2026-04-08 17:13:42', NULL, '2026-04-08 16:11:20', '2026-04-08 17:13:42'),
(76, 'App\\Models\\Student', 3, 'student_token', '5f841c4a70698dee3136936a12a44011b457aff12abe169faddb3764d9b3517d', '[\"*\"]', '2026-04-08 16:47:31', NULL, '2026-04-08 16:18:05', '2026-04-08 16:47:31'),
(77, 'App\\Models\\User', 1, 'user_token', '4aa6a7c5f5391b50c9357fa3bd57799d3126b38b6eb71db5ee36f74a7cd96442', '[\"*\"]', '2026-04-08 16:48:27', NULL, '2026-04-08 16:47:36', '2026-04-08 16:48:27'),
(78, 'App\\Models\\Student', 2, 'student_token', '628f67a43dce382cd29be2d3ceda9dd617873dfb368e679d0fe928be49119712', '[\"*\"]', '2026-04-08 17:29:13', NULL, '2026-04-08 17:14:06', '2026-04-08 17:29:13'),
(79, 'App\\Models\\User', 1, 'user_token', '1c83c0d628ff8ac5b4bbc0ac066b0800d3cd347029ce3640ea9f0336c22c28d4', '[\"*\"]', '2026-04-08 17:34:02', NULL, '2026-04-08 17:29:35', '2026-04-08 17:34:02'),
(80, 'App\\Models\\Student', 2, 'student_token', 'c48892452330aefbc1fbe037adfb9349e37e016181e732ecb84912aeb1e9e8be', '[\"*\"]', '2026-04-08 17:44:11', NULL, '2026-04-08 17:40:05', '2026-04-08 17:44:11'),
(81, 'App\\Models\\User', 1, 'user_token', '94b2bdc656af23808520c9f15e6692274fd088aa67ffd7bff58da9e7d20ce64b', '[\"*\"]', '2026-04-08 19:50:53', NULL, '2026-04-08 17:44:36', '2026-04-08 19:50:53'),
(83, 'App\\Models\\Student', 2, 'student_token', '5e901370abbf5e729d188d7895fcea480ab7796d8c319a6e4b376d7b91b56f5c', '[\"*\"]', '2026-04-08 22:54:53', NULL, '2026-04-08 22:53:39', '2026-04-08 22:54:53'),
(85, 'App\\Models\\Student', 1, 'student_token', '5f92c6dde4103c6cfdd672e40d5919e9db44e3c064c552f54d0d8c3480f8ad6c', '[\"*\"]', '2026-04-08 22:57:23', NULL, '2026-04-08 22:56:56', '2026-04-08 22:57:23'),
(87, 'App\\Models\\User', 1, 'user_token', '4a3b961796a5b8ebdcc7562ece6f68649dbc244dd6439ed3aeb1fd2b062238e9', '[\"*\"]', '2026-04-08 18:03:15', NULL, '2026-04-08 18:03:08', '2026-04-08 18:03:15'),
(88, 'App\\Models\\Student', 3, 'student_token', '5882b9840637fa3aaece694f524a06096354d621670902bc9cbad4b4d2f04895', '[\"*\"]', '2026-04-08 18:07:26', NULL, '2026-04-08 18:05:34', '2026-04-08 18:07:26'),
(90, 'App\\Models\\Student', 3, 'student_token', '637eb686a5f73d30cf5576f4b1dac8f72467dad352e80fada30eec548736fefc', '[\"*\"]', '2026-04-08 18:08:43', NULL, '2026-04-08 18:08:11', '2026-04-08 18:08:43'),
(92, 'App\\Models\\Student', 3, 'student_token', '671d4335b4de8cac4ae4f1f1df04cede58e86f07593fb2de2722ced9f3d4fb0f', '[\"*\"]', '2026-04-08 18:15:39', NULL, '2026-04-08 18:15:23', '2026-04-08 18:15:39'),
(93, 'App\\Models\\Student', 2, 'student_token', '92d7a2a5913d6d1c2cf7145a7d5062d98f19378b0d73b7bb4a9321455cd00404', '[\"*\"]', '2026-04-08 21:55:34', NULL, '2026-04-08 19:51:09', '2026-04-08 21:55:34'),
(95, 'App\\Models\\Student', 2, 'student_token', '8ed89587dcafff996fcaeb35a72e8bc219904d083856fee6dc622eee23290222', '[\"*\"]', '2026-04-08 21:58:23', NULL, '2026-04-08 21:56:05', '2026-04-08 21:58:23'),
(96, 'App\\Models\\User', 1, 'user_token', 'c0c640d04b6dd6eedfc7ec85a2ea5b943f1683d4ae25f3dab97f364db005b77e', '[\"*\"]', '2026-04-09 00:17:01', NULL, '2026-04-08 21:58:44', '2026-04-09 00:17:01'),
(97, 'App\\Models\\User', 1, 'user_token', '803f87413826d4ce133a765e097b8697af41a1cf6925396cc632535038bbd556', '[\"*\"]', '2026-04-08 23:23:37', NULL, '2026-04-08 23:23:28', '2026-04-08 23:23:37'),
(98, 'App\\Models\\Student', 2, 'student_token', '1e0116f018f8d785518c3fe55bdb2199bbf21c52871a00492841beb4b2ede833', '[\"*\"]', '2026-04-09 00:18:36', NULL, '2026-04-09 00:17:29', '2026-04-09 00:18:36'),
(99, 'App\\Models\\User', 1, 'user_token', '29d607379d5eba5ac9bfbbcdec5eaf090a7bacb92af65a8aaa51d1fc61230b77', '[\"*\"]', '2026-04-09 01:37:10', NULL, '2026-04-09 00:19:05', '2026-04-09 01:37:10'),
(101, 'App\\Models\\Student', 3, 'student_token', '4bd46b79a74a00937cb90764c8cf77e3264e3552c3b2123689f8641b6ed41b1e', '[\"*\"]', '2026-04-09 17:22:18', NULL, '2026-04-09 17:19:23', '2026-04-09 17:22:18'),
(103, 'App\\Models\\Student', 3, 'student_token', '5039f283acfd3224460e2749e2ad8e2c3674424f20c68da5eb7ec6597fc6e3e4', '[\"*\"]', '2026-04-09 18:30:40', NULL, '2026-04-09 18:28:56', '2026-04-09 18:30:40'),
(105, 'App\\Models\\Student', 3, 'student_token', 'd8fcf4c38db77700e3147e8dbabe2d1fc699941aa346782eabc617ec0c4cf9ea', '[\"*\"]', '2026-04-09 19:10:10', NULL, '2026-04-09 19:06:58', '2026-04-09 19:10:10'),
(107, 'App\\Models\\Student', 3, 'student_token', '218f98d656a5d58934cfc4ae09ed6ec2e33f545015d957c9c351d1dc1fd713fa', '[\"*\"]', '2026-04-09 19:22:21', NULL, '2026-04-09 19:18:38', '2026-04-09 19:22:21'),
(111, 'App\\Models\\Student', 3, 'student_token', 'bca592a070c54a4ffa92c4b0df111c54d5b54258f82d1e158bf0e60f4c20f0f9', '[\"*\"]', '2026-04-10 01:13:49', NULL, '2026-04-10 01:13:10', '2026-04-10 01:13:49'),
(112, 'App\\Models\\User', 1, 'user_token', '19192ade494248ea6151055618afe50efebf1dfe8137bafa7b19c4d95b202315', '[\"*\"]', '2026-04-10 01:14:52', NULL, '2026-04-10 01:14:04', '2026-04-10 01:14:52'),
(114, 'App\\Models\\Instructor', 1, 'instructor_token', 'aaab2f2da9fa5448f3de755635aa95d16340f6f0bda1abfa1085cbddddcd5d72', '[\"*\"]', '2026-04-10 22:04:02', NULL, '2026-04-10 21:46:49', '2026-04-10 22:04:02'),
(117, 'App\\Models\\Student', 3, 'student_token', 'e405228f5bb086f00688844c865418694140d6b796235cea4c1cc2aaf4d8dddf', '[\"*\"]', '2026-04-10 18:19:35', NULL, '2026-04-10 18:17:49', '2026-04-10 18:19:35'),
(119, 'App\\Models\\Student', 3, 'student_token', '2c4062b95bc956d8eae4e3d3cf47115619d63d7d504ed1c89e84d661ef35f899', '[\"*\"]', '2026-04-10 18:33:01', NULL, '2026-04-10 18:28:26', '2026-04-10 18:33:01'),
(121, 'App\\Models\\Student', 3, 'student_token', '5f3baa60984b7b9ca6b4385dcf3b4b4e0a96de53aa0072afd3b35dc7ff432b8a', '[\"*\"]', '2026-04-10 20:30:32', NULL, '2026-04-10 20:27:10', '2026-04-10 20:30:32'),
(122, 'App\\Models\\Student', 2, 'student_token', '85efa47001c1720512976ee7bcaf571fb4077b676de76a1df772364667284462', '[\"*\"]', '2026-04-13 03:31:30', NULL, '2026-04-13 03:30:26', '2026-04-13 03:31:30'),
(128, 'App\\Models\\Student', 2, 'student_token', '4a78ff61c384cef3ea27cb89b091d3a7465a9f544d619d5597ea8c402d8f1cbd', '[\"*\"]', '2026-04-13 22:55:21', NULL, '2026-04-13 22:47:09', '2026-04-13 22:55:21'),
(130, 'App\\Models\\Instructor', 1, 'instructor_token', '23a1a86055c9038a76a472663ffcb8c13021b2d589fbef4fa28f70ecd40708fe', '[\"*\"]', '2026-04-14 03:46:40', NULL, '2026-04-14 03:46:25', '2026-04-14 03:46:40'),
(132, 'App\\Models\\Student', 2, 'student_token', '02b10ae72175c77079484bea0b3aa0d2d60b6c37f885604c30f7570ba6078e47', '[\"*\"]', '2026-04-15 01:21:24', NULL, '2026-04-15 00:42:57', '2026-04-15 01:21:24'),
(136, 'App\\Models\\Student', 3, 'student_token', '6e137b920c2be7ea1ee2095bfdf3910f678de02c345d996909f991841557ec45', '[\"*\"]', '2026-04-14 21:13:32', NULL, '2026-04-14 21:10:21', '2026-04-14 21:13:32'),
(137, 'App\\Models\\Student', 3, 'student_token', '8a8e98f92b823c4fa3d1d48a6d34e4c833c28dec9b5a7ccae08b8fa36a7d0c7c', '[\"*\"]', '2026-04-14 21:16:19', NULL, '2026-04-14 21:13:48', '2026-04-14 21:16:19'),
(138, 'App\\Models\\Instructor', 1, 'instructor_token', 'ded8c283788d49d3d9375be92f5a55ed48ae8b999f743bf8623f0750cd48f39f', '[\"*\"]', '2026-04-14 21:39:07', NULL, '2026-04-14 21:16:27', '2026-04-14 21:39:07'),
(140, 'App\\Models\\Student', 3, 'student_token', 'a1f2c23025d8bb669cc126c2ca6f2c50212da41f5b3ae4756f9a8e02b8914513', '[\"*\"]', '2026-04-14 23:55:10', NULL, '2026-04-14 23:53:50', '2026-04-14 23:55:10'),
(141, 'App\\Models\\Student', 3, 'student_token', '6e47493a461bb2c4aa8ad0bb13a822a01aa5142622955456f7e3217630c14719', '[\"*\"]', '2026-04-14 23:58:08', NULL, '2026-04-14 23:58:00', '2026-04-14 23:58:08'),
(145, 'App\\Models\\Student', 3, 'student_token', '6766a5d2473778eb60079bd578eb1e3562c2d0aae76bf1393c059aa06c75f1a1', '[\"*\"]', '2026-04-15 05:23:41', NULL, '2026-04-15 05:22:16', '2026-04-15 05:23:41'),
(146, 'App\\Models\\User', 1, 'user_token', '3d8f43b9bbc9197a1dd50b00f2ecabfcbdbf7b202a66167bfe6cf9861560f7af', '[\"*\"]', '2026-04-15 06:23:19', NULL, '2026-04-15 05:23:50', '2026-04-15 06:23:19'),
(148, 'App\\Models\\Student', 3, 'student_token', '4f075d07edfda966d0da0167d774f60088469c00611e26f4438ceda40b7e55b4', '[\"*\"]', '2026-04-15 06:34:39', NULL, '2026-04-15 06:34:03', '2026-04-15 06:34:39'),
(151, 'App\\Models\\Student', 3, 'student_token', '779c9e1eebd157a4001d9caea92e2ce84ab0672728c57311844f3c9a017d2846', '[\"*\"]', '2026-04-15 10:15:58', NULL, '2026-04-15 10:15:33', '2026-04-15 10:15:58'),
(153, 'App\\Models\\Student', 3, 'student_token', '2f615fdbaf5ac17e865dfde1261d01b2dd77359f1eba5871897536b0c367b571', '[\"*\"]', '2026-04-15 10:21:02', NULL, '2026-04-15 10:19:35', '2026-04-15 10:21:02'),
(156, 'App\\Models\\Student', 2, 'student_token', 'b25c37e869c64e365540dc63084a70ab6b1f02395bbc6141c3f6f2252543dac7', '[\"*\"]', NULL, NULL, '2026-04-15 23:01:51', '2026-04-15 23:01:51'),
(158, 'App\\Models\\Student', 2, 'student_token', 'bbc4b270c3ec8576c2ab631655cea3f2b53b803a5d60d1397efb0b45337995b4', '[\"*\"]', '2026-04-15 23:57:29', NULL, '2026-04-15 23:40:46', '2026-04-15 23:57:29'),
(160, 'App\\Models\\Student', 2, 'student_token', 'aac2a64ca62206252700b75e37098637d2d852c82061715a8f0eadd839505302', '[\"*\"]', '2026-04-16 00:05:30', NULL, '2026-04-16 00:04:06', '2026-04-16 00:05:30'),
(163, 'App\\Models\\Student', 2, 'student_token', '7669690b550830a07fbcbbaf26f62bb52dca401b328f88898e2f9a02483fd831', '[\"*\"]', '2026-04-15 19:38:54', NULL, '2026-04-15 19:38:36', '2026-04-15 19:38:54'),
(164, 'App\\Models\\User', 1, 'user_token', '742acba0fc350a064ee8c33f113bd45a43d650bf97a9eddaea88464008dd7c3b', '[\"*\"]', '2026-04-15 20:59:27', NULL, '2026-04-15 19:49:28', '2026-04-15 20:59:27'),
(165, 'App\\Models\\User', 1, 'user_token', '9d62b0813fb51734bc811388ce332b8e3f33ca09c45c1cf6d6f8c6097ec2f045', '[\"*\"]', '2026-04-15 19:56:50', NULL, '2026-04-15 19:55:45', '2026-04-15 19:56:50'),
(166, 'App\\Models\\Student', 2, 'student_token', 'ab52fd218b8d5cdce586046789dd7d2128caff2b05c98d91c1c7f9b634a96f0c', '[\"*\"]', '2026-04-15 22:46:27', NULL, '2026-04-15 21:12:38', '2026-04-15 22:46:27'),
(167, 'App\\Models\\User', 1, 'user_token', '0d5c7371bfd006d10797c80ab3da7426562357c4d9c0e5ec55afc212dc118f91', '[\"*\"]', '2026-04-15 22:21:28', NULL, '2026-04-15 22:15:22', '2026-04-15 22:21:28'),
(168, 'App\\Models\\User', 1, 'user_token', '6e6ec6a7173c3b9483f123eb66019ecbc1472bf086b9970d51d7dbe1da242af5', '[\"*\"]', '2026-04-16 03:43:36', NULL, '2026-04-15 22:51:38', '2026-04-16 03:43:36'),
(169, 'App\\Models\\Student', 2, 'student_token', '5964a26196c3d3ca4f1d4bc453da012b92ca5acf92b63a3a3d8fab7694f71601', '[\"*\"]', '2026-04-16 03:45:45', NULL, '2026-04-16 03:45:26', '2026-04-16 03:45:45'),
(170, 'App\\Models\\User', 1, 'user_token', '5af1bc2bf81a8fe2af03e60feba80299e88f5a7450ddc039d3522f6a471e66eb', '[\"*\"]', '2026-04-16 18:13:42', NULL, '2026-04-16 04:25:34', '2026-04-16 18:13:42'),
(171, 'App\\Models\\Student', 3, 'student_token', '55892612377396d8d99b973fab41c29f19de62a35edb326a2487fe4d4d67665f', '[\"*\"]', '2026-04-16 10:21:35', NULL, '2026-04-16 10:21:30', '2026-04-16 10:21:35'),
(172, 'App\\Models\\User', 1, 'user_token', '21d94d5862f20d4f8121df7fb353b494f215436e698c7783d3f5863c7d00476c', '[\"*\"]', '2026-04-16 10:23:50', NULL, '2026-04-16 10:21:40', '2026-04-16 10:23:50'),
(174, 'App\\Models\\Student', 2, 'student_token', 'dc609da75a2218a167ddd6914d4422ee7075cc33423426682e50aaa2b7906b9e', '[\"*\"]', '2026-04-16 19:39:56', NULL, '2026-04-16 18:39:24', '2026-04-16 19:39:56'),
(175, 'App\\Models\\User', 1, 'user_token', '670fb2d4b7f309f604f70aa4b1d356e3c14fa569760f5a17c73cf49d5ea60aec', '[\"*\"]', '2026-04-16 22:25:01', NULL, '2026-04-16 19:40:40', '2026-04-16 22:25:01'),
(176, 'App\\Models\\Student', 2, 'student_token', '0af3c7f3dd4c9174f9112ca89f5320b7bf6376310fe1b0a441e0ef45ac9bd8d5', '[\"*\"]', '2026-04-16 22:33:27', NULL, '2026-04-16 22:27:33', '2026-04-16 22:33:27'),
(177, 'App\\Models\\User', 1, 'user_token', '8bdeb1369da6a3dbbbadd667af9652685852d661095367ea6b36a1460a9afa37', '[\"*\"]', '2026-04-16 22:41:12', NULL, '2026-04-16 22:40:23', '2026-04-16 22:41:12'),
(178, 'App\\Models\\Student', 2, 'student_token', 'fef9d2f480a4ad04d78803bed7e1e815f1532b1fd05bc359217112bec3e9f297', '[\"*\"]', '2026-04-16 22:51:15', NULL, '2026-04-16 22:45:03', '2026-04-16 22:51:15'),
(179, 'App\\Models\\User', 1, 'user_token', '8df1f1809148b86593b03597f82a743af3f69debbf9577470d77555f3847ac95', '[\"*\"]', '2026-04-16 23:04:24', NULL, '2026-04-16 22:56:08', '2026-04-16 23:04:24'),
(180, 'App\\Models\\Student', 2, 'student_token', '2c74ab46b2664357cedd5631f43f854871d41558768649de8df1bc87558a6491', '[\"*\"]', '2026-04-16 23:22:46', NULL, '2026-04-16 23:05:09', '2026-04-16 23:22:46'),
(182, 'App\\Models\\User', 1, 'user_token', 'b7fee6d9e90d32d145220d0d87702c12d4e47a2b2aea2394fba6a0ed6102d72d', '[\"*\"]', '2026-04-16 23:37:14', NULL, '2026-04-16 23:26:50', '2026-04-16 23:37:14'),
(183, 'App\\Models\\Student', 2, 'student_token', '0531944728713337a15baf6fd1ee7543dbd836c5ec25b7c88e8d6bbc8ea51943', '[\"*\"]', '2026-04-16 23:51:35', NULL, '2026-04-16 23:38:35', '2026-04-16 23:51:35'),
(184, 'App\\Models\\User', 1, 'user_token', 'b9d350baab6e19e24295dca85007f914113ec274ca6e1dd4fc8c2974619db47b', '[\"*\"]', '2026-04-17 00:05:37', NULL, '2026-04-16 23:53:32', '2026-04-17 00:05:37'),
(185, 'App\\Models\\Student', 2, 'student_token', '7ca626c484bffc1d471b377ffd9a3d2d22b476d4a8139d83d738a4869eb60c3e', '[\"*\"]', '2026-04-17 00:43:09', NULL, '2026-04-17 00:33:09', '2026-04-17 00:43:09'),
(187, 'App\\Models\\Student', 3, 'student_token', 'a098326f78c2beb8bf8936c1b3dd0a97e3139f97be2a1b3c7c8ef75b5f11ad90', '[\"*\"]', '2026-04-17 01:14:25', NULL, '2026-04-17 01:10:04', '2026-04-17 01:14:25'),
(189, 'App\\Models\\User', 1, 'user_token', '8c1edd54ae6cf97b556a8fbdda5ea42a1eba2e3be647faed794b85cc9629c468', '[\"*\"]', '2026-04-17 04:42:24', NULL, '2026-04-17 04:02:01', '2026-04-17 04:42:24'),
(190, 'App\\Models\\Student', 5, 'student-auth-token', '1163bf8c2c991c313392f759d333d6d8d7026d76b90ddaf33d16cdd06c2e7dc5', '[\"*\"]', NULL, NULL, '2026-04-17 04:35:42', '2026-04-17 04:35:42'),
(191, 'App\\Models\\User', 1, 'user_token', 'f1cda6ca672c15585853012775e3c1a56e5a2c1ddd10685c49d203190d1c4b1d', '[\"*\"]', '2026-04-17 04:41:36', NULL, '2026-04-17 04:41:31', '2026-04-17 04:41:36'),
(192, 'App\\Models\\Student', 3, 'student_token', '5131730ce46d30c9236254b795e26802e50c1a211c2afe12b3afb52bd641d599', '[\"*\"]', '2026-04-17 05:06:15', NULL, '2026-04-17 05:06:01', '2026-04-17 05:06:15'),
(195, 'App\\Models\\User', 1, 'user_token', '31751c0a48f3cd013868c01c7c669a6971148be7f99fb1ad0b0a159761747003', '[\"*\"]', '2026-04-17 10:27:18', NULL, '2026-04-17 10:25:09', '2026-04-17 10:27:18'),
(196, 'App\\Models\\User', 1, 'user_token', 'e3d82847832e837b8b6fd598a88de0a69210727ebe04f729e24af274c3e88261', '[\"*\"]', '2026-04-17 17:35:15', NULL, '2026-04-17 17:17:30', '2026-04-17 17:35:15'),
(198, 'App\\Models\\Student', 2, 'student_token', 'b3583fb5c61d66b83a752f2f6f903e5c9fae55561caaa26b1415a58fe9f9d61d', '[\"*\"]', '2026-04-17 19:59:14', NULL, '2026-04-17 19:45:44', '2026-04-17 19:59:14'),
(199, 'App\\Models\\User', 1, 'user_token', '21393e1a773130b6455a395a91bb7b70182955fcbe6746ed8541e190639b2b69', '[\"*\"]', '2026-04-17 20:01:43', NULL, '2026-04-17 19:59:37', '2026-04-17 20:01:43'),
(200, 'App\\Models\\Student', 2, 'student_token', 'aa90835196a82e238d5d08b6fb22945f00aae6b0229e5a83fa4180c000002f18', '[\"*\"]', '2026-04-17 20:08:39', NULL, '2026-04-17 20:02:28', '2026-04-17 20:08:39'),
(201, 'App\\Models\\Student', 2, 'student_token', 'af235d5d4d0324db3fd5a1d56402a0a59867e9ed7b45e27cebba799bc6ef3a71', '[\"*\"]', '2026-04-17 22:02:02', NULL, '2026-04-17 20:09:55', '2026-04-17 22:02:02'),
(202, 'App\\Models\\User', 1, 'user_token', 'aff5d41feaec09abfc71a2dab9bf8811affc7e9db7404aa0cdfdbcf9cf547cab', '[\"*\"]', '2026-04-18 00:09:45', NULL, '2026-04-17 22:02:49', '2026-04-18 00:09:45'),
(204, 'App\\Models\\Instructor', 1, 'instructor_token', 'e56d82a5f284d0240095d0039911e2cd4bb4a19118b3c718a18b9d09af7eafb5', '[\"*\"]', '2026-04-18 00:07:35', NULL, '2026-04-18 00:07:19', '2026-04-18 00:07:35'),
(206, 'App\\Models\\User', 1, 'user_token', '882e6a1b3fe68a904d0403ab57d35ee8e25c02c47c40dc8c1da48fa29b8eae5f', '[\"*\"]', '2026-04-18 00:30:01', NULL, '2026-04-18 00:17:55', '2026-04-18 00:30:01'),
(207, 'App\\Models\\Instructor', 1, 'instructor_token', 'a55848a756ba435477df727ad991f50e2f2f331471e34fbec3126eba95a5d8d3', '[\"*\"]', NULL, NULL, '2026-04-18 00:18:59', '2026-04-18 00:18:59'),
(208, 'App\\Models\\Student', 2, 'student_token', '4896937844a2e62110236891e7fe7be54d3895ce355f959cfe54843e56ff8781', '[\"*\"]', '2026-04-20 01:02:29', NULL, '2026-04-20 00:56:07', '2026-04-20 01:02:29'),
(209, 'App\\Models\\User', 1, 'user_token', '27114813ed1b254dd547f3e7547e00eb15e9d1893a68e26b216157954c2bdb5d', '[\"*\"]', '2026-04-20 01:09:14', NULL, '2026-04-20 01:04:38', '2026-04-20 01:09:14'),
(210, 'App\\Models\\Student', 2, 'student_token', '653891200264d345b35a749983a9e6b1c3dd9b5298f68d57eb83a8aa7573098e', '[\"*\"]', '2026-04-20 01:20:40', NULL, '2026-04-20 01:10:39', '2026-04-20 01:20:40'),
(211, 'App\\Models\\Student', 2, 'student_token', '8102cd2f29d5d12325a762c6ac3a2060f16868003e9d215d23545c6c9edad4a6', '[\"*\"]', '2026-04-20 01:21:20', NULL, '2026-04-20 01:20:51', '2026-04-20 01:21:20'),
(212, 'App\\Models\\Student', 2, 'student_token', '9697cd277afe51260fa54d591dfbac598d7af47cf82c3413dbb7ec874531fc9b', '[\"*\"]', '2026-04-20 01:48:54', NULL, '2026-04-20 01:22:04', '2026-04-20 01:48:54'),
(213, 'App\\Models\\User', 1, 'user_token', '4dcfa01b97dfca29c35b70da29ca3c51ccbf2ff14301c1a1a975ff3bfd2619c0', '[\"*\"]', '2026-04-20 02:20:18', NULL, '2026-04-20 02:02:54', '2026-04-20 02:20:18'),
(214, 'App\\Models\\Student', 3, 'student_token', '98e4852935a51b73b48d86daeeba4018b022f0f902e5f7bc71e5a0192d06da29', '[\"*\"]', '2026-04-20 02:04:26', NULL, '2026-04-20 02:02:59', '2026-04-20 02:04:26'),
(215, 'App\\Models\\User', 1, 'user_token', 'd0ac614133a2fa8711a004d572e74edb942319bd68d1c26bf694efb43b4dddca', '[\"*\"]', '2026-04-20 02:06:29', NULL, '2026-04-20 02:04:31', '2026-04-20 02:06:29'),
(216, 'App\\Models\\Guardian', 4, 'guardian_token', 'c233f02acf0b0bc4ed23d454c33817b532e5da4fd69850b503136b368b1dc0d0', '[\"*\"]', '2026-04-20 18:02:00', NULL, '2026-04-20 18:01:41', '2026-04-20 18:02:00'),
(217, 'App\\Models\\Student', 2, 'student_token', '64aed1569686e6340704d04e29f14c70951600a9600e9460f78c6c9a29857927', '[\"*\"]', '2026-04-20 18:14:18', NULL, '2026-04-20 18:10:58', '2026-04-20 18:14:18'),
(218, 'App\\Models\\Guardian', 4, 'guardian_token', '6774613c83b5a1dde412051e31a893d405d504db25ede6d3fa76712443fd94f2', '[\"*\"]', '2026-04-20 18:56:53', NULL, '2026-04-20 18:14:47', '2026-04-20 18:56:53'),
(220, 'App\\Models\\User', 1, 'user_token', '1f6d2d17c6b2dbc74881dedb8e86a4ada79c192e9f8244dde2f7ed2512a5c2e0', '[\"*\"]', '2026-04-20 18:59:33', NULL, '2026-04-20 18:57:13', '2026-04-20 18:59:33'),
(221, 'App\\Models\\Guardian', 4, 'guardian_token', '984554b42edc735b85533daaa8373840b132621d617895e9473a1e72cd579c79', '[\"*\"]', '2026-04-20 19:00:12', NULL, '2026-04-20 18:59:52', '2026-04-20 19:00:12'),
(222, 'App\\Models\\Student', 2, 'student_token', '1a8acf4aee95a68044ba168f7f0b04b2ccf2baa086b38fda56f56ed1bcaf06a4', '[\"*\"]', '2026-04-21 01:04:36', NULL, '2026-04-20 19:32:14', '2026-04-21 01:04:36'),
(223, 'App\\Models\\Student', 2, 'student_token', '7a1804badcbd13ebb46be92583c8169bd0b7b56af22fa991a0f1b3fe30b29cfd', '[\"*\"]', '2026-04-21 00:43:30', NULL, '2026-04-21 00:43:00', '2026-04-21 00:43:30'),
(225, 'App\\Models\\Student', 2, 'student_token', '5012f370ea20756817fe06693b882c0fd0771b94ca595136764a12bfc7271dfa', '[\"*\"]', '2026-04-21 01:43:14', NULL, '2026-04-21 01:19:45', '2026-04-21 01:43:14'),
(226, 'App\\Models\\User', 1, 'user_token', '2d4f704fda3527cc6f3952270317e60406d552e72e2b9430dea56a6e1c14a380', '[\"*\"]', '2026-04-21 01:53:04', NULL, '2026-04-21 01:43:49', '2026-04-21 01:53:04'),
(227, 'App\\Models\\Student', 2, 'student_token', 'd9317c6a2ea67bcc984808c81ad067d50b34cc81e51ad200828198acb409436f', '[\"*\"]', '2026-04-21 01:53:31', NULL, '2026-04-21 01:53:22', '2026-04-21 01:53:31'),
(228, 'App\\Models\\User', 1, 'user_token', '4fe0e184c4ceabd826703c9412c0e98f869d4913ebae05501cd97b4172ca82d6', '[\"*\"]', '2026-04-21 02:29:18', NULL, '2026-04-21 02:09:36', '2026-04-21 02:29:18'),
(229, 'App\\Models\\Student', 2, 'student_token', '2d74e0bd69e7907794eca43d4d4486ce9f0263c72675bac34c28753e3631ee04', '[\"*\"]', '2026-04-21 22:48:52', NULL, '2026-04-21 02:35:23', '2026-04-21 22:48:52'),
(230, 'App\\Models\\User', 1, 'user_token', '1d649dc131c3a0fe5915540af11f0b0a63527c17962b9fd1e54753d02f71068c', '[\"*\"]', '2026-04-21 08:33:33', NULL, '2026-04-21 08:11:47', '2026-04-21 08:33:33'),
(232, 'App\\Models\\Instructor', 1, 'instructor_token', '2ca9ef2654b73afb3ab0acc22846f09cffb7c1d223e9136ae184b0103c6830f0', '[\"*\"]', '2026-04-21 08:37:21', NULL, '2026-04-21 08:35:50', '2026-04-21 08:37:21'),
(233, 'App\\Models\\Student', 3, 'student_token', '8fa67168f11a618265c6fa2b097f13d37a82299046a5234e9956c7b8badea34c', '[\"*\"]', '2026-04-21 08:42:37', NULL, '2026-04-21 08:37:35', '2026-04-21 08:42:37'),
(234, 'App\\Models\\Guardian', 6, 'guardian_token', 'c46e1b8af9a025335e5d4fe73cafe043e4ee7606cd426d2a76c3d406aa475433', '[\"*\"]', '2026-04-21 08:48:00', NULL, '2026-04-21 08:46:29', '2026-04-21 08:48:00'),
(235, 'App\\Models\\User', 1, 'user_token', '0b35cf9988375ca0b37ef823979ecef04b4ad8c29fd6c1998f67614fc1fc322b', '[\"*\"]', '2026-04-21 08:56:33', NULL, '2026-04-21 08:48:09', '2026-04-21 08:56:33'),
(236, 'App\\Models\\Student', 3, 'student_token', '43f6cfd0f308e21a2a9bfadf9b5b9a983f0b3f74c077eed56786f7e99ee69984', '[\"*\"]', '2026-04-21 09:26:18', NULL, '2026-04-21 09:25:41', '2026-04-21 09:26:18'),
(238, 'App\\Models\\Instructor', 1, 'instructor_token', '193e8a12019da6ceeeb12e218970f2149ad7e158a0bcf284d3ecc5aeef7751eb', '[\"*\"]', '2026-04-21 09:28:44', NULL, '2026-04-21 09:27:08', '2026-04-21 09:28:44'),
(239, 'App\\Models\\Guardian', 6, 'guardian_token', '55e451bfaaf50562608069bed819b88658e66c0f43e6049d9a6d0a9f4d507123', '[\"*\"]', '2026-04-21 09:29:29', NULL, '2026-04-21 09:29:03', '2026-04-21 09:29:29'),
(242, 'App\\Models\\Student', 3, 'student_token', 'a514bccd70d41c055649a2d903e1d4c77c6b4250f9725168c9675145de0a15fa', '[\"*\"]', '2026-04-21 10:31:57', NULL, '2026-04-21 10:25:50', '2026-04-21 10:31:57'),
(244, 'App\\Models\\User', 1, 'user_token', '867238fc38b1273b248abea548214907009bd7977d793e615c0b2d94e213e749', '[\"*\"]', '2026-04-21 10:39:49', NULL, '2026-04-21 10:38:24', '2026-04-21 10:39:49'),
(245, 'App\\Models\\Student', 2, 'student_token', '53ce22b7ff4275b2fb795ea1d9a0be428d4c41a1262a720d57beee31d35ae4e7', '[\"*\"]', '2026-04-21 11:29:09', NULL, '2026-04-21 11:28:17', '2026-04-21 11:29:09'),
(246, 'App\\Models\\Student', 2, 'student_token', '5400dd4f0943690d96a879d4fe0d50afda882b6d1452de3034b07b0e7601b372', '[\"*\"]', '2026-04-21 16:42:14', NULL, '2026-04-21 16:41:43', '2026-04-21 16:42:14'),
(247, 'App\\Models\\Student', 2, 'student_token', '98fd675549eef98611aa13f658a5291e801da1d1f9c47bfc20a32964f25e06c3', '[\"*\"]', '2026-04-21 22:05:17', NULL, '2026-04-21 18:00:21', '2026-04-21 22:05:17'),
(249, 'App\\Models\\User', 1, 'user_token', '5bf2b51359999f43dc0f98730e1923eea4f6b9ed733f40719eb458b97b681e17', '[\"*\"]', '2026-04-21 21:13:42', NULL, '2026-04-21 21:13:30', '2026-04-21 21:13:42'),
(250, 'App\\Models\\Student', 2, 'student_token', 'cd3e94db22e514dc69d7ac15524c04c2e918b57de0a92e4d1c113b5c019aa81c', '[\"*\"]', '2026-04-22 02:37:44', NULL, '2026-04-22 02:36:08', '2026-04-22 02:37:44'),
(251, 'App\\Models\\User', 1, 'user_token', '157133e99a6b27bb7efdf7f7e57f2c2b3d7c793d5f51519f786d0658c4bbc9ed', '[\"*\"]', '2026-04-21 22:06:42', NULL, '2026-04-21 22:05:36', '2026-04-21 22:06:42'),
(252, 'App\\Models\\Student', 2, 'student_token', '80f24f1099a10717945899064da0349e7a5213d4d93868acddf644103f8dcfa9', '[\"*\"]', '2026-04-21 23:50:26', NULL, '2026-04-21 22:49:44', '2026-04-21 23:50:26'),
(254, 'App\\Models\\Student', 3, 'student_token', '317563a3230c11288f1ef13c653e3bb09060815db27dbf68cea581dd85e3d474', '[\"*\"]', '2026-04-21 23:17:49', NULL, '2026-04-21 23:13:49', '2026-04-21 23:17:49'),
(256, 'App\\Models\\Student', 3, 'student_token', '0b1332b0609e9ed73f1a4c1f21f816e971fdcee71868363c7a98dec1ee71199a', '[\"*\"]', '2026-04-21 23:28:10', NULL, '2026-04-21 23:19:57', '2026-04-21 23:28:10'),
(258, 'App\\Models\\Student', 3, 'student_token', '7ad9b875e8a35a9c85e55c1145007776a327c57c607b09110ff024cbd99c5780', '[\"*\"]', '2026-04-21 23:32:00', NULL, '2026-04-21 23:31:26', '2026-04-21 23:32:00'),
(260, 'App\\Models\\Student', 2, 'student_token', '6c975b00eebedbef0a33a988784c230f61df270232062ded5e44873ef3fbc842', '[\"*\"]', '2026-04-22 00:11:51', NULL, '2026-04-22 00:11:44', '2026-04-22 00:11:51'),
(261, 'App\\Models\\Instructor', 1, 'instructor_token', '9c07a7df66d6ecf12e08a3cfdb202fe6b96066a363ef166009534df96a92c15b', '[\"*\"]', '2026-04-22 00:18:56', NULL, '2026-04-22 00:18:40', '2026-04-22 00:18:56'),
(262, 'App\\Models\\Student', 3, 'student_token', 'c0d4c828ae6eb771fe548924257030fa026755d468bd8b341c9e630f7505e39d', '[\"*\"]', '2026-04-22 00:20:40', NULL, '2026-04-22 00:19:32', '2026-04-22 00:20:40'),
(263, 'App\\Models\\User', 1, 'user_token', 'a5d9c90191b52f86384709eafe5d724ba8a43ce6b59c88ecfda815acfa55f058', '[\"*\"]', '2026-04-22 02:06:21', NULL, '2026-04-22 00:20:45', '2026-04-22 02:06:21'),
(265, 'App\\Models\\Student', 3, 'student_token', '83f0ce430a83e1aa10366ecd3858aa76ee86a6cfb2e888f3b20ef68b6a05f48a', '[\"*\"]', '2026-04-22 10:14:34', NULL, '2026-04-22 10:13:58', '2026-04-22 10:14:34'),
(267, 'App\\Models\\Student', 3, 'student_token', 'b5856020b1facde028614277c1aaa1bc0533c57fb5a4a6d64fb703b05c2028a0', '[\"*\"]', '2026-04-22 10:18:12', NULL, '2026-04-22 10:15:50', '2026-04-22 10:18:12'),
(269, 'App\\Models\\Guardian', 6, 'guardian_token', 'f602dc4f9d83a889f61463516320d08d08c7cbab071904da107d62517f70952d', '[\"*\"]', '2026-04-22 23:07:28', NULL, '2026-04-22 10:20:08', '2026-04-22 23:07:28'),
(270, 'App\\Models\\Student', 2, 'student_token', '16416987191acabc7fc95c70443cf3247e9d130a51b2717f3a2deaa80898f109', '[\"*\"]', '2026-04-22 18:15:08', NULL, '2026-04-22 17:06:15', '2026-04-22 18:15:08'),
(271, 'App\\Models\\Student', 2, 'student_token', '6b0257426ff3b43b45aea893b33d07d66de6844cedbc85466f13a8c765e76148', '[\"*\"]', '2026-04-22 19:05:23', NULL, '2026-04-22 18:15:17', '2026-04-22 19:05:23'),
(273, 'App\\Models\\Instructor', 1, 'instructor_token', 'a656f98c99a2351c79acefc14a270628a26a8f342d6a1398941c6e52d56859da', '[\"*\"]', '2026-04-22 18:26:44', NULL, '2026-04-22 18:23:49', '2026-04-22 18:26:44'),
(274, 'App\\Models\\Instructor', 1, 'instructor_token', 'a46bfcd55579c375c41d13e017ebfedd28677cc0949060498f969bc4a617cd51', '[\"*\"]', '2026-04-22 23:41:26', NULL, '2026-04-22 23:30:38', '2026-04-22 23:41:26'),
(276, 'App\\Models\\Student', 2, 'student_token', 'd97ba1aead457349472006473e8c4561cd5184a84df2644d627fdf0c84021fcf', '[\"*\"]', '2026-04-22 18:39:55', NULL, '2026-04-22 18:39:44', '2026-04-22 18:39:55'),
(278, 'App\\Models\\Guardian', 4, 'guardian_token', 'bf3929c3de5ec639ac1f65c3f31bc76c734df5992195483ee2d2d3f1c14bcc22', '[\"*\"]', '2026-04-22 19:46:10', NULL, '2026-04-22 19:08:49', '2026-04-22 19:46:10'),
(279, 'App\\Models\\Student', 2, 'student_token', '4da53ae355ff443fe74282c1980dddde25fd9358abc6bdd881488237761110d2', '[\"*\"]', '2026-04-22 20:04:29', NULL, '2026-04-22 19:46:45', '2026-04-22 20:04:29'),
(280, 'App\\Models\\User', 1, 'user_token', '47abd167bc34185fa25df32f7433bd4d309512d75e971d4a42f59de16f3d5d08', '[\"*\"]', '2026-04-22 20:01:59', NULL, '2026-04-22 19:46:57', '2026-04-22 20:01:59'),
(281, 'App\\Models\\Guardian', 4, 'guardian_token', '600bc1a56def0400bd4187b3300edd9123a376bd4769a3b5b8a0668c37c5fdd6', '[\"*\"]', '2026-04-22 21:13:01', NULL, '2026-04-22 20:04:57', '2026-04-22 21:13:01'),
(282, 'App\\Models\\Guardian', 4, 'guardian_token', '13b94a21414c9c6148049e6491cadbcf57c0bb34641400d90a39447ac2dcdf74', '[\"*\"]', '2026-04-22 21:38:52', NULL, '2026-04-22 20:32:59', '2026-04-22 21:38:52'),
(283, 'App\\Models\\Student', 2, 'student_token', '96615e5b5aedbbd8587155d6561dd7467e5f13977e7b59a9ae2472dac29d2425', '[\"*\"]', '2026-04-22 21:26:19', NULL, '2026-04-22 21:13:12', '2026-04-22 21:26:19'),
(284, 'App\\Models\\Guardian', 4, 'guardian_token', '721a2252a4672e5856b44c4f659e377f0eaf9c1a42d02a2c4975af856bf9b944', '[\"*\"]', '2026-04-22 21:33:06', NULL, '2026-04-22 21:26:30', '2026-04-22 21:33:06'),
(285, 'App\\Models\\Student', 2, 'student_token', '7f4cb9199df8925e0128003e6a405c7551edde00fe53638cdd4cb5ed50e91e50', '[\"*\"]', '2026-04-22 21:34:10', NULL, '2026-04-22 21:33:52', '2026-04-22 21:34:10'),
(286, 'App\\Models\\User', 1, 'user_token', 'bf9c5e336cd7076b7d24fc81fea4a492af0a77c4cd82104aae7be1c776e23da0', '[\"*\"]', '2026-04-22 23:05:02', NULL, '2026-04-22 22:11:25', '2026-04-22 23:05:02'),
(287, 'App\\Models\\User', 1, 'user_token', 'cae2a305180907b5d8d823e7e0b745fe23e1efb4b924fc9df63ee587a0001fd6', '[\"*\"]', '2026-04-23 00:42:44', NULL, '2026-04-22 22:14:54', '2026-04-23 00:42:44'),
(289, 'App\\Models\\Instructor', 1, 'instructor_token', '604dfd7529c469fc7f6dec825d738e449b4055ede5ef7e11518d1fc08292f7a0', '[\"*\"]', '2026-04-22 23:26:22', NULL, '2026-04-22 23:07:37', '2026-04-22 23:26:22'),
(290, 'App\\Models\\Instructor', 1, 'instructor_token', '12f921da6640fc929a51250c74d0728a8bf85376537c89691f84426d793e3f73', '[\"*\"]', '2026-04-23 04:16:30', NULL, '2026-04-23 04:13:05', '2026-04-23 04:16:30'),
(293, 'App\\Models\\Instructor', 1, 'instructor_token', 'a894710013f0131a35968ae6d2711d07f1490df35ceae99ea5f78dcada91a6de', '[\"*\"]', '2026-04-22 23:39:02', NULL, '2026-04-22 23:35:35', '2026-04-22 23:39:02'),
(295, 'App\\Models\\Student', 2, 'student_token', '4b45de3cb8158232053074fae49e0c39a3a438b8694f6d51dbc4bba29f9ade86', '[\"*\"]', '2026-04-22 23:38:38', NULL, '2026-04-22 23:37:49', '2026-04-22 23:38:38'),
(297, 'App\\Models\\Student', 3, 'student_token', 'c460b6ac65821908642bc6cc6da4410716d45c9dcad20efa7f636f973275ae60', '[\"*\"]', '2026-04-23 00:03:32', NULL, '2026-04-22 23:57:49', '2026-04-23 00:03:32'),
(298, 'App\\Models\\User', 1, 'user_token', '80fe36101dad63965e576d7bf7f12e4c424db7dc5664db2855266a157e0c4325', '[\"*\"]', '2026-04-23 00:05:34', NULL, '2026-04-23 00:03:39', '2026-04-23 00:05:34'),
(299, 'App\\Models\\Guardian', 4, 'guardian_token', '47d39ee2c30fe669716959800514d5bb5f5d77f4c6ec60591e4f8ae371daee7c', '[\"*\"]', '2026-04-23 19:58:27', NULL, '2026-04-23 18:42:45', '2026-04-23 19:58:27'),
(300, 'App\\Models\\Instructor', 1, 'instructor_token', '36b6b527504e545d985b1f3b591daa4101fb3d3501b94eb7bc7020c17a3585b2', '[\"*\"]', '2026-04-24 03:49:37', NULL, '2026-04-24 02:31:39', '2026-04-24 03:49:37'),
(301, 'App\\Models\\Instructor', 1, 'instructor_token', '2d7399612c2b68b127277c93d6ac01c7d9c279db87f887346f108e7ded912707', '[\"*\"]', '2026-04-24 03:58:28', NULL, '2026-04-24 03:54:06', '2026-04-24 03:58:28'),
(302, 'App\\Models\\Guardian', 4, 'guardian_token', 'afcb8d855536b4f290a1737b50583dcaee444b8701e57aae26f91eaaa758dba9', '[\"*\"]', '2026-04-24 00:24:55', NULL, '2026-04-24 00:17:19', '2026-04-24 00:24:55'),
(304, 'App\\Models\\Instructor', 1, 'instructor_token', 'e710f585be445ee536dc38f9ea0ad1c9e6a693f7b266dac29e0ef5a9a0f2a9fc', '[\"*\"]', '2026-04-24 17:16:42', NULL, '2026-04-24 16:10:53', '2026-04-24 17:16:42'),
(306, 'App\\Models\\Instructor', 1, 'instructor_token', 'debb03b1820c1a638ac5316c8e6332048f341da922d178255a0b0547bc57c12d', '[\"*\"]', '2026-04-24 18:20:31', NULL, '2026-04-24 17:40:53', '2026-04-24 18:20:31'),
(307, 'App\\Models\\Instructor', 1, 'instructor_token', 'baf8c74003e64e8fb17617cf1117d7af185c463d4f7b9603afff7e4d2a3ff467', '[\"*\"]', NULL, NULL, '2026-04-24 18:20:47', '2026-04-24 18:20:47'),
(308, 'App\\Models\\Instructor', 1, 'instructor_token', '2a51e16d1a0e5b2685a62e6b8cde7838a6322f88d57689d6ff9bb7885e8b09ec', '[\"*\"]', NULL, NULL, '2026-04-24 18:21:02', '2026-04-24 18:21:02'),
(311, 'App\\Models\\Instructor', 1, 'instructor_token', 'c6f9447a59a474809cfa85842f6e9ea0d25a4f88d0e73f2ee8ea6d1592bbe665', '[\"*\"]', '2026-04-24 18:49:52', NULL, '2026-04-24 18:35:58', '2026-04-24 18:49:52'),
(312, 'App\\Models\\Student', 2, 'student_token', 'e38aa0131364d57e86e6f24737df984de9525325c908fec1da18f95771cfc7b5', '[\"*\"]', '2026-04-24 18:50:03', NULL, '2026-04-24 18:45:47', '2026-04-24 18:50:04'),
(313, 'App\\Models\\User', 1, 'user_token', 'edb1ba5ec99446ed8e0c6cfb68e6886dc6d0513606113d21d3f28d9f514afe4c', '[\"*\"]', '2026-04-24 19:01:32', NULL, '2026-04-24 18:47:08', '2026-04-24 19:01:32'),
(314, 'App\\Models\\Instructor', 1, 'instructor_token', '0137d0792de09e3edffeecc5ee24e7d31b07f41dce0313887bd369a9dae99f7b', '[\"*\"]', NULL, NULL, '2026-04-24 18:54:24', '2026-04-24 18:54:24'),
(316, 'App\\Models\\Student', 3, 'student_token', '8af4215d39957ded60ac3b070287a64ca20f2b9c02178ad49bf552b1d6081d3d', '[\"*\"]', '2026-04-24 18:55:25', NULL, '2026-04-24 18:55:10', '2026-04-24 18:55:25'),
(317, 'App\\Models\\Instructor', 1, 'instructor_token', '3dbf178ee0f7780d793f06ba0cdd7c0bf30f749b3213ce7ff6ae2d700f0040e5', '[\"*\"]', '2026-04-24 20:26:25', NULL, '2026-04-24 18:55:42', '2026-04-24 20:26:25'),
(318, 'App\\Models\\Student', 2, 'student_token', '182abcfa7d6c56d89ee33b620432df73f104008529773ae4dff9636569dd99c5', '[\"*\"]', '2026-04-24 19:03:53', NULL, '2026-04-24 19:01:54', '2026-04-24 19:03:53'),
(319, 'App\\Models\\Student', 2, 'student_token', '93903b33b0c1e67dca38d6e7629f9d8193a9ced09def4ff79d457efdaa762248', '[\"*\"]', '2026-04-24 19:06:09', NULL, '2026-04-24 19:04:19', '2026-04-24 19:06:09'),
(320, 'App\\Models\\User', 1, 'user_token', 'f47b3dc8f8f078a6a64a6ba35324b28f8be2e26c5e637a41289445a7b58165bf', '[\"*\"]', '2026-04-24 19:08:45', NULL, '2026-04-24 19:05:21', '2026-04-24 19:08:45'),
(321, 'App\\Models\\Student', 2, 'student_token', 'c255f34da0609c8dcb6f0fa59daccad76db16426cc81bbf6199abd3f78740763', '[\"*\"]', '2026-04-24 19:10:40', NULL, '2026-04-24 19:06:20', '2026-04-24 19:10:40'),
(322, 'App\\Models\\Student', 2, 'student_token', '26492eac42d2a83d813fe8b954b1a9b8eda59f25512a87dda4e2b3046cfa3095', '[\"*\"]', '2026-04-24 19:26:00', NULL, '2026-04-24 19:09:17', '2026-04-24 19:26:00'),
(323, 'App\\Models\\User', 1, 'user_token', '40a6b5dfe9cabcce65ec564a5e0f01a334451a2fc649a32f9c2637d97ee563ba', '[\"*\"]', '2026-04-24 19:12:12', NULL, '2026-04-24 19:11:03', '2026-04-24 19:12:12'),
(324, 'App\\Models\\Student', 2, 'student_token', 'cba01955bc35e218263963bf34ae5c5749d3a995c6786b13ec558555670fc9c1', '[\"*\"]', '2026-04-24 19:20:44', NULL, '2026-04-24 19:12:44', '2026-04-24 19:20:44'),
(325, 'App\\Models\\User', 1, 'user_token', 'b1805aa37f929d2199c56fcbfdabd6c2fc85ac05cb9fda5ac97de68d61003683', '[\"*\"]', '2026-04-24 19:26:44', NULL, '2026-04-24 19:26:09', '2026-04-24 19:26:44'),
(326, 'App\\Models\\Student', 2, 'student_token', '434a1375dcd706adcc1b93ba03b9534f4f7188c0ab58bc55778f1424cd704a6d', '[\"*\"]', '2026-04-24 19:31:24', NULL, '2026-04-24 19:27:15', '2026-04-24 19:31:24'),
(327, 'App\\Models\\User', 1, 'user_token', '568dde1f0bdcb16d17764520b72379222cb45ea75a4ae349ab99b561a8a2ee3e', '[\"*\"]', '2026-04-24 19:29:48', NULL, '2026-04-24 19:28:34', '2026-04-24 19:29:48'),
(328, 'App\\Models\\Student', 2, 'student_token', '5d07293d6fd223ac72fcfa25da3995a02cf741cedf3c0fafb0d753aed1ca93a5', '[\"*\"]', '2026-04-24 19:30:51', NULL, '2026-04-24 19:30:08', '2026-04-24 19:30:51'),
(329, 'App\\Models\\User', 1, 'user_token', '879fd828e87025b19e8e43361402a488db25a2753ef9ff407b0e9d44343902ba', '[\"*\"]', '2026-04-24 19:45:19', NULL, '2026-04-24 19:44:33', '2026-04-24 19:45:19'),
(330, 'App\\Models\\Student', 2, 'student_token', '0937feba6a9f06abb670a2453695fbc4bf5eddf90039b233c5414d2d72087bbe', '[\"*\"]', '2026-04-24 19:59:15', NULL, '2026-04-24 19:46:48', '2026-04-24 19:59:15'),
(331, 'App\\Models\\User', 1, 'user_token', '7b3340b440ef6f4124b5d33ca9badd8f2f9a5543bb9cb1d5c5b23428bf0adfdd', '[\"*\"]', '2026-04-24 20:00:40', NULL, '2026-04-24 19:59:32', '2026-04-24 20:00:40'),
(332, 'App\\Models\\Student', 2, 'student_token', 'a9dc74c92764bd51779c8cfff97b160b8530eaaaab97f01b65f3d3987cd52add', '[\"*\"]', '2026-04-24 23:35:23', NULL, '2026-04-24 20:00:54', '2026-04-24 23:35:23'),
(333, 'App\\Models\\Student', 3, 'student_token', 'fb06f5b807fba3e7dd51ba9723178b5d12f9aa8547359e03d8263e0c1f44d14b', '[\"*\"]', '2026-04-24 21:25:37', NULL, '2026-04-24 20:27:41', '2026-04-24 21:25:37'),
(334, 'App\\Models\\Student', 2, 'student_token', '67a7bd6da2663039ad2b6f919b97bafa37447adf1e21c86531a28606c36588bc', '[\"*\"]', '2026-04-24 20:32:27', NULL, '2026-04-24 20:32:05', '2026-04-24 20:32:27'),
(336, 'App\\Models\\Instructor', 1, 'instructor_token', '0ea099a1dc960002802927a5ad25079b6549c53a988d55df391c703c347f4a01', '[\"*\"]', '2026-04-24 21:44:17', NULL, '2026-04-24 21:38:10', '2026-04-24 21:44:17'),
(337, 'App\\Models\\Student', 3, 'student_token', '19aa8a7cba9be468ffcad0e72bedbbeef5322d32274f48a81a87f9fbf796322b', '[\"*\"]', '2026-04-24 22:40:04', NULL, '2026-04-24 21:44:36', '2026-04-24 22:40:04'),
(339, 'App\\Models\\Instructor', 1, 'instructor_token', '16de8918e660efdfe679d25278e4f12c84851d76b4993717631a48db751555e8', '[\"*\"]', '2026-04-24 23:38:52', NULL, '2026-04-24 23:05:03', '2026-04-24 23:38:52'),
(340, 'App\\Models\\User', 1, 'user_token', '08ce28f455732bbf516f3d64c918c91fbb310f7b4c51d4d0edeafcd6e22973fa', '[\"*\"]', '2026-04-24 23:30:15', NULL, '2026-04-24 23:29:47', '2026-04-24 23:30:15'),
(341, 'App\\Models\\Student', 2, 'student_token', 'd30b40af424db8724d5c1893ba041a63627b858da4fada64c0387513862b49b2', '[\"*\"]', '2026-04-25 00:17:23', NULL, '2026-04-24 23:46:17', '2026-04-25 00:17:23'),
(342, 'App\\Models\\Guardian', 4, 'guardian_token', 'e5b6c27f2a980552513cea505616b737887a40dae685bba277f209e7129e58ce', '[\"*\"]', '2026-04-25 00:33:38', NULL, '2026-04-25 00:17:31', '2026-04-25 00:33:38'),
(343, 'App\\Models\\Student', 3, 'student_token', '82f33b071f1e7fc093ea31cacc9986c5fbfbc13da1a9d8634eaafb196a42e90a', '[\"*\"]', '2026-04-25 00:36:07', NULL, '2026-04-25 00:33:50', '2026-04-25 00:36:07'),
(345, 'App\\Models\\Instructor', 1, 'instructor_token', 'f92b868355194d1585d86f25dd46b286d19a2bd7e9d51d0c815c038257e4b641', '[\"*\"]', '2026-04-25 00:47:30', NULL, '2026-04-25 00:43:16', '2026-04-25 00:47:30'),
(347, 'App\\Models\\Student', 3, 'student_token', 'b8e6f4fba4f0e268c315d3114f97b944cc8a9081c6cd83d98798af82619059ae', '[\"*\"]', '2026-04-25 02:36:40', NULL, '2026-04-25 01:03:29', '2026-04-25 02:36:40'),
(348, 'App\\Models\\Student', 3, 'student_token', '3ddaf631a6acf4c5afd1917f3e3ce1b8e3e6e7919882ceb40a99bff910757e12', '[\"*\"]', '2026-04-25 02:45:35', NULL, '2026-04-25 02:36:47', '2026-04-25 02:45:35'),
(349, 'App\\Models\\Student', 3, 'student_token', '918a10f34a1642f8be08129c0fbbf03468a5eb527807e07dc6ac0db233a8e0e0', '[\"*\"]', '2026-04-25 05:17:10', NULL, '2026-04-25 02:45:43', '2026-04-25 05:17:10'),
(350, 'App\\Models\\Guardian', 4, 'guardian_token', 'b8c62151d758c8b4c5bc1b0e469b2939c75383b50ff936505ae642986f24ffce', '[\"*\"]', '2026-04-25 06:16:28', NULL, '2026-04-25 05:17:19', '2026-04-25 06:16:28'),
(351, 'App\\Models\\Student', 3, 'student_token', '1afc136e813795a3683603f279407cca3ebd4583f2b5152767a9906cd7522ef0', '[\"*\"]', '2026-04-25 06:23:34', NULL, '2026-04-25 06:16:32', '2026-04-25 06:23:34'),
(353, 'App\\Models\\Guardian', 4, 'guardian_token', '04ab389baf1f8c0c4b4c2208e63bc3be8b6ae5c481722957485fa72b2451e5eb', '[\"*\"]', '2026-04-25 16:04:09', NULL, '2026-04-25 14:42:58', '2026-04-25 16:04:09'),
(354, 'App\\Models\\Student', 3, 'student_token', 'f72f49949cfbfe7dbbfcfc543866cc5cc2a0bc779c7a195c225ba8ed1c768341', '[\"*\"]', '2026-04-25 16:05:58', NULL, '2026-04-25 16:04:19', '2026-04-25 16:05:58'),
(356, 'App\\Models\\Student', 3, 'student_token', 'f949a91c1fd3b3682809b2b78c62f5cda6e1d8418f0ca6fe751a0aefc7070a85', '[\"*\"]', '2026-04-25 17:53:14', NULL, '2026-04-25 16:42:15', '2026-04-25 17:53:14');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(357, 'App\\Models\\Guardian', 4, 'guardian_token', 'fbafa84bef53095c978c123abdb85f764a4609a03b73f01f4e9ee79beef22b16', '[\"*\"]', '2026-04-25 18:57:58', NULL, '2026-04-25 17:53:19', '2026-04-25 18:57:58'),
(358, 'App\\Models\\Student', 3, 'student_token', '862c0fe49192f9437e760c6b04221d2ecf1854893b6a692afee34fb2fc991356', '[\"*\"]', '2026-04-25 18:59:33', NULL, '2026-04-25 18:58:13', '2026-04-25 18:59:33'),
(359, 'App\\Models\\Student', 3, 'student_token', 'fe00bfc71ba0c5975c8f202f61e44313f8127da34365161f0482edc353475bea', '[\"*\"]', '2026-04-25 19:21:06', NULL, '2026-04-25 19:19:13', '2026-04-25 19:21:06'),
(360, 'App\\Models\\Guardian', 6, 'guardian_token', '6d32c86ffd6970f1afb9b4da24437310b291faec2877ce6ae63cb07c624dd9a4', '[\"*\"]', '2026-04-25 19:22:26', NULL, '2026-04-25 19:21:12', '2026-04-25 19:22:26'),
(361, 'App\\Models\\Instructor', 1, 'instructor_token', '252e0c746785974ef84c2e8cce2834d90cd408c745ff6a846c0e0fbf3d599fa1', '[\"*\"]', '2026-04-25 19:23:52', NULL, '2026-04-25 19:22:56', '2026-04-25 19:23:52'),
(362, 'App\\Models\\User', 1, 'user_token', '5ba61711c3c7ab142a6a2347a76ccdd1a06b03bc45df6896a620719a93aa2e40', '[\"*\"]', '2026-04-25 19:33:03', NULL, '2026-04-25 19:24:04', '2026-04-25 19:33:03'),
(363, 'App\\Models\\Student', 2, 'student_token', '035397c613cf83a8d421e02d498ea611425407e0fd9107c0edc4667dcce20ddb', '[\"*\"]', '2026-04-25 19:52:37', NULL, '2026-04-25 19:46:26', '2026-04-25 19:52:37'),
(364, 'App\\Models\\User', 1, 'user_token', '104f2bd021b292a83799680bf870503b462eac31dde94acfd6e7bec40db1c664', '[\"*\"]', '2026-04-25 19:53:49', NULL, '2026-04-25 19:52:59', '2026-04-25 19:53:49'),
(365, 'App\\Models\\User', 1, 'user_token', '84c72d0821043c6d43dd8ffd95f22209c37223bb8618fa50375b1c99f0688ccc', '[\"*\"]', '2026-04-25 21:36:25', NULL, '2026-04-25 21:36:03', '2026-04-25 21:36:25'),
(366, 'App\\Models\\Student', 2, 'student_token', '0b988c161ac6b95d6d08d96ef844682f4fe98df72c73dc78f53fd1d434589886', '[\"*\"]', '2026-04-25 22:10:34', NULL, '2026-04-25 21:38:17', '2026-04-25 22:10:34'),
(367, 'App\\Models\\Guardian', 4, 'guardian_token', 'a6cdc800e3fd1a02325ddcdc1da322772f41dd11ef788b78e55512931a530844', '[\"*\"]', '2026-04-25 22:18:30', NULL, '2026-04-25 22:11:13', '2026-04-25 22:18:30'),
(368, 'App\\Models\\Instructor', 1, 'instructor_token', '0dda2a28ea1af3e9557683b24a7335b6ddd1938f7f448aa1777e6ec1ec7caf50', '[\"*\"]', '2026-04-25 22:19:07', NULL, '2026-04-25 22:18:50', '2026-04-25 22:19:07'),
(369, 'App\\Models\\Instructor', 1, 'instructor_token', '57bf495c2f4c3de16987b634a7cfe9bfabd95b7d727a5bb8eb3456a95cc121f4', '[\"*\"]', '2026-04-25 22:23:26', NULL, '2026-04-25 22:20:26', '2026-04-25 22:23:26'),
(371, 'App\\Models\\Student', 3, 'student_token', '01115ecf4e8f16bb08e8c5b299bc53eaa841d23329224561cb3baa5d3b012e70', '[\"*\"]', '2026-04-27 16:01:59', NULL, '2026-04-27 10:13:05', '2026-04-27 16:01:59'),
(373, 'App\\Models\\Instructor', 1, 'instructor_token', '6da6ba37db65807f863fca65c90b5226635ed85381f96bcbac0d55e352f5dbaf', '[\"*\"]', '2026-04-27 16:03:53', NULL, '2026-04-27 16:03:46', '2026-04-27 16:03:53'),
(374, 'App\\Models\\Guardian', 4, 'guardian_token', '7f32add03322a987645969570ebe98212cc625309b629137228b512734b156e9', '[\"*\"]', '2026-04-27 16:06:41', NULL, '2026-04-27 16:04:36', '2026-04-27 16:06:41'),
(377, 'App\\Models\\User', 1, 'user_token', '6cf1fb2b626e9765d919eb7f230ab85c4795c1356bb6bca9e992665b20802e7d', '[\"*\"]', '2026-04-27 20:13:43', NULL, '2026-04-27 19:08:34', '2026-04-27 20:13:43'),
(378, 'App\\Models\\Student', 2, 'student_token', 'eaff2d7b990ba1486cf8ae55d5784b5098ba58c4b6ea06d4acac8e8d64508d99', '[\"*\"]', '2026-04-27 20:00:17', NULL, '2026-04-27 19:51:07', '2026-04-27 20:00:17'),
(379, 'App\\Models\\Student', 2, 'student_token', 'c078999c188f3a8ed052d140a84a712b98937fa4b082fa56303e48ec2c58834e', '[\"*\"]', '2026-04-27 20:33:19', NULL, '2026-04-27 20:14:30', '2026-04-27 20:33:19'),
(380, 'App\\Models\\User', 1, 'user_token', 'dd75c3726f711335e1f65d25d61a3a60df278319ee7582ba65d10eda9775e0d6', '[\"*\"]', '2026-04-27 20:36:00', NULL, '2026-04-27 20:34:11', '2026-04-27 20:36:00'),
(381, 'App\\Models\\Student', 2, 'student_token', '9c4b61076b76169566cd2b960bb313a34ca5e089fe90abc5ee7a7dd58f3b2252', '[\"*\"]', '2026-04-27 20:50:38', NULL, '2026-04-27 20:36:32', '2026-04-27 20:50:38'),
(382, 'App\\Models\\User', 1, 'user_token', 'a2d7a58265b02f0a2a50ac315311d7d56983f84c900e330e02c5573467d5bc07', '[\"*\"]', '2026-04-27 20:56:55', NULL, '2026-04-27 20:50:50', '2026-04-27 20:56:55'),
(383, 'App\\Models\\Student', 2, 'student_token', 'a019a664d59d516e87d6839283e746c387f646596f3492bcebc7b3126c0d8ea8', '[\"*\"]', '2026-04-27 20:58:19', NULL, '2026-04-27 20:57:32', '2026-04-27 20:58:19'),
(384, 'App\\Models\\User', 1, 'user_token', 'e73e8b6f864f1158864f35a72d8fbf8fa6ab01eda80039f9f643590fbc85af4e', '[\"*\"]', '2026-04-27 21:47:03', NULL, '2026-04-27 21:09:36', '2026-04-27 21:47:03'),
(385, 'App\\Models\\Student', 2, 'student_token', 'e2a5398705dc2fd1e1366b877d8d3712016b9d00128aa73765e47b3168c53212', '[\"*\"]', '2026-04-27 21:48:31', NULL, '2026-04-27 21:47:24', '2026-04-27 21:48:31'),
(386, 'App\\Models\\User', 1, 'user_token', '70de99e852fb8f928237b91621c8659ca3add26f3bf751180e4ae49f89cf9655', '[\"*\"]', '2026-04-27 21:58:37', NULL, '2026-04-27 21:48:40', '2026-04-27 21:58:37'),
(387, 'App\\Models\\Student', 2, 'student_token', '0ff87faefa134e09152deacf9dfe645b66a5fe81e2ea835138089b421859dabf', '[\"*\"]', '2026-04-27 22:39:23', NULL, '2026-04-27 21:59:32', '2026-04-27 22:39:23'),
(388, 'App\\Models\\Student', 1, 'student_token', '724bbc05b229c96bd09635e3b4c1baa0b66a3c52841c667f23e148184318b14f', '[\"*\"]', '2026-04-27 22:59:08', NULL, '2026-04-27 22:43:09', '2026-04-27 22:59:08'),
(389, 'App\\Models\\User', 1, 'user_token', '044f2c119dd7d871e76c4cd7e430628ee62cf73e96728b6c8ef9f50e805693e7', '[\"*\"]', '2026-04-27 23:06:13', NULL, '2026-04-27 23:00:04', '2026-04-27 23:06:13'),
(390, 'App\\Models\\User', 1, 'user_token', '648955cb80dc21dbb0731944c9599fb8fc612cef389c563a6478688139e4939a', '[\"*\"]', '2026-04-27 23:02:01', NULL, '2026-04-27 23:01:57', '2026-04-27 23:02:01'),
(391, 'App\\Models\\Instructor', 1, 'instructor_token', 'df4a54e44198fb89d36ee3015164c5169ffd0a43ed1b2d9de5ac3453569a3afd', '[\"*\"]', '2026-04-27 23:26:16', NULL, '2026-04-27 23:09:09', '2026-04-27 23:26:16'),
(392, 'App\\Models\\Student', 2, 'student_token', '33be69577252b7b73e8888c2ebb4fa0047abb30a86df27bc8e2dec3dfe038dc0', '[\"*\"]', '2026-04-28 00:05:06', NULL, '2026-04-27 23:41:22', '2026-04-28 00:05:06'),
(393, 'App\\Models\\Guardian', 4, 'guardian_token', 'b5d25abaaa6a846ab59e4b5639aef8d72e1916dff0f832d102caced27600b778', '[\"*\"]', '2026-04-28 01:06:33', NULL, '2026-04-28 00:05:13', '2026-04-28 01:06:33'),
(394, 'App\\Models\\Student', 2, 'student_token', '6af9c84535e7b6f4bfc44a44cfae1fbc762013a0347e898061da8e6389d1ba21', '[\"*\"]', '2026-04-28 01:37:51', NULL, '2026-04-28 00:41:08', '2026-04-28 01:37:51'),
(395, 'App\\Models\\Student', 2, 'student_token', '9ca541063a90538ebe62eccd5164ae63346dd7072e04dec971f9916520bec973', '[\"*\"]', '2026-04-28 01:17:08', NULL, '2026-04-28 01:08:16', '2026-04-28 01:17:08'),
(396, 'App\\Models\\Student', 2, 'student_token', '2b576d96ba4f8cc451f0e99dab68b1bc02cf262b0f281cd7d7800a1aba64b7c4', '[\"*\"]', '2026-04-28 21:28:03', NULL, '2026-04-28 01:22:03', '2026-04-28 21:28:03'),
(399, 'App\\Models\\Student', 2, 'student_token', '02b3fcfa7872cc1cafce55aabfc061bc7ffb49a3d6e995a4757c6fae87cd5d7b', '[\"*\"]', '2026-04-28 18:44:44', NULL, '2026-04-28 18:44:41', '2026-04-28 18:44:44'),
(400, 'App\\Models\\User', 1, 'user_token', '9e651cc1ecdb9244e27a0f44d8fe3b0f930f9f9cbcb3c195ccdc08d8e9dce4fa', '[\"*\"]', '2026-04-28 21:38:37', NULL, '2026-04-28 21:28:20', '2026-04-28 21:38:37'),
(401, 'App\\Models\\User', 1, 'user_token', '9901dbf06c5004585a3e062d51906c9bd1fde6048c65fec360c2341a8ddca6bf', '[\"*\"]', '2026-04-28 21:43:28', NULL, '2026-04-28 21:38:43', '2026-04-28 21:43:28'),
(402, 'App\\Models\\User', 1, 'user_token', '3b525119e253937888a2c3619f8c6ce21100dbeef8df97dee357083087929a1c', '[\"*\"]', '2026-04-28 21:49:05', NULL, '2026-04-28 21:43:34', '2026-04-28 21:49:05'),
(404, 'App\\Models\\User', 2, 'user_token', 'e1b85c3a9ec0ab6c13e65185e32cbca86dbce88fbd55c01697025e800eb0bc70', '[\"*\"]', '2026-04-28 21:57:54', NULL, '2026-04-28 21:56:27', '2026-04-28 21:57:54'),
(405, 'App\\Models\\User', 1, 'user_token', '66796f5627792af28cb87c24318a61a3d7ce88f25c4c7f2537d1f33df839abe4', '[\"*\"]', '2026-04-28 22:07:43', NULL, '2026-04-28 21:58:26', '2026-04-28 22:07:43'),
(406, 'App\\Models\\User', 2, 'user_token', '513628a04c0816fd2aef3770bf23c35132e956b39faadf7da2a4e0cb4fbc26a1', '[\"*\"]', '2026-04-28 22:10:04', NULL, '2026-04-28 22:08:07', '2026-04-28 22:10:04'),
(407, 'App\\Models\\User', 1, 'user_token', '08c7d5929b377154d0f1a85274430b7a36428ab6897bcb32ca299c05ef762a89', '[\"*\"]', '2026-04-28 23:10:43', NULL, '2026-04-28 22:10:43', '2026-04-28 23:10:43'),
(408, 'App\\Models\\User', 2, 'user_token', 'e33aaefcfe4766d7f029f4cc9e94c4c01c05111e118f37214280fe0c1525cab2', '[\"*\"]', '2026-04-28 23:20:02', NULL, '2026-04-28 23:11:11', '2026-04-28 23:20:02'),
(409, 'App\\Models\\User', 1, 'user_token', 'db297668686e4f9d0a3e5f30e882dcefbf919025aec3d8d41ff113e5c2523729', '[\"*\"]', '2026-04-29 17:59:05', NULL, '2026-04-28 23:23:41', '2026-04-29 17:59:05'),
(411, 'App\\Models\\User', 1, 'user_token', '56b20fa10f9c07bbb2050d6831eb4f6be70a4778dac21471eca943f3a70dd093', '[\"*\"]', '2026-04-29 00:26:53', NULL, '2026-04-29 00:26:21', '2026-04-29 00:26:53'),
(412, 'App\\Models\\Student', 3, 'student_token', 'c4659bb5a9934d6ec7e9cdb45aab5f29d7edffa3f02c020f2307a0c0fac83731', '[\"*\"]', '2026-04-29 00:30:49', NULL, '2026-04-29 00:30:08', '2026-04-29 00:30:49'),
(413, 'App\\Models\\Student', 3, 'student_token', '19d830a42036b8c5b48ff911613bca59b0f4219ac7897f01e2a06366c5606e6b', '[\"*\"]', '2026-04-29 16:30:32', NULL, '2026-04-29 16:28:22', '2026-04-29 16:30:32'),
(414, 'App\\Models\\User', 2, 'user_token', 'c2e32a96111ce8452dc0839d8b0c366f2a22e26fb9c248b507625dd2b3b9b287', '[\"*\"]', '2026-04-29 18:00:49', NULL, '2026-04-29 17:59:23', '2026-04-29 18:00:49'),
(415, 'App\\Models\\User', 1, 'user_token', '5cf28dd515fcdb1129ab2b1b58bfdc54a8770952fc0a24d03c19d144a1b9cb62', '[\"*\"]', '2026-04-29 18:04:37', NULL, '2026-04-29 18:04:01', '2026-04-29 18:04:37'),
(416, 'App\\Models\\User', 2, 'user_token', '3a4a20b7ac003a968527ab34de677f4f1f34ad58d19fa95dd10f47268c806612', '[\"*\"]', '2026-04-29 18:05:05', NULL, '2026-04-29 18:04:58', '2026-04-29 18:05:05'),
(417, 'App\\Models\\User', 1, 'user_token', 'fc4d96540588192a42cc5c94a9c34cc65f81179cb5fbb7e03c7cea277b9fec86', '[\"*\"]', '2026-04-29 18:20:59', NULL, '2026-04-29 18:05:21', '2026-04-29 18:20:59'),
(418, 'App\\Models\\User', 2, 'user_token', 'a04f3acfa43689d0a0a5ae68ae94f85119bd296090581c84d6f10a63c3cf75b5', '[\"*\"]', '2026-04-29 18:29:03', NULL, '2026-04-29 18:21:32', '2026-04-29 18:29:03'),
(419, 'App\\Models\\User', 1, 'user_token', '65f5a79bd2d31fcdc7ae54ec69beb9c555190d7fa839cc5444213ad5e52cc10b', '[\"*\"]', '2026-04-29 19:01:04', NULL, '2026-04-29 18:39:29', '2026-04-29 19:01:04'),
(420, 'App\\Models\\User', 2, 'user_token', '327ae06b22037b58b7f68d6cddd3b54ba5c3788ba8ff57b5b7444e5bf1508dc3', '[\"*\"]', '2026-04-29 19:01:48', NULL, '2026-04-29 19:01:21', '2026-04-29 19:01:48'),
(421, 'App\\Models\\User', 1, 'user_token', 'd03dc3a1ade4b898b3bb986112727cb4d47a503d4c524a0146b8b1f6e733c49c', '[\"*\"]', '2026-04-29 20:57:56', NULL, '2026-04-29 19:15:06', '2026-04-29 20:57:56'),
(422, 'App\\Models\\User', 1, 'user_token', '6595021e3c0ee5dd94f49a6d374d6dfdbddf7b91fa720b4fc6ea4469921dfe5e', '[\"*\"]', '2026-04-29 21:17:19', NULL, '2026-04-29 20:58:12', '2026-04-29 21:17:19'),
(427, 'App\\Models\\User', 2, 'user_token', '4df2237d607fec2a49d0bc4320192f73766590beed62fef67e47e5917b25e389', '[\"*\"]', '2026-04-29 21:24:23', NULL, '2026-04-29 21:23:28', '2026-04-29 21:24:23'),
(428, 'App\\Models\\User', 1, 'user_token', 'fcf120ecdd794177ee07a691061096c5e197717bd233a7507723ec118b47941d', '[\"*\"]', '2026-04-29 22:38:19', NULL, '2026-04-29 21:24:42', '2026-04-29 22:38:19'),
(429, 'App\\Models\\User', 1, 'user_token', '2dacb39f4de2e83a6a1b2d080190a30a44212011544b7f14897127098706e62b', '[\"*\"]', '2026-04-29 21:48:30', NULL, '2026-04-29 21:48:06', '2026-04-29 21:48:30'),
(430, 'App\\Models\\User', 2, 'user_token', '6d64ee8e8588804fdbf2c141c2b22ca0e1c5dc19e3b8db1e724fc56b7757ebb6', '[\"*\"]', '2026-04-29 22:39:58', NULL, '2026-04-29 22:39:24', '2026-04-29 22:39:58'),
(431, 'App\\Models\\User', 1, 'user_token', 'fdfdf508d17f83632439c341a5beb72ce4e25fa386b49e0a63d50919f60454c7', '[\"*\"]', '2026-04-29 23:03:06', NULL, '2026-04-29 22:45:06', '2026-04-29 23:03:06'),
(432, 'App\\Models\\User', 1, 'user_token', 'da3620c1edbeaa18cc9c3068543bda0b599f024b863600e735fe76d5b410fb2b', '[\"*\"]', '2026-04-30 19:35:03', NULL, '2026-04-29 23:06:06', '2026-04-30 19:35:03'),
(433, 'App\\Models\\User', 1, 'user_token', '29c81bc689c7461a7d5a31cf148d458432c6949b40803592b8ef223384ee2367', '[\"*\"]', '2026-04-29 23:52:20', NULL, '2026-04-29 23:52:14', '2026-04-29 23:52:20'),
(435, 'App\\Models\\User', 7, 'user_token', 'da3a891bbbcce864f2e1f3a3882695366dc701f5d66483e6f9a5b2030634a782', '[\"*\"]', '2026-04-30 00:40:14', NULL, '2026-04-30 00:15:50', '2026-04-30 00:40:14'),
(436, 'App\\Models\\User', 1, 'user_token', '2c2441b4857a2b35e43361e0f501023f9e52b9630f871c4b44e660cee0fed7f0', '[\"*\"]', '2026-04-30 01:01:56', NULL, '2026-04-30 00:59:04', '2026-04-30 01:01:56'),
(439, 'App\\Models\\User', 1, 'user_token', '32b5d4329f9fe5433525e7bebe8546ad5095fd6dfe05f20c0b16c22036b9ed1b', '[\"*\"]', '2026-04-30 16:52:20', NULL, '2026-04-30 16:38:43', '2026-04-30 16:52:20'),
(440, 'App\\Models\\Student', 2, 'student_token', 'bbbc8bce99f78e20384f352d182e4f70fd5ba7f3e5b523ca315205915a947137', '[\"*\"]', '2026-04-30 19:42:42', NULL, '2026-04-30 19:35:24', '2026-04-30 19:42:42'),
(441, 'App\\Models\\Student', 2, 'student_token', 'da9da1ce246a788c0e8ef76953f1393a8eb25286e62ef0e67c5a82baee812816', '[\"*\"]', '2026-04-30 19:49:36', NULL, '2026-04-30 19:42:52', '2026-04-30 19:49:36'),
(442, 'App\\Models\\Student', 2, 'student_token', '58b54550988a63d9499cd08e77016daf85c8f89dab645fa71953097d7fa4a9e9', '[\"*\"]', '2026-04-30 19:58:16', NULL, '2026-04-30 19:49:49', '2026-04-30 19:58:16'),
(443, 'App\\Models\\Student', 2, 'student_token', 'aad674bc290b383052715af89c6d3df105390ab9659da581cbc9d33af0c9e7fc', '[\"*\"]', '2026-04-30 20:17:20', NULL, '2026-04-30 19:58:24', '2026-04-30 20:17:20'),
(444, 'App\\Models\\Student', 2, 'student_token', 'fe27fa3ebcc886fcbe269f1c4264d8b5cbc789b38cce1310c163f342e4b6b63b', '[\"*\"]', '2026-04-30 21:09:15', NULL, '2026-04-30 20:18:39', '2026-04-30 21:09:15'),
(445, 'App\\Models\\Guardian', 4, 'guardian_token', '6cb0f780a3ed5e308548d883031f9a51e27f6719a08b684a0853ec7f07c416af', '[\"*\"]', '2026-04-30 21:12:17', NULL, '2026-04-30 21:09:28', '2026-04-30 21:12:17'),
(446, 'App\\Models\\Guardian', 4, 'guardian_token', '8e23267f8a1a9f6fba2b20ab94492a7dcba11e7b343d492530d850e2b1c5d3b7', '[\"*\"]', '2026-04-30 21:27:46', NULL, '2026-04-30 21:24:08', '2026-04-30 21:27:46'),
(447, 'App\\Models\\Guardian', 4, 'guardian_token', 'a2a838ddfa4343d31e389a0ae799418f352b98446df87a796f0872a64e8622a2', '[\"*\"]', '2026-04-30 21:41:14', NULL, '2026-04-30 21:28:36', '2026-04-30 21:41:14'),
(448, 'App\\Models\\Instructor', 1, 'instructor_token', '99ebd2cc318116ace9621dfb47dd9cd6e895d6d4b0df464c231c07cf5757fd9c', '[\"*\"]', '2026-04-30 21:42:43', NULL, '2026-04-30 21:42:02', '2026-04-30 21:42:43'),
(449, 'App\\Models\\Instructor', 1, 'instructor_token', 'cd163d5090d86f2875d55ccf80e1ca87f2f5aa0c7e9cd9e07ad7e106f315def1', '[\"*\"]', '2026-04-30 22:06:54', NULL, '2026-04-30 21:45:13', '2026-04-30 22:06:54'),
(452, 'App\\Models\\User', 1, 'user_token', '319cbd6aea6ebce285b90d8f79f48acfde1241c777d4e71f5a2b782d04b7f673', '[\"*\"]', '2026-05-01 09:57:09', NULL, '2026-05-01 09:53:39', '2026-05-01 09:57:09'),
(454, 'App\\Models\\Student', 3, 'student_token', '5080254a5e669c1b800b1b9cb194336c0853a64f21205a6552a3ef701e281c7f', '[\"*\"]', '2026-05-01 18:48:55', NULL, '2026-05-01 18:41:06', '2026-05-01 18:48:55'),
(455, 'App\\Models\\Guardian', 4, 'guardian_token', 'c7fe5eb76d40511923f63214e53a1eb803651bb5e84b4b9c3845387f7d201141', '[\"*\"]', '2026-05-03 16:29:15', NULL, '2026-05-03 16:26:02', '2026-05-03 16:29:15'),
(458, 'App\\Models\\Guardian', 4, 'guardian_token', 'dfba25bd64ddbc480657f1d3fb50ad191e9cd8e1c4e11eba25cd5db03af11a07', '[\"*\"]', '2026-05-03 16:56:55', NULL, '2026-05-03 16:31:51', '2026-05-03 16:56:55'),
(459, 'App\\Models\\Guardian', 4, 'guardian_token', '8e661f87f1ac175fa880f41a69233412ca00f643b24b519a34f2df702b17788e', '[\"*\"]', '2026-05-03 16:57:09', NULL, '2026-05-03 16:56:59', '2026-05-03 16:57:09'),
(461, 'App\\Models\\Guardian', 4, 'guardian_token', '3ddb1412efccf25e53a0ad7c12ca2d9d079d6efcbb583acc885d05811c4001c6', '[\"*\"]', '2026-05-03 17:06:21', NULL, '2026-05-03 16:58:39', '2026-05-03 17:06:21'),
(462, 'App\\Models\\Student', 3, 'student_token', 'b3d8878c29e5674b002ecf5328eaf1406c058fe1841e4e959b7415f6f7d6874b', '[\"*\"]', '2026-05-03 17:06:38', NULL, '2026-05-03 17:06:27', '2026-05-03 17:06:38'),
(464, 'App\\Models\\Guardian', 4, 'guardian_token', '69d891ab0f3848c12ac970f56aac6cc11424bf05ef420261da971d6ec4135cd9', '[\"*\"]', '2026-05-03 17:31:46', NULL, '2026-05-03 17:10:35', '2026-05-03 17:31:46'),
(466, 'App\\Models\\Guardian', 4, 'guardian_token', '62b6885d3e858ad38c6c0e0d90dfc4c7e36df0ebf8199115865050f8c38a2888', '[\"*\"]', '2026-05-03 17:49:04', NULL, '2026-05-03 17:33:44', '2026-05-03 17:49:04'),
(467, 'App\\Models\\User', 1, 'user_token', 'eddfca35351ea8e48f936590410b4d0e299bf49ea3eb7a6b1337b9e8ea8e1d13', '[\"*\"]', '2026-05-06 16:45:15', NULL, '2026-05-03 23:18:19', '2026-05-06 16:45:15'),
(468, 'App\\Models\\Guardian', 4, 'guardian_token', '9d9e018b964395f894cfe8095907678a0714c184835f180cdcd141d71fb94bbb', '[\"*\"]', '2026-05-04 16:10:19', NULL, '2026-05-04 16:08:14', '2026-05-04 16:10:19'),
(469, 'App\\Models\\User', 1, 'user_token', 'f0a4996dda2fe0b1caecd846440f4e871b694c3cd5e5e893cf6f15c828ecaabb', '[\"*\"]', '2026-05-05 13:24:03', NULL, '2026-05-04 18:39:39', '2026-05-05 13:24:03'),
(473, 'App\\Models\\User', 1, 'user_token', '3fc61f3240d6d26a2d171a050a960e36b0ebfa4155049666b0c37c0cbcf28fdd', '[\"*\"]', '2026-05-06 17:31:24', NULL, '2026-05-05 19:11:39', '2026-05-06 17:31:24'),
(475, 'App\\Models\\Student', 3, 'student_token', '43dccfb65bfaca253f8cebb06fcf126618f2e8df820e40358a42f264ea0f4ed0', '[\"*\"]', '2026-05-06 16:29:58', NULL, '2026-05-06 16:29:16', '2026-05-06 16:29:58'),
(476, 'App\\Models\\Guardian', 4, 'guardian_token', '09d0b11bb9a59f927cd50d43f1ae20b713d535db5fe78f157b7e346a195cd558', '[\"*\"]', '2026-05-06 16:31:20', NULL, '2026-05-06 16:30:03', '2026-05-06 16:31:20'),
(477, 'App\\Models\\Student', 6, 'student-auth-token', '73719b4b136b79716b3f2875973034e23329447303e6ad8f5260ff48070c9ff1', '[\"*\"]', NULL, NULL, '2026-05-06 16:45:18', '2026-05-06 16:45:18'),
(478, 'App\\Models\\Student', 2, 'student_token', '26fcf4f19d46c311f34be47fdb720f17ce59c771e5aec78e031aa473b675d475', '[\"*\"]', '2026-05-06 17:33:49', NULL, '2026-05-06 17:31:47', '2026-05-06 17:33:49'),
(479, 'App\\Models\\Guardian', 4, 'guardian_token', 'bea469e878d49acb88d4c830174e547f40c39b5d22621340c4a4afa77727108b', '[\"*\"]', '2026-05-06 18:09:25', NULL, '2026-05-06 17:34:12', '2026-05-06 18:09:25'),
(480, 'App\\Models\\Guardian', 4, 'guardian_token', 'e9aa67094710aaebb3a2d666a63a88d29e1c8209ef8cd73b747bfad3d330c298', '[\"*\"]', '2026-05-06 18:11:20', NULL, '2026-05-06 18:10:40', '2026-05-06 18:11:20'),
(481, 'App\\Models\\User', 1, 'user_token', '573a982365d9e0caefdb2768e58344e28508f807efe3954a617be3cef0bef33f', '[\"*\"]', '2026-05-06 18:13:41', NULL, '2026-05-06 18:12:54', '2026-05-06 18:13:41'),
(482, 'App\\Models\\Student', 2, 'student_token', '03a37303dd0ffb32744fedae58612f0ea743d1ab28d637101d073b2ec1026404', '[\"*\"]', '2026-05-06 18:15:35', NULL, '2026-05-06 18:14:14', '2026-05-06 18:15:35'),
(483, 'App\\Models\\Guardian', 4, 'guardian_token', '905497fad1cd4513eaa50d7deb8bf19df0d68e9dfe3279fdc96a99fc609918c7', '[\"*\"]', '2026-05-06 18:54:20', NULL, '2026-05-06 18:15:45', '2026-05-06 18:54:20'),
(484, 'App\\Models\\Student', 1, 'student_token', '252ed57f24d3e1614b7ecefd13f26caea133dbba9efcebe4d86a9ddec464b239', '[\"*\"]', '2026-05-07 20:24:29', NULL, '2026-05-06 18:59:11', '2026-05-07 20:24:29'),
(485, 'App\\Models\\User', 1, 'user_token', 'b55dbc7134eefbb8cabdfeeef0e9300628e6d371319c152880ac75e34d336373', '[\"*\"]', '2026-05-06 19:11:53', NULL, '2026-05-06 19:09:38', '2026-05-06 19:11:53'),
(487, 'App\\Models\\User', 1, 'user_token', '974a3c624ef911694fdac58375c267072e7d7a5c24187036e54a42c471f12fb7', '[\"*\"]', '2026-07-27 18:38:12', NULL, '2026-05-07 17:45:54', '2026-07-27 18:38:12'),
(489, 'App\\Models\\User', 1, 'user_token', 'e2f5fc3f92537462c0bfde42b6658ef7fd9f60a6ff1e3cac5b557510137fdb97', '[\"*\"]', '2026-05-07 20:27:10', NULL, '2026-05-07 20:27:05', '2026-05-07 20:27:10'),
(490, 'App\\Models\\User', 1, 'user_token', '6fe50b93a82cbaac7b69fba09d9a3d04c17adf5f6d5b6f801704557fd40682ef', '[\"*\"]', '2026-05-07 21:29:11', NULL, '2026-05-07 21:29:05', '2026-05-07 21:29:11'),
(492, 'App\\Models\\Instructor', 1, 'instructor_token', '5b8d53192c59eceb30b27d529e3c3a3af163fe2d1b59146f834d3a3689394736', '[\"*\"]', '2026-05-11 16:18:31', NULL, '2026-05-11 16:18:22', '2026-05-11 16:18:31'),
(494, 'App\\Models\\User', 1, 'user_token', 'c29378b457b521996966f153ee94029d2fab41bf7a86b431d6d2dcdb132b1a7b', '[\"*\"]', '2026-05-11 18:28:39', NULL, '2026-05-11 18:28:15', '2026-05-11 18:28:39'),
(495, 'App\\Models\\User', 1, 'user_token', '886bcc3637f8bfb87e8799d642cde3f7fd7fa06d37e35babb6b8d3c22496cd19', '[\"*\"]', '2026-05-11 19:26:25', NULL, '2026-05-11 19:26:17', '2026-05-11 19:26:25'),
(498, 'App\\Models\\Student', 1, 'student_token', 'a45d8b94d9834e609175cbc55c19b2f14b38594091b511ce5d43911819f5e16c', '[\"*\"]', '2026-05-13 16:56:05', NULL, '2026-05-13 16:54:56', '2026-05-13 16:56:05'),
(500, 'App\\Models\\Student', 3, 'student_token', 'a8239c05603683c5d2274f82e1d7503ca983ea211f51478331087dc76ae55226', '[\"*\"]', '2026-05-13 17:31:40', NULL, '2026-05-13 17:30:16', '2026-05-13 17:31:40'),
(503, 'App\\Models\\Student', 3, 'student_token', '5e6a11ec3080062cbd5e6db020d7dfc999a041853cfbb6211c652d94fbc10287', '[\"*\"]', '2026-05-13 20:51:47', NULL, '2026-05-13 20:30:41', '2026-05-13 20:51:47'),
(506, 'App\\Models\\Student', 3, 'student_token', '6cda7c8868e4adb5c52ca117d7403e389ef14882cb0b608dfc1e80254eb4cf1c', '[\"*\"]', '2026-05-14 16:51:18', NULL, '2026-05-14 16:50:43', '2026-05-14 16:51:18'),
(507, 'App\\Models\\Guardian', 4, 'guardian_token', 'c087a514b3f1b139a69dd9cce43fd1f23ee2f06d9220528d45b354778aa40b59', '[\"*\"]', '2026-05-14 16:51:58', NULL, '2026-05-14 16:51:47', '2026-05-14 16:51:58'),
(508, 'App\\Models\\Student', 3, 'student_token', 'f826e00f8181235376497c13b9555bd729babad1fe2166da5d07a283c53d8cd8', '[\"*\"]', '2026-05-14 16:53:21', NULL, '2026-05-14 16:52:11', '2026-05-14 16:53:21'),
(511, 'App\\Models\\Instructor', 1, 'instructor_token', 'e6404aafe08ea64dbfdf21c877aaee6062299b3b0d93c09b2aefa10057bbfdec', '[\"*\"]', '2026-05-15 05:28:36', NULL, '2026-05-15 05:28:30', '2026-05-15 05:28:36'),
(512, 'App\\Models\\Student', 3, 'student_token', '972fb468c623431811926ae0791b9296883806b5a4814f31f145245a73902950', '[\"*\"]', '2026-05-15 05:40:59', NULL, '2026-05-15 05:29:07', '2026-05-15 05:40:59'),
(513, 'App\\Models\\Guardian', 4, 'guardian_token', '3bd27d6a6fa27062bca1444e1d6ad8f202d605f6a1ab194d2549abfd57e446db', '[\"*\"]', '2026-05-15 05:41:30', NULL, '2026-05-15 05:41:07', '2026-05-15 05:41:30'),
(514, 'App\\Models\\Student', 3, 'student_token', '4e70e0a92104d532108cfdac4f59692ce2ce3213e8373f64ddb90df9a084ee5f', '[\"*\"]', '2026-05-15 19:14:27', NULL, '2026-05-15 19:13:12', '2026-05-15 19:14:27'),
(515, 'App\\Models\\Student', 3, 'student_token', '57b615aea6bf25ecc9cd481e3bef042da56369a396c50fde032f7d98feb7c6e6', '[\"*\"]', '2026-05-15 19:19:10', NULL, '2026-05-15 19:17:48', '2026-05-15 19:19:10'),
(516, 'App\\Models\\User', 1, 'user_token', '30e13d7bc48d7ac591f32ac0c0401066c8d0f480ea000caba47c0f443a3895b1', '[\"*\"]', '2026-05-18 19:34:15', NULL, '2026-05-15 19:19:39', '2026-05-18 19:34:15'),
(517, 'App\\Models\\User', 1, 'user_token', '450e561b7c4b8d4e19c90aa06bb2328253c990ebd860618cd86f021e250591ed', '[\"*\"]', '2026-05-17 17:42:21', NULL, '2026-05-15 19:49:23', '2026-05-17 17:42:21'),
(518, 'App\\Models\\User', 1, 'user_token', '51b0caf5f11cadaafb078f017a0150fad757dc0148ddcd35afc3d5fa0e232421', '[\"*\"]', '2026-05-18 10:31:07', NULL, '2026-05-17 17:42:33', '2026-05-18 10:31:07'),
(519, 'App\\Models\\User', 1, 'user_token', '6e6c7d93f8cd8603d21ed4b8b8356c4d09bf82743cb3363e3dceadf5a3c15d2f', '[\"*\"]', '2026-06-20 22:40:39', NULL, '2026-05-18 10:06:11', '2026-06-20 22:40:39'),
(520, 'App\\Models\\User', 1, 'user_token', 'cd565e1d6dad2cebad74d97a6c80b226eda159797ed6cc2199cc52db468b8481', '[\"*\"]', '2026-05-18 16:28:49', NULL, '2026-05-18 15:29:39', '2026-05-18 16:28:49'),
(523, 'App\\Models\\User', 1, 'user_token', '58e2216c6eb46859aa96b32a63ea25d39769f8c28f5b82d5888a4518d8a4e904', '[\"*\"]', '2026-05-18 17:42:38', NULL, '2026-05-18 17:36:55', '2026-05-18 17:42:38'),
(524, 'App\\Models\\User', 1, 'user_token', '6688bdb6992ad505ba3d65119728c86d168bb1ede6bc710499bb048e99abd60a', '[\"*\"]', '2026-05-18 18:02:47', NULL, '2026-05-18 17:40:07', '2026-05-18 18:02:47'),
(525, 'App\\Models\\User', 1, 'user_token', 'a1b7f69c789b54a49c30d48195aaae1bda5faf38dcc3e02137c66bb877e964e4', '[\"*\"]', '2026-05-18 17:54:19', NULL, '2026-05-18 17:47:21', '2026-05-18 17:54:19'),
(527, 'App\\Models\\User', 1, 'user_token', '4fc12110badab97ddb8ddb7788aef3b9a421c26768cb460349d1a0d73ddec93c', '[\"*\"]', '2026-05-18 18:10:08', NULL, '2026-05-18 18:10:02', '2026-05-18 18:10:08'),
(528, 'App\\Models\\User', 1, 'user_token', 'fe94f3b5e024091a1627387aeddc88682838dc8f4e2e33e6df92f285f37ed3be', '[\"*\"]', '2026-05-18 18:52:27', NULL, '2026-05-18 18:43:11', '2026-05-18 18:52:27'),
(529, 'App\\Models\\User', 1, 'user_token', '46608e22b5c5609df485e83c281fc4c486b27205474def6fcb859b53a4bd4621', '[\"*\"]', '2026-05-18 19:54:06', NULL, '2026-05-18 19:47:05', '2026-05-18 19:54:06'),
(530, 'App\\Models\\User', 1, 'user_token', '30036823e67be2772337b41b7864ff0c43c903e9951b657b1df86967afec4acb', '[\"*\"]', '2026-06-22 13:36:06', NULL, '2026-05-19 01:36:35', '2026-06-22 13:36:06'),
(531, 'App\\Models\\User', 1, 'user_token', '0bdadd09e30e62de399be7657a330a3149040fff9f5cf399b772f38fb3761653', '[\"*\"]', '2026-05-19 02:18:41', NULL, '2026-05-19 02:07:36', '2026-05-19 02:18:41'),
(532, 'App\\Models\\Student', 3, 'student_token', '02dcdbf761450a49e37bf7a01c91c393987809cb7301ce416c6a5e515814f7b0', '[\"*\"]', '2026-05-19 18:45:29', NULL, '2026-05-19 18:43:28', '2026-05-19 18:45:29'),
(534, 'App\\Models\\Student', 3, 'student_token', 'a13a6ff1172cf24f42f7523b83e1facb53c1a84bbe2c92ccf9eb01cf3315e5f9', '[\"*\"]', '2026-05-20 05:00:58', NULL, '2026-05-19 18:47:03', '2026-05-20 05:00:58'),
(535, 'App\\Models\\Student', 2, 'student_token', '402cd68ce33866294ceb425a0531ea2768abdaa527f9c26f803d9b33d6c84f80', '[\"*\"]', '2026-05-19 19:48:31', NULL, '2026-05-19 19:45:08', '2026-05-19 19:48:31'),
(536, 'App\\Models\\Guardian', 4, 'guardian_token', '79efa5607b517955c29d5177e3bae797802788504986718ab128dbb8629d9f2b', '[\"*\"]', '2026-05-19 20:20:54', NULL, '2026-05-19 19:48:48', '2026-05-19 20:20:54'),
(538, 'App\\Models\\Student', 1, 'student_token', 'bbbd76d0a3ba83e0b31fa3c06ef2bd7b3b9adf8214be4c1ef32a0b30220968e4', '[\"*\"]', '2026-05-19 21:05:04', NULL, '2026-05-19 20:57:21', '2026-05-19 21:05:04'),
(539, 'App\\Models\\User', 1, 'user_token', 'e72af79e54f54a6950f1bea72cc0b802a1c3279480f86f96edc0729bee1adda6', '[\"*\"]', '2026-05-19 21:21:38', NULL, '2026-05-19 21:05:20', '2026-05-19 21:21:38'),
(540, 'App\\Models\\Student', 2, 'student_token', '54ea9c81a59ee3f88622af27cfe61438e49d9c4dbde499e98974c1aee4657d8b', '[\"*\"]', '2026-05-19 21:29:00', NULL, '2026-05-19 21:22:29', '2026-05-19 21:29:00'),
(541, 'App\\Models\\User', 1, 'user_token', 'a62c2eb37e12b885fbc15e8256fee538c05f50f2cc664172c2b5b1f4fb2cf506', '[\"*\"]', '2026-05-19 21:29:28', NULL, '2026-05-19 21:24:38', '2026-05-19 21:29:28'),
(542, 'App\\Models\\User', 1, 'user_token', '55f0da71f646b28ff286045b934a39e594c92616f103a48901b03924edcf69ef', '[\"*\"]', '2026-05-19 21:32:09', NULL, '2026-05-19 21:31:35', '2026-05-19 21:32:09'),
(543, 'App\\Models\\Guardian', 4, 'guardian_token', '93f126962a3adbe3eb53e2ec4e417c080a2feccea351ce14ced58106551cf9db', '[\"*\"]', '2026-05-21 18:56:18', NULL, '2026-05-19 21:32:39', '2026-05-21 18:56:18'),
(544, 'App\\Models\\User', 1, 'user_token', '746c61d2cf12fa87243e6a809b40a4a6d625f0f7f6402b75a5650c713ff9fde7', '[\"*\"]', '2026-05-20 05:01:36', NULL, '2026-05-20 05:01:29', '2026-05-20 05:01:36'),
(547, 'App\\Models\\Student', 3, 'student_token', 'c443ecd7826a9b9c33181326373a1ac5620ec8e66223913d26688a0191b5a78e', '[\"*\"]', '2026-05-20 17:38:59', NULL, '2026-05-20 16:18:45', '2026-05-20 17:38:59'),
(548, 'App\\Models\\User', 1, 'user_token', '5301147846e43ed72c1872a6f13a7165119693cab1477c76c5add5325d99a4ca', '[\"*\"]', '2026-05-20 17:42:06', NULL, '2026-05-20 17:40:31', '2026-05-20 17:42:06'),
(549, 'App\\Models\\Student', 3, 'student_token', '8fe90ce0329eb598cbaa235e37777724aaf647e61d093fc67c7948d1d6f7d81d', '[\"*\"]', '2026-05-20 17:58:21', NULL, '2026-05-20 17:42:30', '2026-05-20 17:58:21'),
(550, 'App\\Models\\Student', 3, 'student_token', '140e6833d58d86edc6a4ed0b097044f1c2d7569c4045963f6301770e075937ad', '[\"*\"]', '2026-05-20 18:12:40', NULL, '2026-05-20 18:01:51', '2026-05-20 18:12:40'),
(553, 'App\\Models\\Guardian', 4, 'guardian_token', 'cdd4c2b213eb3b0231ac2bf833868c55e54086182386f3f500822271a4ffa267', '[\"*\"]', '2026-05-21 19:15:49', NULL, '2026-05-21 17:17:56', '2026-05-21 19:15:49'),
(555, 'App\\Models\\Student', 2, 'student_token', 'c316dbd91e9b49ee2358916c6854380c7426b1bf5c15446ec03277d0ffc8af34', '[\"*\"]', '2026-05-21 20:17:14', NULL, '2026-05-21 20:16:48', '2026-05-21 20:17:14'),
(556, 'App\\Models\\User', 1, 'user_token', '849797d08ce7e0d8e8ad02494fd6f4b6a32dc4d1189d538b25569a81c410bdf5', '[\"*\"]', '2026-05-21 21:00:33', NULL, '2026-05-21 20:17:53', '2026-05-21 21:00:33'),
(558, 'App\\Models\\Instructor', 1, 'instructor_token', 'c538f71e9aee5bea53e7948fb062a0eb779c20a2a856e46faf01f4d72e507f30', '[\"*\"]', '2026-05-23 17:22:31', NULL, '2026-05-23 15:09:30', '2026-05-23 17:22:31'),
(559, 'App\\Models\\User', 1, 'user_token', 'c8958286b266d6ac35e76e4df88c2487ef7db987ff7f83e7aa28789a0922b190', '[\"*\"]', '2026-06-02 17:28:18', NULL, '2026-06-02 17:01:06', '2026-06-02 17:28:18'),
(561, 'App\\Models\\User', 1, 'user_token', 'b0a89db6b60728543861e73cfa6a53b2a907e5d67712d1a4fcbc7a410e358e7c', '[\"*\"]', '2026-06-09 19:37:27', NULL, '2026-06-09 19:37:22', '2026-06-09 19:37:27'),
(562, 'App\\Models\\User', 1, 'user_token', '3d078bb7f2da4a5278c6fbc9f1d6c12ecd432db6b80d197601f4b6a0a7df04fe', '[\"*\"]', '2026-06-10 17:08:17', NULL, '2026-06-10 17:07:20', '2026-06-10 17:08:17'),
(563, 'App\\Models\\User', 1, 'user_token', '558445db2c298e18bb18b9ecae09a0801eb01495cf6070f1eee19d528de2dc2b', '[\"*\"]', '2026-06-11 17:51:52', NULL, '2026-06-11 17:45:24', '2026-06-11 17:51:52'),
(564, 'App\\Models\\User', 1, 'user_token', 'fe39ac3f82df7931400cce1b01da4fb0eb726db347cf898b2229d604601febdb', '[\"*\"]', '2026-06-11 17:51:07', NULL, '2026-06-11 17:51:00', '2026-06-11 17:51:07'),
(565, 'App\\Models\\User', 1, 'user_token', 'fe6af670a4df17fa2128d98577d1c1276112b5ab66f27af9dc17c6a0fb56736e', '[\"*\"]', '2026-06-22 18:44:02', NULL, '2026-06-12 17:08:19', '2026-06-22 18:44:02'),
(566, 'App\\Models\\Student', 7, 'student-auth-token', '7548e87003913a3db13c3d66104ff71e076a7f78cd3719fc45642b54a9a400ea', '[\"*\"]', NULL, NULL, '2026-06-20 22:40:42', '2026-06-20 22:40:42'),
(568, 'App\\Models\\Student', 3, 'student_token', 'ea3f8668567533be2249dfcf321170de267566fe83ae1e3a5cb4579c0da01d44', '[\"*\"]', '2026-06-21 01:01:26', NULL, '2026-06-21 00:58:58', '2026-06-21 01:01:26'),
(569, 'App\\Models\\Student', 8, 'student-auth-token', 'c496a69d0103535fc076de6cdf0b3559aec9b08b69dd6418fe2c40231dece686', '[\"*\"]', NULL, NULL, '2026-06-22 13:36:17', '2026-06-22 13:36:17'),
(570, 'App\\Models\\Student', 8, 'student_token', 'b826ac9c28756c9b990234acffce3136c8c79e47dc4f995f5e197af620e91719', '[\"*\"]', '2026-06-22 13:40:28', NULL, '2026-06-22 13:37:38', '2026-06-22 13:40:28'),
(571, 'App\\Models\\Student', 8, 'student_token', 'b6589f5a8bd621764346f0d48d6e2c909654e2fd8db00fa8c7d5b7635b0f8eff', '[\"*\"]', '2026-06-22 13:48:05', NULL, '2026-06-22 13:45:35', '2026-06-22 13:48:05'),
(572, 'App\\Models\\Guardian', 4, 'guardian_token', '8290a7cbb0f04aa29c10a4b3d4a096f044c19b5d25c86a2e35f7f4a92f56c9c9', '[\"*\"]', '2026-06-22 13:52:53', NULL, '2026-06-22 13:48:35', '2026-06-22 13:52:53'),
(573, 'App\\Models\\Student', 8, 'student_token', 'caab61954d2e44786b06e7b8dcf6dc440eab9246a8c5cc8e95f362cf0607f6ec', '[\"*\"]', '2026-06-22 14:01:03', NULL, '2026-06-22 13:53:29', '2026-06-22 14:01:03'),
(575, 'App\\Models\\Instructor', 1, 'instructor_token', '240fe6bdb6a77f009bc38cd3f598d77c81704b85eb840a9155233216c36f0c74', '[\"*\"]', '2026-06-22 14:29:37', NULL, '2026-06-22 14:29:36', '2026-06-22 14:29:37'),
(576, 'App\\Models\\Instructor', 1, 'instructor_token', 'bb43d93fe61812bb7f7c7757985dfea63f1a833288fe7d5a50b0026f006c342c', '[\"*\"]', '2026-06-22 14:44:58', NULL, '2026-06-22 14:29:58', '2026-06-22 14:44:58'),
(577, 'App\\Models\\Instructor', 1, 'instructor_token', '5f03f48575ad7acad9ffb2dad7d07a1337aa914d70d8424bc55a6d249007f9b0', '[\"*\"]', '2026-06-22 17:31:44', NULL, '2026-06-22 14:45:19', '2026-06-22 17:31:44'),
(578, 'App\\Models\\Student', 3, 'student_token', '4f6c33295c8027dc3b965bc8e16f6f6b608d4989328439369f09bbffe84f2f95', '[\"*\"]', '2026-06-23 09:07:26', NULL, '2026-06-22 18:32:55', '2026-06-23 09:07:26'),
(579, 'App\\Models\\User', 1, 'user_token', '2e7aae1da53cf868561a729247b6e14b24f84d9f21025446795b8308ae5e4c9b', '[\"*\"]', '2026-06-22 18:49:36', NULL, '2026-06-22 18:49:34', '2026-06-22 18:49:36'),
(581, 'App\\Models\\Instructor', 1, 'instructor_token', '0af54a542ab5017f2884a648b9dccef3f1b0dc287a9d73dea3e5536d0e64237f', '[\"*\"]', '2026-06-22 19:13:15', NULL, '2026-06-22 19:13:13', '2026-06-22 19:13:15'),
(583, 'App\\Models\\Student', 8, 'student_token', 'ace4ac96244b76d48f34c22fbe6d6da83c0b60f9eae05d4813833abd6e2f43b4', '[\"*\"]', '2026-06-22 19:51:51', NULL, '2026-06-22 19:49:39', '2026-06-22 19:51:51'),
(584, 'App\\Models\\Student', 1, 'student_token', '6644a9aa5171079bf6c2865f4b5858d7af3fbf8177f0f12db6e872da3bc9162c', '[\"*\"]', '2026-06-22 19:58:18', NULL, '2026-06-22 19:53:01', '2026-06-22 19:58:18'),
(585, 'App\\Models\\Guardian', 4, 'guardian_token', '12aa8e415f03b1f85539daeb28f12119137e07ce711f0a3386cbbe7f72ee4f0f', '[\"*\"]', '2026-06-22 20:11:00', NULL, '2026-06-22 19:58:38', '2026-06-22 20:11:00'),
(586, 'App\\Models\\Instructor', 1, 'instructor_token', '43da39d957300f35ee250ea3ece04a460b64efa75be34d8d654acedc5cc665ea', '[\"*\"]', '2026-06-22 20:37:11', NULL, '2026-06-22 20:19:46', '2026-06-22 20:37:11'),
(587, 'App\\Models\\User', 1, 'user_token', '5297f87a79ef7c0d0934dcde56cfef576d93cf68b87a8e919eec9986fe2c35a8', '[\"*\"]', '2026-06-22 20:39:13', NULL, '2026-06-22 20:37:49', '2026-06-22 20:39:13'),
(588, 'App\\Models\\User', 1, 'user_token', '67596939784a2734f23f9b6a21c9c54053c2d5bad1262262f682e35be9aca06c', '[\"*\"]', '2026-06-22 21:21:03', NULL, '2026-06-22 21:19:53', '2026-06-22 21:21:03'),
(589, 'App\\Models\\User', 1, 'user_token', 'c6e3404be12003d0663299affa0bddda14629964dbd6a32657dd561d6811820a', '[\"*\"]', '2026-06-23 13:04:57', NULL, '2026-06-23 13:04:33', '2026-06-23 13:04:57'),
(590, 'App\\Models\\Student', 3, 'student_token', '840059527e2d0df8c74b9cb42ea87935408dfa5faa65b7258e467ff987a397b6', '[\"*\"]', '2026-06-23 13:23:13', NULL, '2026-06-23 13:23:03', '2026-06-23 13:23:13'),
(592, 'App\\Models\\Guardian', 11, 'guardian_token', '1ab912b0be75a588c54e7d2393223a215c4747e32008ac056ea00aa9ca26287b', '[\"*\"]', '2026-06-23 13:39:02', NULL, '2026-06-23 13:38:03', '2026-06-23 13:39:02'),
(595, 'App\\Models\\Student', 8, 'student_token', '58e3fe9546395c915eaf1fd47b276e811b25a85cd2629b6c05195fd275996ea6', '[\"*\"]', '2026-06-23 13:56:03', NULL, '2026-06-23 13:55:57', '2026-06-23 13:56:03'),
(596, 'App\\Models\\Student', 8, 'student_token', 'd9a1f861a660b970f5deb2067c4916580c85409089e9abcc48a22505a2cb4118', '[\"*\"]', '2026-06-23 13:56:27', NULL, '2026-06-23 13:56:26', '2026-06-23 13:56:27'),
(597, 'App\\Models\\Student', 1, 'student_token', 'b765cb66f3c3388d94cd42fa74a2dbfb0c48ef0261546622fa67c108a585c206', '[\"*\"]', '2026-06-23 13:56:55', NULL, '2026-06-23 13:56:54', '2026-06-23 13:56:55'),
(598, 'App\\Models\\Student', 1, 'student_token', '224e8dcfe1768a2c554926313440fce536e0df8b820938f5479f333c4c19fe40', '[\"*\"]', '2026-06-23 13:57:12', NULL, '2026-06-23 13:57:11', '2026-06-23 13:57:12'),
(599, 'App\\Models\\Guardian', 4, 'guardian_token', 'e81d92d8018920473acedafeec7c861a21577aa9458c8f1f1bd9d6ea0e6cc576', '[\"*\"]', '2026-06-23 13:59:03', NULL, '2026-06-23 13:59:01', '2026-06-23 13:59:03'),
(600, 'App\\Models\\Student', 1, 'student_token', '09e7c390a791eb16079c96884239e42ebe5100cd115b5a502ba16bc610c156f9', '[\"*\"]', '2026-06-23 13:59:36', NULL, '2026-06-23 13:59:35', '2026-06-23 13:59:36'),
(602, 'App\\Models\\Instructor', 1, 'instructor_token', '8d48cf68c109979fcddcc3e7bd0675e7e8e29e5ab244f1cfc4690a363cb8d0c6', '[\"*\"]', '2026-06-23 14:06:06', NULL, '2026-06-23 14:01:19', '2026-06-23 14:06:06'),
(603, 'App\\Models\\User', 1, 'user_token', 'aa4413ac0d789194434e805dac41df433855344bfce80f550fabd5e0c8cf5c66', '[\"*\"]', '2026-06-23 14:07:54', NULL, '2026-06-23 14:06:18', '2026-06-23 14:07:54'),
(604, 'App\\Models\\Student', 1, 'student_token', '13b75af401683fdecd79fc4738659ba936e6fad64964f5fcfc6c47388658a79a', '[\"*\"]', '2026-06-23 14:14:03', NULL, '2026-06-23 14:08:03', '2026-06-23 14:14:03'),
(605, 'App\\Models\\User', 1, 'user_token', '30567ce622fcae1de35d74b7c30bbba57c1523ddfc23b43f57ebe2d74bff5be8', '[\"*\"]', NULL, NULL, '2026-06-23 16:28:23', '2026-06-23 16:28:23'),
(606, 'App\\Models\\User', 1, 'user_token', '504acebfb7d988479d9e0492f5d829506711f273e20f5bc1bfa53e7413697137', '[\"*\"]', '2026-06-23 16:28:32', NULL, '2026-06-23 16:28:31', '2026-06-23 16:28:32'),
(608, 'App\\Models\\Guardian', 4, 'guardian_token', 'a2ca0a4af0db114f6bede3c17575035c619d2acdede5be1d62567808fdac6e4e', '[\"*\"]', '2026-06-23 20:25:33', NULL, '2026-06-23 19:44:45', '2026-06-23 20:25:33'),
(609, 'App\\Models\\Guardian', 4, 'guardian_token', '795c1f0b42f86b3db4d106b1c169bd4cb7087761b7f5aaedf454a7297e9cc236', '[\"*\"]', '2026-06-23 19:58:43', NULL, '2026-06-23 19:58:42', '2026-06-23 19:58:43'),
(610, 'App\\Models\\Guardian', 4, 'guardian_token', 'fa9907a7ec8b646037d00c235ee61abe3319628bdf36360ab8980dc51a6a300d', '[\"*\"]', '2026-06-23 20:28:21', NULL, '2026-06-23 20:15:13', '2026-06-23 20:28:21'),
(611, 'App\\Models\\Instructor', 1, 'instructor_token', 'f9996e977dd6db99d5f466d0e0e72bf6706cc3479a657975df7f81060ada1c96', '[\"*\"]', '2026-06-23 21:37:22', NULL, '2026-06-23 20:27:03', '2026-06-23 21:37:22'),
(613, 'App\\Models\\Instructor', 1, 'instructor_token', 'a95e98ba9b330c6a9206b95a896b81b26b3e212b04e95b6b75cb970669d80ba8', '[\"*\"]', '2026-06-23 20:53:50', NULL, '2026-06-23 20:33:17', '2026-06-23 20:53:50'),
(614, 'App\\Models\\Student', 1, 'student_token', 'ad2714770f2f60e4281bf3ff73b4e5425b467d2e8cb2ac6769c9ac516778434f', '[\"*\"]', '2026-06-23 22:18:50', NULL, '2026-06-23 21:40:30', '2026-06-23 22:18:50'),
(615, 'App\\Models\\Instructor', 1, 'instructor_token', 'e8220240ad162fcc1b3e817bb2f6ef09f37eb5b13194ef7acaf7886c320917e9', '[\"*\"]', '2026-06-23 21:49:51', NULL, '2026-06-23 21:48:44', '2026-06-23 21:49:51'),
(616, 'App\\Models\\Student', 1, 'student_token', '55b99dec2bd20d2771428364a0eefdbe7b9f3c302dc5f63d5057d61b5ce4dee4', '[\"*\"]', '2026-06-23 22:16:51', NULL, '2026-06-23 21:53:47', '2026-06-23 22:16:51'),
(617, 'App\\Models\\User', 1, 'user_token', '11ffb796bad2247c831a4009de2e8497ca0b297f8b7f91130428ffc69f716421', '[\"*\"]', '2026-06-23 21:57:37', NULL, '2026-06-23 21:54:59', '2026-06-23 21:57:37'),
(618, 'App\\Models\\Guardian', 4, 'guardian_token', 'adc3f85f092d44712f40cc8844b873b9bcb388b0d3ba7fb36d9768a2d32de739', '[\"*\"]', '2026-06-23 22:19:37', NULL, '2026-06-23 22:19:06', '2026-06-23 22:19:37'),
(620, 'App\\Models\\Guardian', 4, 'guardian_token', 'ed68ef3db8755f3c947d0927323058de8b134d5edf8f92921ffbab3f49bff9d4', '[\"*\"]', '2026-06-24 16:09:19', NULL, '2026-06-24 16:02:40', '2026-06-24 16:09:19'),
(621, 'App\\Models\\Guardian', 4, 'guardian_token', '6d269cfff8abf85e7e6e1c33508acf006b0f2c2940be7dad98289a864c63c79e', '[\"*\"]', '2026-07-02 15:52:18', NULL, '2026-06-24 16:06:57', '2026-07-02 15:52:18'),
(622, 'App\\Models\\Student', 1, 'student_token', 'ce547a46d035fe97978bb5521b307076db61010805d32559ef9c00693b047fb8', '[\"*\"]', '2026-06-24 16:12:41', NULL, '2026-06-24 16:10:20', '2026-06-24 16:12:41'),
(623, 'App\\Models\\Instructor', 1, 'instructor_token', 'efd459f9b8cebd3cb66533dc8de4c2d2b00f6e48bb3fac321c37e6d7f7ebc86d', '[\"*\"]', '2026-06-24 18:38:23', NULL, '2026-06-24 16:19:41', '2026-06-24 18:38:23'),
(624, 'App\\Models\\Instructor', 1, 'instructor_token', '04d8fe45cf67256616b606f5e0fd9d186ee7fd50ee4089e2c6a7139988a5fb6c', '[\"*\"]', '2026-06-24 17:12:30', NULL, '2026-06-24 17:07:13', '2026-06-24 17:12:30'),
(625, 'App\\Models\\Guardian', 4, 'guardian_token', '627ed6988f3274eb127a0bc5069e9911ee3e3b6a0a61f49e3ad0a578fbd7ba1b', '[\"*\"]', '2026-06-24 17:46:55', NULL, '2026-06-24 17:14:15', '2026-06-24 17:46:55'),
(626, 'App\\Models\\Student', 1, 'student_token', '8b62b0e8ebc9719364fad71e2b761283b85dbf4788acd8c4366b269f9dcf691e', '[\"*\"]', '2026-06-24 17:57:49', NULL, '2026-06-24 17:47:08', '2026-06-24 17:57:49'),
(627, 'App\\Models\\Instructor', 1, 'instructor_token', '29f32248c975426fd7ab33ba0c054cb93bd9aad0b1b9a7cfee4b56c3e90ac0ea', '[\"*\"]', '2026-06-24 18:49:45', NULL, '2026-06-24 17:59:07', '2026-06-24 18:49:45'),
(629, 'App\\Models\\User', 1, 'user_token', 'ca3cf70be9d58e262b963480181595c100e98420a80fafc0f3f6cb99ae933832', '[\"*\"]', '2026-06-24 22:00:32', NULL, '2026-06-24 22:00:00', '2026-06-24 22:00:32'),
(630, 'App\\Models\\User', 1, 'user_token', '83f146f1db1c450bdbdb40d104e968151d915b2725b769d7abeae286dc5e9c7b', '[\"*\"]', '2026-06-24 23:41:07', NULL, '2026-06-24 23:40:39', '2026-06-24 23:41:07'),
(631, 'App\\Models\\Guardian', 4, 'guardian_token', '8422163eca578fa1579759ac2d0a1eb2aef1eb3b83b6bff51dfb99be985eae13', '[\"*\"]', '2026-06-29 15:01:28', NULL, '2026-06-29 14:30:30', '2026-06-29 15:01:28'),
(632, 'App\\Models\\Guardian', 4, 'guardian_token', '6b07b607edfdef31a5214fed7af63a11019d40db4c5cfa54812a8fc41e669959', '[\"*\"]', '2026-06-29 15:00:20', NULL, '2026-06-29 14:51:07', '2026-06-29 15:00:20'),
(635, 'App\\Models\\Instructor', 1, 'instructor_token', 'a16e9846087f515dc0f857088c3222feab00cacbe06e20b99fbd37db328b307c', '[\"*\"]', '2026-06-29 15:30:37', NULL, '2026-06-29 15:30:36', '2026-06-29 15:30:37'),
(638, 'App\\Models\\Guardian', 4, 'guardian_token', '7645cbcaecde577c72de344667fbd7227e051c3eaf520dd5a566546b95397c0e', '[\"*\"]', '2026-06-29 19:00:40', NULL, '2026-06-29 18:59:14', '2026-06-29 19:00:40'),
(639, 'App\\Models\\Student', 3, 'student_token', '3f8d5440cc888c6fedf090deeb8ce587aa356b1854858a2619e8dcb73b8e58bf', '[\"*\"]', '2026-06-29 19:03:21', NULL, '2026-06-29 19:01:43', '2026-06-29 19:03:21'),
(643, 'App\\Models\\Guardian', 4, 'guardian_token', '928d69284e74486cb40c2c6a14d11eecda59b0a64b9bbda4668a0457bad59e47', '[\"*\"]', '2026-06-29 19:45:31', NULL, '2026-06-29 19:42:04', '2026-06-29 19:45:31'),
(644, 'App\\Models\\Instructor', 1, 'instructor_token', '47b7d88428abd784ae1e13c9eabfd6cf494906cc2ed46245273bd83f4ef50c46', '[\"*\"]', '2026-06-29 20:12:08', NULL, '2026-06-29 19:45:55', '2026-06-29 20:12:08'),
(645, 'App\\Models\\Instructor', 1, 'instructor_token', 'ef5ffc97d63cad254eef1c763ce86526395c7de88df167e3fd13ebf0194da968', '[\"*\"]', '2026-06-29 19:53:25', NULL, '2026-06-29 19:49:48', '2026-06-29 19:53:25'),
(646, 'App\\Models\\User', 1, 'user_token', 'a39350394b82eaec4ceb8ee327fd3303bcd60729967f5c992af43a6c9d30ce06', '[\"*\"]', '2026-07-01 16:38:08', NULL, '2026-07-01 16:38:01', '2026-07-01 16:38:08'),
(647, 'App\\Models\\User', 1, 'user_token', '76eca366a0aa681da0f72dae5d276b93ce082fc2942b63d43ae95fed5d408b1c', '[\"*\"]', '2026-07-01 18:43:25', NULL, '2026-07-01 18:22:48', '2026-07-01 18:43:25'),
(648, 'App\\Models\\User', 1, 'user_token', '1c8d9f96422342d4b2f95508d964b565fe6c3a6c591f78972eabe58a6310f1cd', '[\"*\"]', '2026-07-02 22:29:40', NULL, '2026-07-02 22:29:34', '2026-07-02 22:29:40'),
(649, 'App\\Models\\User', 1, 'user_token', '7a36945f4aa096c0e3bc3470a234977b43ae8c8d3a5dfa122ed3fe20e5aa6634', '[\"*\"]', '2026-07-07 03:39:43', NULL, '2026-07-03 11:22:06', '2026-07-07 03:39:43'),
(650, 'App\\Models\\User', 1, 'user_token', 'db4dbcf93dace768e0ee118d8d3f27ab3946293d7f9db52c7d81aa6c14fa2721', '[\"*\"]', '2026-07-03 13:06:28', NULL, '2026-07-03 13:05:08', '2026-07-03 13:06:28'),
(651, 'App\\Models\\Guardian', 4, 'guardian_token', 'ab1f55091fb894bfd8e73dd2f61caaf09aea048e4c3533564df23028cc516a89', '[\"*\"]', '2026-07-07 01:14:26', NULL, '2026-07-07 01:08:08', '2026-07-07 01:14:26'),
(652, 'App\\Models\\Guardian', 4, 'guardian_token', '2c53af44b1fca6e142f206d46ed36a0430e99485059b655e314cbdb81e1961fa', '[\"*\"]', '2026-07-07 01:15:15', NULL, '2026-07-07 01:14:31', '2026-07-07 01:15:15'),
(654, 'App\\Models\\Instructor', 1, 'instructor_token', '1e0bf5c3e9d78f1a789fd9df1743c45aaa690d7ca5747888f6359c51315db3c3', '[\"*\"]', '2026-07-08 23:36:43', NULL, '2026-07-07 01:19:48', '2026-07-08 23:36:43'),
(655, 'App\\Models\\Guardian', 4, 'guardian_token', '4aa780d1a83ec02ac81b15fc71578741b0994fdea2dbc9bd706e9efa577898c2', '[\"*\"]', '2026-07-07 10:37:12', NULL, '2026-07-07 03:47:25', '2026-07-07 10:37:12'),
(656, 'App\\Models\\Student', 9, 'student-auth-token', '9b84a457b6755e18bc1b31a241f15b695cf8ef256d315bc922eb802df7d59c0f', '[\"*\"]', NULL, NULL, '2026-07-07 05:32:58', '2026-07-07 05:32:58'),
(657, 'App\\Models\\Student', 9, 'student_token', '07eb02c95dcbc5e3cba3f4d129af92f949013320fc954e1851f6f6cb5007f4f2', '[\"*\"]', '2026-07-10 00:54:54', NULL, '2026-07-07 05:33:27', '2026-07-10 00:54:54'),
(658, 'App\\Models\\Student', 10, 'student-auth-token', 'b731cc8a4be4527e270eddbfda1794e8e34e973ce027d83d02a40ddf5e65c027', '[\"*\"]', NULL, NULL, '2026-07-07 10:44:41', '2026-07-07 10:44:41'),
(659, 'App\\Models\\Student', 10, 'student_token', '5a54131d7ddfd3f7587ebd1ab18d44e87ba8909fdbd6ec1aac007045b63f43fc', '[\"*\"]', '2026-07-07 10:47:24', NULL, '2026-07-07 10:45:14', '2026-07-07 10:47:24'),
(660, 'App\\Models\\Student', 3, 'student_token', 'eb3f4ca2f420b88a491cf578d22602b8a0c47bd10f174b470e1c323bbac5dcf7', '[\"*\"]', '2026-07-07 10:48:38', NULL, '2026-07-07 10:48:23', '2026-07-07 10:48:38'),
(661, 'App\\Models\\Student', 10, 'student_token', '6adcac695cbab071d9e764118d7332ca4cbe1ee9229fd637ba6bb6fbd7ed59af', '[\"*\"]', '2026-07-07 10:49:15', NULL, '2026-07-07 10:49:10', '2026-07-07 10:49:15'),
(662, 'App\\Models\\Student', 10, 'student_token', 'c86cf7b9cead1fb05fb1f926a3eaf7038fad2babdffaf8f7f875638ece64af6f', '[\"*\"]', '2026-07-07 10:50:26', NULL, '2026-07-07 10:50:00', '2026-07-07 10:50:26'),
(663, 'App\\Models\\Student', 11, 'student-auth-token', 'fcb3c45b05d506318cd485cb5748aad6c81092681537d1c26f4b293d4f63e77f', '[\"*\"]', NULL, NULL, '2026-07-07 23:42:58', '2026-07-07 23:42:58'),
(664, 'App\\Models\\Student', 11, 'student_token', 'ed8421c0f88edeedf2ccf5902ffedef6363c598f9bebfaf71c79ac8e0776b6b7', '[\"*\"]', '2026-07-07 23:55:09', NULL, '2026-07-07 23:43:38', '2026-07-07 23:55:09'),
(665, 'App\\Models\\Student', 3, 'student_token', 'a8fb4a183417703000d119a6e19aab1d85b5b474d96e33884cf7a3ba6fe6b5ef', '[\"*\"]', '2026-07-08 00:47:22', NULL, '2026-07-07 23:55:39', '2026-07-08 00:47:22'),
(666, 'App\\Models\\Student', 12, 'student-auth-token', 'b6d5d98455d65bd1dc40526cffc53a61c1188cf2724320333fb87ea05ec6a516', '[\"*\"]', NULL, NULL, '2026-07-08 18:34:28', '2026-07-08 18:34:28'),
(667, 'App\\Models\\Student', 13, 'student-auth-token', 'eacae9e600db91e93a04e50fa7d9e01b0c1af0f327dc53840322b4b123b644b0', '[\"*\"]', NULL, NULL, '2026-07-08 18:54:20', '2026-07-08 18:54:20'),
(668, 'App\\Models\\Student', 13, 'student_token', 'd9ce35db9297f1fd656b7b8cc4778511c238f5cb825b1ace4f2eb17ea9d65b84', '[\"*\"]', '2026-07-08 18:58:03', NULL, '2026-07-08 18:54:50', '2026-07-08 18:58:03'),
(669, 'App\\Models\\Guardian', 15, 'guardian_token', '744e39579234406d3619652f03951604553252a056e8c7e79aaa8fe45c45a11e', '[\"*\"]', '2026-07-08 19:09:55', NULL, '2026-07-08 18:58:54', '2026-07-08 19:09:55'),
(670, 'App\\Models\\Guardian', 15, 'guardian_token', '9afb5abfa6f83802ba38a15ecf0084acc1fef36c34e7014cc1c49e82a69d0160', '[\"*\"]', '2026-07-08 22:33:51', NULL, '2026-07-08 19:10:35', '2026-07-08 22:33:51'),
(671, 'App\\Models\\Student', 14, 'student-auth-token', '80508970c5d2407798761cb5cf1720a464e17aaa90740c281950034c5418f45d', '[\"*\"]', NULL, NULL, '2026-07-08 22:50:50', '2026-07-08 22:50:50'),
(672, 'App\\Models\\Student', 14, 'student_token', '1d99affe4fcdb0da4c23d8415172781829a73c9e736243ad512d847505a5a4a4', '[\"*\"]', '2026-07-08 23:01:30', NULL, '2026-07-08 22:51:05', '2026-07-08 23:01:30'),
(673, 'App\\Models\\Guardian', 18, 'guardian_token', '98a87627e708b0b4649722beab9d4e70a74811f02b174e6ed5a447157249eefc', '[\"*\"]', '2026-07-08 23:03:33', NULL, '2026-07-08 23:01:44', '2026-07-08 23:03:33'),
(674, 'App\\Models\\Student', 16, 'student-auth-token', 'af3377e140990f5ebdb57b1752b191e6c0394f466fa01c97716ba09652185201', '[\"*\"]', NULL, NULL, '2026-07-08 23:10:25', '2026-07-08 23:10:25'),
(675, 'App\\Models\\Student', 17, 'student-auth-token', '5c7a02880f3a1ca633adcba901cad3bd76e757ece24725cc9260793232586fd4', '[\"*\"]', NULL, NULL, '2026-07-08 23:13:15', '2026-07-08 23:13:15');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(676, 'App\\Models\\Guardian', 19, 'guardian_token', '247afffde4e08b943eff10c402cd02892b890481f1ed0b90d635a2c466d1d388', '[\"*\"]', '2026-07-08 23:25:47', NULL, '2026-07-08 23:14:05', '2026-07-08 23:25:47'),
(678, 'App\\Models\\Student', 17, 'student_token', '1e45c4495b3d40295424fe6b3ad47466d40999bff69fc04533e11ab0f23060ef', '[\"*\"]', '2026-07-09 00:15:03', NULL, '2026-07-08 23:26:00', '2026-07-09 00:15:03'),
(679, 'App\\Models\\Guardian', 19, 'guardian_token', '47a6aec71754d4807fe84b58100053f7239ee598fecd390a422f201656d273af', '[\"*\"]', '2026-07-08 23:29:30', NULL, '2026-07-08 23:29:23', '2026-07-08 23:29:30'),
(680, 'App\\Models\\Guardian', 19, 'guardian_token', 'cf8984108f2e23d144e91bda7c8309cada15c78db7d78d57542d389b27225ecc', '[\"*\"]', '2026-07-09 00:20:29', NULL, '2026-07-08 23:27:42', '2026-07-09 00:20:29'),
(681, 'App\\Models\\Student', 18, 'student-auth-token', '185b0dc252ea79786e27116b7dffe50c9587f8866746011743e0bdc246e502ed', '[\"*\"]', NULL, NULL, '2026-07-09 00:49:20', '2026-07-09 00:49:20'),
(682, 'App\\Models\\Student', 18, 'student_token', 'ac7edcfa9bf8843147760db345f71d6fa15aa85eb9d828c048b01eb22f9ef833', '[\"*\"]', '2026-07-09 00:50:03', NULL, '2026-07-09 00:49:47', '2026-07-09 00:50:03'),
(683, 'App\\Models\\Guardian', 19, 'guardian_token', 'eaf085d8c3e70ad502d7409782ca1486fb8e7a064730b90fbf03ecb3cb1c05a5', '[\"*\"]', '2026-07-09 01:06:31', NULL, '2026-07-09 00:54:42', '2026-07-09 01:06:31'),
(684, 'App\\Models\\Guardian', 19, 'guardian_token', 'b7d5629694ea750b42b57d9c5a9a87e8bc664c8335ce5df7a92d27c45054f757', '[\"*\"]', '2026-07-09 02:10:48', NULL, '2026-07-09 00:57:39', '2026-07-09 02:10:48'),
(685, 'App\\Models\\Student', 17, 'student_token', 'f629ffcd0cfc3286ff8504dac1d26aefd272c96d91e2a3207fc0bd490547301b', '[\"*\"]', '2026-07-09 01:08:03', NULL, '2026-07-09 01:06:44', '2026-07-09 01:08:03'),
(686, 'App\\Models\\Guardian', 19, 'guardian_token', 'afc22916bbb752381f6a1eec09eba6e9068df43181f471f5c84249246ac3ad10', '[\"*\"]', '2026-07-09 02:07:04', NULL, '2026-07-09 01:08:12', '2026-07-09 02:07:04'),
(687, 'App\\Models\\Guardian', 19, 'guardian_token', 'd2c9f2b2f307aa6378b744d1f80eeebbb1f2e9f642c2c614b445cea72c30bdea', '[\"*\"]', '2026-07-09 01:29:53', NULL, '2026-07-09 01:29:45', '2026-07-09 01:29:53'),
(688, 'App\\Models\\Student', 19, 'student-auth-token', '3949b408f5b1295eb0896b125d69eeaa0dd29a84dc7983233ea430f2fe172122', '[\"*\"]', NULL, NULL, '2026-07-09 02:09:26', '2026-07-09 02:09:26'),
(689, 'App\\Models\\Student', 18, 'student_token', '7911fa4342996c6650eb9d01f19f5cbaf77f3f5c7cab6f61e8519989985f5aa5', '[\"*\"]', '2026-07-09 02:10:12', NULL, '2026-07-09 02:09:40', '2026-07-09 02:10:12'),
(691, 'App\\Models\\Student', 18, 'student_token', '82e9e9c31f12953ee87726065f3df19792ff5fb8b29de9f355a7557b33428f56', '[\"*\"]', '2026-07-09 21:01:18', NULL, '2026-07-09 20:58:17', '2026-07-09 21:01:18'),
(692, 'App\\Models\\Guardian', 19, 'guardian_token', '12236a21194b88d3b832188d59e707dc07ce5221cfd9ab7a27f6cca42859bace', '[\"*\"]', '2026-07-09 23:02:23', NULL, '2026-07-09 21:01:27', '2026-07-09 23:02:23'),
(693, 'App\\Models\\Guardian', 19, 'guardian_token', '0f06c84fbf09ce112f2117557317ee8338b9fb1cdbb40042f7513dfdc039ff15', '[\"*\"]', '2026-07-09 23:12:42', NULL, '2026-07-09 21:05:00', '2026-07-09 23:12:42'),
(694, 'App\\Models\\Guardian', 19, 'guardian_token', '6ff223141129064f09f9ab46b15cd43375295b8a8d68377327911a01ee64740c', '[\"*\"]', '2026-07-09 23:16:14', NULL, '2026-07-09 23:13:23', '2026-07-09 23:16:14'),
(695, 'App\\Models\\Guardian', 19, 'guardian_token', 'c0f6342c49b9241744882c358278a58ed8e353590c4dbb0d9b5c257980eba8a7', '[\"*\"]', '2026-07-09 23:29:50', NULL, '2026-07-09 23:27:09', '2026-07-09 23:29:50'),
(696, 'App\\Models\\Student', 20, 'student-auth-token', '51f3f7bdeb339d7b3ec12320a750c1d1261c42b6ae32d051d7301b51b5ed4637', '[\"*\"]', NULL, NULL, '2026-07-11 15:24:28', '2026-07-11 15:24:28'),
(697, 'App\\Models\\Student', 20, 'student_token', '00ce49abe65864bf69f299a5aeb4de90bb1c27caed507e7c8e7e74c13db858e2', '[\"*\"]', '2026-07-11 15:25:28', NULL, '2026-07-11 15:25:00', '2026-07-11 15:25:28'),
(698, 'App\\Models\\Guardian', 19, 'guardian_token', '5d4f606e45ca5599871104e24e97de76e732dd6145b6ab917e5d4e492f362d8c', '[\"*\"]', '2026-07-11 15:29:09', NULL, '2026-07-11 15:25:34', '2026-07-11 15:29:09'),
(700, 'App\\Models\\Guardian', 19, 'guardian_token', '03bb706823c8eca7f32b02fe89a6c8ce3e0cc8a72f75634943d943e821937dca', '[\"*\"]', '2026-07-11 15:39:28', NULL, '2026-07-11 15:39:17', '2026-07-11 15:39:28'),
(701, 'App\\Models\\Guardian', 19, 'guardian_token', '65a3142c6a4f7a7945cc45d72ddf4507a4b83e07104e5d4bcfff708d6a9834ef', '[\"*\"]', '2026-07-11 16:14:02', NULL, '2026-07-11 15:40:40', '2026-07-11 16:14:02'),
(702, 'App\\Models\\Guardian', 19, 'guardian_token', '2180ed469230351bc774f616bbebfbaf56e10bea62748a5e8b869f8852f8ad63', '[\"*\"]', '2026-07-11 15:38:48', NULL, '2026-07-11 15:38:37', '2026-07-11 15:38:48'),
(703, 'App\\Models\\Guardian', 19, 'guardian_token', '783233b71024387ea35f2447c660729e09d7902d3287fe75d0f000a001795a97', '[\"*\"]', '2026-10-20 09:43:18', NULL, '2026-07-11 15:41:35', '2026-10-20 09:43:18'),
(704, 'App\\Models\\Guardian', 19, 'guardian_token', '59c0c187b1f2a5c083814ecacec3cbd19b9cc93046441c1752d48bc484d242c5', '[\"*\"]', '2026-07-11 16:14:52', NULL, '2026-07-11 16:14:39', '2026-07-11 16:14:52'),
(705, 'App\\Models\\Guardian', 19, 'guardian_token', '87faf54e0cae3e8282272f6ac3eaa1fb38c9fdee888275721fd787f99126b46e', '[\"*\"]', '2026-07-11 16:21:24', NULL, '2026-07-11 16:21:03', '2026-07-11 16:21:24'),
(706, 'App\\Models\\Student', 21, 'student-auth-token', '57798404b1fb6b10b21725b9ea3ae4772768fc21f71731a648a3ff0add981589', '[\"*\"]', NULL, NULL, '2026-07-13 03:11:39', '2026-07-13 03:11:39'),
(707, 'App\\Models\\Guardian', 21, 'guardian_token', '00a07be08f94caf639f5f53e1ebaa2e8ef8b7ab36ad459632559017ad7551654', '[\"*\"]', '2026-07-27 11:20:55', NULL, '2026-07-13 03:46:37', '2026-07-27 11:20:55'),
(708, 'App\\Models\\User', 1, 'user_token', '1c31e80c7ff72d5e42f91da924d266a91e226bc27f1260d68f3bf92dbb0973f0', '[\"*\"]', '2026-07-17 20:07:49', NULL, '2026-07-17 20:07:47', '2026-07-17 20:07:49'),
(709, 'App\\Models\\User', 1, 'user_token', 'f0ae2f001e4237b694957001d02741bad0d0a6d7d4dcc4c1a7aca9a64a36bf20', '[\"*\"]', '2026-07-20 17:22:49', NULL, '2026-07-20 17:22:46', '2026-07-20 17:22:49'),
(710, 'App\\Models\\User', 1, 'user_token', '33ab9419622840b23b1021d3d43f124988cdc5c3a1d9c4c5b8ee0ff97042cd6b', '[\"*\"]', '2026-07-20 17:28:35', NULL, '2026-07-20 17:28:34', '2026-07-20 17:28:35'),
(711, 'App\\Models\\User', 1, 'user_token', '6dc0495459d6b8f49993279b252d6f1e95a56505d1863c3fdc29f2d476569052', '[\"*\"]', '2026-07-23 21:00:25', NULL, '2026-07-23 19:48:02', '2026-07-23 21:00:25'),
(712, 'App\\Models\\User', 1, 'user_token', 'f5a8c10a12a75b928927442fccef774f0ebbc679ee25440275b1c4018bc60fac', '[\"*\"]', '2026-11-07 16:22:44', NULL, '2026-11-07 16:22:39', '2026-11-07 16:22:44'),
(713, 'App\\Models\\Student', 22, 'student-auth-token', '27806354733db056bc631dbf3346e5b27df88e254dbbaae74310eeedc6a68978', '[\"*\"]', NULL, NULL, '2026-11-11 22:16:27', '2026-11-11 22:16:27'),
(714, 'App\\Models\\Student', 22, 'student_token', '8004f1d045bc1e34c9c6f30cc14200586aba0da975764b5c1fa02862bb7adfbd', '[\"*\"]', '2026-11-11 22:17:00', NULL, '2026-11-11 22:16:43', '2026-11-11 22:17:00');

-- --------------------------------------------------------

--
-- Table structure for table `policies`
--

CREATE TABLE `policies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `meta_title` text DEFAULT NULL,
  `meta_keywords` text DEFAULT NULL,
  `meta_tags` text DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `policies`
--

INSERT INTO `policies` (`id`, `title`, `slug`, `description`, `meta_title`, `meta_keywords`, `meta_tags`, `meta_description`, `created_at`, `updated_at`) VALUES
(1, 'PRIVACY POLICY', 'privacy-policy', '<p>At Dotbitz, we value your privacy and are committed to protecting the personal information you share with us. This Privacy Policy explains how we collect, use, store, and safeguard your information when you visit our website, https://www.dotbitz.com, and any other websites or services we own or operate. We are dedicated to maintaining your trust and handling your data responsibly and transparently.</p><p>&nbsp;</p><p>HOW YOUR DATA IS COLLECTED</p><p>We may collect personal information from you in the following ways:</p><p>· When you create an account with us</p><p>· When you subscribe to our newsletters or marketing communications</p><p>· When you submit inquiries or contact us</p><p>· When you purchase our products or services</p><p>· When you voluntarily provide information to our customer support team via email, phone, live chat, or written communication</p><p>We also use cookies and similar technologies to enhance your experience and collect information automatically. By using our website, you consent to the use of these cookies and our ability to access them during future visits.</p><p>&nbsp;</p><p>USE OF DATA &amp; INFORMATION</p><p>We may collect, store, use, and disclose your information for the following purposes. Your personal data will not be processed in a way that is incompatible with these purposes:</p><p>· Personalizing your experience on our website</p><p>· Processing transactions and payments</p><p>· Fulfilling orders, refunds, and service requests</p><p>· Creating and managing your account</p><p>· Communicating with you regarding services, updates, or support</p><p>· Analytics, market research, and business development</p><p>· Sending marketing communications (where consent is provided)</p><p>· Saving preferences to customize our website and communications</p><p>· Internal administration and record keeping</p><p>· Notifying you of changes to our services</p><p>· Collecting feedback through surveys</p><p>· Handling disputes or complaints</p><p>· Complying with legal and regulatory obligations</p><p>&nbsp;</p><p>HOW WE SECURE YOUR DATA</p><p>We take the security, integrity, and confidentiality of your personal information seriously. Dotbitz implements appropriate technical and organizational safeguards to protect your data from unauthorized access, misuse, or disclosure.</p><p>Our website uses Secure Socket Layer (SSL) encryption to protect information transmitted online. We do not store payment details on our servers. Payment processing is handled through secure, encrypted third-party payment providers to ensure your financial information remains protected.</p><p>&nbsp;</p><p>WHO WE MAY SHARE YOUR DATA WITH</p><p>We may share your personal information with trusted third parties where necessary, including:</p><p>Service Providers</p><p>Third-party vendors that help us operate our business, such as:</p><p>· IT and technical support providers</p><p>· Data storage, hosting, and server providers</p><p>· Payment processors</p><p>· Marketing and advertising partners</p><p>· Professional advisors (legal, accounting, consulting)</p><p>Business Partners</p><p>· Sponsors or promoters of any competitions, promotions, or campaigns we may run</p><p>Legal &amp; Regulatory Authorities</p><p>· Courts, law enforcement agencies, regulators, or government authorities where required by law, or to establish, exercise, or defend legal rights</p><p>All third parties are required to handle your data securely and in accordance with applicable privacy laws.</p><p>&nbsp;</p><p>CHANGES TO THIS POLICY</p><p>Dotbitz reserves the right to update this Privacy Policy at any time to reflect changes in our practices, legal requirements, or business operations. We will make reasonable efforts to notify users of any significant updates via our website.</p><p>Your continued use of our website after changes are posted constitutes acceptance of the updated Privacy Policy. Where legally required, we will seek your consent again for material changes affecting how your personal information is processed.</p>', NULL, NULL, NULL, NULL, '2026-04-03 22:08:30', '2026-04-03 22:08:30'),
(2, 'TERMS OF SERVICE', 'terms-of-service', '<p>Effective Date: 02/01/2026</p><p>Welcome to Dotbitz. These Terms of Service (“Terms”) govern your access to and use of the Dotbitz website, applications, and online learning platform, including all courses, content, and services (collectively, the “Services”). By accessing or using Dotbitz, you agree to be bound by these Terms. If you do not agree, please do not use our Services.</p><p>&nbsp;</p><p><strong>1. ABOUT DOTBITZ</strong></p><p>Dotbitz is an online learning platform that provides educational content, digital courses, training materials, and related services. Access to certain content may require registration, subscription, or payment.</p><p>&nbsp;</p><p><strong>2. ELIGIBILITY &amp; ACCOUNT REGISTRATION</strong></p><p>To use certain features of Dotbitz, you must create an account. By registering, you represent that:</p><p>· You are at least 18 years old or have parental/guardian consent</p><p>· The information you provide is accurate, current, and complete</p><p>· You will maintain the confidentiality of your account credentials</p><p>You are responsible for all activities conducted through your account. Please notify us immediately of any unauthorized use.</p><p>&nbsp;</p><p><strong>3. USE OF THE PLATFORM</strong></p><p>You agree to use Dotbitz only for lawful, educational purposes. You must not:</p><p>· Share, resell, or redistribute course content without authorization</p><p>· Copy, record, download, or reproduce content except as permitted</p><p>· Use the platform for fraudulent, harmful, or abusive activities</p><p>· Attempt to disrupt or interfere with platform security or functionality</p><p>We reserve the right to suspend or terminate access for violations of these Terms.</p><p>&nbsp;</p><p><strong>4. COURSES, CONTENT &amp; ACCESS</strong></p><p>· Course content may be updated, modified, or removed at any time</p><p>· Access to courses may be time-limited or subscription-based</p><p>· We do not guarantee that all courses will be available indefinitely</p><p>· Course completion certificates (if offered) are provided at our discretion</p><p>Dotbitz does not guarantee specific learning outcomes, job placement, or certifications unless explicitly stated.</p><p>&nbsp;</p><p><strong>5. PAYMENTS, SUBSCRIPTIONS &amp; REFUNDS</strong></p><p>· Prices are listed in U.S. Dollars (USD) unless otherwise stated</p><p>· Payments are processed securely through third-party payment providers</p><p>· Dotbitz does not store your payment information</p><p>· Subscription terms, renewal, and refund policies will be disclosed at checkout</p><p>Failure to complete payment may result in restricted access to content.</p><p>&nbsp;</p><p><strong>6. INTELLECTUAL PROPERTY</strong></p><p>All content on Dotbitz—including videos, text, graphics, logos, software, and course materials—is owned by or licensed to Dotbitz and protected by intellectual property laws.</p><p>You are granted a limited, non-transferable, non-exclusive license to access course content for personal, non-commercial use only.</p><p>&nbsp;</p><p><strong>7. USER CONTENT &amp; FEEDBACK</strong></p><p>If you submit reviews, feedback, assignments, or other content to Dotbitz, you grant us a worldwide, royalty-free license to use, reproduce, and display such content for platform and business purposes.</p><p>You confirm that your submissions do not violate third-party rights or applicable laws.</p><p>&nbsp;</p><p><strong>8. THIRD-PARTY TOOLS &amp; LINKS</strong></p><p>Dotbitz may integrate or link to third-party services or tools. We are not responsible for the availability, content, or practices of third-party platforms. Use of third-party services is at your own risk.</p><p>&nbsp;</p><p><strong>9. DISCLAIMERS</strong></p><p>Dotbitz provides educational content for informational purposes only. Our Services are provided “as is” and “as available.” We make no warranties regarding accuracy, completeness, or suitability of content for any purpose.</p><p>&nbsp;</p><p><strong>10. LIMITATION OF LIABILITY</strong></p><p>To the maximum extent permitted by law, Dotbitz shall not be liable for any indirect, incidental, special, or consequential damages arising from your use of the platform or inability to access Services.</p><p>Our total liability shall not exceed the amount paid by you to Dotbitz in the preceding twelve (12) months.</p><p>&nbsp;</p><p><strong>11. TERMINATION</strong></p><p>We may suspend or terminate your account or access to the Services at any time, without notice, if you violate these Terms or engage in conduct harmful to Dotbitz or other users.</p><p>Upon termination, your right to access course content will cease.</p><p>&nbsp;</p><p><strong>12. CHANGES TO THESE TERMS</strong></p><p>We reserve the right to update these Terms at any time. Changes will be posted on this page with an updated effective date. Continued use of the Services constitutes acceptance of the revised Terms.</p><p>&nbsp;</p><p><strong>13. GOVERNING LAW &amp; JURISDICTION</strong></p><p>These Terms shall be governed by and construed in accordance with the laws of the State of Ohio, without regard to conflict of law principles. Any disputes arising under these Terms shall be subject to the exclusive jurisdiction of the state and federal courts located in Ohio.</p><p>&nbsp;</p><p><strong>14. CONTACT INFORMATION</strong></p><p>If you have any questions about these Terms of Service, please contact us at:</p><p>info@dotbitz.com</p>', NULL, NULL, NULL, NULL, '2026-04-03 22:16:29', '2026-04-03 22:16:29'),
(3, 'COOKIE POLICY', 'cookie-policy', '<p>Effective Date: 02/01/2026</p><p>This Cookie Policy explains how Dotbitz uses cookies and similar technologies when you visit our website, https://www.dotbitz.com, and use our online learning platform (the “Services”). This policy should be read together with our Privacy Policy.</p><p>&nbsp;</p><p><strong>WHAT ARE COOKIES?</strong></p><p>Cookies are small text files that are stored on your device (computer, tablet, or mobile phone) when you visit a website. They help websites function properly, remember user preferences, and improve the overall user experience.</p><p>&nbsp;</p><p><strong>HOW WE USE COOKIES</strong></p><p>Dotbitz uses cookies to:</p><p>· Enable core website functionality</p><p>· Remember your login details and preferences</p><p>· Improve platform performance and security</p><p>· Analyze usage patterns to enhance learning experiences</p><p>· Personalize content and communications</p><p>· Support marketing and promotional efforts (where applicable)</p><p>&nbsp;</p><p><strong>TYPES OF COOKIES WE USE</strong></p><p>Essential Cookies</p><p>These cookies are necessary for the website and learning platform to function properly. They enable features such as account login, security, and access to courses.</p><p>Performance &amp; Analytics Cookies</p><p>These cookies collect information about how users interact with our platform (e.g., pages visited, time spent on courses). This data helps us improve performance and user experience.</p><p>Functional Cookies</p><p>These cookies remember your preferences, such as language selection and learning progress, to provide a personalized experience.</p><p>Marketing &amp; Advertising Cookies</p><p>These cookies may be used to deliver relevant advertisements and measure the effectiveness of marketing campaigns. They may be set by us or by third-party partners.</p><p>&nbsp;</p><p><strong>THIRD-PARTY COOKIES</strong></p><p>We may allow trusted third-party service providers (such as analytics or payment services) to place cookies on your device to help us operate and improve our Services. These third parties are responsible for their own cookie and privacy practices.</p><p>&nbsp;</p><p><strong>YOUR COOKIE CHOICES</strong></p><p>You can control or disable cookies through your browser settings. Please note that disabling certain cookies may impact the functionality of the Dotbitz platform, including access to courses or account features.</p><p>For more information on managing cookies, visit your browser’s help section.</p><p>&nbsp;</p><p><strong>UPDATES TO THIS COOKIE POLICY</strong></p><p>We may update this Cookie Policy from time to time to reflect changes in technology, legal requirements, or our practices. Updates will be posted on this page with a revised effective date.</p><p>Your continued use of our website or Services after changes are posted constitutes acceptance of the updated Cookie Policy.</p><p>&nbsp;</p><p><strong>CONTACT US</strong></p><p>If you have any questions about this Cookie Policy, please contact us at:<br>info@dotbitz.com</p>', NULL, NULL, NULL, NULL, '2026-04-03 22:21:10', '2026-04-03 22:21:10');

-- --------------------------------------------------------

--
-- Table structure for table `pre_registrations`
--

CREATE TABLE `pre_registrations` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `pre_registrations`
--

INSERT INTO `pre_registrations` (`id`, `name`, `email`, `phone`, `message`, `created_at`, `updated_at`) VALUES
(4, 'Mariama sow', 'sowmariam10@gmail.com', '8622249164', 'Assalaamu aleikoum!\nIs it fully online?\nThank tou', '2026-05-04 01:04:59', '2026-05-04 01:04:59'),
(5, 'Mohamed Dekmouche', 'fatimezra@gmail.com', '8599129910', 'Hello i would like to enroll in this courses because i believe it would help me with coding and online skills', '2026-05-04 09:54:52', '2026-05-04 09:54:52'),
(15, 'Lujain', 'lujainsnothere@gmail.com', '380 261 0006', 'I\'m interested in the course as an eighth grade student in Sunrise Academy hilliard ohio.', '2026-05-13 06:06:43', '2026-05-13 06:06:43'),
(16, 'Basma', 'basmahashmi1@gmail.com', '614-440-3099', 'Registration', '2026-05-19 04:34:15', '2026-05-19 04:34:15');

-- --------------------------------------------------------

--
-- Table structure for table `programatic_seos`
--

CREATE TABLE `programatic_seos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `meta_title` text DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `meta_keywords` text DEFAULT NULL,
  `meta_tags` text DEFAULT NULL,
  `page_schema` text DEFAULT NULL,
  `focus_keyword` text DEFAULT NULL,
  `content` text DEFAULT NULL,
  `image` text DEFAULT NULL,
  `image_alt` text DEFAULT NULL,
  `h1_heading` text DEFAULT NULL,
  `faqs` text DEFAULT NULL,
  `section_content_left` text DEFAULT NULL,
  `section_content_right` text DEFAULT NULL,
  `image_left` text DEFAULT NULL,
  `image_right` text DEFAULT NULL,
  `image_left_alt` text DEFAULT NULL,
  `image_right_alt` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `programatic_seos`
--

INSERT INTO `programatic_seos` (`id`, `title`, `slug`, `meta_title`, `meta_description`, `meta_keywords`, `meta_tags`, `page_schema`, `focus_keyword`, `content`, `image`, `image_alt`, `h1_heading`, `faqs`, `section_content_left`, `section_content_right`, `image_left`, `image_right`, `image_left_alt`, `image_right_alt`, `created_at`, `updated_at`) VALUES
(36, 'Online Coding School Dublin', 'online-coding-school-dublin', '#1 Leading Online Coding School Dublin | Kids Teens & Adults', 'DotBitz Online Coding School Dublin offers project-based coding courses for kids, teens & adults from game design to AI. Register today!', 'Coding Course In Dublin, Coding Course Dublin, Coding Courses In Dublin, Coding Courses Dublin, Online Coding Course In Dublin, Online Coding Course Dublin, Online Coding Courses In Dublin, Online Coding Courses Dublin', 'Coding Course In Dublin, Coding Course Dublin, Coding Courses In Dublin, Coding Courses Dublin, Online Coding Course In Dublin, Online Coding Course Dublin, Online Coding Courses In Dublin, Online Coding Courses Dublin', NULL, 'Online Coding School Dublin', '<p>At DotBitz <strong>Online Coding School Dublin</strong> we offer likeable project-based coding classes intended specifically for kids and teens to build real-world digital skills in a fun and collaborative way. Our organized learning path emphases on creativity, problem-solving and hands-on experience through games, apps and web development projects. Whether your child is a broad beginner or looking to advance their skills our programs are designed to grow with them. Explore more learning prospects through our <a href=\"https://dotbitz.com/\"><strong>Online coding school</strong></a>, or upgrade skills with our <a href=\"https://dotbitz.com/\"><strong>Best online coding courses with certificates</strong></a> and flexible <a href=\"https://dotbitz.com/about-us\"><strong>online coding courses</strong></a>. Students can also assistance from collaborative <a href=\"https://dotbitz.com/about-us\"><strong>Online Coding Classes</strong></a> that make learning coding simple, practical and future-ready.</p><p>Our mission at DotBitz <strong>Online Coding School in Dublin</strong> is to make coding reachable and entertaining while preparing students for future tech careers. Each course emphasizes real project development allowing learners to apply concepts immediately and build a strong portfolio.</p>', 'assets/images/programatic-seo/1780674928_main_6a22f1701a7f7.jpg', 'Online Coding School Dublin', 'Online Coding School Dublin Project Based Coding Classes for Kids and Teens', '{\"question\": \"What is an Online Coding School in Dublin?\", \"answer\": \"An Online Coding School in Dublin is a cloud based learning system where students can learn coding skills such as web development, Python, JavaScript, and software engineering from experienced teachers.\"},{\"question\": \"Who is eligible to join an this Course?\", \"answer\": \"People are Interested in learning our coding programming can join, such as beginners, job seekers, students, and professionals searching to enhance their technical abilities. Most courses are aimed to start from the basics.\"},{\"question\": \" Do I need previous skill to start learning coding online?\", \"answer\": \" No previous experience needed. Online Coding Schools Dublin offer beginner-friendly courses that regularly develop your skills from fundamental concepts to advanced programming.\"} ,{\"question\": \" What programming languages are regularly taught?\", \"answer\": \" Normally Coding include Python, JavaScript, Java, HTML, CSS and occasionally frameworks such as React or Node.js, depending on the course structure.\"} ,{\"question\": \" Can I receive job offer after done an online coding course?\", \"answer\": \" Yes, many learners join these courses to start their career path in software development, web design and IT support. Schools also offer career guidance, portfolio building, and interview preparation.\"}', '<h3>Why Choose Our Online Coding School Dublin for Future-Ready Skills?</h3><p>&nbsp;</p><p>Choosing the right path in tech education can shape your entire future and our <strong>Online Coding School Dublin</strong> is created to Kit out learners with practical industry-relevant skills that go beyond theory. We focus on project-based learning, Functional problem solving and modern programming languages that prepare students for global prospects in software development, web design and app creation. Whether you are a beginner or looking to improvement your skills, our designed courses help you build self-assurance and job-ready skill. Along with our <a href=\"https://en.wikipedia.org/wiki/Dublin,_Ohio\"><strong>Dublin</strong></a> programs we also spread quality learning assist through our <strong>online coding school hilliard</strong> program, assuring students across regions get enter to the same high-standard digital education. With flexible schedules, expert mentors and hands-on coding experience, we make learning both engaging and career-focused for Ready for the future success.</p>', '<h3>Interactive Coding Courses for Beginners and Advanced Learners</h3><p>&nbsp;</p><p>We offer enganing <strong>coding courses in Dublin</strong> designed to support both new learners taking their first steps and advanced learners looking to refine their skills. Our hands-on learning method emphases on Practical projects, helping students form their confidence while learning coding languages, web development, and problem-solving techniques. Whether you are starting from scratch or advance your skill, <strong>Online Coding School Dublin</strong> offers a designed and engaging learning atmosphere that adjusts to your pace. With practical exercises, expert supervision and industry- focused content, students get the skills needed to succeed in today’s fast-growing tech world.</p><p><strong>Contact Our Team for More Information</strong></p><p>&nbsp;</p>', 'assets/images/programatic-seo/1780674928_left_6a22f1701b2e0.jpg', 'assets/images/programatic-seo/1780674928_right_6a22f1701b822.jpg', 'Online Coding School in Dublin', 'Online coding school near Dublin', NULL, '2026-06-25 09:19:39'),
(37, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Laravel SEO Tips', '<p>UPDATE: Laravel 11/12 specific SEO optimizations. We\'ve added details about the new \'SEO-Friendly\' middleware and how to handle Vite assets for faster LCP scores.</p>', 'https://images.pexels.com/photos/110355/pexels-photo-110355.jpeg?w=400', 'Laravel 12 SEO concept', 'Modern Laravel SEO: The 2026 Handbook', '{\"question\": \"Laravel 12 SEO?\", \"answer\": \"Laravel 12 introduces native SEO helpers for automated meta management.\"}', '<h3>Middleware Logic</h3><p>New ways to inject meta tags using the updated Laravel Middleware pipeline.</p>', '<h3>Asset Versioning</h3><p>Using Vite to ensure your CSS/JS doesn\'t block the critical rendering path.</p>', 'https://images.pexels.com/photos/277593/pexels-photo-277593.jpeg?w=400', 'https://images.pexels.com/photos/1181263/pexels-photo-1181263.jpeg?w=400', 'Laravel 12 optimization', 'Speed dashboard', NULL, '2026-05-07 23:15:31'),
(38, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Angular SEO', 'Angular 18/19 Hydration and SEO. This version covers \'Zoneless\' Angular and how it improves Core Web Vitals for better ranking.', 'https://images.pexels.com/photos/208131/pexels-photo-208131.jpeg?w=400', 'Angular Hydration SSR diagram', 'Next-Gen Angular SEO & Hydration', '{\"question\": \"What is Hydration?\", \"answer\": \"Hydration is the process of attaching event listeners to server-rendered HTML for faster TBT scores.\"}', '<h3>SSR & Hydration</h3><p>Implementing partial hydration to make your Angular site lightning fast for Googlebot.</p>', '<h3>Meta Management</h3><p>New Signals-based SEO service for reactive meta tag updates.</p>', 'https://images.pexels.com/photos/267350/pexels-photo-267350.jpeg?w=400', 'https://images.pexels.com/photos/1181467/pexels-photo-1181467.jpeg?w=400', 'Angular Hydration', 'Ranking Chart 2026', NULL, '2026-05-07 23:24:20'),
(44, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Cloud Computing Trends 2026', '<p>Cloud computing has evolved far beyond basic storage solutions, transforming into a backbone for global digital infrastructure. In 2026, we are witnessing a massive shift toward <strong>Distributed Edge Intelligence</strong>, where data is processed locally to eliminate latency. This is paired with the rise of <em>Serverless 2.0</em>, allowing developers to focus entirely on logic while the cloud handles micro-scaling at a millisecond level.</p><p>Furthermore, \'Multi-cloud by Design\' has replaced accidental multi-cloud usage, enabling enterprises to avoid vendor lock-in and optimize costs through automated <strong>Cloud FinOps</strong> frameworks. This guide explores the integration of AI-driven orchestration and how businesses are utilizing \'Sovereign Clouds\' to meet strict data residency laws without sacrificing performance.</p>', 'https://images.pexels.com/photos/1181354/pexels-photo-1181354.jpeg?w=400', 'Cloud infrastructure and servers', 'The Future of Cloud Computing: 2026 Guide', '{\"question\": \"What is Multi-cloud?\", \"answer\": \"It is the use of multiple cloud computing services from different providers to avoid vendor lock-in.\"},{\"question\": \"What is FinOps?\", \"answer\": \"FinOps is an operational framework that brings technology, finance, and business together to manage cloud costs.\"}', '<h3>Serverless Evolution</h3><p>Serverless computing allows developers to build and run applications without managing infrastructure. It provides automatic scaling and high availability by default.</p><ul><li>No server management</li><li>Pay-as-you-go pricing</li><li>Scalability on demand</li></ul>', '<h3>Edge Intelligence</h3><p>Processing data closer to the source reduces latency and bandwidth usage. This is essential for IoT and real-time AI applications.</p><ul><li>Reduced latency</li><li>Enhanced security</li><li>Offline capabilities</li></ul>', 'https://images.pexels.com/photos/1181244/pexels-photo-1181244.jpeg?w=400', 'https://images.pexels.com/photos/256658/pexels-photo-256658.jpeg?w=400', 'Datacenter architecture', 'Cloud connectivity icons', '2026-05-07 23:16:29', '2026-05-08 02:01:55'),
(46, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Modern Digital Marketing', '<p>Digital marketing has transitioned from broad-spectrum advertising to <strong>Hyper-Personalization</strong>. In 2026, consumers expect brands to anticipate their needs using predictive AI models. The \'Death of the Cookie\' has led to a focus on <em>Zero-Party Data</em>, where brands build trust to gain direct consumer insights. This shift ensures higher conversion rates through relevant, intent-based storytelling.</p><p>Additionally, <strong>Social Commerce</strong> has integrated fully into the user experience, allowing for \'one-tap\' purchases within short-form video loops. This guide breaks down how to leverage Large Language Models (LLMs) for real-time ad copy generation and how to maintain brand authenticity in an era of AI-generated content and immersive virtual shopping experiences.</p>', 'https://images.pexels.com/photos/265087/pexels-photo-265087.jpeg?w=400', 'Marketing analytics dashboard', 'Hyper-Personalization in Digital Marketing', '{\"question\": \"What is Social Commerce?\", \"answer\": \"Social commerce is the process of selling products directly within social media platforms like Instagram or TikTok.\"},{\"question\": \"How does AI help marketing?\", \"answer\": \"AI analyzes vast amounts of data to predict trends, personalize content, and optimize ad spend.\"}', '<h3>Content Personalization</h3><p>AI-driven tools help in creating dynamic content that changes based on the user\'s past interactions and preferences.</p><ul><li>Dynamic email campaigns</li><li>Personalized website UI</li><li>Predictive product recommendations</li></ul>', '<h3>Video Marketing Strategy</h3><p>Short-form vertical videos are the most effective way to reach younger demographics and increase brand awareness quickly.</p><ul><li>TikTok & Reels optimization</li><li>Storytelling in 15 seconds</li><li>User-generated content (UGC)</li></ul>', 'https://images.pexels.com/photos/905163/pexels-photo-905163.jpeg?w=400', 'https://images.pexels.com/photos/3183150/pexels-photo-3183150.jpeg?w=400', 'Marketing strategy meeting', 'Social media engagement graph', '2026-05-07 23:16:31', '2026-05-08 02:01:57'),
(47, 'Testing Record', 'testing-record', 'Obcaecati voluptatem', 'Officia earum iusto', 'Id non voluptatem ve', 'Beatae repudiandae p', NULL, 'Ducimus facilis quo', '<h2>The Future of Digital Business and Technology</h2><p>Technology is transforming businesses faster than ever before. Organizations across the world are adopting digital solutions to improve efficiency, enhance customer experiences, and remain competitive. Whether it is artificial intelligence, cloud computing, or data analytics, businesses are investing heavily in modern technologies to drive growth.</p><h2>Why Digital Transformation Matters</h2><p>Digital transformation is more than just adopting new software. It is about changing the way businesses operate and deliver value to customers. Companies that embrace innovation often experience improved productivity, better decision-making, and increased customer satisfaction.</p><h3>Key Benefits</h3><ul><li>Increased operational efficiency</li><li>Better customer engagement</li><li>Faster decision-making</li><li>Reduced operational costs</li><li>Improved scalability</li><li>Enhanced data security</li><li>Better collaboration among teams</li></ul><h3>Steps to Begin Your Digital Journey</h3><ol><li>Analyze your current business processes.</li><li>Identify areas for improvement.</li><li>Choose the right technology stack.</li><li>Train employees effectively.</li><li>Monitor progress and optimize continuously.</li></ol><h2>Modern Technologies Used Today</h2><p>Businesses use a variety of technologies depending on their goals and industry requirements.</p><h3>Backend Development</h3><ul><li>Laravel</li><li>ASP.NET Core</li><li>Node.js</li><li>Django</li><li>Spring Boot</li></ul><h3>Frontend Development</h3><ul><li>React</li><li>Angular</li><li>Vue.js</li><li>Tailwind CSS</li><li>Bootstrap</li></ul><h3>Database Technologies</h3><ul><li>MySQL</li><li>PostgreSQL</li><li>SQL Server</li><li>MongoDB</li><li>Redis</li></ul><h4>Best Practices for Developers</h4><p>Write clean and maintainable code. Follow coding standards, use version control systems such as Git, document your code properly, perform regular testing, and always prioritize security when building applications.</p><h2>Importance of User Experience</h2><p>A beautiful user interface is only one part of a successful application. A great user experience ensures that users can accomplish their goals quickly and efficiently. Fast loading times, responsive layouts, and intuitive navigation contribute significantly to customer satisfaction.</p><h3>Tips for Better User Experience</h3><ul><li>Keep navigation simple.</li><li>Maintain consistent design.</li><li>Use readable typography.</li><li>Optimize images and assets.</li><li>Ensure mobile responsiveness.</li><li>Provide meaningful feedback for user actions.</li></ul><h2>Business Growth Strategies</h2><p>Every successful business focuses on continuous improvement and innovation. Companies should regularly evaluate market trends, understand customer needs, and invest in employee development.</p><h3>Effective Growth Strategies</h3><ul><li>Build a strong online presence.</li><li>Invest in digital marketing.</li><li>Focus on customer satisfaction.</li><li>Automate repetitive tasks.</li><li>Analyze business data regularly.</li><li>Expand into new markets.</li></ul><h2>Frequently Asked Questions</h2><h3>What is Digital Transformation?</h3><p>Digital transformation is the integration of digital technologies into every aspect of a business to improve processes, customer experiences, and overall performance.</p><h3>Why is Cloud Computing Important?</h3><p>Cloud computing provides flexibility, scalability, and cost savings while allowing businesses to access their applications and data from anywhere.</p><h3>What Skills Should Modern Developers Learn?</h3><p>Modern developers should have knowledge of programming languages, databases, APIs, cloud platforms, version control, security principles, and communication skills.</p><h2>Conclusion</h2><p>Technology continues to reshape every industry. Businesses that embrace innovation, invest in skilled professionals, and focus on delivering exceptional customer experiences are well-positioned for long-term success. Continuous learning, adaptation, and strategic planning remain the keys to sustainable growth in today\'s digital world.</p>', 'assets/images/programatic-seo/1783053853_main_6a473e1dc8cfd.jpg', 'Quo adipisicing cons', 'Necessitatibus exped', NULL, '<h2>The Future of Digital Business and Technology</h2><p>Technology is transforming businesses faster than ever before. Organizations across the world are adopting digital solutions to improve efficiency, enhance customer experiences, and remain competitive. Whether it is artificial intelligence, cloud computing, or data analytics, businesses are investing heavily in modern technologies to drive growth.</p><h2>Why Digital Transformation Matters</h2><p>Digital transformation is more than just adopting new software. It is about changing the way businesses operate and deliver value to customers. Companies that embrace innovation often experience improved productivity, better decision-making, and increased customer satisfaction.</p><h3>Key Benefits</h3><ul><li>Increased operational efficiency</li><li>Better customer engagement</li><li>Faster decision-making</li><li>Reduced operational costs</li><li>Improved scalability</li><li>Enhanced data security</li><li>Better collaboration among teams</li></ul><h3>Steps to Begin Your Digital Journey</h3><ol><li>Analyze your current business processes.</li><li>Identify areas for improvement.</li><li>Choose the right technology stack.</li><li>Train employees effectively.</li><li>Monitor progress and optimize continuously.</li></ol><h2>Modern Technologies Used Today</h2><p>Businesses use a variety of technologies depending on their goals and industry requirements.</p><h3>Backend Development</h3><ul><li>Laravel</li><li>ASP.NET Core</li><li>Node.js</li><li>Django</li><li>Spring Boot</li></ul><h3>Frontend Development</h3><ul><li>React</li><li>Angular</li><li>Vue.js</li><li>Tailwind CSS</li><li>Bootstrap</li></ul><h3>Database Technologies</h3><ul><li>MySQL</li><li>PostgreSQL</li><li>SQL Server</li><li>MongoDB</li><li>Redis</li></ul><h4>Best Practices for Developers</h4><p>Write clean and maintainable code. Follow coding standards, use version control systems such as Git, document your code properly, perform regular testing, and always prioritize security when building applications.</p><h2>Importance of User Experience</h2><p>A beautiful user interface is only one part of a successful application. A great user experience ensures that users can accomplish their goals quickly and efficiently. Fast loading times, responsive layouts, and intuitive navigation contribute significantly to customer satisfaction.</p><h3>Tips for Better User Experience</h3><ul><li>Keep navigation simple.</li><li>Maintain consistent design.</li><li>Use readable typography.</li><li>Optimize images and assets.</li><li>Ensure mobile responsiveness.</li><li>Provide meaningful feedback for user actions.</li></ul><h2>Business Growth Strategies</h2><p>Every successful business focuses on continuous improvement and innovation. Companies should regularly evaluate market trends, understand customer needs, and invest in employee development.</p><h3>Effective Growth Strategies</h3><ul><li>Build a strong online presence.</li><li>Invest in digital marketing.</li><li>Focus on customer satisfaction.</li><li>Automate repetitive tasks.</li><li>Analyze business data regularly.</li><li>Expand into new markets.</li></ul><h2>Frequently Asked Questions</h2><h3>What is Digital Transformation?</h3><p>Digital transformation is the integration of digital technologies into every aspect of a business to improve processes, customer experiences, and overall performance.</p><h3>Why is Cloud Computing Important?</h3><p>Cloud computing provides flexibility, scalability, and cost savings while allowing businesses to access their applications and data from anywhere.</p><h3>What Skills Should Modern Developers Learn?</h3><p>Modern developers should have knowledge of programming languages, databases, APIs, cloud platforms, version control, security principles, and communication skills.</p><h2>Conclusion</h2><p>Technology continues to reshape every industry. Businesses that embrace innovation, invest in skilled professionals, and focus on delivering exceptional customer experiences are well-positioned for long-term success. Continuous learning, adaptation, and strategic planning remain the keys to sustainable growth in today\'s digital world.</p>', '<h2>The Future of Digital Business and Technology</h2><p>Technology is transforming businesses faster than ever before. Organizations across the world are adopting digital solutions to improve efficiency, enhance customer experiences, and remain competitive. Whether it is artificial intelligence, cloud computing, or data analytics, businesses are investing heavily in modern technologies to drive growth.</p><h2>Why Digital Transformation Matters</h2><p>Digital transformation is more than just adopting new software. It is about changing the way businesses operate and deliver value to customers. Companies that embrace innovation often experience improved productivity, better decision-making, and increased customer satisfaction.</p><h3>Key Benefits</h3><ul><li>Increased operational efficiency</li><li>Better customer engagement</li><li>Faster decision-making</li><li>Reduced operational costs</li><li>Improved scalability</li><li>Enhanced data security</li><li>Better collaboration among teams</li></ul><h3>Steps to Begin Your Digital Journey</h3><ol><li>Analyze your current business processes.</li><li>Identify areas for improvement.</li><li>Choose the right technology stack.</li><li>Train employees effectively.</li><li>Monitor progress and optimize continuously.</li></ol><h2>Modern Technologies Used Today</h2><p>Businesses use a variety of technologies depending on their goals and industry requirements.</p><h3>Backend Development</h3><ul><li>Laravel</li><li>ASP.NET Core</li><li>Node.js</li><li>Django</li><li>Spring Boot</li></ul><h3>Frontend Development</h3><ul><li>React</li><li>Angular</li><li>Vue.js</li><li>Tailwind CSS</li><li>Bootstrap</li></ul><h3>Database Technologies</h3><ul><li>MySQL</li><li>PostgreSQL</li><li>SQL Server</li><li>MongoDB</li><li>Redis</li></ul><h4>Best Practices for Developers</h4><p>Write clean and maintainable code. Follow coding standards, use version control systems such as Git, document your code properly, perform regular testing, and always prioritize security when building applications.</p><h2>Importance of User Experience</h2><p>A beautiful user interface is only one part of a successful application. A great user experience ensures that users can accomplish their goals quickly and efficiently. Fast loading times, responsive layouts, and intuitive navigation contribute significantly to customer satisfaction.</p><h3>Tips for Better User Experience</h3><ul><li>Keep navigation simple.</li><li>Maintain consistent design.</li><li>Use readable typography.</li><li>Optimize images and assets.</li><li>Ensure mobile responsiveness.</li><li>Provide meaningful feedback for user actions.</li></ul><h2>Business Growth Strategies</h2><p>Every successful business focuses on continuous improvement and innovation. Companies should regularly evaluate market trends, understand customer needs, and invest in employee development.</p><h3>Effective Growth Strategies</h3><ul><li>Build a strong online presence.</li><li>Invest in digital marketing.</li><li>Focus on customer satisfaction.</li><li>Automate repetitive tasks.</li><li>Analyze business data regularly.</li><li>Expand into new markets.</li></ul><h2>Frequently Asked Questions</h2><h3>What is Digital Transformation?</h3><p>Digital transformation is the integration of digital technologies into every aspect of a business to improve processes, customer experiences, and overall performance.</p><h3>Why is Cloud Computing Important?</h3><p>Cloud computing provides flexibility, scalability, and cost savings while allowing businesses to access their applications and data from anywhere.</p><h3>What Skills Should Modern Developers Learn?</h3><p>Modern developers should have knowledge of programming languages, databases, APIs, cloud platforms, version control, security principles, and communication skills.</p><h2>Conclusion</h2><p>Technology continues to reshape every industry. Businesses that embrace innovation, invest in skilled professionals, and focus on delivering exceptional customer experiences are well-positioned for long-term success. Continuous learning, adaptation, and strategic planning remain the keys to sustainable growth in today\'s digital world.</p>', 'assets/images/programatic-seo/1783053853_left_6a473e1dc9f30.jpg', 'assets/images/programatic-seo/1783053853_right_6a473e1dca462.jpg', 'Sit iure ullam neque', 'Non et velit dolore', '2026-07-03 11:40:25', '2026-07-03 13:00:28'),
(48, 'New Content', 'new-content', 'testing', 'testing', 'testing', 'testing', NULL, 'new content', '<h2>Complete Guide to Online Learning</h2><p>Online learning has become one of the most effective ways to acquire new skills and advance careers. With access to high-quality courses, interactive learning platforms, and expert instructors, students can learn anytime and anywhere.</p><h2>Why Choose Online Learning?</h2><p>Online education offers flexibility, affordability, and access to a global community of learners. It allows students to balance their education with work, family, and other responsibilities.</p><h3>Advantages of Online Education</h3><ul><li>Learn at your own pace.</li><li>Access courses from anywhere in the world.</li><li>Save time and travel costs.</li><li>Learn from experienced instructors.</li><li>Gain industry-relevant skills.</li><li>Receive certificates upon course completion.</li></ul><h3>How to Succeed as an Online Student</h3><ol><li>Create a dedicated study schedule.</li><li>Set clear learning goals.</li><li>Take notes during lectures.</li><li>Complete assignments on time.</li><li>Participate in discussions.</li><li>Practice what you learn regularly.</li></ol><h2>Popular Fields of Study</h2><p>Students can choose from thousands of courses across different disciplines.</p><h3>Programming and Software Development</h3><p>Programming remains one of the most in-demand skills worldwide. Learning programming enables students to build websites, mobile applications, desktop software, and enterprise systems.</p><p>Popular programming languages include:</p><ul><li>PHP</li><li>JavaScript</li><li>Python</li><li>C#</li><li>Java</li><li>Go</li></ul><h3>Business and Entrepreneurship</h3><p>Business courses help learners understand management, marketing, finance, leadership, and entrepreneurship.</p><p>Topics often include:</p><ul><li>Business Planning</li><li>Digital Marketing</li><li>Financial Management</li><li>Leadership Skills</li><li>Sales Strategies</li><li>Customer Relationship Management</li></ul><h3>Graphic Design</h3><p>Creative professionals can learn:</p><ul><li>Adobe Photoshop</li><li>Adobe Illustrator</li><li>UI/UX Design</li><li>Branding</li><li>Motion Graphics</li><li>Logo Design</li></ul><h4>Tips for Effective Learning</h4><p>Consistency is more important than studying for long hours. Spend at least one hour every day learning something new, reviewing previous lessons, and practicing your skills.</p><h2>Building Practical Experience</h2><p>Learning theory is important, but practical experience is what truly develops expertise. Build personal projects, contribute to open-source communities, and solve real-world problems.</p><h3>Project Ideas</h3><ul><li>Personal Portfolio Website</li><li>E-commerce Store</li><li>School Management System</li><li>Blog Platform</li><li>Task Management Application</li><li>Inventory Management System</li></ul><h2>Essential Soft Skills</h2><p>Technical knowledge alone is not enough for career success. Employers also value strong interpersonal skills.</p><p>Important soft skills include:</p><ul><li>Communication</li><li>Problem Solving</li><li>Teamwork</li><li>Critical Thinking</li><li>Time Management</li><li>Leadership</li><li>Adaptability</li></ul><h2>Career Opportunities</h2><p>Completing professional courses can open doors to various career paths.</p><h3>Common Job Roles</h3><ul><li>Software Engineer</li><li>Full Stack Developer</li><li>UI/UX Designer</li><li>Data Analyst</li><li>Digital Marketing Specialist</li><li>Project Manager</li><li>Business Analyst</li></ul><h3>Preparing for Interviews</h3><p>To increase your chances of success:</p><ol><li>Practice coding challenges.</li><li>Build a strong portfolio.</li><li>Update your resume regularly.</li><li>Improve communication skills.</li><li>Research the company before interviews.</li><li>Be confident and honest during discussions.</li></ol><h2>Frequently Asked Questions</h2><h3>Is online learning as effective as classroom learning?</h3><p>Yes. With discipline, consistent practice, and quality course materials, online learning can be just as effective as traditional classroom education.</p><h3>How many hours should I study each day?</h3><p>Most experts recommend studying between one and three hours daily, depending on your goals and schedule.</p><h3>Do online certificates have value?</h3><p>Certificates from reputable institutions and learning platforms can strengthen your resume and demonstrate your commitment to continuous learning.</p><h2>Final Thoughts</h2><p>Education is a lifelong journey. Whether you are a student, professional, or entrepreneur, continuously upgrading your knowledge helps you stay competitive in an ever-changing world. By combining theoretical understanding with hands-on practice, you can build valuable skills and create new opportunities for personal and professional growth.</p><p>&nbsp;</p>', NULL, NULL, 'new content', NULL, '<h2>Complete Guide to Online Learning</h2><p>Online learning has become one of the most effective ways to acquire new skills and advance careers. With access to high-quality courses, interactive learning platforms, and expert instructors, students can learn anytime and anywhere.</p><h2>Why Choose Online Learning?</h2><p>Online education offers flexibility, affordability, and access to a global community of learners. It allows students to balance their education with work, family, and other responsibilities.</p><h3>Advantages of Online Education</h3><ul><li>Learn at your own pace.</li><li>Access courses from anywhere in the world.</li><li>Save time and travel costs.</li><li>Learn from experienced instructors.</li><li>Gain industry-relevant skills.</li><li>Receive certificates upon course completion.</li></ul><h3>How to Succeed as an Online Student</h3><ol><li>Create a dedicated study schedule.</li><li>Set clear learning goals.</li><li>Take notes during lectures.</li><li>Complete assignments on time.</li><li>Participate in discussions.</li><li>Practice what you learn regularly.</li></ol><h2>Popular Fields of Study</h2><p>Students can choose from thousands of courses across different disciplines.</p><h3>Programming and Software Development</h3><p>Programming remains one of the most in-demand skills worldwide. Learning programming enables students to build websites, mobile applications, desktop software, and enterprise systems.</p><p>Popular programming languages include:</p><ul><li>PHP</li><li>JavaScript</li><li>Python</li><li>C#</li><li>Java</li><li>Go</li></ul><h3>Business and Entrepreneurship</h3><p>Business courses help learners understand management, marketing, finance, leadership, and entrepreneurship.</p><p>Topics often include:</p><ul><li>Business Planning</li><li>Digital Marketing</li><li>Financial Management</li><li>Leadership Skills</li><li>Sales Strategies</li><li>Customer Relationship Management</li></ul><h3>Graphic Design</h3><p>Creative professionals can learn:</p><ul><li>Adobe Photoshop</li><li>Adobe Illustrator</li><li>UI/UX Design</li><li>Branding</li><li>Motion Graphics</li><li>Logo Design</li></ul><h4>Tips for Effective Learning</h4><p>Consistency is more important than studying for long hours. Spend at least one hour every day learning something new, reviewing previous lessons, and practicing your skills.</p><h2>Building Practical Experience</h2><p>Learning theory is important, but practical experience is what truly develops expertise. Build personal projects, contribute to open-source communities, and solve real-world problems.</p><h3>Project Ideas</h3><ul><li>Personal Portfolio Website</li><li>E-commerce Store</li><li>School Management System</li><li>Blog Platform</li><li>Task Management Application</li><li>Inventory Management System</li></ul><h2>Essential Soft Skills</h2><p>Technical knowledge alone is not enough for career success. Employers also value strong interpersonal skills.</p><p>Important soft skills include:</p><ul><li>Communication</li><li>Problem Solving</li><li>Teamwork</li><li>Critical Thinking</li><li>Time Management</li><li>Leadership</li><li>Adaptability</li></ul><h2>Career Opportunities</h2><p>Completing professional courses can open doors to various career paths.</p><h3>Common Job Roles</h3><ul><li>Software Engineer</li><li>Full Stack Developer</li><li>UI/UX Designer</li><li>Data Analyst</li><li>Digital Marketing Specialist</li><li>Project Manager</li><li>Business Analyst</li></ul><h3>Preparing for Interviews</h3><p>To increase your chances of success:</p><ol><li>Practice coding challenges.</li><li>Build a strong portfolio.</li><li>Update your resume regularly.</li><li>Improve communication skills.</li><li>Research the company before interviews.</li><li>Be confident and honest during discussions.</li></ol><h2>Frequently Asked Questions</h2><h3>Is online learning as effective as classroom learning?</h3><p>Yes. With discipline, consistent practice, and quality course materials, online learning can be just as effective as traditional classroom education.</p><h3>How many hours should I study each day?</h3><p>Most experts recommend studying between one and three hours daily, depending on your goals and schedule.</p><h3>Do online certificates have value?</h3><p>Certificates from reputable institutions and learning platforms can strengthen your resume and demonstrate your commitment to continuous learning.</p><h2>Final Thoughts</h2><p>Education is a lifelong journey. Whether you are a student, professional, or entrepreneur, continuously upgrading your knowledge helps you stay competitive in an ever-changing world. By combining theoretical understanding with hands-on practice, you can build valuable skills and create new opportunities for personal and professional growth.</p><p>&nbsp;</p>', '<h2>Complete Guide to Online Learning</h2><p>Online learning has become one of the most effective ways to acquire new skills and advance careers. With access to high-quality courses, interactive learning platforms, and expert instructors, students can learn anytime and anywhere.</p><h2>Why Choose Online Learning?</h2><p>Online education offers flexibility, affordability, and access to a global community of learners. It allows students to balance their education with work, family, and other responsibilities.</p><h3>Advantages of Online Education</h3><ul><li>Learn at your own pace.</li><li>Access courses from anywhere in the world.</li><li>Save time and travel costs.</li><li>Learn from experienced instructors.</li><li>Gain industry-relevant skills.</li><li>Receive certificates upon course completion.</li></ul><h3>How to Succeed as an Online Student</h3><ol><li>Create a dedicated study schedule.</li><li>Set clear learning goals.</li><li>Take notes during lectures.</li><li>Complete assignments on time.</li><li>Participate in discussions.</li><li>Practice what you learn regularly.</li></ol><h2>Popular Fields of Study</h2><p>Students can choose from thousands of courses across different disciplines.</p><h3>Programming and Software Development</h3><p>Programming remains one of the most in-demand skills worldwide. Learning programming enables students to build websites, mobile applications, desktop software, and enterprise systems.</p><p>Popular programming languages include:</p><ul><li>PHP</li><li>JavaScript</li><li>Python</li><li>C#</li><li>Java</li><li>Go</li></ul><h3>Business and Entrepreneurship</h3><p>Business courses help learners understand management, marketing, finance, leadership, and entrepreneurship.</p><p>Topics often include:</p><ul><li>Business Planning</li><li>Digital Marketing</li><li>Financial Management</li><li>Leadership Skills</li><li>Sales Strategies</li><li>Customer Relationship Management</li></ul><h3>Graphic Design</h3><p>Creative professionals can learn:</p><ul><li>Adobe Photoshop</li><li>Adobe Illustrator</li><li>UI/UX Design</li><li>Branding</li><li>Motion Graphics</li><li>Logo Design</li></ul><h4>Tips for Effective Learning</h4><p>Consistency is more important than studying for long hours. Spend at least one hour every day learning something new, reviewing previous lessons, and practicing your skills.</p><h2>Building Practical Experience</h2><p>Learning theory is important, but practical experience is what truly develops expertise. Build personal projects, contribute to open-source communities, and solve real-world problems.</p><h3>Project Ideas</h3><ul><li>Personal Portfolio Website</li><li>E-commerce Store</li><li>School Management System</li><li>Blog Platform</li><li>Task Management Application</li><li>Inventory Management System</li></ul><h2>Essential Soft Skills</h2><p>Technical knowledge alone is not enough for career success. Employers also value strong interpersonal skills.</p><p>Important soft skills include:</p><ul><li>Communication</li><li>Problem Solving</li><li>Teamwork</li><li>Critical Thinking</li><li>Time Management</li><li>Leadership</li><li>Adaptability</li></ul><h2>Career Opportunities</h2><p>Completing professional courses can open doors to various career paths.</p><h3>Common Job Roles</h3><ul><li>Software Engineer</li><li>Full Stack Developer</li><li>UI/UX Designer</li><li>Data Analyst</li><li>Digital Marketing Specialist</li><li>Project Manager</li><li>Business Analyst</li></ul><h3>Preparing for Interviews</h3><p>To increase your chances of success:</p><ol><li>Practice coding challenges.</li><li>Build a strong portfolio.</li><li>Update your resume regularly.</li><li>Improve communication skills.</li><li>Research the company before interviews.</li><li>Be confident and honest during discussions.</li></ol><h2>Frequently Asked Questions</h2><h3>Is online learning as effective as classroom learning?</h3><p>Yes. With discipline, consistent practice, and quality course materials, online learning can be just as effective as traditional classroom education.</p><h3>How many hours should I study each day?</h3><p>Most experts recommend studying between one and three hours daily, depending on your goals and schedule.</p><h3>Do online certificates have value?</h3><p>Certificates from reputable institutions and learning platforms can strengthen your resume and demonstrate your commitment to continuous learning.</p><h2>Final Thoughts</h2><p>Education is a lifelong journey. Whether you are a student, professional, or entrepreneur, continuously upgrading your knowledge helps you stay competitive in an ever-changing world. By combining theoretical understanding with hands-on practice, you can build valuable skills and create new opportunities for personal and professional growth.</p><p>&nbsp;</p>', NULL, NULL, NULL, NULL, '2026-07-03 13:06:25', '2026-07-03 13:06:25'),
(49, 'Online Coding School Hilliard', 'online-coding-school-hilliard', 'Online Coding School Hilliard | DotBitz', 'Join DotBitz Online Coding School in Hilliard, Ohio, USA. Learn coding online with expert instructors. Enroll today and start building tech skills!', 'Summer Camp Hilliard, Online Computer Academy Hilliard, Computer Academy Hilliard, Hilliard Ohio Summer Camps, Online Coding School Hilliard, Coding School Hilliard, Coding School In Hilliard, Coding School Hilliard Ohio, Coding School In Hilliard Ohio, Online Coding School Hilliard Ohio, Online Coding School In Hilliard Ohio, Coding School Hilliard For Kids, Hilliard Summer Camps, Coding School Hilliard For Teens, Coding School Hilliard For Adults, Online Coding School Hilliard For Kids, Online Coding School Hilliard For Teens, Online Coding School Hilliard For Adults, Online Coding School In Hilliard, Online Coding School Near Hilliard, Online Coding Classes Hilliard, Coding Classes Hilliard, Coding Classes In Hilliard, Online Coding Classes In Hilliard, Online Coding Classes Near Hilliard, Online Coding Classes Hilliard For Kids, Online Coding Classes Hilliard For Teens, Online Coding Classes Hilliard For Adults, Online Computer Academy In Hilliard, Coding Course In Hilliard, Project Based Coding Classes Hilliard, Project Based Coding Classes Hilliard For Kids, Project Based Coding Classes Hilliard For Teens, Project Based Coding Classes Hilliard For Adults, Coding Course Hilliard, Coding Courses In Hilliard, Coding Courses Hilliard, Online Coding Course In Hilliard, Online Coding Course Hilliard, Online Coding Courses In Hilliard, Online Coding Courses Hilliard, Learn Coding Online In Hilliard, Learn Coding Online Hilliard, Programming Course Online Hilliard, Programming Course Online In Hilliard, Coding Training Courses Hilliard, Learn Programming Online Hilliard, Learn Programming Online In Hilliard, Computer Programming Tutors In Hilliard, Computer Academy In Hilliard, Online College For Coding Hilliard, Computer Coding Classes For Kids Near Hilliard, Programming Classes For Kids Hilliard, Coding School For Kids Hilliard, Coding Classes For Kids Hilliard, Kids Coding Classes Hilliard Ohio, STEM Classes For Kids In Hilliard, Coding Camp Hilliard Ohio, Best Online Coding School In Hilliard Ohio, Affordable Coding Classes For Kids In Hilliard, Coding Courses For Beginners In Hilliard, Summer Coding Camps In Hilliard Ohio, Python Classes For Kids In Hilliard, Hilliard Ohio Coding School, Hilliard STEM Classes, After-School Coding Programs In Hilliard, Technology Classes For Children In Hilliard, Coding Lessons For Teens Near Hilliard', 'Summer Camp Hilliard, Online Computer Academy Hilliard, Computer Academy Hilliard, Hilliard Ohio Summer Camps, Online Coding School Hilliard, Coding School Hilliard, Coding School In Hilliard, Coding School Hilliard Ohio, Coding School In Hilliard Ohio, Online Coding School Hilliard Ohio, Online Coding School In Hilliard Ohio, Coding School Hilliard For Kids, Hilliard Summer Camps, Coding School Hilliard For Teens, Coding School Hilliard For Adults, Online Coding School Hilliard For Kids, Online Coding School Hilliard For Teens, Online Coding School Hilliard For Adults, Online Coding School In Hilliard, Online Coding School Near Hilliard, Online Coding Classes Hilliard, Coding Classes Hilliard, Coding Classes In Hilliard, Online Coding Classes In Hilliard, Online Coding Classes Near Hilliard, Online Coding Classes Hilliard For Kids, Online Coding Classes Hilliard For Teens, Online Coding Classes Hilliard For Adults, Online Computer Academy In Hilliard, Coding Course In Hilliard, Project Based Coding Classes Hilliard, Project Based Coding Classes Hilliard For Kids, Project Based Coding Classes Hilliard For Teens, Project Based Coding Classes Hilliard For Adults, Coding Course Hilliard, Coding Courses In Hilliard, Coding Courses Hilliard, Online Coding Course In Hilliard, Online Coding Course Hilliard, Online Coding Courses In Hilliard, Online Coding Courses Hilliard, Learn Coding Online In Hilliard, Learn Coding Online Hilliard, Programming Course Online Hilliard, Programming Course Online In Hilliard, Coding Training Courses Hilliard, Learn Programming Online Hilliard, Learn Programming Online In Hilliard, Computer Programming Tutors In Hilliard, Computer Academy In Hilliard, Online College For Coding Hilliard, Computer Coding Classes For Kids Near Hilliard, Programming Classes For Kids Hilliard, Coding School For Kids Hilliard, Coding Classes For Kids Hilliard, Kids Coding Classes Hilliard Ohio, STEM Classes For Kids In Hilliard, Coding Camp Hilliard Ohio, Best Online Coding School In Hilliard Ohio, Affordable Coding Classes For Kids In Hilliard, Coding Courses For Beginners In Hilliard, Summer Coding Camps In Hilliard Ohio, Python Classes For Kids In Hilliard, Hilliard Ohio Coding School, Hilliard STEM Classes, After-School Coding Programs In Hilliard, Technology Classes For Children In Hilliard, Coding Lessons For Teens Near Hilliard', NULL, 'Online Coding School Hilliard', '<p>DotBitz <strong>Online Coding School Hilliard</strong> provides students with an attractive and engaging way to learn coding from the comfort of their houses. <a href=\"https://dotbitz.com/\"><strong>DotBitz </strong></a>offer age suitable lessons that help children and teens build important coding skills through hands on projects, game development and real world applications. Our expert instructors create a helpful learning situation that encourages creativity, problem solving, and confidence in technology.</p>', NULL, NULL, 'Online Coding School Hilliard', NULL, '<h3>Why Choose Our Online Coding School Dublin?</h3><p>&nbsp;</p><p>Choosing DotBitz means joining a supportive community that encourages creativity, critical thinking, and problem solving. As a trusted Online Coding School Hilliard, we provide comprehensive coding programs that help students develop confidence and technical expertise. With our expert mentorship and interactive online coding courses Dublin students can unlock exciting opportunities in computer science and technology.<br>&nbsp;</p>', '<h3>Why Choose Our Online Coding School Dublin?</h3><p>&nbsp;</p><p>Choosing DotBitz means joining a supportive community that encourages creativity, critical thinking, and problem solving. As a trusted Online Coding School Hilliard, we provide comprehensive coding programs that help students develop confidence and technical expertise. With our expert mentorship and interactive online coding courses Dublin students can unlock exciting opportunities in computer science and technology.<br>&nbsp;</p>', NULL, NULL, NULL, NULL, '2026-07-04 04:13:24', '2026-07-06 23:13:25'),
(50, 'test article', 'test-article', NULL, NULL, NULL, NULL, NULL, 'test', '<h2>test</h2><h3>test</h3><h4>test</h4>', NULL, NULL, 'test', NULL, '<h2>test</h2><h3>test</h3><h4>test</h4>', '<h2>test</h2><h3>test</h3><h4>test</h4>', NULL, NULL, NULL, NULL, '2026-07-07 03:39:38', '2026-07-07 03:39:38');

-- --------------------------------------------------------

--
-- Table structure for table `quizzes`
--

CREATE TABLE `quizzes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `marks` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive','draft') NOT NULL DEFAULT 'draft',
  `duration` int(11) DEFAULT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `batch_id` bigint(20) UNSIGNED NOT NULL,
  `due_date` datetime DEFAULT NULL,
  `start_date` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `quizzes`
--

INSERT INTO `quizzes` (`id`, `name`, `marks`, `status`, `duration`, `course_id`, `batch_id`, `due_date`, `start_date`, `created_at`, `updated_at`) VALUES
(12, 'quiz 1', '3', 'active', 3, 15, 5, '2026-04-09 17:45:00', NULL, '2026-04-09 00:45:43', '2026-04-09 00:45:43'),
(13, 'quiz 2', '2', 'active', 2, 15, 5, '2026-04-10 17:58:00', NULL, '2026-04-09 00:58:42', '2026-04-09 00:58:42'),
(14, 'testing quiz', '10.5', 'active', 30, 15, 5, '2026-04-23 00:55:00', NULL, '2026-04-09 16:57:06', '2026-04-09 17:07:39'),
(15, 'quiz 5', '12.5', 'active', 2, 15, 5, '2026-04-13 14:41:00', NULL, '2026-04-10 21:41:46', '2026-04-10 21:41:46'),
(16, 'testing for start date', '3', 'active', 2, 15, 5, '2026-04-16 23:57:00', NULL, '2026-04-15 06:58:22', '2026-04-15 06:58:22'),
(17, 'testing live', '5', 'active', 5, 15, 5, '2026-04-24 00:00:00', NULL, '2026-04-22 23:35:07', '2026-04-22 23:36:08'),
(18, 'testing quiz start date', '8.5', 'active', 5, 15, 5, '2026-04-27 19:33:00', NULL, '2026-04-24 02:33:23', '2026-04-24 02:33:23'),
(19, 'test for doc', '7', 'active', 0, 15, 5, '2026-05-23 15:41:00', NULL, '2026-05-20 17:41:53', '2026-05-20 17:41:53');

-- --------------------------------------------------------

--
-- Table structure for table `quiz_attempts`
--

CREATE TABLE `quiz_attempts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `quiz_id` bigint(20) UNSIGNED NOT NULL,
  `status` enum('pending','completed','time_up','expired') NOT NULL DEFAULT 'pending',
  `obtained_marks` varchar(11) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `is_checked` tinyint(1) NOT NULL DEFAULT 0,
  `is_reattempt` tinyint(1) NOT NULL DEFAULT 0,
  `is_overdue` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `quiz_attempts`
--

INSERT INTO `quiz_attempts` (`id`, `student_id`, `quiz_id`, `status`, `obtained_marks`, `remarks`, `is_checked`, `is_reattempt`, `is_overdue`, `created_at`, `updated_at`) VALUES
(9, 2, 12, 'completed', '0', 'needs improvement', 1, 0, 0, '2026-04-09 01:00:03', '2026-04-09 01:03:06'),
(10, 2, 13, 'completed', '2', 'goo attempt', 1, 0, 0, '2026-04-09 01:03:13', '2026-04-09 01:05:27'),
(14, 2, 15, 'completed', '9', NULL, 1, 0, 1, '2026-04-13 22:49:17', '2026-04-17 01:03:41'),
(15, 2, 14, 'completed', '3', NULL, 1, 0, 0, '2026-04-13 22:51:10', '2026-04-17 04:26:31'),
(16, 2, 16, 'completed', '1', NULL, 1, 0, 0, '2026-04-15 23:23:06', '2026-04-17 01:06:50');

-- --------------------------------------------------------

--
-- Table structure for table `quiz_attempt_answers`
--

CREATE TABLE `quiz_attempt_answers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quiz_attempt_id` bigint(20) UNSIGNED NOT NULL,
  `mcq_id` bigint(20) UNSIGNED NOT NULL,
  `student_answer` text DEFAULT NULL,
  `status` enum('pending','correct','wrong') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `quiz_attempt_answers`
--

INSERT INTO `quiz_attempt_answers` (`id`, `quiz_attempt_id`, `mcq_id`, `student_answer`, `status`, `created_at`, `updated_at`) VALUES
(12, 9, 6, 'tech', 'wrong', '2026-04-09 01:00:20', '2026-04-09 01:03:05'),
(13, 9, 7, 'cpp', 'wrong', '2026-04-09 01:00:21', '2026-04-09 01:03:05'),
(14, 9, 8, 'tech', 'wrong', '2026-04-09 01:00:21', '2026-04-09 01:03:06'),
(15, 10, 9, 'learn', 'correct', '2026-04-09 01:03:28', '2026-04-09 01:05:26'),
(16, 10, 10, 'experience', 'correct', '2026-04-09 01:03:29', '2026-04-09 01:05:27'),
(31, 14, 7, 'cpp', 'wrong', '2026-04-13 22:49:48', '2026-04-17 01:03:37'),
(32, 14, 8, 'tech', 'wrong', '2026-04-13 22:49:50', '2026-04-17 01:03:38'),
(33, 14, 9, 'learn', 'correct', '2026-04-13 22:49:51', '2026-04-17 01:03:38'),
(34, 14, 10, 'experience', 'correct', '2026-04-13 22:49:52', '2026-04-17 01:03:39'),
(35, 14, 11, 'abc', 'correct', '2026-04-13 22:49:54', '2026-04-17 01:03:39'),
(36, 14, 12, 'abc', 'correct', '2026-04-13 22:49:55', '2026-04-17 01:03:40'),
(37, 14, 13, 'skills', 'correct', '2026-04-13 22:49:56', '2026-04-17 01:03:40'),
(38, 14, 6, 'tech', 'wrong', '2026-04-13 22:49:58', '2026-04-17 01:03:41'),
(39, 15, 6, 'tech', 'wrong', '2026-04-13 22:51:26', '2026-04-17 04:26:27'),
(40, 15, 7, 'cap', 'correct', '2026-04-13 22:51:29', '2026-04-17 04:26:27'),
(41, 15, 11, 'xyz', 'wrong', '2026-04-13 22:52:47', '2026-04-17 04:26:28'),
(42, 15, 12, 'abc', 'correct', '2026-04-13 22:52:48', '2026-04-17 04:26:29'),
(43, 15, 10, 'experience', 'correct', '2026-04-13 22:52:49', '2026-04-17 04:26:29'),
(44, 15, 9, 'fun', 'wrong', '2026-04-13 22:52:50', '2026-04-17 04:26:30'),
(47, 16, 6, 'tech', 'wrong', '2026-04-15 23:23:21', '2026-04-17 01:06:49'),
(48, 16, 7, 'cap', 'correct', '2026-04-15 23:24:38', '2026-04-17 01:06:49'),
(49, 16, 8, 'tech', 'wrong', '2026-04-15 23:24:39', '2026-04-17 01:06:50');

-- --------------------------------------------------------

--
-- Table structure for table `quiz_mcqs`
--

CREATE TABLE `quiz_mcqs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quiz_id` bigint(20) UNSIGNED NOT NULL,
  `mcq_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `quiz_mcqs`
--

INSERT INTO `quiz_mcqs` (`id`, `quiz_id`, `mcq_id`, `created_at`, `updated_at`) VALUES
(12, 12, 6, '2026-04-09 00:45:43', '2026-04-09 00:45:43'),
(13, 12, 7, '2026-04-09 00:45:44', '2026-04-09 00:45:44'),
(14, 12, 8, '2026-04-09 00:45:44', '2026-04-09 00:45:44'),
(15, 13, 9, '2026-04-09 00:58:43', '2026-04-09 00:58:43'),
(16, 13, 10, '2026-04-09 00:58:43', '2026-04-09 00:58:43'),
(17, 14, 6, '2026-04-09 16:57:07', '2026-04-09 16:57:07'),
(18, 14, 7, '2026-04-09 16:57:07', '2026-04-09 16:57:07'),
(19, 14, 11, '2026-04-09 16:57:08', '2026-04-09 16:57:08'),
(20, 14, 12, '2026-04-09 16:57:08', '2026-04-09 16:57:08'),
(21, 14, 10, '2026-04-09 16:57:09', '2026-04-09 16:57:09'),
(22, 14, 9, NULL, NULL),
(23, 15, 7, '2026-04-10 21:41:46', '2026-04-10 21:41:46'),
(24, 15, 8, '2026-04-10 21:41:47', '2026-04-10 21:41:47'),
(25, 15, 9, '2026-04-10 21:41:47', '2026-04-10 21:41:47'),
(26, 15, 10, '2026-04-10 21:41:48', '2026-04-10 21:41:48'),
(27, 15, 11, '2026-04-10 21:41:48', '2026-04-10 21:41:48'),
(28, 15, 12, '2026-04-10 21:41:49', '2026-04-10 21:41:49'),
(29, 15, 13, '2026-04-10 21:41:49', '2026-04-10 21:41:49'),
(30, 15, 6, '2026-04-10 21:41:50', '2026-04-10 21:41:50'),
(31, 16, 6, '2026-04-15 06:58:23', '2026-04-15 06:58:23'),
(32, 16, 7, '2026-04-15 06:58:23', '2026-04-15 06:58:23'),
(33, 16, 8, '2026-04-15 06:58:25', '2026-04-15 06:58:25'),
(34, 17, 6, '2026-04-22 23:35:08', '2026-04-22 23:35:08'),
(35, 17, 7, '2026-04-22 23:35:08', '2026-04-22 23:35:08'),
(36, 17, 10, '2026-04-22 23:35:09', '2026-04-22 23:35:09'),
(37, 17, 8, NULL, NULL),
(38, 17, 9, NULL, NULL),
(39, 18, 6, '2026-04-24 02:33:23', '2026-04-24 02:33:23'),
(40, 18, 8, '2026-04-24 02:33:24', '2026-04-24 02:33:24'),
(41, 18, 11, '2026-04-24 02:33:25', '2026-04-24 02:33:25'),
(42, 18, 12, '2026-04-24 02:33:25', '2026-04-24 02:33:25'),
(43, 19, 6, '2026-05-20 17:41:53', '2026-05-20 17:41:53'),
(44, 19, 7, '2026-05-20 17:41:53', '2026-05-20 17:41:53'),
(45, 19, 8, '2026-05-20 17:41:53', '2026-05-20 17:41:53'),
(46, 19, 15, '2026-05-20 17:41:53', '2026-05-20 17:41:53');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `user_type` varchar(255) NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `rating` tinyint(4) NOT NULL,
  `review` text NOT NULL,
  `reviewer_name` varchar(255) NOT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'web', '2026-04-28 21:37:51', '2026-04-28 21:37:51'),
(2, 'manager', 'web', '2026-04-28 21:37:55', '2026-04-28 21:37:55'),
(3, 'accounts', 'web', '2026-04-28 21:37:57', '2026-04-28 21:37:57'),
(4, 'executive', 'web', '2026-04-28 21:37:59', '2026-04-28 21:37:59'),
(6, 'New teacher', 'web', '2026-06-22 14:23:12', '2026-06-22 14:23:12');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(7, 2),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(13, 2),
(14, 1),
(14, 2),
(15, 1),
(16, 1),
(17, 1),
(17, 2),
(18, 1),
(18, 2),
(19, 1),
(20, 1),
(21, 1),
(21, 2),
(22, 1),
(22, 2),
(23, 1),
(24, 1),
(25, 1),
(25, 2),
(26, 1),
(26, 2),
(27, 1),
(27, 2),
(28, 1),
(28, 2),
(29, 1),
(29, 2),
(30, 1),
(30, 2),
(31, 1),
(32, 1),
(33, 1),
(34, 1),
(35, 1),
(36, 1),
(37, 1),
(37, 2),
(37, 3),
(38, 1),
(38, 2),
(38, 3),
(39, 1),
(40, 1),
(41, 1),
(42, 1),
(43, 1),
(44, 1),
(45, 1),
(46, 1),
(47, 1),
(48, 1),
(49, 1),
(50, 1),
(51, 1),
(52, 1),
(53, 1),
(53, 2),
(54, 1),
(54, 2),
(55, 1),
(56, 1),
(57, 1),
(57, 2),
(58, 1),
(59, 1),
(60, 1),
(61, 1),
(62, 1),
(63, 1),
(64, 1),
(65, 1),
(65, 2),
(66, 1),
(67, 1),
(68, 1),
(69, 1),
(70, 1),
(70, 2),
(71, 1),
(72, 1),
(73, 1),
(74, 1),
(75, 1),
(76, 1),
(77, 1),
(78, 1),
(79, 1),
(80, 1),
(81, 1),
(82, 1),
(83, 1),
(84, 1),
(84, 2),
(85, 1),
(85, 2),
(86, 1),
(86, 2),
(87, 1),
(87, 2),
(88, 1),
(89, 1),
(90, 1),
(91, 1),
(92, 1),
(93, 1),
(94, 1),
(95, 1),
(96, 1),
(97, 1),
(98, 1),
(99, 1),
(99, 2),
(100, 1),
(100, 2),
(101, 1),
(101, 2),
(102, 1),
(102, 2),
(103, 1),
(104, 1),
(105, 1),
(106, 1);

-- --------------------------------------------------------

--
-- Table structure for table `seo_settings`
--

CREATE TABLE `seo_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `home_meta_title` varchar(255) DEFAULT NULL,
  `home_meta_description` text DEFAULT NULL,
  `home_meta_keywords` text DEFAULT NULL,
  `home_meta_tags` text DEFAULT NULL,
  `home_title` varchar(255) DEFAULT NULL,
  `home_page_schema` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`home_page_schema`)),
  `home_focus_keyword` varchar(255) DEFAULT NULL,
  `about_meta_title` varchar(255) DEFAULT NULL,
  `about_meta_description` text DEFAULT NULL,
  `about_meta_keywords` text DEFAULT NULL,
  `about_meta_tags` text DEFAULT NULL,
  `about_title` varchar(255) DEFAULT NULL,
  `about_page_schema` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`about_page_schema`)),
  `about_focus_keyword` varchar(255) DEFAULT NULL,
  `contact_meta_title` varchar(255) DEFAULT NULL,
  `contact_meta_description` text DEFAULT NULL,
  `contact_meta_keywords` text DEFAULT NULL,
  `contact_meta_tags` text DEFAULT NULL,
  `contact_title` varchar(255) DEFAULT NULL,
  `contact_page_schema` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`contact_page_schema`)),
  `contact_focus_keyword` varchar(255) DEFAULT NULL,
  `service_meta_title` varchar(255) DEFAULT NULL,
  `service_meta_description` text DEFAULT NULL,
  `service_meta_keywords` text DEFAULT NULL,
  `service_meta_tags` text DEFAULT NULL,
  `service_title` varchar(255) DEFAULT NULL,
  `service_page_schema` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`service_page_schema`)),
  `service_focus_keyword` varchar(255) DEFAULT NULL,
  `course_meta_title` varchar(255) DEFAULT NULL,
  `course_meta_description` text DEFAULT NULL,
  `course_meta_keywords` text DEFAULT NULL,
  `course_meta_tags` text DEFAULT NULL,
  `course_page_schema` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`course_page_schema`)),
  `course_focus_keyword` varchar(255) DEFAULT NULL,
  `faq_meta_title` varchar(255) DEFAULT NULL,
  `faq_meta_description` text DEFAULT NULL,
  `faq_meta_keywords` text DEFAULT NULL,
  `faq_meta_tags` text DEFAULT NULL,
  `faq_focus_keyword` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `seo_settings`
--

INSERT INTO `seo_settings` (`id`, `home_meta_title`, `home_meta_description`, `home_meta_keywords`, `home_meta_tags`, `home_title`, `home_page_schema`, `home_focus_keyword`, `about_meta_title`, `about_meta_description`, `about_meta_keywords`, `about_meta_tags`, `about_title`, `about_page_schema`, `about_focus_keyword`, `contact_meta_title`, `contact_meta_description`, `contact_meta_keywords`, `contact_meta_tags`, `contact_title`, `contact_page_schema`, `contact_focus_keyword`, `service_meta_title`, `service_meta_description`, `service_meta_keywords`, `service_meta_tags`, `service_title`, `service_page_schema`, `service_focus_keyword`, `course_meta_title`, `course_meta_description`, `course_meta_keywords`, `course_meta_tags`, `course_page_schema`, `course_focus_keyword`, `faq_meta_title`, `faq_meta_description`, `faq_meta_keywords`, `faq_meta_tags`, `faq_focus_keyword`, `created_at`, `updated_at`) VALUES
(1, '#1 Leading Best Online Coding School | From Game Design to AI', 'Join DotBitz, the Best Online Coding School for ages 9+. Learn game design, AI, coding, and more with expert-led courses. Enroll today!', 'Best Online Coding Courses With Certificates, Online Coding Courses With Certificates, Online Coding Courses, Online Coding Course, Online Coding Camp, Online Coding Camps, Summer Tech Camp, Online Tech Bootcamp, Online Tech Bootcamp, Coding Camps Near Me, Online Coding Classes For Teens, Online Coding Classes For Adults, Online Coding Classes For Kids, Coding For Kids Near Me, Coding Near Me, Children\'s Coding Classes, Coding Classes Near Me, Coding Classes For Kids, Free Coding Trial Class, Perfect For Kids Age 9 Plus,Coding School, Online Coding School, Coding School Near Me, Online Coding School Near Me, Coding School Near Me For Kids, Online Coding School Near Me For Kids, Coding School Near Me For Adults, Online Coding School Near Me For Adults, After School Coding Classes Near You, After-School Coding Classes For Kids, Coding School Near Me For Beginners, Online Coding School Near Me For Beginners, Coding Classes Near Me For Kids, Coding School Online, Coding School In Person, In Person Coding School, Coding School In Person, In-Person Coding Classes Near Me, In Person Coding Classes Near Me, Online coding school for Kids, Online coding school for Teens, Online coding school for Adults, School Coding, Coding Schools, Computer Coding School, Computer Coding Classes Near Me, Bootcamps For Computer Science, Schools For Coding Near Me, Summer Camp For Computer Programming, Schools Coding, Programming School, Schools For Coding, Ai Program For High School Students, Programming Classes Near Me, Computer Programming School, Programming School Online, Coding Summer Camps, Best Coding Classes Near Me, Programming Academy Online, Ai Coding School, Programmer School, Coding Summer Classes, Coding Summer Camp , Summer Coding Classes, Coding Classes Near Me, Online Computer Coding Academy, Computer Coding Academy, School For Coding, Coding Courses Near Me, Online Computer School, Best Online Computer Courses With Certificate, Coding Courses, Coding Course', 'Best Online Coding Courses With Certificates, Online Coding Courses With Certificates, Online Coding Courses, Online Coding Course, Online Coding Camp, Online Coding Camps, Summer Tech Camp, Online Tech Bootcamp, Online Tech Bootcamp, Coding Camps Near Me, Online Coding Classes For Teens, Online Coding Classes For Adults, Online Coding Classes For Kids, Coding For Kids Near Me, Coding Near Me, Children\'s Coding Classes, Coding Classes Near Me, Coding Classes For Kids, Free Coding Trial Class, Perfect For Kids Age 9 Plus,Coding School, Online Coding School, Coding School Near Me, Online Coding School Near Me, Coding School Near Me For Kids, Online Coding School Near Me For Kids, Coding School Near Me For Adults, Online Coding School Near Me For Adults, After School Coding Classes Near You, After-School Coding Classes For Kids, Coding School Near Me For Beginners, Online Coding School Near Me For Beginners, Coding Classes Near Me For Kids, Coding School Online, Coding School In Person, In Person Coding School, Coding School In Person, In-Person Coding Classes Near Me, In Person Coding Classes Near Me, Online coding school for Kids, Online coding school for Teens, Online coding school for Adults, School Coding, Coding Schools, Computer Coding School, Computer Coding Classes Near Me, Bootcamps For Computer Science, Schools For Coding Near Me, Summer Camp For Computer Programming, Schools Coding, Programming School, Schools For Coding, Ai Program For High School Students, Programming Classes Near Me, Computer Programming School, Programming School Online, Coding Summer Camps, Best Coding Classes Near Me, Programming Academy Online, Ai Coding School, Programmer School, Coding Summer Classes, Coding Summer Camp , Summer Coding Classes, Coding Classes Near Me, Online Computer Coding Academy, Computer Coding Academy, School For Coding, Coding Courses Near Me, Online Computer School, Best Online Computer Courses With Certificate, Coding Courses, Coding Course', '#1 Leading Best Online Coding School | From Game Design to AI', '\"<script type=\\\"application\\/ld+json\\\">\\n{\\n  \\\"@context\\\": \\\"https:\\/\\/schema.org\\\",\\n  \\\"@type\\\": \\\"LocalBusiness\\\",\\n  \\\"name\\\": \\\"Dot Bitz\\\",\\n  \\\"image\\\": \\\"https:\\/\\/dotbitz.com\\/public\\/assets\\/settings\\/logo\\/1777542741_main_logo.png\\\",\\n  \\\"@id\\\": \\\"\\\",\\n  \\\"url\\\": \\\"https:\\/\\/dotbitz.com\\/\\\",\\n  \\\"telephone\\\": \\\"+1-380-257-7761\\\",\\n  \\\"address\\\": {\\n    \\\"@type\\\": \\\"PostalAddress\\\",\\n    \\\"streetAddress\\\": \\\"5919 innovation ct dublin ohio 43016\\\",\\n    \\\"addressLocality\\\": \\\"Dublin\\\",\\n    \\\"addressRegion\\\": \\\"OH\\\",\\n    \\\"postalCode\\\": \\\"43016\\\",\\n    \\\"addressCountry\\\": \\\"US\\\"\\n  },\\n  \\\"geo\\\": {\\n    \\\"@type\\\": \\\"GeoCoordinates\\\",\\n    \\\"latitude\\\": 40.0908083,\\n    \\\"longitude\\\": -83.1531012\\n  } ,\\n  \\\"sameAs\\\": [\\n    \\\"https:\\/\\/www.facebook.com\\/Dotbitz\\/\\\",\\n    \\\"https:\\/\\/www.instagram.com\\/dotbitz.0012\\/?hl=en\\\",\\n    \\\"https:\\/\\/www.pinterest.com\\/dotbitz0012\\/?actingBusinessId=1116541070025892096\\\"\\n  ] \\n}\\n<\\/script>\\n\\n<script type=\\\"application\\/ld+json\\\">\\n{\\n  \\\"@context\\\": \\\"https:\\/\\/schema.org\\\",\\n  \\\"@type\\\": \\\"Corporation\\\",\\n  \\\"name\\\": \\\"DotBitz\\\",\\n  \\\"alternateName\\\": \\\"DotBitz\\\",\\n  \\\"url\\\": \\\"https:\\/\\/dotbitz.com\\/\\\",\\n  \\\"logo\\\": \\\"https:\\/\\/dotbitz.com\\/public\\/assets\\/settings\\/logo\\/1777542741_main_logo.png\\\",\\n  \\\"contactPoint\\\": {\\n    \\\"@type\\\": \\\"ContactPoint\\\",\\n    \\\"telephone\\\": \\\"+1-380-257-7761\\\",\\n    \\\"contactType\\\": \\\"customer service\\\",\\n    \\\"contactOption\\\": \\\"TollFree\\\",\\n    \\\"areaServed\\\": \\\"US\\\",\\n    \\\"availableLanguage\\\": \\\"en\\\"\\n  },\\n  \\\"sameAs\\\": [\\n    \\\"https:\\/\\/www.facebook.com\\/Dotbitz\\/\\\",\\n    \\\"https:\\/\\/www.instagram.com\\/dotbitz.0012\\/?hl=en\\\",\\n    \\\"https:\\/\\/www.pinterest.com\\/dotbitz0012\\/?actingBusinessId=1116541070025892096\\\"\\n  ]\\n}\\n<\\/script>\\n\\n<script type=\\\"application\\/ld+json\\\">\\n{\\n  \\\"@context\\\": \\\"https:\\/\\/schema.org\\/\\\",\\n  \\\"@type\\\": \\\"WebSite\\\",\\n  \\\"name\\\": \\\"DotBitz\\\",\\n  \\\"url\\\": \\\"https:\\/\\/dotbitz.com\\/\\\",\\n  \\\"potentialAction\\\": {\\n    \\\"@type\\\": \\\"SearchAction\\\",\\n    \\\"target\\\": \\\"https:\\/\\/dotbitz.com\\/about-us{search_term_string}\\\",\\n    \\\"query-input\\\": \\\"required name=search_term_string\\\"\\n  }\\n}\\n<\\/script>\\n\\n<script type=\\\"application\\/ld+json\\\">\\n{\\n  \\\"@context\\\": \\\"https:\\/\\/schema.org\\\",\\n  \\\"@type\\\": \\\"FAQPage\\\",\\n  \\\"mainEntity\\\": [{\\n    \\\"@type\\\": \\\"Question\\\",\\n    \\\"name\\\": \\\"What Is Dot Bitz?\\\",\\n    \\\"acceptedAnswer\\\": {\\n      \\\"@type\\\": \\\"Answer\\\",\\n      \\\"text\\\": \\\"Dotbitz is an online learning institute that teaches programming and career-ready skills to students aged 9 and above. Our programs combine technical education with essential professional skills such as communication, teamwork, and career guidance.\\\"\\n    }\\n  },{\\n    \\\"@type\\\": \\\"Question\\\",\\n    \\\"name\\\": \\\"What age group are your programs designed ford experience?\\\",\\n    \\\"acceptedAnswer\\\": {\\n      \\\"@type\\\": \\\"Answer\\\",\\n      \\\"text\\\": \\\"Our programs are designed for students starting from age 9. Courses are divided into age-appropriate and skill-based levels to ensure students learn at a pace that suits their development and experience.\\\"\\n    }\\n  },{\\n    \\\"@type\\\": \\\"Question\\\",\\n    \\\"name\\\": \\\"Does my child need prior coding experience?\\\",\\n    \\\"acceptedAnswer\\\": {\\n      \\\"@type\\\": \\\"Answer\\\",\\n      \\\"text\\\": \\\"No prior coding experience is required. Beginner-level courses are designed for students with no background in programming. More advanced students are placed into suitable levels based on their skills and age.\\\"\\n    }\\n  },{\\n    \\\"@type\\\": \\\"Question\\\",\\n    \\\"name\\\": \\\"How are classes conducted?\\\",\\n    \\\"acceptedAnswer\\\": {\\n      \\\"@type\\\": \\\"Answer\\\",\\n      \\\"text\\\": \\\"All classes are conducted online through live, interactive sessions. Students learn through guided lessons, hands-on practice, projects, and collaboration with instructors and peers.\\\"\\n    }\\n  },{\\n    \\\"@type\\\": \\\"Question\\\",\\n    \\\"name\\\": \\\"What programming languages or skills will my child learn?\\\",\\n    \\\"acceptedAnswer\\\": {\\n      \\\"@type\\\": \\\"Answer\\\",\\n      \\\"text\\\": \\\"The skills taught depend on the student\\u2019s age and level. Younger students start with foundational coding concepts and logical thinking, while older students progress to text-based programming, real-world projects, and software development practices.\\\"\\n    }\\n  }]\\n}\\n<\\/script>\"', 'Online Coding School', '#1 Top Best coding Classes Online | Dot Bitz', 'Learn from the best coding classes online and in person at DotBitz. Build coding skills and Register today to start your tech career!', 'Online Coding Classes, Coding Camps, Coding Camp, Tech Bootcamps Online, Tech Bootcamp Online, Coding Camp For Kids, Online Coding Courses, Best Coding Classes For Kids, Best Coding Classes Online, Best Online Coding Classes For Kids, Best Coding Classes For Kids Near Me, Best Coding Class For Kids,Coding Classes Near Me For Kids, Online Coding Classes Near Me For Kids', 'Online Coding Classes, Coding Camps, Coding Camp, Tech Bootcamps Online, Tech Bootcamp Online, Coding Camp For Kids, Online Coding Courses, Best Coding Classes For Kids, Best Coding Classes Online, Best Online Coding Classes For Kids, Best Coding Classes For Kids Near Me, Best Coding Class For Kids,Coding Classes Near Me For Kids, Online Coding Classes Near Me For Kids', '#1 Top Best coding Classes Online | Dot Bitz', '\"<script type=\\\"application\\/ld+json\\\">\\n{\\n  \\\"@context\\\": \\\"https:\\/\\/schema.org\\/\\\", \\n  \\\"@type\\\": \\\"Product\\\", \\n  \\\"name\\\": \\\"About Us\\\",\\n  \\\"image\\\": \\\"https:\\/\\/dotbitz.com\\/public\\/assets\\/images\\/kids1.png\\\",\\n  \\\"description\\\": \\\"We go beyond teaching code. Starting from age 9, our students follow a structured learning path designed to build real career readiness.\\nWith long-term mentorship, hands-on projects, and a focus on teamwork, communication, and professionalism, we prepare young learners with the skills they need for real-world success.\\\",\\n  \\\"brand\\\": {\\n    \\\"@type\\\": \\\"Brand\\\",\\n    \\\"name\\\": \\\"DotBitz\\\"\\n  },\\n  \\\"sku\\\": \\\"\\\",\\n  \\\"aggregateRating\\\": {\\n    \\\"@type\\\": \\\"AggregateRating\\\",\\n    \\\"ratingValue\\\": \\\"5\\\",\\n    \\\"bestRating\\\": \\\"5\\\",\\n    \\\"worstRating\\\": \\\"1\\\",\\n    \\\"ratingCount\\\": \\\"2\\\",\\n    \\\"reviewCount\\\": \\\"2\\\"\\n  },\\n  \\\"review\\\": [{\\n    \\\"@type\\\": \\\"Review\\\",\\n    \\\"name\\\": \\\"Jason M\\\",\\n    \\\"reviewBody\\\": \\\"DotBitz made learning coding simple and practical. The instructors explained everything clearly, and I landed my first freelance project after completing the course.\\\",\\n    \\\"reviewRating\\\": {\\n      \\\"@type\\\": \\\"Rating\\\",\\n      \\\"ratingValue\\\": \\\"5\\\",\\n      \\\"bestRating\\\": \\\"5\\\",\\n      \\\"worstRating\\\": \\\"1\\\"\\n    },\\n    \\\"datePublished\\\": \\\"2026-05-04\\\",\\n    \\\"author\\\": {\\\"@type\\\": \\\"Person\\\", \\\"name\\\": \\\"Jason M\\\"},\\n    \\\"publisher\\\": {\\\"@type\\\": \\\"Organization\\\", \\\"name\\\": \\\"Jason M\\\"}\\n  },{\\n    \\\"@type\\\": \\\"Review\\\",\\n    \\\"name\\\": \\\"Amanda R\\\",\\n    \\\"reviewBody\\\": \\\"I\\u2019ve tried several online coding platforms, but DotBitz stood out with hands-on training and real support. Highly recommended for beginners in the USA!\\\",\\n    \\\"reviewRating\\\": {\\n      \\\"@type\\\": \\\"Rating\\\",\\n      \\\"ratingValue\\\": \\\"5\\\",\\n      \\\"bestRating\\\": \\\"5\\\",\\n      \\\"worstRating\\\": \\\"1\\\"\\n    },\\n    \\\"datePublished\\\": \\\"2026-05-05\\\",\\n    \\\"author\\\": {\\\"@type\\\": \\\"Person\\\", \\\"name\\\": \\\"Amanda R\\\"},\\n    \\\"publisher\\\": {\\\"@type\\\": \\\"Organization\\\", \\\"name\\\": \\\"Amanda R\\\"}\\n  }]\\n}\\n<\\/script>\"', 'Best coding classes online', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-08 18:59:26', '2026-06-11 22:56:41');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('8Bo5p9lTYT5or1WiFjL3UakPLcjEpXsbEfgRCE81', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36 Edg/148.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoid0dFZjUzNVBoOXpRZDgyTEszWVprTWYwbkVhUFlxVHRqWkNRbFY5SyI7czoxODoiZmxhc2hlcjo6ZW52ZWxvcGVzIjthOjA6e31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoyMToiaHR0cDovLzEyNy4wLjAuMTo4MDAwIjtzOjU6InJvdXRlIjtzOjk6InVzZXIuaG9tZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1778846532),
('8osBs8zG2lNyX6I8EiofYEjcdCwpjHT55SO73q2S', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36 Edg/148.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZWhzU1BBakVzTnZ0T1dNR3NYaUtSajdKOUtJeXBVVzdPYnFzVnd4YSI7czoxODoiZmxhc2hlcjo6ZW52ZWxvcGVzIjthOjA6e31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoyMToiaHR0cDovLzEyNy4wLjAuMTo4MDAwIjtzOjU6InJvdXRlIjtzOjk6InVzZXIuaG9tZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1779199940),
('dW3mqWuZM4PhsHoxKYnuGLi9Z4e20qUOpNwyJj2U', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoibmFWNDVpUWVpaEtOa29TSGNqYm12UEpvbFNLSGhDZ1Zwcmdmb2MwayI7czoxODoiZmxhc2hlcjo6ZW52ZWxvcGVzIjthOjA6e31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czo2NjoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2NvdXJzZS9kb3RjYXJlZXItY2FyZWVyLWFjY2VsZXJhdGlvbi1wcm9ncmFtIjtzOjU6InJvdXRlIjtzOjE5OiJ1c2VyLmNvdXJzZS5kZXRhaWxzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1778931829),
('jKFcOT6aO1rJpfxp9ugCwFAN4UQQAH7Du1tyKwFx', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36 Edg/148.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiMUNrZ3FrUmdsTzZUQjgwak1YbWZLU2tYdGlWTGxncG9sOEtnTVNLbyI7czoxODoiZmxhc2hlcjo6ZW52ZWxvcGVzIjthOjA6e31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czo2MToiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2NvdXJzZS9kb3RzdGFydC1jb2RlLWZvdW5kYXRpb24tcHJvZ3JhbSI7czo1OiJyb3V0ZSI7czoxOToidXNlci5jb3Vyc2UuZGV0YWlscyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1778853567),
('l8f4X3FSKwM3dfNcjtHyM4dxygsIYPWdOIMn6SpQ', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36 Edg/148.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiWkZ4U0o0SXNCaHZWZWhkYlNaT2dNU1VUcXA5MXBOR3c4cFR2dGgyYyI7czoxODoiZmxhc2hlcjo6ZW52ZWxvcGVzIjthOjA6e31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czo2MToiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2NvdXJzZS9kb3RzdGFydC1jb2RlLWZvdW5kYXRpb24tcHJvZ3JhbSI7czo1OiJyb3V0ZSI7czoxOToidXNlci5jb3Vyc2UuZGV0YWlscyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1779098156),
('PlSeoxtSq8hHlgNS18NLlLlkYIv9JH2HdBXUm1wV', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiNzZnbjFLazVJeHJ2Q3JDQVhiQ3BnNUpmbm9lcjQxNWdtckd5eUhDQSI7czoxODoiZmxhc2hlcjo6ZW52ZWxvcGVzIjthOjA6e31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czo2MToiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2NvdXJzZS9kb3RzdGFydC1jb2RlLWZvdW5kYXRpb24tcHJvZ3JhbSI7czo1OiJyb3V0ZSI7czoxOToidXNlci5jb3Vyc2UuZGV0YWlscyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1778847693),
('RjtOHkz0pHoVwk0LZLboLqX8Alvx242XFyK6qsFB', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiaXBERTkxOGZOTFNiOHJVMHNjVGlLcmNoZVJad0FqQmc2MHpNZkZBSiI7czoxODoiZmxhc2hlcjo6ZW52ZWxvcGVzIjthOjA6e31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoyMToiaHR0cDovLzEyNy4wLjAuMTo4MDAwIjtzOjU6InJvdXRlIjtzOjk6InVzZXIuaG9tZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1782737326),
('Til5qkIF3ic9UfvW1O93YsnYMhEeV9bUsK6LlvHq', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiRUEzSUp4QTBrSURXZzIwdmlzb1Q0b1RmOTJXeWZTSVNVQ2xyTHBZbSI7czoxODoiZmxhc2hlcjo6ZW52ZWxvcGVzIjthOjA6e31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoyMToiaHR0cDovLzEyNy4wLjAuMTo4MDAwIjtzOjU6InJvdXRlIjtzOjk6InVzZXIuaG9tZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1782214295),
('tWTeC3WmCC7RlOcLKPOx1ypvcbGNXXmtFiV7pigO', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoidmhkaVVqR0lzb3lJQWNxM01FVGxXbTRiT1cwM3JMbDhRSFNySDZpWiI7czoxODoiZmxhc2hlcjo6ZW52ZWxvcGVzIjthOjA6e31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoyMToiaHR0cDovLzEyNy4wLjAuMTo4MDAwIjtzOjU6InJvdXRlIjtzOjk6InVzZXIuaG9tZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1782295935),
('WocM6C2VDOf7miCH3BYK3tLP84vYyRLrRWM1wNXb', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiUHZRNkVySkVRV0ptTnlhNHdqNUhSSzhLU0g5bEtSRkNBdzQzeWZQciI7czoxODoiZmxhc2hlcjo6ZW52ZWxvcGVzIjthOjA6e31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czo2MToiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2NvdXJzZS9kb3RzdGFydC1jb2RlLWZvdW5kYXRpb24tcHJvZ3JhbSI7czo1OiJyb3V0ZSI7czoxOToidXNlci5jb3Vyc2UuZGV0YWlscyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1778497715),
('xVbMRVvd5ZA6eRKsmnr8De8kW1Hv6HnW3gWrsonM', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36 Edg/148.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiTXdieUdkSzRPc0ZLTWF2aFN4UUczQ0FYVWZoUmxrOGtjdkVkQjIzZCI7czoxODoiZmxhc2hlcjo6ZW52ZWxvcGVzIjthOjA6e31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoyMToiaHR0cDovLzEyNy4wLjAuMTo4MDAwIjtzOjU6InJvdXRlIjtzOjk6InVzZXIuaG9tZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1779364502);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `favicon` varchar(255) DEFAULT NULL,
  `main_logo` varchar(255) DEFAULT NULL,
  `footer_logo` varchar(255) DEFAULT NULL,
  `facebook` varchar(255) DEFAULT NULL,
  `twitter` varchar(255) DEFAULT NULL,
  `linkedin` varchar(255) DEFAULT NULL,
  `instagram` varchar(255) DEFAULT NULL,
  `pintrest` varchar(255) DEFAULT NULL,
  `youtube` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `about` text DEFAULT NULL,
  `site_title` varchar(255) DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_tags` text DEFAULT NULL,
  `meta_desc` text DEFAULT NULL,
  `meta_keywords` text DEFAULT NULL,
  `head_tags` text DEFAULT NULL,
  `body_tags` text DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `favicon`, `main_logo`, `footer_logo`, `facebook`, `twitter`, `linkedin`, `instagram`, `pintrest`, `youtube`, `email`, `about`, `site_title`, `meta_title`, `meta_tags`, `meta_desc`, `meta_keywords`, `head_tags`, `body_tags`, `phone`, `address`, `created_at`, `updated_at`) VALUES
(1, '1778450374_favicon.png', '1778450374_main_logo.png', '1779160910_footer_logo.png', 'https://www.facebook.com/Dotbitz/', NULL, NULL, 'https://www.instagram.com/dotbitz.0012/', 'https://www.pinterest.com/pin/1116540932639762774', NULL, 'info@dotbitz.com', 'DotBitz is an online learning institute dedicated to teaching programming and career-ready skills to students aged 9 and above. We believe that early exposure to technology, combined with the right guidance, can shape confident learners and future professionals.', 'Dotbitz - Online Learning Platform', 'Dotbitz', 'Dotbitz', 'dotbitz', 'Dotbitz', '<meta name=\"p:domain_verify\" content=\"589af3c0d9b0c742275fbd8e2166fad9\"/>\r\n<script type=\"text/javascript\">\r\n    (function(c,l,a,r,i,t,y){\r\n        c[a]=c[a]||function(){(c[a].q=c[a].q||[]).push(arguments)};\r\n        t=l.createElement(r);t.async=1;t.src=\"https://www.clarity.ms/tag/\"+i;\r\n        y=l.getElementsByTagName(r)[0];y.parentNode.insertBefore(t,y);\r\n    })(window, document, \"clarity\", \"script\", \"wlyrzy7yss\");\r\n</script>\r\n<!-- Google tag (gtag.js) -->\r\n<script async src=\"https://www.googletagmanager.com/gtag/js?id=G-GSHB624QKZ\"></script>\r\n<script>\r\n  window.dataLayer = window.dataLayer || [];\r\n  function gtag(){dataLayer.push(arguments);}\r\n  gtag(\'js\', new Date());\r\n\r\n  gtag(\'config\', \'G-GSHB624QKZ\');\r\n</script>\r\n<!-- Meta Pixel Code -->\r\n<script>\r\n!function(f,b,e,v,n,t,s)\r\n{if(f.fbq)return;n=f.fbq=function(){n.callMethod?\r\nn.callMethod.apply(n,arguments):n.queue.push(arguments)};\r\nif(!f._fbq)f._fbq=n;n.push=n;n.loaded=!0;n.version=\'2.0\';\r\nn.queue=[];t=b.createElement(e);t.async=!0;\r\nt.src=v;s=b.getElementsByTagName(e)[0];\r\ns.parentNode.insertBefore(t,s)}(window, document,\'script\',\r\n\'https://connect.facebook.net/en_US/fbevents.js\');\r\nfbq(\'init\', \'939068782216997\');\r\nfbq(\'track\', \'PageView\');\r\n</script>\r\n<noscript><img height=\"1\" width=\"1\" style=\"display:none\"\r\nsrc=\"https://www.facebook.com/tr?id=939068782216997&ev=PageView&noscript=1\"\r\n/></noscript>\r\n<!-- End Meta Pixel Code -->', '<!--Start of Tawk.to Script-->\r\n<script type=\"text/javascript\">\r\nvar Tawk_API=Tawk_API||{}, Tawk_LoadStart=new Date();\r\n(function(){\r\nvar s1=document.createElement(\"script\"),s0=document.getElementsByTagName(\"script\")[0];\r\ns1.async=true;\r\ns1.src=\'https://embed.tawk.to/699c15a2faf0a71c36d944cb/1ji4r9101\';\r\ns1.charset=\'UTF-8\';\r\ns1.setAttribute(\'crossorigin\',\'*\');\r\ns0.parentNode.insertBefore(s1,s0);\r\n})();\r\n</script>\r\n<!--End of Tawk.to Script-->', '+1 (380) 257-7761', 'Dublin, OH 43016', '2026-04-30 16:40:29', '2026-05-19 10:21:50');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_uid` varchar(50) DEFAULT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `user_name` varchar(100) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `date_of_birth` varchar(255) DEFAULT NULL,
  `gender` enum('male','female','other') DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `zipcode` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `guardian_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `student_uid`, `first_name`, `last_name`, `user_name`, `email`, `phone`, `date_of_birth`, `gender`, `address`, `state`, `city`, `zipcode`, `password`, `status`, `created_at`, `updated_at`, `guardian_id`) VALUES
(1, 'STD69cfe0c5581a3', 'fizza', 'batool', 'fizza123', 'fizzasardar689@gmail.com', '+923153757113', '2003-03-19', 'female', 'railway,cantt rest camp road,street 477/3', 'ny', 'karachi', '12345', '$2y$12$aY/FAAd6hxv3MUVgnLKYoeH/sdBDzSSWEVxaQgayapC2IWYXX5oP2', NULL, '2026-04-03 22:46:13', '2026-04-03 22:46:13', NULL),
(2, 'STD69cfe15385023', 'midha', 'ahsan', 'midha123', 'medha.ehsan2021@gmail.com', '+929876543223', '2009-04-14', 'female', 'landhi 36/b street 49/9', 'ny', 'Karachi', '12345', '$2y$12$0Gvw5V79.Tex2kRzk.eyRuX2aqLCGcahWxYYuGslmv5FFGCXhiCTW', NULL, '2026-04-03 22:48:35', '2026-04-30 20:16:59', NULL),
(4, 'STD69d541fa62cc4', 'falak', 'batool', 'falak123', 'fizzasardar68@gmail.com', '+923153757112', '2001-06-07', 'female', 'railway,cantt rest camp road,street 477/3', 'ny', 'karachi', '12345', '$2y$12$v.NY9XEuYpqxpj1gKi4EmeIAeuY902hCj5p5tH/6sOE0ki.Aac7f2', NULL, '2026-04-08 00:42:18', '2026-04-08 00:42:18', NULL),
(5, 'STD69e1562d8dad4', 'Fauzia', 'Adnan', 'sdasdas', 'fauzia.adnan0015@gmail.com', '+923477332466', '1986-02-11', 'male', '214, B.n.chambers, R.c.dutt Road,vadodara-07, Opp. Welcome Group, R.c.dutt Road,vadodara-07', 'FL', 'Karachi', '76700', '$2y$12$peytXs9EmPBv0eFPT0TfTOBp1AOtE4IuxBTAbVC8OUWUZU8mCSsTK', NULL, '2026-04-17 04:35:41', '2026-04-17 04:35:41', NULL),
(6, 'STD69fb0dab85a19', 'fizza', 'batool', 'fizza', 'fizzasardar@gmail.com', '+923153757115', '2020-05-06', 'female', 'railway,cantt rest camp road', 'ny', 'karachi', '12345', '$2y$12$hminRpscgSHCTfT8L8vVDORAnDaGYKwyrKYfCOSFOC1Ckdcay2hka', NULL, '2026-05-06 16:45:15', '2026-05-06 16:45:15', NULL),
(7, 'STD6a36b47815470', 'Ayat', 'Faheem', 'ayat.faheem', 'myfimi@gmail.com', '6146803595', '2014-05-20', 'female', 'Innovation CT', 'OH', 'Dublin', '43016', '$2y$12$6uK7NuiIEMBbwlV1gj1STe.IKmkcTDAR57oQAkVMwS2T8FAZ9Q59m', NULL, '2026-06-20 22:40:40', '2026-06-20 22:40:40', NULL),
(8, 'STD6a38d7d6458a6', 'Umme', 'Habiba', 'Habiba', 'midhaahsan896@gmail.com', '03302569974', '2016-06-22', 'female', 'Abc', 'Abc', 'Abc', '19191', '$2y$12$0lY9G.Kyl02tTHj6daFSOuvsgZwRrNAVyKSxyOd2IbGBDmKg6z5QW', NULL, '2026-06-22 13:36:06', '2026-06-23 13:55:35', NULL),
(9, 'STD6a4c2d17c2d4e', 'Yusuf', 'Ahmed', 'Wiilsomali', 'anabsahro@yahoo.com', '6143771606', '2013-11-06', 'male', '5898 Fieldcrest Dr', 'OH', 'Galloway', '43119', '$2y$12$VJeKO4jEXGovDGTOJqTbUOFvxWuQlJExV950mBdPAxuHDSir2tnNu', NULL, '2026-07-07 05:32:55', '2026-07-07 05:32:55', NULL),
(10, 'STD6a4c7625ee4b7', 'Irha', 'Faheem', 'irha.faheem', 'humifimi@gmail.com', '6146801470', '2014-07-26', 'female', 'innovation CT', 'OH', 'Dublin', '43016', '$2y$12$uxFQZudIka4f0ZDp7wKXXeMhWJkGkWAnVRuMVJ9cXB942Lkjrzkxq', NULL, '2026-07-07 10:44:37', '2026-07-07 10:44:37', NULL),
(17, 'STD6a4e7716c70ee', 'IFRAH', 'ASHFAQ', 'iffi', 'ifrahashfaq29@gmail.com', '03368473429', '2010-05-29', 'female', '10 C Rafah-e-aam Society Malir Halt', 'Sindh', 'Karachi', '75210', '$2y$12$8Wmgpi6cImRIaf7d60L4keo8tP4qTHVcQ7l3eMaJAfXet0rOnG/5m', NULL, '2026-07-08 23:13:10', '2026-07-08 23:13:10', NULL),
(18, 'STD6a4e8da051b7b', 'SYED', 'MUNEEB ULLAH', 'muneebsyed', 'syedmuneebullah01@gmail.com', '+923170122167', '2001-07-25', 'male', '10-C Rafah- e-Aam Society Malir Halt', 'Sindh', 'Karachi', '75210', '$2y$12$YRu4vaonqFThs.lI4cmoe.FR63qgQkU8LWeXhM3SZs4li/PlFPXYC', NULL, '2026-07-09 00:49:20', '2026-07-09 20:59:13', NULL),
(19, 'STD6a4ea06580e7e', 'Aut debitis dolore m', 'Dicta ad maxime fuga', 'Optio laudantium t', 'kuxagi@mailinator.com', '+1 (687) 716-3388', '2014-04-12', 'female', 'Autem perspiciatis', 'Nulla porro nisi eu', 'Vero eum distinctio', 'Sunt sed sint dicta', '$2y$12$XzzrTQsWgvkYPPP8OltG6uoo1HLP6QPtgigVzk4d0Ro/0I1DTy/i2', NULL, '2026-07-09 02:09:25', '2026-07-09 02:09:25', NULL),
(20, 'STD6a51fdbba365d', 'SYED', 'MUNEEB ULLAH', 'Muneebsyeddev', 'roshanmuneeb10@gmail.com', '+971585589424', '2018-07-11', 'male', '10-C Rafah- e-Aam Society Malir Halt', 'Sindh', 'Karachi', '75210', '$2y$12$8csXDJEqSEMOIbvtQq/zIOVW5g8uiBAXRmI9SrChuT.QuVJt80NC2', NULL, '2026-07-11 15:24:27', '2026-07-11 15:24:27', NULL),
(21, 'STD6a53f4f28a31d', 'eyad', 'ahmed', 'eyadahmed', 'myfimi84@gmail.com', '6146800011', '2015-07-12', 'male', '115 main st', 'ohio', 'columbus', '43231', '$2y$12$uURJTNqRLygp0wNKWwz/7uHzPHMLAcxVClpvcR3tEaYGA2YD2.DeO', NULL, '2026-07-13 03:11:30', '2026-07-13 03:11:30', NULL),
(22, 'STD6af486ca6fc3c', 'SYED', 'Muneebullah', 'muneebsyed26', 'syedmuneebullah2@gmail.com', '+923368473429', '2001-07-25', 'male', '10-C Rafah- e-Aam Society Malir Halt', 'Sindh', 'Karachi', '75210', '$2y$12$H3ADSS56OlUm6cMjVBac4OAPJoKPVsMJXulmgnNB/cgcxi/IJKfpO', NULL, '2026-11-11 22:16:26', '2026-11-11 22:16:26', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `students_by_guardians`
--

CREATE TABLE `students_by_guardians` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `guardian_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `students_by_guardians`
--

INSERT INTO `students_by_guardians` (`id`, `student_id`, `guardian_id`, `created_at`, `updated_at`) VALUES
(2, 17, 19, '2026-07-08 23:13:13', '2026-07-08 23:13:13'),
(3, 18, 19, '2026-07-09 00:49:20', '2026-07-09 00:49:20'),
(4, 19, 20, '2026-07-09 02:09:25', '2026-07-09 02:09:25'),
(5, 20, 20, '2026-07-11 15:24:27', '2026-07-11 15:24:27'),
(6, 21, 21, '2026-07-13 03:11:30', '2026-07-13 03:11:30');

-- --------------------------------------------------------

--
-- Table structure for table `student_details`
--

CREATE TABLE `student_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `institution` varchar(255) NOT NULL,
  `degree` varchar(255) NOT NULL,
  `field_of_study` varchar(255) DEFAULT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `is_current` tinyint(1) NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `student_details`
--

INSERT INTO `student_details` (`id`, `student_id`, `institution`, `degree`, `field_of_study`, `start_date`, `end_date`, `is_current`, `description`, `created_at`, `updated_at`) VALUES
(1, 1, 'paf kiet', 'bachelor\'s', 'computer science', '2022-02-07', '2026-01-31', 0, NULL, '2026-04-03 22:46:14', '2026-04-03 22:46:14'),
(2, 2, 'paf kiet', 'bachelor\'s', 'computer science', '2022-02-07', '2026-01-31', 0, NULL, '2026-04-03 22:48:36', '2026-04-03 22:48:36'),
(4, 4, 'paf kiet', 'bachelors', 'cs', '2026-04-07', NULL, 1, NULL, '2026-04-08 00:42:19', '2026-04-08 00:42:19'),
(5, 5, 'sas', 'sas', 'sas', '2026-04-01', '2026-04-23', 0, NULL, '2026-04-17 04:35:42', '2026-04-17 04:35:42'),
(6, 6, 'ku', 'high school', 'cs', '2026-05-06', NULL, 1, NULL, '2026-05-06 16:45:16', '2026-05-06 16:45:16'),
(7, 7, 'Sunrise Academy School', 'Middle school', NULL, '2026-06-01', NULL, 1, NULL, '2026-06-20 22:40:41', '2026-06-20 22:40:41'),
(8, 8, 'Test', 'Test', 'Test', '2023-06-22', NULL, 1, 'Testest', '2026-06-22 13:36:15', '2026-06-22 13:36:15'),
(9, 9, 'Homeschool', '6 grade', NULL, '2026-07-06', NULL, 0, NULL, '2026-07-07 05:32:57', '2026-07-07 05:32:57'),
(10, 10, 'Sunrise Academy', '6 Grade', NULL, '2026-07-14', NULL, 0, NULL, '2026-07-07 10:44:39', '2026-07-07 10:44:39'),
(17, 17, 'Libero numquam numqu', 'Autem aliquam dignis', 'Distinctio Dolor ea', '1984-12-08', NULL, 1, 'Ducimus aliqua Dol', '2026-07-08 23:13:11', '2026-07-08 23:13:11'),
(18, 18, 'Fuga Nemo quae illo', 'Sit vero ea voluptat', 'Non eveniet labore', '1972-11-03', NULL, 1, 'Minima magni praesen', '2026-07-09 00:49:20', '2026-07-09 00:49:20'),
(19, 19, 'Non in voluptatem L', 'Sint pariatur Et m', 'Mollit dicta dolore', '1992-10-09', NULL, 1, 'Lorem esse duis illu', '2026-07-09 02:09:25', '2026-07-09 02:09:25'),
(20, 20, 'Test', 'Test', 'Test', '2026-07-11', NULL, 1, NULL, '2026-07-11 15:24:27', '2026-07-11 15:24:27'),
(21, 21, 'sunrise', '6', NULL, '2026-07-12', NULL, 1, NULL, '2026-07-13 03:11:30', '2026-07-13 03:11:30'),
(22, 22, 'Lincoln University College', 'BSIT', 'Information Technology', '2024-01-01', '2026-12-31', 0, NULL, '2026-11-11 22:16:26', '2026-11-11 22:16:26');

-- --------------------------------------------------------

--
-- Table structure for table `student_password_resets`
--

CREATE TABLE `student_password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `student_password_resets`
--

INSERT INTO `student_password_resets` (`email`, `token`, `created_at`) VALUES
('fizzasardar689@gmail.com', '$2y$12$xw.pt988r2Nk427siILtlOIiZ3mMYq0MzbAHE0zgeYNWqLJ6cGKCi', '2026-07-07 10:57:32');

-- --------------------------------------------------------

--
-- Table structure for table `support_tickets`
--

CREATE TABLE `support_tickets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ticket_number` varchar(20) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `issue` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `user_type` enum('student','guardian') NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `status` enum('pending','in_review','responded','resolved','closed') DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `support_tickets`
--

INSERT INTO `support_tickets` (`id`, `ticket_number`, `name`, `email`, `phone`, `issue`, `message`, `user_type`, `user_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 'DT16850', 'syed muneeb', 'syedmuneebullah01@gmail.com', '+923153757113', 'Quiz', 'quiz not checked abhi tk', 'student', 3, 'resolved', '2026-05-14 18:09:26', '2026-05-14 23:27:11'),
(2, 'DT67836', 'Muhammad Ahmed', 'guardian@dotbitz.com', '+923153757113', 'Assignment', 'not checked', 'guardian', 4, 'pending', '2026-05-21 19:15:48', '2026-05-21 19:15:48'),
(3, 'DT49282', 'Umme Habiba', 'Ummehabiba1@gmail.com', '03002549965', 'Assignment', 'Testing ticket', 'student', 8, 'pending', '2026-06-22 13:47:16', '2026-06-22 13:47:30');

-- --------------------------------------------------------

--
-- Table structure for table `ticket_replies`
--

CREATE TABLE `ticket_replies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ticket_id` bigint(20) UNSIGNED NOT NULL,
  `admin_id` bigint(20) UNSIGNED NOT NULL,
  `reply` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ticket_replies`
--

INSERT INTO `ticket_replies` (`id`, `ticket_id`, `admin_id`, `reply`, `created_at`, `updated_at`) VALUES
(1, 1, 3, 'will be checked by tomorrow', '2026-05-14 23:25:57', '2026-05-14 23:25:57');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `active_status` tinyint(1) NOT NULL DEFAULT 0,
  `avatar` varchar(255) NOT NULL DEFAULT 'avatar.png',
  `dark_mode` tinyint(1) NOT NULL DEFAULT 0,
  `messenger_color` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `active_status`, `avatar`, `dark_mode`, `messenger_color`) VALUES
(1, 'admin', 'admin@dotbitz.com', NULL, '$2y$12$iIwCbFD1G4nRrmyaM5V1L.oZ3a6WePxRP3HG7av2XdsUOhaaTjvb6', NULL, '2026-04-03 21:53:19', '2026-06-29 19:10:25', 0, 'avatar.png', 0, NULL),
(2, 'Manager User', 'manager@dotbitz.com', NULL, '$2y$12$cKNm7FGOLqEKhwNihrFlyePQM0kssrXscSU2RWZZrkQmKcukhoKGe', NULL, '2026-04-28 20:27:48', '2026-04-28 20:27:48', 0, 'avatar.png', 0, NULL),
(3, 'Accounts User', 'accounts@dotbitz.com', NULL, '$2y$12$Zb5C3irP7OeEjCmS6o7L9.BPdHU51wjup1s3jIlqSlTCq9a8yFlui', NULL, '2026-04-28 20:27:51', '2026-04-28 20:27:51', 0, 'avatar.png', 0, NULL),
(4, 'Executive User', 'executive@dotbitz.com', NULL, '$2y$12$C2TKoPw2I/zQh4zRBfPYa.nMV7g5/CBnsEJkG1sF5zJ2DTd37fr3C', NULL, '2026-04-28 20:27:55', '2026-04-28 20:27:55', 0, 'avatar.png', 0, NULL),
(6, 'Muneeb', 'muneeb@dotbitz.com', NULL, '$2y$12$iJxp3sGDF08Za6QEFPU8meNLjcfC1scfo/wYtIQsxvc1aEOct.VB6', NULL, '2026-04-30 00:12:41', '2026-04-30 00:12:41', 0, 'avatar.png', 0, NULL),
(7, 'Muneeb', 'muneeb@gmail.com', NULL, '$2y$12$2EBFK09.suyuNhQDpOFpUOZ1pXMOjiW5dYsFG7evlw0WfwnHWXDJq', NULL, '2026-04-30 00:14:02', '2026-06-23 13:50:30', 0, 'avatar.png', 0, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `announcements_course_id_foreign` (`course_id`),
  ADD KEY `announcements_batch_id_foreign` (`batch_id`);

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `assessments`
--
ALTER TABLE `assessments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `assessment_attempts`
--
ALTER TABLE `assessment_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `assessment_attempts_student_id_foreign` (`student_id`),
  ADD KEY `assessment_attempts_assign_assessment_id_foreign` (`assign_assessment_id`);

--
-- Indexes for table `assessment_attempt_answers`
--
ALTER TABLE `assessment_attempt_answers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `assessment_attempt_answers_assessment_attempt_id_foreign` (`assessment_attempt_id`),
  ADD KEY `assessment_attempt_answers_question_id_foreign` (`question_id`);

--
-- Indexes for table `assessment_queries`
--
ALTER TABLE `assessment_queries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `assessment_queries_course_id_foreign` (`course_id`);

--
-- Indexes for table `assessment_questions`
--
ALTER TABLE `assessment_questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `assessment_questions_assessment_id_foreign` (`assessment_id`);

--
-- Indexes for table `assignments`
--
ALTER TABLE `assignments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `assignments_course_id_foreign` (`course_id`),
  ADD KEY `assignments_batch_id_foreign` (`batch_id`);

--
-- Indexes for table `assignment_attempts`
--
ALTER TABLE `assignment_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `assignment_attempts_assignment_id_foreign` (`assignment_id`),
  ADD KEY `assignment_attempts_student_id_foreign` (`student_id`);

--
-- Indexes for table `assign_assessments`
--
ALTER TABLE `assign_assessments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `assign_assessments_assessment_id_foreign` (`assessment_id`),
  ADD KEY `assign_assessments_appointment_id_foreign` (`appointment_id`);

--
-- Indexes for table `batches`
--
ALTER TABLE `batches`
  ADD PRIMARY KEY (`id`),
  ADD KEY `batches_course_id_foreign` (`course_id`),
  ADD KEY `batches_instructor_id_foreign` (`instructor_id`);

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
-- Indexes for table `class_schedules`
--
ALTER TABLE `class_schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `class_schedules_course_id_foreign` (`course_id`),
  ADD KEY `class_schedules_instructor_id_foreign` (`instructor_id`),
  ADD KEY `class_schedules_batch_id_foreign` (`batch_id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `coupons_code_unique` (`code`);

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `courses_instructor_id_foreign` (`instructor_id`);

--
-- Indexes for table `courses_by_students`
--
ALTER TABLE `courses_by_students`
  ADD PRIMARY KEY (`id`),
  ADD KEY `courses_by_students_course_id_foreign` (`course_id`),
  ADD KEY `courses_by_students_student_id_foreign` (`student_id`),
  ADD KEY `courses_by_students_batch_id_foreign` (`batch_id`);

--
-- Indexes for table `course_curricula`
--
ALTER TABLE `course_curricula`
  ADD PRIMARY KEY (`id`),
  ADD KEY `course_curricula_course_id_foreign` (`course_id`);

--
-- Indexes for table `course_exemptions`
--
ALTER TABLE `course_exemptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `course_exemptions_course_id_foreign` (`course_id`),
  ADD KEY `course_exemptions_student_id_foreign` (`student_id`);

--
-- Indexes for table `course_instructor`
--
ALTER TABLE `course_instructor`
  ADD PRIMARY KEY (`id`),
  ADD KEY `course_instructor_course_id_foreign` (`course_id`),
  ADD KEY `course_instructor_instructor_id_foreign` (`instructor_id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `guardians`
--
ALTER TABLE `guardians`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `guardian_password_resets`
--
ALTER TABLE `guardian_password_resets`
  ADD KEY `guardian_password_resets_email_index` (`email`);

--
-- Indexes for table `instructors`
--
ALTER TABLE `instructors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `instructors_instructor_uid_unique` (`instructor_uid`),
  ADD UNIQUE KEY `instructors_email_unique` (`email`),
  ADD UNIQUE KEY `instructors_phone_unique` (`phone`);

--
-- Indexes for table `instructor_details`
--
ALTER TABLE `instructor_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `instructor_details_instructor_id_foreign` (`instructor_id`);

--
-- Indexes for table `instructor_password_resets`
--
ALTER TABLE `instructor_password_resets`
  ADD KEY `instructor_password_resets_email_index` (`email`);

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
-- Indexes for table `mcqs`
--
ALTER TABLE `mcqs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `mcqs_course_id_foreign` (`course_id`);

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
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orders_order_number_unique` (`order_number`),
  ADD KEY `orders_guardian_id_foreign` (`guardian_id`),
  ADD KEY `orders_student_id_foreign` (`student_id`);

--
-- Indexes for table `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_details_order_id_foreign` (`order_id`),
  ADD KEY `order_details_course_id_foreign` (`course_id`),
  ADD KEY `order_details_student_id_foreign` (`student_id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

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
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `policies`
--
ALTER TABLE `policies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pre_registrations`
--
ALTER TABLE `pre_registrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `programatic_seos`
--
ALTER TABLE `programatic_seos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `quizzes`
--
ALTER TABLE `quizzes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quizzes_course_id_foreign` (`course_id`),
  ADD KEY `quizzes_batch_id_foreign` (`batch_id`);

--
-- Indexes for table `quiz_attempts`
--
ALTER TABLE `quiz_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quiz_attempts_student_id_foreign` (`student_id`),
  ADD KEY `quiz_attempts_quiz_id_foreign` (`quiz_id`);

--
-- Indexes for table `quiz_attempt_answers`
--
ALTER TABLE `quiz_attempt_answers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quiz_attempt_answers_quiz_attempt_id_foreign` (`quiz_attempt_id`);

--
-- Indexes for table `quiz_mcqs`
--
ALTER TABLE `quiz_mcqs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quiz_mcqs_quiz_id_foreign` (`quiz_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviews_course_id_foreign` (`course_id`);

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
-- Indexes for table `seo_settings`
--
ALTER TABLE `seo_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `students_student_uid_unique` (`student_uid`),
  ADD UNIQUE KEY `students_email_unique` (`email`),
  ADD UNIQUE KEY `students_phone_unique` (`phone`),
  ADD KEY `students_guardian_id_foreign` (`guardian_id`);

--
-- Indexes for table `students_by_guardians`
--
ALTER TABLE `students_by_guardians`
  ADD PRIMARY KEY (`id`),
  ADD KEY `students_by_guardians_student_id_foreign` (`student_id`),
  ADD KEY `students_by_guardians_guardian_id_foreign` (`guardian_id`);

--
-- Indexes for table `student_details`
--
ALTER TABLE `student_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_details_student_id_foreign` (`student_id`);

--
-- Indexes for table `student_password_resets`
--
ALTER TABLE `student_password_resets`
  ADD KEY `student_password_resets_email_index` (`email`);

--
-- Indexes for table `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `support_tickets_ticket_number_unique` (`ticket_number`);

--
-- Indexes for table `ticket_replies`
--
ALTER TABLE `ticket_replies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ticket_replies_ticket_id_foreign` (`ticket_id`);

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
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `assessments`
--
ALTER TABLE `assessments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `assessment_attempts`
--
ALTER TABLE `assessment_attempts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=107;

--
-- AUTO_INCREMENT for table `assessment_attempt_answers`
--
ALTER TABLE `assessment_attempt_answers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=219;

--
-- AUTO_INCREMENT for table `assessment_queries`
--
ALTER TABLE `assessment_queries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `assessment_questions`
--
ALTER TABLE `assessment_questions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `assignments`
--
ALTER TABLE `assignments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `assignment_attempts`
--
ALTER TABLE `assignment_attempts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `assign_assessments`
--
ALTER TABLE `assign_assessments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=123;

--
-- AUTO_INCREMENT for table `batches`
--
ALTER TABLE `batches`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `class_schedules`
--
ALTER TABLE `class_schedules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `courses_by_students`
--
ALTER TABLE `courses_by_students`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `course_curricula`
--
ALTER TABLE `course_curricula`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=111;

--
-- AUTO_INCREMENT for table `course_exemptions`
--
ALTER TABLE `course_exemptions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `course_instructor`
--
ALTER TABLE `course_instructor`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `guardians`
--
ALTER TABLE `guardians`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `instructors`
--
ALTER TABLE `instructors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `instructor_details`
--
ALTER TABLE `instructor_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `mcqs`
--
ALTER TABLE `mcqs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=98;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `order_details`
--
ALTER TABLE `order_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=107;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=715;

--
-- AUTO_INCREMENT for table `policies`
--
ALTER TABLE `policies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pre_registrations`
--
ALTER TABLE `pre_registrations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `programatic_seos`
--
ALTER TABLE `programatic_seos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `quizzes`
--
ALTER TABLE `quizzes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `quiz_attempts`
--
ALTER TABLE `quiz_attempts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `quiz_attempt_answers`
--
ALTER TABLE `quiz_attempt_answers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `quiz_mcqs`
--
ALTER TABLE `quiz_mcqs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `seo_settings`
--
ALTER TABLE `seo_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `students_by_guardians`
--
ALTER TABLE `students_by_guardians`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `student_details`
--
ALTER TABLE `student_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `support_tickets`
--
ALTER TABLE `support_tickets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `ticket_replies`
--
ALTER TABLE `ticket_replies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `announcements`
--
ALTER TABLE `announcements`
  ADD CONSTRAINT `announcements_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `batches` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `announcements_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `assessment_attempts`
--
ALTER TABLE `assessment_attempts`
  ADD CONSTRAINT `assessment_attempts_assign_assessment_id_foreign` FOREIGN KEY (`assign_assessment_id`) REFERENCES `assign_assessments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `assessment_attempts_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `assessment_attempt_answers`
--
ALTER TABLE `assessment_attempt_answers`
  ADD CONSTRAINT `assessment_attempt_answers_assessment_attempt_id_foreign` FOREIGN KEY (`assessment_attempt_id`) REFERENCES `assessment_attempts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `assessment_attempt_answers_question_id_foreign` FOREIGN KEY (`question_id`) REFERENCES `assessment_questions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `assessment_queries`
--
ALTER TABLE `assessment_queries`
  ADD CONSTRAINT `assessment_queries_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `assessment_questions`
--
ALTER TABLE `assessment_questions`
  ADD CONSTRAINT `assessment_questions_assessment_id_foreign` FOREIGN KEY (`assessment_id`) REFERENCES `assessments` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `assignments`
--
ALTER TABLE `assignments`
  ADD CONSTRAINT `assignments_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `batches` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `assignments_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `assignment_attempts`
--
ALTER TABLE `assignment_attempts`
  ADD CONSTRAINT `assignment_attempts_assignment_id_foreign` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `assignment_attempts_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `assign_assessments`
--
ALTER TABLE `assign_assessments`
  ADD CONSTRAINT `assign_assessments_appointment_id_foreign` FOREIGN KEY (`appointment_id`) REFERENCES `assessment_queries` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `assign_assessments_assessment_id_foreign` FOREIGN KEY (`assessment_id`) REFERENCES `assessments` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `batches`
--
ALTER TABLE `batches`
  ADD CONSTRAINT `batches_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `batches_instructor_id_foreign` FOREIGN KEY (`instructor_id`) REFERENCES `instructors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `class_schedules`
--
ALTER TABLE `class_schedules`
  ADD CONSTRAINT `class_schedules_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `batches` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `class_schedules_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `class_schedules_instructor_id_foreign` FOREIGN KEY (`instructor_id`) REFERENCES `instructors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `courses`
--
ALTER TABLE `courses`
  ADD CONSTRAINT `courses_instructor_id_foreign` FOREIGN KEY (`instructor_id`) REFERENCES `instructors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `courses_by_students`
--
ALTER TABLE `courses_by_students`
  ADD CONSTRAINT `courses_by_students_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `batches` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `courses_by_students_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `courses_by_students_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `course_curricula`
--
ALTER TABLE `course_curricula`
  ADD CONSTRAINT `course_curricula_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `course_exemptions`
--
ALTER TABLE `course_exemptions`
  ADD CONSTRAINT `course_exemptions_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `course_exemptions_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `course_instructor`
--
ALTER TABLE `course_instructor`
  ADD CONSTRAINT `course_instructor_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `course_instructor_instructor_id_foreign` FOREIGN KEY (`instructor_id`) REFERENCES `instructors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `instructor_details`
--
ALTER TABLE `instructor_details`
  ADD CONSTRAINT `instructor_details_instructor_id_foreign` FOREIGN KEY (`instructor_id`) REFERENCES `instructors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `mcqs`
--
ALTER TABLE `mcqs`
  ADD CONSTRAINT `mcqs_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE;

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
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_guardian_id_foreign` FOREIGN KEY (`guardian_id`) REFERENCES `guardians` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_details`
--
ALTER TABLE `order_details`
  ADD CONSTRAINT `order_details_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_details_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_details_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `quizzes`
--
ALTER TABLE `quizzes`
  ADD CONSTRAINT `quizzes_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `batches` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `quizzes_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `quiz_attempts`
--
ALTER TABLE `quiz_attempts`
  ADD CONSTRAINT `quiz_attempts_quiz_id_foreign` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `quiz_attempts_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `quiz_attempt_answers`
--
ALTER TABLE `quiz_attempt_answers`
  ADD CONSTRAINT `quiz_attempt_answers_quiz_attempt_id_foreign` FOREIGN KEY (`quiz_attempt_id`) REFERENCES `quiz_attempts` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `quiz_mcqs`
--
ALTER TABLE `quiz_mcqs`
  ADD CONSTRAINT `quiz_mcqs_quiz_id_foreign` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `students`
--
ALTER TABLE `students`
  ADD CONSTRAINT `students_guardian_id_foreign` FOREIGN KEY (`guardian_id`) REFERENCES `guardians` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `students_by_guardians`
--
ALTER TABLE `students_by_guardians`
  ADD CONSTRAINT `students_by_guardians_guardian_id_foreign` FOREIGN KEY (`guardian_id`) REFERENCES `guardians` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `students_by_guardians_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `student_details`
--
ALTER TABLE `student_details`
  ADD CONSTRAINT `student_details_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `ticket_replies`
--
ALTER TABLE `ticket_replies`
  ADD CONSTRAINT `ticket_replies_ticket_id_foreign` FOREIGN KEY (`ticket_id`) REFERENCES `support_tickets` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
