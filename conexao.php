<?php
$host = 'localhost'; // O XAMPP entende que o banco está na mesma máquina
$db   = 'locais_atendimento'; // O nome EXATO que você deu no MySQL Workbench
$user = 'root'; // Usuário padrão do XAMPP
$pass = 'Fobos@Deimos07'; // A senha que você configurou no seu MySQL

try {
    // A string de conexão PDO
    $pdo = new PDO("mysql:host=$host;dbname=$db;charset=utf8", $user, $pass);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    // echo "Conectado com sucesso!"; // Use para testar e depois apague
} catch (PDOException $e) {
    die("Erro na conexão: " . $e->getMessage());
}
?>