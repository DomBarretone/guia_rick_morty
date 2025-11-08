import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controle/favoritos_controle.dart';
import 'tela_detalhes_personagem.dart';

class TelaListaFavoritos extends StatefulWidget {
  const TelaListaFavoritos({super.key});

  @override
  State<TelaListaFavoritos> createState() => _TelaListaFavoritosEstado();
}

class _TelaListaFavoritosEstado extends State<TelaListaFavoritos> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controle = context.watch<FavoritosControle>();

    final lista = controle.personagensFavoritos;
    final mostrandoLoader = controle.carregando;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favoritos'),
      ),
      body: Builder(
        builder: (context) {
          if (!mostrandoLoader && lista.isEmpty) {
            return const Center(
              child: Text('Nenhum personagem favorito ainda.'),
            );
          }

          return ListView.builder(
            controller: _scrollController,
            itemCount: lista.length + (mostrandoLoader ? 1 : 0),
            itemBuilder: (context, index) {
              final ehUltimoItem = index == lista.length;

              if (ehUltimoItem) {
                if (mostrandoLoader) {
                  return const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                } else {
                  return const SizedBox.shrink();
                }
              }

              final personagem = lista[index];

              return ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(personagem.urlImagem),
                ),
                title: Text(personagem.nome),
                subtitle:
                    Text('${personagem.especie} • ${personagem.status}'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TelaDetalhesPersonagem(
                        personagem: personagem,
                        favoritosControle: controle,
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
