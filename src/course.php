<?php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}
require_once __DIR__ . '/config/database.php';

$courseId = isset($_GET['id']) ? filter_var($_GET['id'], FILTER_VALIDATE_INT) : false;

$course = false;
if ($courseId) {
    $stmt = $pdo->prepare(
        'SELECT c.*, cat.name AS category
         FROM courses c
         INNER JOIN categories cat ON cat.id = c.categories_id
         WHERE c.id = :id AND c.status = :status'
    );
    $stmt->execute(['id' => $courseId, 'status' => 'published']);
    $course = $stmt->fetch();
}

if (!$course) {
    http_response_code(404);
    require __DIR__ . '/includes/header.php';
    echo '<h1>Course not found</h1>';
    echo '<p><a href="/index.php">Back to the catalogue</a></p>';
    require __DIR__ . '/includes/footer.php';
    exit;
}

$stmt = $pdo->prepare('SELECT position, title, duration_minutes FROM lessons WHERE course_id = :course_id ORDER BY position');
$stmt->execute(['course_id' => $course['id']]);
$lessons = $stmt->fetchAll();

$userId = $_SESSION['user_id'] ?? null;
$userRole = $_SESSION['user_role'] ?? null;

$isEnrolled = false;
if ($userId && $userRole === 'learner') {
    $stmt = $pdo->prepare('SELECT 1 FROM enrollments WHERE user_id = :user_id AND course_id = :course_id');
    $stmt->execute(['user_id' => $userId, 'course_id' => $course['id']]);
    $isEnrolled = $stmt->fetch() !== false;
}

require __DIR__ . '/includes/header.php';
?>

<h1><?= htmlspecialchars($course['title']) ?></h1>
<p><?= htmlspecialchars($course['short_description']) ?></p>
<p>
    Category: <?= htmlspecialchars($course['category']) ?><br>
    Trainer: <?= htmlspecialchars($course['trainer']) ?><br>
    Level: <?= htmlspecialchars($course['level']) ?> · Language: <?= htmlspecialchars($course['language']) ?><br>
    Duration: <?= htmlspecialchars($course['duration']) ?> h ·
    Price: <?= $course['price'] == 0 ? 'Free' : htmlspecialchars($course['price']) . ' DH' ?>
</p>

<?php if (!$userId): ?>
    <p><a href="/login.php">Log in to enroll</a></p>
<?php elseif ($userRole === 'admin'): ?>
    <p><a href="/admin/edit_course.php?id=<?= $course['id'] ?>">Edit this course</a></p>
<?php elseif ($isEnrolled): ?>
    <p>You are enrolled in this course. <a href="/my_courses.php">See my courses</a></p>
<?php else: ?>
    <form method="post" action="/enroll.php">
        <input type="hidden" name="course_id" value="<?= $course['id'] ?>">
        <button type="submit">Enroll</button>
    </form>
<?php endif; ?>

<h2>Lessons</h2>
<?php if (count($lessons) === 0): ?>
    <p>No lessons yet.</p>
<?php else: ?>
    <ol>
        <?php foreach ($lessons as $lesson): ?>
            <li><?= htmlspecialchars($lesson['title']) ?> (<?= htmlspecialchars($lesson['duration_minutes']) ?> min)</li>
        <?php endforeach; ?>
    </ol>
<?php endif; ?>

<?php require __DIR__ . '/includes/footer.php'; ?>