<?php
require_once 'conexao.php';

$lat  = $_GET['lat'] ?? 0;
$lon  = $_GET['lon'] ?? 0;
$tipo = $_GET['soro'] ?? 'Geral';

// 1. Parâmetros base da fórmula de distância (sempre os primeiros 3 '?' da query)
$params = [$lat, $lon, $lat];

// 2. Lógica de filtro
if ($tipo === 'Geral') {
    $filtro = "1=1"; 
} else {
    $filtro = "(categoria_animal = ? OR atendimento_disponivel LIKE ?)";
    // Adicionamos os parâmetros do filtro ao final do array
    $params[] = $tipo;
    $params[] = "%$tipo%";
}

$sql = "SELECT *, 
       (6371 * acos(cos(radians(?)) * cos(radians(latitude)) * cos(radians(longitude) - radians(?)) + sin(radians(?)) * sin(radians(latitude)))) AS distancia 
        FROM tbl_atendimento 
        WHERE $filtro 
        ORDER BY distancia ASC LIMIT 5";

$stmt = $pdo->prepare($sql);
$stmt->execute($params); // Agora os 5 parâmetros estão na ordem correta (lat, lon, lat, tipo, tipo)
$hospitais = $stmt->fetchAll(PDO::FETCH_ASSOC);

header('Content-Type: application/json');
echo json_encode($hospitais);