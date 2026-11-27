
import 'package:app/screens/pergunta1_page.dart';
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
          Center(
            child: Transform.translate(
              offset: Offset(0, -200),
              child: Container(
                width: 300,
                height: 240,
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.all(
                    Radius.circular(10),
                  ),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Cadastrar frase',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextField(
                      decoration: InputDecoration(
                        labelText: 'Frase em inglês',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextField(
                      decoration: InputDecoration(
                        labelText: 'Frase em espanhol',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextField(
                      decoration: InputDecoration(
                        labelText: 'Tradução em Português',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Center(
            child: Transform.translate(
              offset: Offset(0, 200),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context, 
                    MaterialPageRoute(
                      builder: (context) => const Pergunta1Page(),
                    ),
                  );
                },
                child: Container(
                  width: 200,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Color(0xFFFFFFFF),
                    borderRadius: BorderRadius.all(
                      Radius.circular(100),
                    ),
                  ),
                  child: Row(
                    children: [
                      const SizedBox(height: 30),

                      const Text(
                        '       Proximo',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 1),
                      const Icon(
                        Icons.arrow_forward,
                        size: 28,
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