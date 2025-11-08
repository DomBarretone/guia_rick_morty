import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controle/locais_controle.dart';
import '../widgets/item_local_lista.dart';
import 'tela_residentes_local.dart';

class TelaListaLocais extends StatefulWidget {
  const TelaListaLocais({super.key});

  @override
  State<TelaListaLocais> createState() => _TelaListaLocaisEstado();
}

class _TelaListaLocaisEstado extends State<TelaListaLocais> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    // Carrega a primeira página ao abrir a tela
    Future.microtask(() {
      final controle = context.read<LocaisControle>();
      if (controle.locais.isEmpty) {
        controle.carregarPrimeiraPagina();
      }
    });

    // Listener para o infinite scroll
    _scrollController.addListener(() {
      final controle = context.read<LocaisControle>();

      final posicao = _scrollController.position.pixels;
      final maximo = _scrollController.position.maxScrollExtent;

      // Quando chega perto do fim, tenta carregar mais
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
    final controle = context.watch<LocaisControle>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Locais'),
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
              itemCount: controle.locais.length +
                  (controle.carregando || controle.temMais ? 1 : 0),
              itemBuilder: (context, index) {
                final ehUltimoItem = index == controle.locais.length;

                if (ehUltimoItem) {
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

                final local = controle.locais[index];

                return ItemLocalLista(
                  local: local,
                  aoTocar: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TelaResidentesLocal(local: local),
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
