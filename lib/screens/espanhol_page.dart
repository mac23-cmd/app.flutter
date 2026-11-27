
import 'package:flutter/material.dart';
import 'package:app/screens/jogo_page.dart';

class EspanholPage extends StatelessWidget {
  const EspanholPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const JogoPage(
      idioma: 'espanhol',
      titulo: 'Espanhol',
    );
  }
}