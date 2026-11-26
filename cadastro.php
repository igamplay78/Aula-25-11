<?php
header('Content-Type: application/json; charset=UTF-8');

$dados = json_decode(file_get_contents('php://input'), true);
$dia = $dados['dia'];
$atividade = $dados['atividade'];

$conexao = new mysqli('localhost', 'root', '', 'atividades');
if ($conexao->connect_error) {
  http_response_code(500);
  echo json_encode(['erro' => 'Falha na conexão']);
  exit;
}

$stmt = $conexao->prepare('INSERT INTO atividades (dia, atividade) VALUES (?, ?)');
$stmt->bind_param('ss', $dia, $atividade);

if ($stmt->execute()) {
  http_response_code(201);
  echo json_encode(['dia' => $dia, 'atividade' => $atividade]);
} else {
  http_response_code(500);
  echo json_encode(['erro' => 'Falha ao salvar']);
}

$stmt->close();
$conexao->close();
