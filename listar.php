<?php
header('Content-Type: application/json; charset=UTF-8');

$mes = $_GET['mes'];

$conexao = new mysqli('localhost', 'root', '', 'atividades');
if ($conexao->connect_error) {
  http_response_code(500);
  echo json_encode(['erro' => 'Falha na conexão']);
  exit;
}

$stmt = $conexao->prepare("SELECT dia, atividade FROM atividades WHERE DATE_FORMAT(dia, '%Y-%m') = ? ORDER BY dia");
$stmt->bind_param('s', $mes);
$stmt->execute();

$resultado = $stmt->get_result();
$lista = [];
while ($linha = $resultado->fetch_assoc()) {
  $lista[] = $linha;
}

echo json_encode($lista);

$stmt->close();
$conexao->close();
