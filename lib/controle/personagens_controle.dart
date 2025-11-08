import 'package:flutter/material.dart';

import '../modelos/personagem.dart';
import '../servicos/api_rick_morty.dart';

class PersonagensControle extends ChangeNotifier {
  final ApiRickMorty _api;

  PersonagensControle(this._api);

  final List<Personagem> _personagens = [];
  int _paginaAtual = 1;
  bool _carregando = false;
  bool _temMais = true;
  String? _erro;

  List<Personagem> get personagens => List.unmodifiable(_personagens);
  bool get carregando => _carregando;
  bool get temMais => _temMais;
  String? get erro => _erro;

  Future<void> carregarPrimeiraPagina() async {
    if (_carregando) return;
    _personagens.clear();
    _paginaAtual = 1;
    _temMais = true;
    _erro = null;
    notifyListeners();
    await carregarMais();
  }

  Future<void> carregarMais() async {
    if (_carregando || !_temMais) return;

    _carregando = true;
    _erro = null;
    notifyListeners();

    try {
      final resultado = await _api.buscarPersonagens(_paginaAtual);
      final novos = resultado['personagens'] as List<Personagem>;
      final bool temProxima = resultado['temProximaPagina'] as bool;

      _personagens.addAll(novos);
      _temMais = temProxima;
      _paginaAtual++;
    } catch (e) {
      _erro = e.toString();
    } finally {
      _carregando = false;
      notifyListeners();
    }
  }
}
