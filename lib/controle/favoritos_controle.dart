import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../modelos/personagem.dart';
import '../servicos/api_rick_morty.dart';

class FavoritosControle extends ChangeNotifier {
  static const String _chavePrefs = 'ids_favoritos_rick_morty';

  final ApiRickMorty _api;
  final List<int> _idsFavoritos = [];
  final List<Personagem> _personagensFavoritos = [];
  bool _carregando = false;
  String? _erro;

  FavoritosControle(this._api) {
    _carregarFavoritos();
  }

  List<Personagem> get personagensFavoritos =>
      List.unmodifiable(_personagensFavoritos);

  bool get carregando => _carregando;
  String? get erro => _erro;

  bool ehFavorito(int id) => _idsFavoritos.contains(id);

  Future<void> _carregarFavoritos() async {
    _carregando = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final ids = prefs.getStringList(_chavePrefs) ?? [];
      _idsFavoritos
        ..clear()
        ..addAll(ids.map(int.parse));

      if (_idsFavoritos.isNotEmpty) {
        final lista = await _api.buscarPersonagensPorIds(_idsFavoritos);
        _personagensFavoritos
          ..clear()
          ..addAll(lista);
      }
    } catch (e) {
      _erro = e.toString();
    } finally {
      _carregando = false;
      notifyListeners();
    }
  }

  Future<void> alternarFavorito(Personagem personagem) async {
    if (ehFavorito(personagem.id)) {
      _idsFavoritos.remove(personagem.id);
      _personagensFavoritos
          .removeWhere((p) => p.id == personagem.id);
    } else {
      _idsFavoritos.add(personagem.id);
      _personagensFavoritos.add(personagem);
    }

    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    final idsStr = _idsFavoritos.map((e) => e.toString()).toList();
    await prefs.setStringList(_chavePrefs, idsStr);
  }
}
