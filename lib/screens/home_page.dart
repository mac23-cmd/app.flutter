
// flutter run -d chrome

import 'package:app/theme/app_theme.dart';
import 'package:app/screens/pergunta_page.dart';
import 'package:flutter/material.dart';
// ignore: unused_import
import 'treino_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Education Card'),
      ),
      backgroundColor: AppColors.background,

      body: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: Container(
              width: 383,
              height: 870,
              decoration: BoxDecoration(
                color: AppColors.panel,
                borderRadius: BorderRadius.circular(100),
              ),
            ),
          ),

          // BLOCO ROXO
          Center(
            child: Transform.translate(
              offset: const Offset(0, -250),
              child: Container(
                width: 291,
                height: 174,
                decoration: BoxDecoration(
                  color: AppColors.welcomeCard,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(100),
                  ),
                  boxShadow: const [
                    BoxShadow(
                      blurRadius: 10,
                      offset: Offset(0, 5),
                      color: Colors.black26,
                    ),
                  ],
                ),

                child: Column(
                  children: [
                    const SizedBox(height: 10),

                    const Text(
                      '\n     Bem-vindo\n            ao\n  Education card',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Center(
            child: Transform.translate(
              offset: const Offset(0, 0),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image(
                    image: AssetImage('assets/download.jfif'),
                    width: 400,
                    height: 300,
                  ),
                ],
              ),
            ),
          ),

          // BOTÃO BRANCO
          Center(
            child: Transform.translate(
              offset: const Offset(0, 200),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context, 
                    MaterialPageRoute(
                      builder: (context) => const TreinoPage(),
                    ),
                  );
                },

                child: Container(
                  width: 246,
                  height: 83,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFFFF),
                    borderRadius: BorderRadius.circular(100),
                    boxShadow: const [
                      BoxShadow(
                        blurRadius: 10,
                        offset: Offset(0, 10),
                        color: Colors.black26,
                      ),
                    ],
                  ),

                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      const Text(
                        'Treino (:',
                        style: TextStyle(
                          fontSize: 36,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
             
          Center(
            child: Transform.translate(
              offset: const Offset(0, 300),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context, 
                    MaterialPageRoute(
                      builder: (context) => const PerguntaPage(),
                    ),
                  );
                },

                child: Container(
                  width: 246,
                  height: 83,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFFFF),
                    borderRadius: BorderRadius.circular(100),
                    boxShadow: const [
                      BoxShadow(
                        blurRadius: 10,
                        offset: Offset(0, 10),
                        color: Colors.black26,
                      ),
                    ],
                  ),

                  child: Column(
                    children: [
                      const SizedBox(height: 10),

                      const Text(
                        '+ Perguntas',
                        style: TextStyle(
                          fontSize: 36,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}