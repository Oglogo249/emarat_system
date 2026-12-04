-- إضافة دعم الصورة الفوتوغرافية إلى قاعدة البيانات الحالية. نفّذ هذا الملف مرة واحدة فقط.
USE registration_fees;
ALTER TABLE registration_requests ADD COLUMN photo_path VARCHAR(255) DEFAULT NULL AFTER registration_date;
ALTER TABLE students ADD COLUMN photo_path VARCHAR(255) DEFAULT NULL AFTER desired_program;
