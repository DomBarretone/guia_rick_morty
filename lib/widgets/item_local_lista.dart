import 'package:flutter/material.dart';

import '../modelos/local_rick_morty.dart';

class ItemLocalLista extends StatelessWidget {
  final LocalRickMorty local;
  final VoidCallback aoTocar;

  const ItemLocalLista({
    super.key,
    required this.local,
    required this.aoTocar,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      child: ListTile(
        onTap: aoTocar,
        title: Text(
          local.nome,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(local.tipo),
      ),
    );
  }
}
