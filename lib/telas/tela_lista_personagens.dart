import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controle/personagens_controle.dart';
import '../controle/favoritos_controle.dart';
import '../modelos/personagem.dart';
import '../widgets/item_personagem_lista.dart';
import 'tela_detalhes_personagem.dart';

class TelaListaPersonagens extends StatefulWidget {
  const TelaListaPersonagens({super.key});

  @override
  State<TelaListaPersonagens> createState() =>
      _TelaListaPersonagensEstado();
}

class _TelaListaPersonagensEstado extends State<TelaListaPersonagens> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    // Carrega a primeira página quando a tela abre
    Future.microtask(() {
      final controle = context.read<PersonagensControle>();
      if (controle.personagens.isEmpty) {
        controle.carregarPrimeiraPagina();
      }
    });

    // Listener para o infinite scroll
    _scrollController.addListener(() {
      final controle = context.read<PersonagensControle>();

      // posição atual do scroll
      final posicao = _scrollController.position.pixels;
      // posição máxima do scroll
      final maximo = _scrollController.position.maxScrollExtent;

      // Quando chegar perto do final (por ex.: 200px do fim), carrega mais
      if (posicao >= maximo - 200) {
        if (!controle.carregando && controle.temMais) {
          controle.carregarMais();
        }
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controle = context.watch<PersonagensControle>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Personagens'),
      ),
      body: Column(
        children: [
          if (controle.erro != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                controle.erro!,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              itemCount: controle.personagens.length +
                  (controle.carregando || controle.temMais ? 1 : 0),
              itemBuilder: (context, index) {
                // Quando chegar no último índice, mostra o loader (rodinha)
                final ehUltimoItem =
                    index == controle.personagens.length;

                if (ehUltimoItem) {
                  // Se ainda tem mais para carregar, mostra indicador
                  if (controle.carregando || controle.temMais) {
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

                final Personagem personagem =
                    controle.personagens[index];

                return ItemPersonagemLista(
                  personagem: personagem,
                  aoTocar: () {
                    final favoritosControle =
                        context.read<FavoritosControle>();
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
            ),
          ),
        ],
      ),
    );
  }
}
