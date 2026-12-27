<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>SkillNest</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 900px; margin: 0 auto; padding: 20px; }
        nav { display: flex; gap: 15px; padding-bottom: 10px; border-bottom: 1px solid #ccc; margin-bottom: 20px; }
        .message { background: #e8f0fe; padding: 10px; }
        .error { color: #b00020; }
        .card { border: 1px solid #ddd; padding: 10px; margin-bottom: 10px; }
        form p { margin: 8px 0; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
    </style>
</head>
<body>
<nav>
    <a href="/index.php">Catalogue</a>

    <?php if (isset($_SESSION['user_role']) && $_SESSION['user_role'] === 'learner'): ?>
        <a href="/my_courses.php">My courses</a>
    <?php endif; ?>

    <?php if (isset($_SESSION['user_role']) && $_SESSION['user_role'] === 'admin'): ?>
        <a href="/admin/add_course.php">Add a course</a>
    <?php endif; ?>

    <?php if (isset($_SESSION['user_id'])): ?>
        <span>Hello <?= htmlspecialchars($_SESSION['user_name']) ?></span>
        <a href="/logout.php">Log out</a>
    <?php else: ?>
        <a href="/login.php">Log in</a>
        <a href="/register.php">Create an account</a>
    <?php endif; ?>
</nav>

<?php
if (isset($_SESSION['message'])) {
    echo '<p class="message">' . htmlspecialchars($_SESSION['message']) . '</p>';
    unset($_SESSION['message']);
}
?>