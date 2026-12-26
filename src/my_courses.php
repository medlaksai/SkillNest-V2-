<?php
session_start();
require_once __DIR__ . '/config/database.php';

if (!isset($_SESSION['user_role']) || $_SESSION['user_role'] !== 'learner') {
    header('Location: /login.php');
    exit;
}

$stmt = $pdo->prepare(
    'SELECT c.id, c.title, cat.name AS category, e.enrolled_at, e.progress
     FROM enrollments e
     INNER JOIN courses c      ON c.id = e.course_id
     INNER JOIN categories cat ON cat.id = c.categories_id
     WHERE e.user_id = :user_id
     ORDER BY e.enrolled_at DESC'
);
$stmt->execute(['user_id' => $_SESSION['user_id']]);
$courses = $stmt->fetchAll();

require __DIR__ . '/includes/header.php';
?>

<h1>My courses</h1>

<?php if (count($courses) === 0): ?>
    <p>You are not enrolled in any course yet. <a href="/index.php">See the catalogue</a></p>
<?php else: ?>
    <table>
        <tr><th>Course</th><th>Category</th><th>Enrolled on</th><th>Progress</th></tr>
        <?php foreach ($courses as $course): ?>
            <tr>
                <td><a href="/course.php?id=<?= $course['id'] ?>"><?= htmlspecialchars($course['title']) ?></a></td>
                <td><?= htmlspecialchars($course['category']) ?></td>
                <td><?= htmlspecialchars($course['enrolled_at']) ?></td>
                <td><?= htmlspecialchars($course['progress']) ?> %</td>
            </tr>
        <?php endforeach; ?>
    </table>
<?php endif; ?>

<?php require __DIR__ . '/includes/footer.php'; ?>