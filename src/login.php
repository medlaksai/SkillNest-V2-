<?php
session_start();
require_once __DIR__ . '/config/database.php';

$error = '';
$email = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $email    = trim($_POST['email'] ?? '');
    $password = $_POST['password'] ?? '';

    if ($email === '' || $password === '') {
        $error = 'Please enter your email and your password.';
    } else {
        $stmt = $pdo->prepare('SELECT id, name, password_hash, role FROM users WHERE email = :email');
        $stmt->execute(['email' => $email]);
        $user = $stmt->fetch();

        if ($user && password_verify($password, $user['password_hash'])) {
            session_regenerate_id(true); 

            $_SESSION['user_id']   = $user['id'];
            $_SESSION['user_name'] = $user['name'];
            $_SESSION['user_role'] = $user['role'];
            $_SESSION['use'] = ['id' => $user['id']];
            if ($user['role'] === 'admin') {
                header('Location: /admin/courses.php');
            } else {
                header('Location: /my_courses.php');
            }
            exit;
        }

        $error = 'Incorrect email or password.';
    }
}

require __DIR__ . '/includes/header.php';
?>

<h1>Log in</h1>

<?php if ($error !== ''): ?>
    <p class="error"><?= htmlspecialchars($error) ?></p>
<?php endif; ?>

<form method="post" novalidate>
    <p>Email<br><input type="email" name="email" value="<?= htmlspecialchars($email) ?>"></p>
    <p>Password<br><input type="password" name="password"></p>
    <button type="submit">Log in</button>
</form>

<?php require __DIR__ . '/includes/footer.php'; ?>