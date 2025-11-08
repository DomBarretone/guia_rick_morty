import 'package:flutter/material.dart';

import '../modelos/personagem.dart';

class ItemPersonagemLista extends StatelessWidget {
  final Personagem personagem;
  final VoidCallback aoTocar;

  const ItemPersonagemLista({
    super.key,
    required this.personagem,
    required this.aoTocar,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      child: ListTile(
        onTap: aoTocar,
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            personagem.urlImagem,
            width: 56,
            height: 56,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) =>
                const Icon(Icons.broken_image),
          ),
        ),
        title: Text(
          personagem.nome,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('${personagem.especie} • ${personagem.status}'),
      ),
    );
  }
}
