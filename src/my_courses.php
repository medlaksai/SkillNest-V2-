<?php
require_once __DIR__ . '/includes/functions.php';
$user = require_login();

if ($user['role'] !== 'learner') {
    redirect('/admin/courses.php');
}

require_once __DIR__ . '/config/database.php';

$stmt = $pdo->prepare(
    'SELECT c.id, c.title, c.trainer, c.status, cat.name AS category, en.enrolled_at, en.progress
     FROM enrollments en
     INNER JOIN courses c ON c.id = en.course_id
     INNER JOIN categories cat ON cat.id = c.categories_id
     WHERE en.user_id = :user_id
     ORDER BY en.enrolled_at DESC, c.id DESC'
);
$stmt->execute(['user_id' => $user['id']]);
$courses = $stmt->fetchAll();

$pageTitle = 'My courses';
require __DIR__ . '/includes/header.php';
?>

<h1>My courses</h1>

<?php if (!$courses): ?>
    <div class="card">
        <p>You are not enrolled in any course yet.</p>
        <p><a class="button" href="/index.php">Browse the catalogue</a></p>
    </div>
<?php else: ?>
    <div class="grid">
        <?php foreach ($courses as $course): ?>
            <div class="card">
                <p class="tag"><?= e($course['category']) ?></p>
                <h2>
                    <?php if ($course['status'] === 'published'): ?>
                        <a href="/course.php?id=<?= (int) $course['id'] ?>"><?= e($course['title']) ?></a>
                    <?php else: ?>
                        <?= e($course['title']) ?>
                    <?php endif; ?>
                </h2>
                <p class="muted">
                    <?= e($course['trainer']) ?><br>
                    Enrolled on <?= date('d/m/Y', strtotime($course['enrolled_at'])) ?>
                </p>
                <?php if ($course['status'] !== 'published'): ?>
                    <p class="muted">This course is currently unavailable.</p>
                <?php endif; ?>
                <label>
                    <?= (int) $course['progress'] === 100 ? 'Completed' : (int) $course['progress'] . '% complete' ?>
                    <progress max="100" value="<?= (int) $course['progress'] ?>"></progress>
                </label>
            </div>
        <?php endforeach; ?>
    </div>
<?php endif; ?>

<?php require __DIR__ . '/includes/footer.php'; ?>