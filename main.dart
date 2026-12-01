import 'package:flutter/material.dart';
import 'atividade.dart';
import 'atividade_controle.dart';

void main() {
  runApp(const Janela());
}

class Janela extends StatelessWidget {
  const Janela({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Principal()),
    );
  }
}

class Principal extends StatefulWidget {
  const Principal({super.key});

  @override
  State<Principal> createState() => _PrincipalState();
}

class _PrincipalState extends State<Principal> {
  final controlaDia = TextEditingController();
  final controlaAtividade = TextEditingController();
  final meses = <String>[];
  late String mesSelecionado;
  Future<List<Atividade>>? atividadesFuturo;
  String mensagem = '';

  @override
  void initState() {
    super.initState();
    final agora = DateTime.now();
    for (int i = 0; i < 12; i++) {
      final m = DateTime(agora.year, agora.month - i);
      final mes = '${m.year}-${m.month.toString().padLeft(2, '0')}';
      meses.add(mes);
    }
    mesSelecionado = meses.first;
    atividadesFuturo = buscaAtividades(mesSelecionado);
  }

  @override
  void dispose() {
    controlaDia.dispose();
    controlaAtividade.dispose();
    super.dispose();
  }

  void recarrega() {
    setState(() {
      atividadesFuturo = buscaAtividades(mesSelecionado);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: controlaDia,
                decoration: const InputDecoration(hintText: 'Dia (DD/MM/AAAA)'),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: controlaAtividade,
                decoration: const InputDecoration(hintText: 'Atividade'),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                final dia = converteDia(controlaDia.text);
                if (dia == null || controlaAtividade.text.isEmpty) {
                  setState(() {
                    mensagem = 'Digite o dia (DD/MM/AAAA) e a atividade.';
                  });
                  return;
                }
                try {
                  await salvarAtividade(dia, controlaAtividade.text);
                  controlaDia.clear();
                  controlaAtividade.clear();
                  mensagem = 'Atividade salva!';
                } catch (e) {
                  mensagem = 'Erro ao salvar atividade.';
                }
                recarrega();
              },
              child: const Text('Salvar'),
            ),
            Text(mensagem),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: DropdownButton<String>(
                value: mesSelecionado,
                items: [
                  for (var m in meses)
                    DropdownMenuItem(value: m, child: Text(m)),
                ],
                onChanged: (valor) {
                  setState(() {
                    mesSelecionado = valor!;
                    atividadesFuturo = buscaAtividades(mesSelecionado);
                  });
                },
              ),
            ),
            FutureBuilder<List<Atividade>>(
              future: atividadesFuturo,
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return Column(
                    children: [
                      for (var a in snapshot.data!)
                        Text('${a.dia} - ${a.atividade}'),
                    ],
                  );
                } else if (snapshot.hasError) {
                  return Text('${snapshot.error}');
                }
                return const Text('Carregando...');
              },
            ),
          ],
        ),
      ),
    );
  }
}
