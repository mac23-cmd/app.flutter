import 'package:flutter/material.dart';
import 'package:app/screens/save_page.dart';
import 'package:app/screens/home_page.dart';

class Pergunta1Page extends StatelessWidget{
  const Pergunta1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perguntas'),
      ),
      backgroundColor: const Color(0xFFB7DCFE),
      body: Stack(
        children: [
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

          Center(
            child: Transform.translate(
              offset: Offset(0, -250),
              child: const Text(
                'Education Card',
                style: TextStyle(
                  fontSize: 36,
                  color: Colors.black,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),

          Center(
            child: Transform.translate(
              offset: const Offset(0, -50),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image(
                    image: AssetImage('assets/cerebro.png'),
                    width: 400,
                    height: 300,
                  ),
                ],
              ),
            ),
          ),

          Center(
            child: Transform.translate(
              offset: Offset(0, 200),
              child: GestureDetector(
                onTap: () {
                  showDialog(
                    context: context, 
                    builder: (context) {
                      return AlertDialog(
                        title: const Text('Salvar Frase?'),
                        content: const Text(
                          'Deseja realmente salvar esta frase?',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text('Cancelar'),
                          ),

                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);

                              Navigator.pop(context);

                              // Aqui ficará o código para salvar a frase.
                            },
                            child: const Text('Salvar'),
                          ),
                        ],
                      );
                    }
                  );
                },
                  child: Container(
                  width: 246,
                  height: 83,
                  decoration: BoxDecoration(
                    color: Color(0xFFFFFFFF),
                    borderRadius: BorderRadius.all(
                      Radius.circular(100),
                    ),
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 30),
                      const Text(
                        'Deseja salvar?',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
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