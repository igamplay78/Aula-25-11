class Atividade {
  final String dia;
  final String atividade;

  const Atividade({required this.dia, required this.atividade});

  factory Atividade.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
        'dia': String dia,
        'atividade': String atividade,
      } =>
        Atividade(dia: dia, atividade: atividade),
      _ => throw const FormatException('Falha no carregamento...'),
    };
  }
}
