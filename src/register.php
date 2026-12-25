<?php
session_start();
require_once __DIR__ . '/config/database.php';

$errors = [];
$name = '';
$email = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $name     = trim($_POST['name'] ?? '');
    $email    = trim($_POST['email'] ?? '');
    $password = $_POST['password'] ?? '';

    if ($name === '') {
        $errors[] = 'The name is required.';
    }
    if ($email === '') {
        $errors[] = 'The email is required.';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'The email is not valid.';
    }
    if ($password === '') {
        $errors[] = 'The password is required.';
    } elseif (strlen($password) < 8) {
        $errors[] = 'The password must have at least 8 characters.';
    }

    if (empty($errors)) {
        $stmt = $pdo->prepare('SELECT id FROM users WHERE email = :email');
        $stmt->execute(['email' => $email]);
        if ($stmt->fetch()) {
            $errors[] = 'This email is already used.';
        }
    }

    if (empty($errors)) {
        $hash = password_hash($password, PASSWORD_DEFAULT);

        $stmt = $pdo->prepare('INSERT INTO users (name, email, password_hash) VALUES (:name, :email, :password_hash)');
        $stmt->execute(['name' => $name, 'email' => $email, 'password_hash' => $hash]);

        $_SESSION['message'] = 'Your account has been created. You can log in.';
        header('Location: /login.php');
        exit;
    }
}

require __DIR__ . '/includes/header.php';
?>

<h1>Create an account</h1>

<?php foreach ($errors as $error): ?>
    <p class="error"><?= htmlspecialchars($error) ?></p>
<?php endforeach; ?>

<form method="post" novalidate>
    <p>Name<br><input type="text" name="name" value="<?= htmlspecialchars($name) ?>"></p>
    <p>Email<br><input type="email" name="email" value="<?= htmlspecialchars($email) ?>"></p>
    <p>Password<br><input type="password" name="password"></p>
    <button type="submit">Create my account</button>
</form>

<?php require __DIR__ . '/includes/footer.php'; ?>