
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:app/github_api.dart';

class JogoPage extends StatefulWidget {
  final String idioma;
  final String titulo;

  const JogoPage({
    super.key,
    required this.idioma,
    required this.titulo,
  });

  @override
  State<JogoPage> createState() => _JogoPageState();
}

class _JogoPageState extends State<JogoPage> {
  late Future<List<dynamic>> frasesFuture;

  Map<String, dynamic>? cartaAtual;

  final Random random = Random();

  String imagemFrente = '';
  String imagemVerso = '';

  int cartasRespondidas = 0;
  final int limiteCartas = 10;

  // 0 = Carta
  // 1 = Dificuldade
  // 2 = Resultado
  int etapa = 0;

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

  @override
  void initState() {
    super.initState();
    frasesFuture = GithubApi.carregarFrases();
  }

  // Sorteia uma frase e uma carta
  void sortearCarta(List<dynamic> frases) {
    final indiceFrase = random.nextInt(frases.length);

    cartaAtual = Map<String, dynamic>.from(
      frases[indiceFrase],
    );

    final indiceModelo = random.nextInt(modelosCartas.length);

    imagemFrente = modelosCartas[indiceModelo]['frente']!;
    imagemVerso = modelosCartas[indiceModelo]['verso']!;
  }

  // Revela a resposta
  void revelarResposta() {
    setState(() {
      etapa = 1;
    });
  }

  // Escolhe a dificuldade e avança
  void escolherDificuldade(List<dynamic> frases) {
    setState(() {
      cartasRespondidas++;

      if (cartasRespondidas >= limiteCartas) {
        etapa = 2;
      } else {
        sortearCarta(frases);
        etapa = 0;
      }
    });
  }

  // Reinicia a rodada
  void continuarRodada(List<dynamic> frases) {
    setState(() {
      cartasRespondidas = 0;
      sortearCarta(frases);
      etapa = 0;
    });
  }

  // Volta para a página anterior
  void voltarInicio() {
    Navigator.pop(context);
  }

  // Botão de dificuldade
  Widget botaoDificuldade(
    String texto,
    Color cor,
    List<dynamic> frases,
  ) {
    return SizedBox(
      width: 126,
      height: 56,
      child: ElevatedButton(
        onPressed: () => escolherDificuldade(frases),
        style: ElevatedButton.styleFrom(
          backgroundColor: cor,
          foregroundColor: Colors.black,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
          ),
          padding: EdgeInsets.zero,
        ),
        child: Text(
          texto,
          style: const TextStyle(fontSize: 16),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFB7DCFE),

      appBar: AppBar(
        title: Text(widget.titulo),
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),
          onPressed: voltarInicio,
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.home,
              color: Color(0xFF0645AD),
              size: 30,
            ),
            onPressed: voltarInicio,
          ),
        ],
      ),

      body: Center(
        child: Container(
          width: 383,
          margin: const EdgeInsets.all(14),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFFB7FBFE),
            borderRadius: BorderRadius.circular(60),
            boxShadow: const [
              BoxShadow(
                blurRadius: 10,
                offset: Offset(0, 5),
                color: Colors.black26,
              ),
            ],
          ),

          child: FutureBuilder<List<dynamic>>(
            future: frasesFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState ==
                  ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              if (snapshot.hasError) {
                return const Center(
                  child: Text(
                    'Erro ao carregar as frases do GitHub.',
                    textAlign: TextAlign.center,
                  ),
                );
              }

              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(
                  child: Text('Nenhuma frase encontrada.'),
                );
              }

              final frases = snapshot.data!;

              if (cartaAtual == null) {
                sortearCarta(frases);
              }

              // Campo do idioma escolhido
              final pergunta = cartaAtual![widget.idioma];

              // TELA 1: CARTA
              if (etapa == 0) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Image.asset(
                          imagemFrente,
                          width: 180,
                          height: 260,
                          fit: BoxFit.fill,
                        ),

                        Positioned(
                          left: 25,
                          right: 25,
                          top: 45,
                          bottom: 85,
                          child: Center(
                            child: Text(
                              pergunta.toString(),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.black87,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    ElevatedButton(
                      onPressed: revelarResposta,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF718DB8),
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 14,
                        ),
                      ),
                      child: const Text(
                        'Revelar resposta',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                );
              }

              // TELA 2: RESPOSTA E DIFICULDADE
              if (etapa == 1) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Image.asset(
                          imagemVerso,
                          width: 180,
                          height: 260,
                          fit: BoxFit.fill,
                        ),

                        Positioned(
                          left: 25,
                          right: 25,
                          top: 85,
                          bottom: 85,
                          child: Center(
                            child: Text(
                              cartaAtual!['portugues'].toString(),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    Column(
                      children: [
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceEvenly,
                          children: [
                            botaoDificuldade(
                              'Easy',
                              const Color(0xFF10BD00),
                              frases,
                            ),
                            botaoDificuldade(
                              'Medium',
                              const Color(0xFFDA8E00),
                              frases,
                            ),
                          ],
                        ),

                        const SizedBox(height: 36),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceEvenly,
                          children: [
                            botaoDificuldade(
                              'Hard',
                              const Color(0xFFFF0000),
                              frases,
                            ),
                            botaoDificuldade(
                              'Insane',
                              const Color(0xFF810000),
                              frases,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                );
              }

              // TELA 3: RESULTADO
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'PARABÉNS!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      color: Colors.deepPurple,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'VOCÊ ARRASOU!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: Colors.deepPurple,
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Icon(
                    Icons.emoji_events,
                    size: 100,
                    color: Colors.amber,
                  ),

                  const SizedBox(height: 15),

                  Text(
                    '$cartasRespondidas cartas concluídas!',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: voltarInicio,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF718DB8),
                          foregroundColor: Colors.black,
                        ),
                        child: const Text('Início'),
                      ),

                      const SizedBox(width: 15),

                      ElevatedButton(
                        onPressed: () => continuarRodada(frases),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF718DB8),
                          foregroundColor: Colors.black,
                        ),
                        child: const Text('Continuar'),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}