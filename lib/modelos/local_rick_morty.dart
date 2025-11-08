class LocalRickMorty {
  final int id;
  final String nome;
  final String tipo;
  final List<String> urlsResidentes;

  LocalRickMorty({
    required this.id,
    required this.nome,
    required this.tipo,
    required this.urlsResidentes,
  });

  factory LocalRickMorty.aPartirDoJson(Map<String, dynamic> json) {
    final residentes = (json['residents'] as List<dynamic>? ?? [])
        .map((e) => e.toString())
        .toList();

    return LocalRickMorty(
      id: json['id'] as int,
      nome: json['name']?.toString() ?? 'Sem nome',
      tipo: json['type']?.toString() ?? 'Desconhecido',
      urlsResidentes: residentes,
    );
  }
}
