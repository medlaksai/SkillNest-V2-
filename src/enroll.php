<?php
session_start();
require_once __DIR__ . '/config/database.php';

if (!isset($_SESSION['user_role']) || $_SESSION['user_role'] !== 'learner') {
    header('Location: /login.php');
    exit;
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: /index.php');
    exit;
}

$courseId = isset($_POST['course_id']) ? filter_var($_POST['course_id'], FILTER_VALIDATE_INT) : false;

$stmt = $pdo->prepare('SELECT id, title FROM courses WHERE id = :id AND status = :status');
$stmt->execute(['id' => $courseId, 'status' => 'published']);
$course = $stmt->fetch();

if (!$course) {
    $_SESSION['message'] = 'This course does not exist.';
    header('Location: /index.php');
    exit;
}

$stmt = $pdo->prepare('SELECT * FROM enrollments WHERE user_id = :user_id AND course_id = :course_id');
$stmt->execute(['user_id' => $_SESSION['user_id'], 'course_id' => $course['id']]);

if ($stmt->fetch()) {
    $_SESSION['message'] = 'You are already enrolled in ' . $course['title'] . '.';
} else {
    $stmt = $pdo->prepare('INSERT INTO enrollments (user_id, course_id) VALUES (:user_id, :course_id)');
    $stmt->execute(['user_id' => $_SESSION['user_id'], 'course_id' => $course['id']]);
    $_SESSION['message'] = 'You are now enrolled in ' . $course['title'] . '.';
}

header('Location: /my_courses.php');
exit;