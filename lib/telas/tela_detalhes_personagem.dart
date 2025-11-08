import 'package:flutter/material.dart';

import '../modelos/personagem.dart';
import '../controle/favoritos_controle.dart';

class TelaDetalhesPersonagem extends StatelessWidget {
  final Personagem personagem;
  final FavoritosControle favoritosControle;

  const TelaDetalhesPersonagem({
    super.key,
    required this.personagem,
    required this.favoritosControle,
  });

  @override
  Widget build(BuildContext context) {
    final ehFav = favoritosControle.ehFavorito(personagem.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(personagem.nome),
        actions: [
          IconButton(
            onPressed: () async {
              await favoritosControle.alternarFavorito(personagem);
            },
            icon: Icon(
              ehFav ? Icons.favorite : Icons.favorite_border,
              color: Colors.pink,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                personagem.urlImagem,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.broken_image, size: 100),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _linhaInfo('Status', personagem.status),
          _linhaInfo('Espécie', personagem.especie),
          _linhaInfo('Gênero', personagem.genero),
          _linhaInfo('Origem', personagem.origemNome),
          _linhaInfo('Localização atual', personagem.localizacaoNome),
        ],
      ),
    );
  }

  Widget _linhaInfo(String titulo, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$titulo: ',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(child: Text(valor)),
        ],
      ),
    );
  }
}
