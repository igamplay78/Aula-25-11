<?php
$dia = $_POST['dia'];
$atividade = $_POST['atividade'];

try {
    include 'conexao.php';
    $comandoSQL = $conexao->prepare("INSERT INTO atividades (dia, atividade) VALUES (?, ?)");
    $comandoSQL->execute([$dia, $atividade]);
    echo "Atividade salva com sucesso!";
} catch (PDOException $e) {
    http_response_code(500);
    echo "Erro ao salvar atividade!";
}
?>
