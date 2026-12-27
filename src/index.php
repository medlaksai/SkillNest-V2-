<?php
session_start();
require_once __DIR__ . '/config/database.php';

$categories = $pdo->query('SELECT id, name FROM categories ORDER BY name')->fetchAll();
$categoryId = isset($_GET['category']) ? filter_var($_GET['category'], FILTER_VALIDATE_INT) : false;
if ($categoryId) {
    $stmt = $pdo->prepare(
        'SELECT c.id, c.title, c.short_description, c.trainer, c.level, c.price, cat.name AS category
         FROM courses c
         INNER JOIN categories cat ON cat.id = c.categories_id
         WHERE c.status = :status AND c.categories_id = :category_id
         ORDER BY c.published_at DESC'
    );
    $stmt->execute(['status' => 'published', 'category_id' => $categoryId]);
} else {
    $stmt = $pdo->prepare(
        'SELECT c.id, c.title, c.short_description, c.trainer, c.level, c.price, cat.name AS category
         FROM courses c
         INNER JOIN categories cat ON cat.id = c.categories_id
         WHERE c.status = :status
         ORDER BY c.published_at DESC'
    );
    $stmt->execute(['status' => 'published']);
}
$courses = $stmt->fetchAll();

require __DIR__ . '/includes/header.php';
?>

<h1>Course catalogue</h1>

<form method="get">
    <select name="category">
        <option value="">All categories</option>
        <?php foreach ($categories as $category): ?>
            <option value="<?= $category['id'] ?>" <?= $categoryId == $category['id'] ? 'selected' : '' ?>>
                <?= htmlspecialchars($category['name']) ?>
            </option>
        <?php endforeach; ?>
    </select>
    <button type="submit">Filter</button>
</form>

<p><?= count($courses) ?> course(s)</p>

<?php foreach ($courses as $course): ?>
    <div class="card">
        <h3><a href="/course.php?id=<?= $course['id'] ?>"><?= htmlspecialchars($course['title']) ?></a></h3>
        <p><?= htmlspecialchars($course['short_description']) ?></p>
        <p>
            <?= htmlspecialchars($course['category']) ?> ·
            <?= htmlspecialchars($course['trainer']) ?> ·
            <?= htmlspecialchars($course['level']) ?> ·
            <?= $course['price'] == 0 ? 'Free' : htmlspecialchars($course['price']) . ' DH' ?>
        </p>
    </div>
<?php endforeach; ?>

<?php require __DIR__ . '/includes/footer.php'; ?>
