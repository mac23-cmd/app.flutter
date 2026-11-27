
import 'package:flutter/material.dart';
import 'package:app/screens/jogo_page.dart';

class InglesPage extends StatelessWidget {
  const InglesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const JogoPage(
      idioma: 'ingles',
      titulo: 'Inglês',
    );
  }
}