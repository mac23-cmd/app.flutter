// flutter run -d chrome 

import 'dart:math';
import 'package:flutter/material.dart';
import 'github_api.dart';

class InglesPage extends StatefulWidget {
  const InglesPage({super.key});

  @override
  State<InglesPage> createState() => _InglesPageState();
}

class _InglesPageState extends State<InglesPage> {
  late Future<List<dynamic>> frasesFuture;

  Map<String, dynamic>? cartaAtual;

  bool respostaRevelada = false;

  final Random random = Random();

  String imagemFrente = '';
  String imagemVerso = '';

  int cartasRespondidas = 0;
  final int limiteCartas = 10;

  final List<Map<String, String>> modelosCartas = [
    {
      'frente': 'assets/carta_verde_frente.png',
      'verso': 'assets/carta_verde_verso.png',
    },
    {
      'frente': 'assets/carta_vermelha_frente.png',
      'verso': 'assets/carta_vermelha_verso.png',
    },
    {
      'frente': 'assets/carta_laranja_frente.png',
      'verso': 'assets/carta_laranja_verso.png',
    },
    {
      'frente': 'assets/carta_azul_frente.png',
      'verso': 'assets/carta_azul_verso.png',
    },
  ];

  void finalizarRodada(List<dynamic> frases) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Rodada concluída!'),
          content: const Text(
            'Você respondeu às 10 cartas. '
            'Deseja continuar jogando?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.pop(context);
              },
              child: const Text('Encerrar'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                setState(() {
                  cartasRespondidas = 0;
                  sortearCarta(frases);
                });
              },
              child: const Text('Continuar'),
            ),
          ],
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();

    // Busca as frases no GitHub
    frasesFuture = GithubApi.carregarFrases();
  }

  void sortearCarta(List<dynamic> frases) {
    // Sorteia uma frase
    final indiceFrase = random.nextInt(frases.length);

    cartaAtual = Map<String, dynamic>.from(
      frases[indiceFrase],
    );

    // Sorteia a cor da carta
    final indiceModelo = random.nextInt(modelosCartas.length);

    imagemFrente = modelosCartas[indiceModelo]['frente']!;
    imagemVerso = modelosCartas[indiceModelo]['verso']!;

    respostaRevelada = false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inglês'),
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
            child: FutureBuilder<List<dynamic>>(
              future: frasesFuture,
              builder: (context, snapshot) {

                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const CircularProgressIndicator();
                }

                if (snapshot.hasError) {
                  return const Text(
                    'Erro ao carregar as frases do GitHub.',
                  );
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Text(
                    'Nenhuma frase encontrada.',
                  );
                }

                final frases = snapshot.data!;

                // Sorteia a primeira carta
                if (cartaAtual == null) {
                  sortearCarta(frases);
                }

                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    // IMAGEM DA CARTA
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Image.asset(
                          respostaRevelada
                              ? imagemVerso
                              : imagemFrente,
                          width: 220,
                          height: 315,
                          fit: BoxFit.fill,
                        ),

                        // TEXTO NA FRENTE OU NO VERSO
                        Positioned(
                          left: 30,
                          right: 30,
                          top: respostaRevelada ? 100 : 45,
                          bottom: respostaRevelada ? 100 : 85,
                          child: Center(
                            child: Text(
                              respostaRevelada
                                  ? cartaAtual!['portugues'].toString()
                                  : cartaAtual!['ingles'].toString(),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: respostaRevelada
                                    ? Colors.white
                                    : Colors.black87,
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    // BOTÃO REVELAR RESPOSTA
                    if (!respostaRevelada)
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            respostaRevelada=true;
                            cartasRespondidas++;
                          });
                        },
                        child: const Text(
                          'Revelar resposta',
                        ),
                      ),


                    // BOTÃO PRÓXIMA CARTA
                    if (respostaRevelada)
                      ElevatedButton(
                        onPressed: () {
                          if (cartasRespondidas >= limiteCartas) {
                            finalizarRodada(frases);
                          } else {
                            setState(() {
                              sortearCarta(frases);
                            });
                          }
                        },
                        child: Text(
                          cartasRespondidas >= limiteCartas
                              ? 'Finalizar rodada'
                              : 'Próxima carta',
                        ),
                      ),

                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}