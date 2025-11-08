import 'dart:convert';
import 'package:http/http.dart' as http;

import '../modelos/personagem.dart';
import '../modelos/local_rick_morty.dart';

class ApiRickMorty {
  static const String _baseUrl = 'https://rickandmortyapi.com/api';

  Future<Map<String, dynamic>> buscarPersonagens(int pagina) async {
    final uri = Uri.parse('$_baseUrl/character?page=$pagina');

    final resposta = await http.get(uri);
    if (resposta.statusCode == 200) {
      final dados = jsonDecode(resposta.body) as Map<String, dynamic>;
      final List<dynamic> resultados = dados['results'] ?? [];

      final personagens = resultados
          .map((item) => Personagem.aPartirDoJson(item))
          .toList();

      final info = dados['info'] as Map<String, dynamic>? ?? {};
      final bool temProximaPagina = info['next'] != null;

      return {
        'personagens': personagens,
        'temProximaPagina': temProximaPagina,
      };
    } else {
      throw Exception(
          'Erro ao buscar personagens. Código: ${resposta.statusCode}');
    }
  }

  Future<Personagem> buscarPersonagemPorId(int id) async {
    final uri = Uri.parse('$_baseUrl/character/$id');
    final resposta = await http.get(uri);

    if (resposta.statusCode == 200) {
      final dados = jsonDecode(resposta.body) as Map<String, dynamic>;
      return Personagem.aPartirDoJson(dados);
    } else {
      throw Exception(
          'Erro ao buscar personagem. Código: ${resposta.statusCode}');
    }
  }

  Future<List<Personagem>> buscarPersonagensPorIds(List<int> ids) async {
    if (ids.isEmpty) return [];

    final idsStr = ids.join(',');
    final uri = Uri.parse('$_baseUrl/character/$idsStr');
    final resposta = await http.get(uri);

    if (resposta.statusCode == 200) {
      final dados = jsonDecode(resposta.body);

      if (dados is List) {
        return dados
            .map((item) => Personagem.aPartirDoJson(item))
            .toList();
      } else if (dados is Map<String, dynamic>) {
        return [Personagem.aPartirDoJson(dados)];
      } else {
        return [];
      }
    } else {
      throw Exception(
          'Erro ao buscar personagens favoritos. Código: ${resposta.statusCode}');
    }
  }

  Future<Map<String, dynamic>> buscarLocais(int pagina) async {
    final uri = Uri.parse('$_baseUrl/location?page=$pagina');

    final resposta = await http.get(uri);
    if (resposta.statusCode == 200) {
      final dados = jsonDecode(resposta.body) as Map<String, dynamic>;
      final List<dynamic> resultados = dados['results'] ?? [];

      final locais = resultados
          .map((item) => LocalRickMorty.aPartirDoJson(item))
          .toList();

      final info = dados['info'] as Map<String, dynamic>? ?? {};
      final bool temProximaPagina = info['next'] != null;

      return {
        'locais': locais,
        'temProximaPagina': temProximaPagina,
      };
    } else {
      throw Exception(
          'Erro ao buscar locais. Código: ${resposta.statusCode}');
    }
  }

  Future<List<Personagem>> buscarResidentesPorUrls(
      List<String> urls) async {
    if (urls.isEmpty) return [];

    final respostas = await Future.wait(urls.map((url) => http.get(Uri.parse(url))));
    final personagens = <Personagem>[];

    for (final resposta in respostas) {
      if (resposta.statusCode == 200) {
        final dados = jsonDecode(resposta.body) as Map<String, dynamic>;
        personagens.add(Personagem.aPartirDoJson(dados));
      }
    }

    return personagens;
  }
}
