class Personagem {
  final int id;
  final String nome;
  final String status;
  final String especie;
  final String genero;
  final String origemNome;
  final String localizacaoNome;
  final String urlImagem;

  Personagem({
    required this.id,
    required this.nome,
    required this.status,
    required this.especie,
    required this.genero,
    required this.origemNome,
    required this.localizacaoNome,
    required this.urlImagem,
  });

  factory Personagem.aPartirDoJson(Map<String, dynamic> json) {
    final origem = json['origin'] as Map<String, dynamic>? ?? {};
    final localizacao = json['location'] as Map<String, dynamic>? ?? {};

    return Personagem(
      id: json['id'] as int,
      nome: json['name']?.toString() ?? 'Sem nome',
      status: json['status']?.toString() ?? 'Desconhecido',
      especie: json['species']?.toString() ?? 'Desconhecida',
      genero: json['gender']?.toString() ?? 'Desconhecido',
      origemNome: origem['name']?.toString() ?? 'Desconhecida',
      localizacaoNome: localizacao['name']?.toString() ?? 'Desconhecida',
      urlImagem: json['image']?.toString() ??
          'https://via.placeholder.com/300x300.png?text=Sem+Imagem',
    );
  }
}
