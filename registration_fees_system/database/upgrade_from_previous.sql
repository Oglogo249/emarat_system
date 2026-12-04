-- ترقية قاعدة بيانات نظام رسوم التسجيل إلى نسخة كلية الإمارات
-- نفّذ هذا الملف مرة واحدة على قاعدة registration_fees بعد أخذ نسخة احتياطية.
USE registration_fees;

ALTER TABLE specializations ADD COLUMN eligibility VARCHAR(50) NOT NULL DEFAULT 'نجاح' AFTER duration;
ALTER TABLE students
 ADD COLUMN english_name VARCHAR(180) DEFAULT NULL AFTER full_name,
 ADD COLUMN program VARCHAR(180) DEFAULT NULL AFTER english_name,
 ADD COLUMN nationality VARCHAR(100) DEFAULT NULL AFTER gender,
 ADD COLUMN religion VARCHAR(100) DEFAULT NULL AFTER nationality,
 ADD COLUMN national_id VARCHAR(40) DEFAULT NULL AFTER religion,
 ADD COLUMN certificate_type VARCHAR(100) DEFAULT NULL AFTER national_id,
 ADD COLUMN certificate_year VARCHAR(10) DEFAULT NULL AFTER certificate_type,
 ADD COLUMN academic_track VARCHAR(150) DEFAULT NULL AFTER certificate_year,
 ADD COLUMN previous_university VARCHAR(180) DEFAULT NULL AFTER academic_track,
 ADD COLUMN desired_program VARCHAR(180) DEFAULT NULL AFTER previous_university,
 ADD COLUMN guardian_phone VARCHAR(30) DEFAULT NULL AFTER guardian_name,
 ADD COLUMN nearest_person VARCHAR(180) DEFAULT NULL AFTER guardian_phone,
 ADD COLUMN nearest_phone VARCHAR(30) DEFAULT NULL AFTER nearest_person;
ALTER TABLE registration_requests
 ADD COLUMN program VARCHAR(180) DEFAULT NULL AFTER id,
 ADD COLUMN english_name VARCHAR(180) DEFAULT NULL AFTER full_name,
 ADD COLUMN nationality VARCHAR(100) DEFAULT NULL AFTER gender,
 ADD COLUMN religion VARCHAR(100) DEFAULT NULL AFTER nationality,
 ADD COLUMN national_id VARCHAR(40) DEFAULT NULL AFTER religion,
 ADD COLUMN certificate_type VARCHAR(100) DEFAULT NULL AFTER national_id,
 ADD COLUMN certificate_year VARCHAR(10) DEFAULT NULL AFTER certificate_type,
 ADD COLUMN academic_track VARCHAR(150) DEFAULT NULL AFTER certificate_year,
 ADD COLUMN previous_university VARCHAR(180) DEFAULT NULL AFTER academic_track,
 ADD COLUMN desired_program VARCHAR(180) DEFAULT NULL AFTER previous_university,
 ADD COLUMN guardian_phone VARCHAR(30) DEFAULT NULL AFTER guardian_name,
 ADD COLUMN nearest_person VARCHAR(180) DEFAULT NULL AFTER guardian_phone,
 ADD COLUMN nearest_phone VARCHAR(30) DEFAULT NULL AFTER nearest_person,
 ADD COLUMN registration_date DATE DEFAULT NULL AFTER academic_year;

