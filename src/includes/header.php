<?php
require_once __DIR__ . '/functions.php';
$user  = current_user();
$flash = take_flash();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= e($pageTitle ?? 'SkillNest') ?> · SkillNest</title>
    <link rel="stylesheet" href="/assets/style.css">
</head>
<body>
<header class="site-header">
    <a class="logo" href="/index.php">SkillNest</a>
    <nav>
        <a href="/index.php">Catalogue</a>
        <?php if ($user && $user['role'] === 'learner'): ?>
            <a href="/my_courses.php">My courses</a>
        <?php endif; ?>
        <?php if ($user && $user['role'] === 'admin'): ?>
            <a href="/admin/add_course.php">Add a course</a>
        <?php endif; ?>
        <?php if ($user): ?>
            <span class="hello">Hello, <?= e($user['name']) ?></span>
            <a href="/logout.php">Log out</a>
        <?php else: ?>
            <a href="/login.php">Log in</a>
            <a class="button" href="/register.php">Create an account</a>
        <?php endif; ?>
    </nav>
</header>
<main>
<?php if ($flash): ?>
    <p class="flash <?= e($flash['type']) ?>"><?= e($flash['message']) ?></p>
<?php endif; ?>
