<?php

if (session_status() === PHP_SESSION_NONE) {
    session_start([
        'cookie_httponly' => true,  
        'cookie_samesite' => 'Lax', 
    ]);
}

function e(?string $value): string
{
    return htmlspecialchars($value ?? '', ENT_QUOTES, 'UTF-8');
}

function current_user(): ?array
{
    return $_SESSION['user'] ?? null;
}

function redirect(string $url): void
{
    header('Location: ' . $url);
    exit;
}

function flash(string $type, string $message): void
{
    $_SESSION['flash'] = ['type' => $type, 'message' => $message];
}

function take_flash(): ?array
{
    $flash = $_SESSION['flash'] ?? null;
    unset($_SESSION['flash']);
    return $flash;
}

function require_login(): array
{
    $user = current_user();
    if ($user === null) {
        flash('error', 'Please log in first.');
        redirect('/login.php');
    }
    return $user;
}

function require_admin(): array
{
    $user = current_user();
    if ($user === null || $user['role'] !== 'admin') {
        flash('error', 'This page is reserved for administrators. Please log in with an admin account.');
        redirect('/login.php');
    }
    return $user;
}

function csrf_token(): string
{
    if (empty($_SESSION['csrf_token'])) {
        $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
    }
    return $_SESSION['csrf_token'];
}

function csrf_field(): string
{
    return '<input type="hidden" name="csrf_token" value="' . e(csrf_token()) . '">';
}

function csrf_is_valid(): bool
{
    return is_string($_POST['csrf_token'] ?? null)
        && hash_equals(csrf_token(), $_POST['csrf_token']);
}
