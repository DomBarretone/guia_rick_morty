import 'package:flutter/material.dart';

import '../modelos/local_rick_morty.dart';
import '../modelos/personagem.dart';
import '../servicos/api_rick_morty.dart';
import '../widgets/item_personagem_lista.dart';
import '../controle/favoritos_controle.dart';
import 'tela_detalhes_personagem.dart';
import 'package:provider/provider.dart';

class TelaResidentesLocal extends StatelessWidget {
  final LocalRickMorty local;

  const TelaResidentesLocal({super.key, required this.local});

  @override
  Widget build(BuildContext context) {
    final api = ApiRickMorty();
    final favoritosControle = context.read<FavoritosControle>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Residentes de ${local.nome}'),
      ),
      body: FutureBuilder<List<Personagem>>(
        future: api.buscarResidentesPorUrls(local.urlsResidentes),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Erro ao carregar residentes: ${snapshot.error}',
                textAlign: TextAlign.center,
              ),
            );
          }

          final lista = snapshot.data ?? [];
          if (lista.isEmpty) {
            return const Center(
              child: Text('Nenhum residente encontrado.'),
            );
          }

          return ListView.builder(
            itemCount: lista.length,
            itemBuilder: (context, index) {
              final personagem = lista[index];
              return ItemPersonagemLista(
                personagem: personagem,
                aoTocar: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TelaDetalhesPersonagem(
                        personagem: personagem,
                        favoritosControle: favoritosControle,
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
