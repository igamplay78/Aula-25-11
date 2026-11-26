import 'dart:convert';
import 'package:http/http.dart' as http;
import 'atividade.dart';

const servidor = 'http://10.106.76.18:8080';

Future<void> salvarAtividade(String dia, String atividade) async {
  final resposta = await http.post(
    Uri.parse('$servidor/cadastro.php'),
    headers: {'Content-Type': 'application/json; charset=UTF-8'},
    body: jsonEncode({'dia': dia, 'atividade': atividade}),
  );
  if (resposta.statusCode != 200 && resposta.statusCode != 201) {
    throw Exception('Falha ao salvar atividade.');
  }
}

Future<List<Atividade>> buscaAtividades(String mes) async {
  final resposta = await http.get(
    Uri.parse('$servidor/listar.php?mes=$mes'),
    headers: {'Accept': 'application/json'},
  );
  if (resposta.statusCode == 200) {
    final lista = jsonDecode(resposta.body) as List;
    return lista
        .map((e) => Atividade.fromJson(e as Map<String, dynamic>))
        .toList();
  } else {
    throw Exception('Falha ao carregar atividades.');
  }
}
