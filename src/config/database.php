<?php 

    $host = 'host.docker.internal';
    $port = '3306';
    $database = 'skillnest';
    $user = 'root';
    $password = 'root';

    try {
        $pdo = new PDO(
            "mysql:host=$host;port=$port;database=$database;charset=utf8mb4",
            $user,
            $password,
        );
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    }catch (PDOException $e) {
        error_log('connection failed' . $e->getMessage());
    }

?>