UPDATE specializations SET active=0;
INSERT INTO specializations(name,description,price,duration,eligibility,active)
SELECT src.name,'برنامج أكاديمي بكلية الإمارات للعلوم والتكنولوجيا',src.price,'حسب الخطة الدراسية',src.eligibility,1
FROM (
 SELECT 'بكالوريوس الطب والجراحة' name,4500000 price,'70٪' eligibility UNION ALL
 SELECT 'بكالوريوس المختبرات الطبية',2500000,'60٪' UNION ALL
 SELECT 'بكالوريوس التمريض',3000000,'60٪' UNION ALL
 SELECT 'بكالوريوس الشرف في العمارة والتخطيط',1700000,'60٪' UNION ALL
 SELECT 'بكالوريوس الشرف في تقانة المعلومات',1700000,'نجاح' UNION ALL
 SELECT 'بكالوريوس في العلوم الإدارية',1500000,'نجاح' UNION ALL
 SELECT 'بكالوريوس الشرف في نظم معلومات محاسبية',1500000,'نجاح' UNION ALL
 SELECT 'بكالوريوس الشرف في نظم المعلومات',1500000,'نجاح' UNION ALL
 SELECT 'بكالوريوس الشرف في الاقتصاد والعلوم المصرفية',1500000,'نجاح' UNION ALL
 SELECT 'بكالوريوس الشرف في علوم الحاسوب',1000000,'نجاح' UNION ALL
 SELECT 'بكالوريوس نظم معلومات إدارية',1500000,'نجاح' UNION ALL
 SELECT 'بكالوريوس نظم معلومات مصرفية',1500000,'نجاح' UNION ALL
 SELECT 'بكالوريوس اللغات الإنجليزية وآدابها',1500000,'نجاح' UNION ALL
 SELECT 'دبلوم نظم المعلومات',750000,'نجاح' UNION ALL
 SELECT 'دبلوم شبكات الحاسوب',750000,'نجاح' UNION ALL
 SELECT 'دبلوم تقنية معلومات',750000,'نجاح' UNION ALL
 SELECT 'دبلوم تقنية معلومات محاسبية مصرفية',750000,'نجاح'
) src
WHERE NOT EXISTS (SELECT 1 FROM specializations s WHERE s.name=src.name);
UPDATE specializations SET active=1 WHERE name IN (
'بكالوريوس الطب والجراحة','بكالوريوس المختبرات الطبية','بكالوريوس التمريض','بكالوريوس الشرف في العمارة والتخطيط','بكالوريوس الشرف في تقانة المعلومات','بكالوريوس في العلوم الإدارية','بكالوريوس الشرف في نظم معلومات محاسبية','بكالوريوس الشرف في نظم المعلومات','بكالوريوس الشرف في الاقتصاد والعلوم المصرفية','بكالوريوس الشرف في علوم الحاسوب','بكالوريوس نظم معلومات إدارية','بكالوريوس نظم معلومات مصرفية','بكالوريوس اللغات الإنجليزية وآدابها','دبلوم نظم المعلومات','دبلوم شبكات الحاسوب','دبلوم تقنية معلومات','دبلوم تقنية معلومات محاسبية مصرفية');

-- تحديث أسعار ونسب التخصصات حتى لو كانت موجودة مسبقاً في قاعدة البيانات.
UPDATE specializations SET
 price=CASE name
  WHEN 'بكالوريوس الطب والجراحة' THEN 4500000
  WHEN 'بكالوريوس المختبرات الطبية' THEN 2500000
  WHEN 'بكالوريوس التمريض' THEN 3000000
  WHEN 'بكالوريوس الشرف في العمارة والتخطيط' THEN 1700000
  WHEN 'بكالوريوس الشرف في تقانة المعلومات' THEN 1700000
  WHEN 'بكالوريوس في العلوم الإدارية' THEN 1500000
  WHEN 'بكالوريوس الشرف في نظم معلومات محاسبية' THEN 1500000
  WHEN 'بكالوريوس الشرف في نظم المعلومات' THEN 1500000
  WHEN 'بكالوريوس الشرف في الاقتصاد والعلوم المصرفية' THEN 1500000
  WHEN 'بكالوريوس الشرف في علوم الحاسوب' THEN 1000000
  WHEN 'بكالوريوس نظم معلومات إدارية' THEN 1500000
  WHEN 'بكالوريوس نظم معلومات مصرفية' THEN 1500000
  WHEN 'بكالوريوس اللغات الإنجليزية وآدابها' THEN 1500000
  WHEN 'دبلوم نظم المعلومات' THEN 750000
  WHEN 'دبلوم شبكات الحاسوب' THEN 750000
  WHEN 'دبلوم تقنية معلومات' THEN 750000
  WHEN 'دبلوم تقنية معلومات محاسبية مصرفية' THEN 750000 ELSE price END,
 eligibility=CASE name
  WHEN 'بكالوريوس الطب والجراحة' THEN '70٪'
  WHEN 'بكالوريوس المختبرات الطبية' THEN '60٪'
  WHEN 'بكالوريوس التمريض' THEN '60٪'
  WHEN 'بكالوريوس الشرف في العمارة والتخطيط' THEN '60٪'
  ELSE 'نجاح' END,
 active=1
WHERE name IN ('بكالوريوس الطب والجراحة','بكالوريوس المختبرات الطبية','بكالوريوس التمريض','بكالوريوس الشرف في العمارة والتخطيط','بكالوريوس الشرف في تقانة المعلومات','بكالوريوس في العلوم الإدارية','بكالوريوس الشرف في نظم معلومات محاسبية','بكالوريوس الشرف في نظم المعلومات','بكالوريوس الشرف في الاقتصاد والعلوم المصرفية','بكالوريوس الشرف في علوم الحاسوب','بكالوريوس نظم معلومات إدارية','بكالوريوس نظم معلومات مصرفية','بكالوريوس اللغات الإنجليزية وآدابها','دبلوم نظم المعلومات','دبلوم شبكات الحاسوب','دبلوم تقنية معلومات','دبلوم تقنية معلومات محاسبية مصرفية');

