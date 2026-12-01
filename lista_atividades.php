<?php
include 'conexao.php';

$mes = $_GET['mes'];

$atividades = $conexao->query("SELECT dia, atividade FROM atividades WHERE DATE_FORMAT(dia, '%Y-%m') = '$mes' ORDER BY dia");

$lista = [];
while ($a = $atividades->fetch(PDO::FETCH_ASSOC)) {
    $lista[] = $a;
}

echo json_encode($lista);
?>
