
import 'package:app/screens/pergunta1_page.dart';
import 'package:flutter/material.dart';

class PerguntaPage extends StatefulWidget {
  const PerguntaPage({super.key});

  @override
  State<PerguntaPage> createState() => _PerguntaPageState();
}

class _PerguntaPageState extends State<PerguntaPage> {

  // Controladores dos campos
  final inglesController = TextEditingController();
  final espanholController = TextEditingController();
  final portuguesController = TextEditingController();

  // Identifica e valida o formulário
  final formKey = GlobalKey<FormState>();

  // Libera os controladores
  @override
  void dispose() {
    inglesController.dispose();
    espanholController.dispose();
    portuguesController.dispose();

    super.dispose();
  }

  // Avança somente se todos os campos forem válidos
  void proximaPagina() {
    if (formKey.currentState!.validate()) {

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => Pergunta1Page(
            ingles: inglesController.text.trim(),
            espanhol: espanholController.text.trim(),
            portugues: portuguesController.text.trim(),
          ),
        ),
      );
    }
  }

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

          // FORMULÁRIO
          Center(
            child: Transform.translate(
              offset: const Offset(0, -120),
              child: Container(
                width: 300,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),

                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      const Text(
                        'Cadastrar frase',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // INGLÊS
                      TextFormField(
                        controller: inglesController,
                        maxLength: 150,
                        decoration: const InputDecoration(
                          labelText: 'Frase em inglês',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Digite a frase em inglês';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      // ESPANHOL
                      TextFormField(
                        controller: espanholController,
                        maxLength: 150,
                        decoration: const InputDecoration(
                          labelText: 'Frase em espanhol',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Digite a frase em espanhol';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      // PORTUGUÊS
                      TextFormField(
                        controller: portuguesController,
                        maxLength: 200,
                        decoration: const InputDecoration(
                          labelText: 'Tradução em português',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Digite a tradução em português';
                          }

                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // BOTÃO PRÓXIMO
          Center(
            child: Transform.translate(
              offset: const Offset(0, 300),
              child: GestureDetector(
                onTap: proximaPagina,
                child: Container(
                  width: 200,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Próximo',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(width: 8),

                      Icon(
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