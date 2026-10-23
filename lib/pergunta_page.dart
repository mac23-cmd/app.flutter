
import 'package:flutter/material.dart';

class PerguntaPage extends StatelessWidget {
  const PerguntaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perguntas'),
      ),
      backgroundColor: const Color(0xFFB7DCFE),
      body: Stack(
        children: [
          // PAINEL CENTRAL
          Align(
            alignment: Alignment.center,
            child: Container(
              width: 383,
              height: 870,
              decoration: BoxDecoration(
                color: const Color(0xFFB7FBFE),
                borderRadius: BorderRadius.circular(100),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 10,
                    offset: Offset(0, 5),
                    color: Colors.black26,
                  ),
                ],
              ),
            ),
          ),

          // TÍTULO DA TELA
          const Center(
            child: Text(
              'Perguntas',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}