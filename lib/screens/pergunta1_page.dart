
import 'package:flutter/material.dart';

class Pergunta1Page extends StatelessWidget {
  final String ingles;
  final String espanhol;
  final String portugues;

  const Pergunta1Page({
    super.key,
    required this.ingles,
    required this.espanhol,
    required this.portugues,
  });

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

          // TÍTULO
          Center(
            child: Transform.translate(
              offset: const Offset(0, -250),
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

          // IMAGEM DO CÉREBRO
          Center(
            child: Transform.translate(
              offset: const Offset(0, -50),
              child: Image.asset(
                'assets/cerebro.png',
                width: 400,
                height: 300,
              ),
            ),
          ),

          // CONFERÊNCIA DAS FRASES
          Center(
            child: Transform.translate(
              offset: const Offset(0, 130),
              child: Container(
                width: 300,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Confira suas frases:',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text('Inglês: $ingles'),

                    const SizedBox(height: 8),

                    Text('Espanhol: $espanhol'),

                    const SizedBox(height: 8),

                    Text('Português: $portugues'),
                  ],
                ),
              ),
            ),
          ),

          // BOTÃO DE CONFIRMAÇÃO
          Center(
            child: Transform.translate(
              offset: const Offset(0, 350),
              child: GestureDetector(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (dialogContext) {
                      return AlertDialog(
                        title: const Text('Salvar frase?'),
                        content: const Text(
                          'Deseja realmente enviar estas frases '
                          'para cadastro?',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(dialogContext);
                            },
                            child: const Text('Cancelar'),
                          ),

                          TextButton(
                            onPressed: () {
                              Navigator.pop(dialogContext);

                              // O salvamento será implementado
                              // na próxima etapa.
                            },
                            child: const Text('Confirmar'),
                          ),
                        ],
                      );
                    },
                  );
                },

                child: Container(
                  width: 246,
                  height: 83,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: const Center(
                    child: Text(
                      'Deseja salvar?',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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