<?php
session_start();
require_once __DIR__ . '/../config/database.php';

if (!isset($_SESSION['user_role']) || $_SESSION['user_role'] !== 'admin') {
    $_SESSION['message'] = 'This page is for administrators only.';
    header('Location: /login.php');
    exit;
}

$categories = $pdo->query('SELECT id, name FROM categories ORDER BY name')->fetchAll();

$errors = [];
$title = $description = $trainer = $duration = '';
$level = 'beginner';
$language = 'fr';
$price = '0';
$categoryId = '';
$status = 'draft';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $title       = trim($_POST['title'] ?? '');
    $description = trim($_POST['short_description'] ?? '');
    $trainer     = trim($_POST['trainer'] ?? '');
    $level       = $_POST['level'] ?? '';
    $language    = $_POST['language'] ?? '';
    $duration    = $_POST['duration'] ?? '';
    $price       = $_POST['price'] ?? '';
    $categoryId  = $_POST['categories_id'] ?? '';
    $status      = $_POST['status'] ?? '';

    if ($title === '' || $description === '' || $trainer === '') {
        $errors[] = 'Title, description and trainer are required.';
    }
    if (!in_array($level, ['beginner', 'intermediate', 'advanced'])) {
        $errors[] = 'Choose a valid level.';
    }
    if (!in_array($language, ['fr', 'ar', 'en'])) {
        $errors[] = 'Choose a valid language.';
    }
    if (!in_array($status, ['draft', 'published'])) {
        $errors[] = 'Choose a valid status.';
    }
    if (filter_var($duration, FILTER_VALIDATE_INT) === false || $duration <= 0) {
        $errors[] = 'The duration must be a whole number greater than 0.';
    }
    if (filter_var($price, FILTER_VALIDATE_FLOAT) === false || $price < 0) {
        $errors[] = 'The price must be a number, 0 or more.';
    }
    if (filter_var($categoryId, FILTER_VALIDATE_INT) === false) {
        $errors[] = 'Choose a category.';
    }

    if (empty($errors)) {
        $publishedAt = $status === 'published' ? date('Y-m-d') : null;

        $stmt = $pdo->prepare(
            'INSERT INTO courses (title, short_description, trainer, level, language, duration, price, status, published_at, categories_id)
             VALUES (:title, :description, :trainer, :level, :language, :duration, :price, :status, :published_at, :categories_id)'
        );
        $stmt->execute([
            'title'         => $title,
            'description'   => $description,
            'trainer'       => $trainer,
            'level'         => $level,
            'language'      => $language,
            'duration'      => $duration,
            'price'         => $price,
            'status'        => $status,
            'published_at'  => $publishedAt,
            'categories_id' => $categoryId,
        ]);

        $_SESSION['message'] = 'The course has been added.';
        header('Location: /admin/add_course.php');
        exit;
    }
}

require __DIR__ . '/../includes/header.php';
?>

<h1>Add a course</h1>

<?php foreach ($errors as $error): ?>
    <p class="error"><?= htmlspecialchars($error) ?></p>
<?php endforeach; ?>

<form method="post" novalidate>
    <p>Title<br><input type="text" name="title" value="<?= htmlspecialchars($title) ?>"></p>
    <p>Short description<br><input type="text" name="short_description" value="<?= htmlspecialchars($description) ?>"></p>
    <p>Trainer<br><input type="text" name="trainer" value="<?= htmlspecialchars($trainer) ?>"></p>

    <p>Category<br>
        <select name="categories_id">
            <?php foreach ($categories as $category): ?>
                <option value="<?= $category['id'] ?>" <?= $categoryId == $category['id'] ? 'selected' : '' ?>>
                    <?= htmlspecialc0hars($category['name']) ?>
                </option>
            <?php endforeach; ?>
        </select>
    </p>

    <p>Level<br>
        <select name="level">
            <option value="beginner" <?= $level === 'beginner' ? 'selected' : '' ?>>Beginner</option>
            <option value="intermediate" <?= $level === 'intermediate' ? 'selected' : '' ?>>Intermediate</option>
            <option value="advanced" <?= $level === 'advanced' ? 'selected' : '' ?>>Advanced</option>
        </select>
    </p>

    <p>Language<br>
        <select name="language">
            <option value="fr" <?= $language === 'fr' ? 'selected' : '' ?>>French</option>
            <option value="ar" <?= $language === 'ar' ? 'selected' : '' ?>>Arabic</option>
            <option value="en" <?= $language === 'en' ? 'selected' : '' ?>>English</option>
        </select>
    </p>

    <p>Duration (hours)<br><input type="number" name="duration" value="<?= htmlspecialchars($duration) ?>"></p>
    <p>Price (DH)<br><input type="number" step="0.01" name="price" value="<?= htmlspecialchars($price) ?>"></p>

    <p>Status<br>
        <select name="status">
            <option value="draft" <?= $status === 'draft' ? 'selected' : '' ?>>Draft</option>
            <option value="published" <?= $status === 'published' ? 'selected' : '' ?>>Published</option>
        </select>
    </p>

    <button type="submit">Add the course</button>
</form>

<?php require __DIR__ . '/../includes/footer.php'; ?>