import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'servicos/api_rick_morty.dart';
import 'controle/personagens_controle.dart';
import 'controle/locais_controle.dart';
import 'controle/favoritos_controle.dart';
import 'telas/tela_inicial.dart';
import 'telas/tela_lista_personagens.dart';
import 'telas/tela_lista_locais.dart';
import 'telas/tela_lista_favoritos.dart';

void main() {
  final api = ApiRickMorty();

  runApp(GuiaRickMortyApp(api: api));
}

class GuiaRickMortyApp extends StatelessWidget {
  final ApiRickMorty api;

  const GuiaRickMortyApp({super.key, required this.api});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => PersonagensControle(api),
        ),
        ChangeNotifierProvider(
          create: (_) => LocaisControle(api),
        ),
        ChangeNotifierProvider(
          create: (_) => FavoritosControle(api),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Guia Rick and Morty',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
          useMaterial3: true,
        ),
        initialRoute: '/',
        routes: {
          '/': (_) => const TelaInicial(),
          '/personagens': (_) => const TelaListaPersonagens(),
          '/locais': (_) => const TelaListaLocais(),
          '/favoritos': (_) => const TelaListaFavoritos(),
        },
      ),
    );
  }
}
