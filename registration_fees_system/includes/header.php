<?php require_once __DIR__ . '/../config.php'; require_login(); ?>
<!doctype html>
<html lang="ar" dir="rtl">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title><?= e($pageTitle ?? APP_NAME) ?></title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Tajawal:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="assets/style.css">
</head>
<body>
<div class="app-shell">
<aside class="sidebar">
  <div class="brand"><div class="brand-mark">إ</div><div><strong>كلية الإمارات</strong><small>للعلوم والتكنولوجيا</small></div></div>
  <a href="index.php" target="_blank" style="background:#ffffff12">⌂ <span>الصفحة الرئيسية للطلاب</span></a>
  <div class="side-label">القائمة الرئيسية</div>
  <a href="dashboard.php" class="<?= ($active??'')==='dashboard'?'active':'' ?>">▦ <span>لوحة التحكم</span></a>
  <a href="applications.php" class="<?= ($active??'')==='applications'?'active':'' ?>">✉ <span>طلبات التسجيل</span></a>
  <a href="specializations.php" class="<?= ($active??'')==='specializations'?'active':'' ?>">▤ <span>التخصصات والأسعار</span></a>
  <a href="students.php" class="<?= ($active??'')==='students'?'active':'' ?>">♙ <span>الطلاب</span></a>
  <a href="fees.php" class="<?= ($active??'')==='fees'?'active':'' ?>">▤ <span>أنواع الرسوم</span></a>
  <a href="enrollments.php" class="<?= ($active??'')==='enrollments'?'active':'' ?>">▣ <span>التسجيلات</span></a>
  <a href="payments.php" class="<?= ($active??'')==='payments'?'active':'' ?>">＄ <span>المدفوعات</span></a>
  <a href="reports.php" class="<?= ($active??'')==='reports'?'active':'' ?>">▥ <span>التقارير</span></a>
  <?php if (($_SESSION['user']['role']??'')==='admin'): ?>
  <div class="side-label">الإدارة</div>
  <a href="users.php" class="<?= ($active??'')==='users'?'active':'' ?>">⚙ <span>المستخدمون</span></a>
  <?php endif; ?>
  <div class="sidebar-bottom"><div class="user-mini"><div class="avatar"><?= e(mb_substr($_SESSION['user']['full_name'],0,1)) ?></div><div><b><?= e($_SESSION['user']['full_name']) ?></b><small><?= e($_SESSION['user']['role']==='admin'?'مدير النظام':'موظف') ?></small></div></div><a class="logout" href="logout.php">↪ تسجيل الخروج</a></div>
</aside>
<main class="main-area">
<header class="topbar"><div><span class="eyebrow">كلية الإمارات للعلوم والتكنولوجيا</span><h1><?= e($pageTitle ?? '') ?></h1></div><div class="top-user"><span class="status-dot"></span> النظام يعمل <span class="top-avatar"><?= e(mb_substr($_SESSION['user']['full_name'],0,1)) ?></span></div></header>
<div class="content">
<?php if (!empty($_SESSION['flash'])): $f=$_SESSION['flash']; unset($_SESSION['flash']); ?>
<div class="alert <?= e($f['type']) ?>"><?= e($f['message']) ?></div>
<?php endif; ?>
