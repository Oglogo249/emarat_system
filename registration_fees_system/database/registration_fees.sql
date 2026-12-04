-- phpMyAdmin SQL Dump
-- version 5.0.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 04, 2026 at 12:59 AM
-- Server version: 10.4.11-MariaDB
-- PHP Version: 7.4.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `registration_fees`
--

-- --------------------------------------------------------

--
-- Table structure for table `enrollments`
--

CREATE TABLE `enrollments` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `academic_year` varchar(20) NOT NULL,
  `grade_name` varchar(100) DEFAULT NULL,
  `total_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `discount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `status` enum('unpaid','partial','paid') NOT NULL DEFAULT 'unpaid',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `enrollments`
--

INSERT INTO `enrollments` (`id`, `student_id`, `academic_year`, `grade_name`, `total_amount`, `discount`, `status`, `created_at`) VALUES
(1, 4, '2026-2027', 'دبلوم تقنية معلومات محاسبية مصرفية', '750000.00', '0.00', 'paid', '2026-11-03 22:29:19'),
(2, 2, '2026-2027', 'الاول', '33000.00', '0.00', 'unpaid', '2026-11-03 22:31:20');

-- --------------------------------------------------------

--
-- Table structure for table `enrollment_fees`
--

CREATE TABLE `enrollment_fees` (
  `id` int(11) NOT NULL,
  `enrollment_id` int(11) NOT NULL,
  `fee_type_id` int(11) NOT NULL,
  `amount` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `enrollment_fees`
--

INSERT INTO `enrollment_fees` (`id`, `enrollment_id`, `fee_type_id`, `amount`) VALUES
(1, 2, 1, '25000.00'),
(2, 2, 3, '8000.00');

-- --------------------------------------------------------

--
-- Table structure for table `fee_types`
--

CREATE TABLE `fee_types` (
  `id` int(11) NOT NULL,
  `fee_name` varchar(150) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `academic_year` varchar(20) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `fee_types`
--

INSERT INTO `fee_types` (`id`, `fee_name`, `amount`, `academic_year`, `description`, `active`, `created_at`) VALUES
(1, 'رسوم تسجيل', '25000.00', '2026-2027', 'رسوم التسجيل الأساسية', 1, '2026-11-03 22:25:16'),
(2, 'رسوم ملف', '5000.00', '2026-2027', 'رسوم فتح ملف الطالب', 1, '2026-11-03 22:25:16'),
(3, 'رسوم أنشطة', '8000.00', '2026-2027', 'رسوم الأنشطة المدرسية', 1, '2026-11-03 22:25:16');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `receipt_no` varchar(40) NOT NULL,
  `enrollment_id` int(11) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `payment_method` enum('نقدي','تحويل بنكي','إيداع') NOT NULL DEFAULT 'نقدي',
  `notes` varchar(255) DEFAULT NULL,
  `received_by` int(11) NOT NULL,
  `paid_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `receipt_no`, `enrollment_id`, `amount`, `payment_method`, `notes`, `received_by`, `paid_at`) VALUES
(1, 'RC-20261103-18222', 1, '750.00', 'نقدي', 'تم الاكمال', 1, '2026-11-03 14:33:05'),
(2, 'RC-20261103-56799', 1, '749250.00', 'نقدي', 'تم الدفع', 1, '2026-11-03 14:51:15');

-- --------------------------------------------------------

--
-- Table structure for table `registration_requests`
--

CREATE TABLE `registration_requests` (
  `id` int(11) NOT NULL,
  `program` varchar(180) DEFAULT NULL,
  `full_name` varchar(180) NOT NULL,
  `english_name` varchar(180) DEFAULT NULL,
  `gender` enum('ذكر','أنثى') DEFAULT NULL,
  `nationality` varchar(100) DEFAULT NULL,
  `religion` varchar(100) DEFAULT NULL,
  `national_id` varchar(40) DEFAULT NULL,
  `certificate_type` varchar(100) DEFAULT NULL,
  `certificate_year` varchar(10) DEFAULT NULL,
  `academic_track` varchar(150) DEFAULT NULL,
  `previous_university` varchar(180) DEFAULT NULL,
  `desired_program` varchar(180) DEFAULT NULL,
  `phone` varchar(30) NOT NULL,
  `guardian_name` varchar(180) DEFAULT NULL,
  `guardian_phone` varchar(30) DEFAULT NULL,
  `nearest_person` varchar(180) DEFAULT NULL,
  `nearest_phone` varchar(30) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `specialization_id` int(11) NOT NULL,
  `academic_year` varchar(20) NOT NULL,
  `registration_date` date DEFAULT NULL,
  `photo_path` varchar(255) DEFAULT NULL,
  `notes` varchar(500) DEFAULT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `student_id` int(11) DEFAULT NULL,
  `enrollment_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `registration_requests`
--

INSERT INTO `registration_requests` (`id`, `program`, `full_name`, `english_name`, `gender`, `nationality`, `religion`, `national_id`, `certificate_type`, `certificate_year`, `academic_track`, `previous_university`, `desired_program`, `phone`, `guardian_name`, `guardian_phone`, `nearest_person`, `nearest_phone`, `address`, `specialization_id`, `academic_year`, `registration_date`, `photo_path`, `notes`, `status`, `student_id`, `enrollment_id`, `created_at`) VALUES
(1, 'دبلوم', 'محمد علي احمد علي', 'mohamad ali ahmad ali', 'ذكر', 'سوداني', 'مسلم', '120-5479579524-9', 'شهادة دبلوم', '2026', 'ادبي', 'لا يوجد', 'تقنيه معلومات', '099226561', 'علي احمد علي', '099663322', 'علي احمد علي', '099663322', 'الخرطوم-شرق النيل', 17, '2026-2027', '2026-11-03', 'uploads/student_photos/b2826bd0305cbf67689528f10140e050.png', NULL, 'approved', 4, 1, '2026-11-03 22:28:30');

-- --------------------------------------------------------

--
-- Table structure for table `specializations`
--

CREATE TABLE `specializations` (
  `id` int(11) NOT NULL,
  `name` varchar(160) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `duration` varchar(100) DEFAULT NULL,
  `eligibility` varchar(50) NOT NULL DEFAULT 'نجاح',
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `specializations`
--

INSERT INTO `specializations` (`id`, `name`, `description`, `price`, `duration`, `eligibility`, `active`, `created_at`) VALUES
(1, 'بكالوريوس الطب والجراحة', 'برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا', '4500000.00', 'حسب الخطة الدراسية', '70٪', 1, '2026-11-03 22:25:16'),
(2, 'بكالوريوس المختبرات الطبية', 'برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا', '2500000.00', 'حسب الخطة الدراسية', '60٪', 1, '2026-11-03 22:25:16'),
(3, 'بكالوريوس التمريض', 'برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا', '3000000.00', 'حسب الخطة الدراسية', '60٪', 1, '2026-11-03 22:25:16'),
(4, 'بكالوريوس الشرف في العمارة والتخطيط', 'برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا', '1700000.00', 'حسب الخطة الدراسية', '60٪', 1, '2026-11-03 22:25:16'),
(5, 'بكالوريوس الشرف في تقانة المعلومات', 'برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا', '1700000.00', 'حسب الخطة الدراسية', 'نجاح', 1, '2026-11-03 22:25:16'),
(6, 'بكالوريوس في العلوم الإدارية', 'برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا', '1500000.00', 'حسب الخطة الدراسية', 'نجاح', 1, '2026-11-03 22:25:16'),
(7, 'بكالوريوس الشرف في نظم معلومات محاسبية', 'برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا', '1500000.00', 'حسب الخطة الدراسية', 'نجاح', 1, '2026-11-03 22:25:16'),
(8, 'بكالوريوس الشرف في نظم المعلومات', 'برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا', '1500000.00', 'حسب الخطة الدراسية', 'نجاح', 1, '2026-11-03 22:25:16'),
(9, 'بكالوريوس الشرف في الاقتصاد والعلوم المصرفية', 'برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا', '1500000.00', 'حسب الخطة الدراسية', 'نجاح', 1, '2026-11-03 22:25:16'),
(10, 'بكالوريوس الشرف في علوم الحاسوب', 'برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا', '1000000.00', 'حسب الخطة الدراسية', 'نجاح', 1, '2026-11-03 22:25:16'),
(11, 'بكالوريوس نظم معلومات إدارية', 'برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا', '1500000.00', 'حسب الخطة الدراسية', 'نجاح', 1, '2026-11-03 22:25:16'),
(12, 'بكالوريوس نظم معلومات مصرفية', 'برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا', '1500000.00', 'حسب الخطة الدراسية', 'نجاح', 1, '2026-11-03 22:25:16'),
(13, 'بكالوريوس اللغات الإنجليزية وآدابها', 'برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا', '1500000.00', 'حسب الخطة الدراسية', 'نجاح', 1, '2026-11-03 22:25:16'),
(14, 'دبلوم نظم المعلومات', 'برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا', '750000.00', 'حسب الخطة الدراسية', 'نجاح', 1, '2026-11-03 22:25:16'),
(15, 'دبلوم شبكات الحاسوب', 'برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا', '750000.00', 'حسب الخطة الدراسية', 'نجاح', 1, '2026-11-03 22:25:16'),
(16, 'دبلوم تقنية معلومات', 'برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا', '750000.00', 'حسب الخطة الدراسية', 'نجاح', 1, '2026-11-03 22:25:16'),
(17, 'دبلوم تقنية معلومات محاسبية مصرفية', 'برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا', '750000.00', 'حسب الخطة الدراسية', 'نجاح', 1, '2026-11-03 22:25:16');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(11) NOT NULL,
  `student_no` varchar(40) NOT NULL,
  `full_name` varchar(180) NOT NULL,
  `english_name` varchar(180) DEFAULT NULL,
  `program` varchar(180) DEFAULT NULL,
  `gender` enum('ذكر','أنثى') DEFAULT NULL,
  `nationality` varchar(100) DEFAULT NULL,
  `religion` varchar(100) DEFAULT NULL,
  `national_id` varchar(40) DEFAULT NULL,
  `certificate_type` varchar(100) DEFAULT NULL,
  `certificate_year` varchar(10) DEFAULT NULL,
  `academic_track` varchar(150) DEFAULT NULL,
  `previous_university` varchar(180) DEFAULT NULL,
  `desired_program` varchar(180) DEFAULT NULL,
  `photo_path` varchar(255) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `guardian_name` varchar(180) DEFAULT NULL,
  `guardian_phone` varchar(30) DEFAULT NULL,
  `nearest_person` varchar(180) DEFAULT NULL,
  `nearest_phone` varchar(30) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `student_no`, `full_name`, `english_name`, `program`, `gender`, `nationality`, `religion`, `national_id`, `certificate_type`, `certificate_year`, `academic_track`, `previous_university`, `desired_program`, `photo_path`, `phone`, `guardian_name`, `guardian_phone`, `nearest_person`, `nearest_phone`, `address`, `created_at`) VALUES
(1, 'ST-1001', 'أحمد محمد علي', NULL, NULL, 'ذكر', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0912345678', 'محمد علي', NULL, NULL, NULL, 'أم درمان', '2026-11-03 22:25:15'),
(2, 'ST-1002', 'سارة خالد حسن', NULL, NULL, 'أنثى', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0998765432', 'خالد حسن', NULL, NULL, NULL, 'الخرطوم', '2026-11-03 22:25:15'),
(3, 'ST-1003', 'مصعب عمر إبراهيم', NULL, NULL, 'ذكر', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0112233445', 'عمر إبراهيم', NULL, NULL, NULL, 'بحري', '2026-11-03 22:25:15'),
(4, 'ST-2611-00001', 'محمد علي احمد علي', 'mohamad ali ahmad ali', 'دبلوم', 'ذكر', 'سوداني', 'مسلم', '120-5479579524-9', 'شهادة دبلوم', '2026', 'ادبي', 'لا يوجد', 'تقنيه معلومات', 'uploads/student_photos/b2826bd0305cbf67689528f10140e050.png', '099226561', 'علي احمد علي', '099663322', 'علي احمد علي', '099663322', 'الخرطوم-شرق النيل', '2026-11-03 22:29:19');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `username` varchar(80) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','staff') NOT NULL DEFAULT 'staff',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `username`, `password`, `role`, `created_at`) VALUES
(1, 'مدير النظام', 'admin', '$2y$12$DePbMJFHAwQ6RJq.aNymeOJHBD6jy.oTLeSMhdGhUXC/L27yfvC4W', 'admin', '2026-11-03 22:25:15');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_enrollment_student` (`student_id`);

--
-- Indexes for table `enrollment_fees`
--
ALTER TABLE `enrollment_fees`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_ef_enrollment` (`enrollment_id`),
  ADD KEY `fk_ef_fee` (`fee_type_id`);

--
-- Indexes for table `fee_types`
--
ALTER TABLE `fee_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `receipt_no` (`receipt_no`),
  ADD KEY `fk_payment_enrollment` (`enrollment_id`),
  ADD KEY `fk_payment_user` (`received_by`);

--
-- Indexes for table `registration_requests`
--
ALTER TABLE `registration_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_request_specialization` (`specialization_id`),
  ADD KEY `fk_request_student` (`student_id`),
  ADD KEY `fk_request_enrollment` (`enrollment_id`);

--
-- Indexes for table `specializations`
--
ALTER TABLE `specializations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `student_no` (`student_no`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `enrollments`
--
ALTER TABLE `enrollments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `enrollment_fees`
--
ALTER TABLE `enrollment_fees`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `fee_types`
--
ALTER TABLE `fee_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `registration_requests`
--
ALTER TABLE `registration_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `specializations`
--
ALTER TABLE `specializations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD CONSTRAINT `fk_enrollment_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`);

--
-- Constraints for table `enrollment_fees`
--
ALTER TABLE `enrollment_fees`
  ADD CONSTRAINT `fk_ef_enrollment` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_ef_fee` FOREIGN KEY (`fee_type_id`) REFERENCES `fee_types` (`id`);

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `fk_payment_enrollment` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`id`),
  ADD CONSTRAINT `fk_payment_user` FOREIGN KEY (`received_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `registration_requests`
--
ALTER TABLE `registration_requests`
  ADD CONSTRAINT `fk_request_enrollment` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_request_specialization` FOREIGN KEY (`specialization_id`) REFERENCES `specializations` (`id`),
  ADD CONSTRAINT `fk_request_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
