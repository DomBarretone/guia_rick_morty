import 'package:flutter/material.dart';

import '../modelos/local_rick_morty.dart';
import '../servicos/api_rick_morty.dart';

class LocaisControle extends ChangeNotifier {
  final ApiRickMorty _api;

  LocaisControle(this._api);

  final List<LocalRickMorty> _locais = [];
  int _paginaAtual = 1;
  bool _carregando = false;
  bool _temMais = true;
  String? _erro;

  List<LocalRickMorty> get locais => List.unmodifiable(_locais);
  bool get carregando => _carregando;
  bool get temMais => _temMais;
  String? get erro => _erro;

  Future<void> carregarPrimeiraPagina() async {
    if (_carregando) return;
    _locais.clear();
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
      final resultado = await _api.buscarLocais(_paginaAtual);
      final novos = resultado['locais'] as List<LocalRickMorty>;
      final bool temProxima = resultado['temProximaPagina'] as bool;

      _locais.addAll(novos);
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
