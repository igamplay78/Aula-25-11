<?php
include 'conexao.php';

$dia = $_POST['dia'];
$atividade = $_POST['atividade'];

$comandoSQL = "INSERT INTO atividades (dia, atividade) VALUES ('$dia', '$atividade')";
$resultado = $conexao->query($comandoSQL);

if ($resultado) {
    echo "Atividade salva com sucesso!";
} else {
    echo "Erro ao salvar atividade!";
}
?>
