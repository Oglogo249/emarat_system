CREATE DATABASE IF NOT EXISTS registration_fees CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE registration_fees;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(150) NOT NULL,
  username VARCHAR(80) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role ENUM('admin','staff') NOT NULL DEFAULT 'staff',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE specializations (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(160) NOT NULL,
  description VARCHAR(500) DEFAULT NULL,
  price DECIMAL(12,2) NOT NULL DEFAULT 0,
  duration VARCHAR(100) DEFAULT NULL,
  eligibility VARCHAR(50) NOT NULL DEFAULT 'نجاح',
  active TINYINT(1) NOT NULL DEFAULT 1,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE students (
  id INT AUTO_INCREMENT PRIMARY KEY,
  student_no VARCHAR(40) NOT NULL UNIQUE,
  full_name VARCHAR(180) NOT NULL,
  english_name VARCHAR(180) DEFAULT NULL,
  program VARCHAR(180) DEFAULT NULL,
  gender ENUM('ذكر','أنثى') DEFAULT NULL,
  nationality VARCHAR(100) DEFAULT NULL, religion VARCHAR(100) DEFAULT NULL, national_id VARCHAR(40) DEFAULT NULL,
  certificate_type VARCHAR(100) DEFAULT NULL, certificate_year VARCHAR(10) DEFAULT NULL, academic_track VARCHAR(150) DEFAULT NULL, previous_university VARCHAR(180) DEFAULT NULL, desired_program VARCHAR(180) DEFAULT NULL,
  photo_path VARCHAR(255) DEFAULT NULL, phone VARCHAR(30) DEFAULT NULL, guardian_name VARCHAR(180) DEFAULT NULL, guardian_phone VARCHAR(30) DEFAULT NULL, nearest_person VARCHAR(180) DEFAULT NULL, nearest_phone VARCHAR(30) DEFAULT NULL, address VARCHAR(255) DEFAULT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE fee_types (
  id INT AUTO_INCREMENT PRIMARY KEY,
  fee_name VARCHAR(150) NOT NULL,
  amount DECIMAL(12,2) NOT NULL,
  academic_year VARCHAR(20) NOT NULL,
  description VARCHAR(255) DEFAULT NULL,
  active TINYINT(1) NOT NULL DEFAULT 1,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE enrollments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  academic_year VARCHAR(20) NOT NULL,
  grade_name VARCHAR(100) DEFAULT NULL,
  total_amount DECIMAL(12,2) NOT NULL DEFAULT 0,
  discount DECIMAL(12,2) NOT NULL DEFAULT 0,
  status ENUM('unpaid','partial','paid') NOT NULL DEFAULT 'unpaid',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_enrollment_student FOREIGN KEY(student_id) REFERENCES students(id)
) ENGINE=InnoDB;

CREATE TABLE registration_requests (
  id INT AUTO_INCREMENT PRIMARY KEY,
  program VARCHAR(180) DEFAULT NULL,
  full_name VARCHAR(180) NOT NULL, english_name VARCHAR(180) DEFAULT NULL,
  gender ENUM('ذكر','أنثى') DEFAULT NULL, nationality VARCHAR(100) DEFAULT NULL, religion VARCHAR(100) DEFAULT NULL, national_id VARCHAR(40) DEFAULT NULL,
  certificate_type VARCHAR(100) DEFAULT NULL, certificate_year VARCHAR(10) DEFAULT NULL, academic_track VARCHAR(150) DEFAULT NULL, previous_university VARCHAR(180) DEFAULT NULL, desired_program VARCHAR(180) DEFAULT NULL,
  phone VARCHAR(30) NOT NULL, guardian_name VARCHAR(180) DEFAULT NULL, guardian_phone VARCHAR(30) DEFAULT NULL, nearest_person VARCHAR(180) DEFAULT NULL, nearest_phone VARCHAR(30) DEFAULT NULL, address VARCHAR(255) DEFAULT NULL,
  specialization_id INT NOT NULL, academic_year VARCHAR(20) NOT NULL, registration_date DATE DEFAULT NULL,
  photo_path VARCHAR(255) DEFAULT NULL,
  notes VARCHAR(500) DEFAULT NULL,
  status ENUM('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  student_id INT DEFAULT NULL,
  enrollment_id INT DEFAULT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_request_specialization FOREIGN KEY(specialization_id) REFERENCES specializations(id),
  CONSTRAINT fk_request_student FOREIGN KEY(student_id) REFERENCES students(id) ON DELETE SET NULL,
  CONSTRAINT fk_request_enrollment FOREIGN KEY(enrollment_id) REFERENCES enrollments(id) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE enrollment_fees (
  id INT AUTO_INCREMENT PRIMARY KEY,
  enrollment_id INT NOT NULL,
  fee_type_id INT NOT NULL,
  amount DECIMAL(12,2) NOT NULL,
  CONSTRAINT fk_ef_enrollment FOREIGN KEY(enrollment_id) REFERENCES enrollments(id) ON DELETE CASCADE,
  CONSTRAINT fk_ef_fee FOREIGN KEY(fee_type_id) REFERENCES fee_types(id)
) ENGINE=InnoDB;

CREATE TABLE payments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  receipt_no VARCHAR(40) NOT NULL UNIQUE,
  enrollment_id INT NOT NULL,
  amount DECIMAL(12,2) NOT NULL,
  payment_method ENUM('نقدي','تحويل بنكي','إيداع') NOT NULL DEFAULT 'نقدي',
  notes VARCHAR(255) DEFAULT NULL,
  received_by INT NOT NULL,
  paid_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_payment_enrollment FOREIGN KEY(enrollment_id) REFERENCES enrollments(id),
  CONSTRAINT fk_payment_user FOREIGN KEY(received_by) REFERENCES users(id)
) ENGINE=InnoDB;

-- كلمة مرور المدير الافتراضي: Admin@123
INSERT INTO users(full_name,username,password,role) VALUES
('مدير النظام','admin','$2y$12$DePbMJFHAwQ6RJq.aNymeOJHBD6jy.oTLeSMhdGhUXC/L27yfvC4W','admin');
INSERT INTO students(student_no,full_name,gender,phone,guardian_name,address) VALUES
('ST-1001','أحمد محمد علي','ذكر','0912345678','محمد علي','أم درمان'),
('ST-1002','سارة خالد حسن','أنثى','0998765432','خالد حسن','الخرطوم'),
('ST-1003','مصعب عمر إبراهيم','ذكر','0112233445','عمر إبراهيم','بحري');
INSERT INTO specializations(name,description,price,duration,eligibility) VALUES
('بكالوريوس الطب والجراحة','برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا',4500000,'حسب الخطة الدراسية','70٪'),
('بكالوريوس المختبرات الطبية','برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا',2500000,'حسب الخطة الدراسية','60٪'),
('بكالوريوس التمريض','برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا',3000000,'حسب الخطة الدراسية','60٪'),
('بكالوريوس الشرف في العمارة والتخطيط','برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا',1700000,'حسب الخطة الدراسية','60٪'),
('بكالوريوس الشرف في تقانة المعلومات','برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا',1700000,'حسب الخطة الدراسية','نجاح'),
('بكالوريوس في العلوم الإدارية','برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا',1500000,'حسب الخطة الدراسية','نجاح'),
('بكالوريوس الشرف في نظم معلومات محاسبية','برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا',1500000,'حسب الخطة الدراسية','نجاح'),
('بكالوريوس الشرف في نظم المعلومات','برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا',1500000,'حسب الخطة الدراسية','نجاح'),
('بكالوريوس الشرف في الاقتصاد والعلوم المصرفية','برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا',1500000,'حسب الخطة الدراسية','نجاح'),
('بكالوريوس الشرف في علوم الحاسوب','برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا',1000000,'حسب الخطة الدراسية','نجاح'),
('بكالوريوس نظم معلومات إدارية','برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا',1500000,'حسب الخطة الدراسية','نجاح'),
('بكالوريوس نظم معلومات مصرفية','برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا',1500000,'حسب الخطة الدراسية','نجاح'),
('بكالوريوس اللغات الإنجليزية وآدابها','برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا',1500000,'حسب الخطة الدراسية','نجاح'),
('دبلوم نظم المعلومات','برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا',750000,'حسب الخطة الدراسية','نجاح'),
('دبلوم شبكات الحاسوب','برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا',750000,'حسب الخطة الدراسية','نجاح'),
('دبلوم تقنية معلومات','برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا',750000,'حسب الخطة الدراسية','نجاح'),
('دبلوم تقنية معلومات محاسبية مصرفية','برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا',750000,'حسب الخطة الدراسية','نجاح');
INSERT INTO fee_types(fee_name,amount,academic_year,description) VALUES
('رسوم تسجيل',25000,'2026-2027','رسوم التسجيل الأساسية'),
('رسوم ملف',5000,'2026-2027','رسوم فتح ملف الطالب'),
('رسوم أنشطة',8000,'2026-2027','رسوم الأنشطة المدرسية');
