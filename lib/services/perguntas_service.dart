import 'dart:convert';
import 'package:http/http.dart' as http;

class PerguntasService {
  static const String _url = 'http://localhost:3000/perguntas';

  static Future<String> enviarPergunta({
    required String ingles,
    required String espanhol,
    required String portugues,
  }) async {
    final resposta = await http
        .post(
          Uri.parse(_url),
          headers: {
            'Content-Type': 'application/json',
          },
          body: jsonEncode({
            'ingles': ingles,
            'espanhol': espanhol,
            'portugues': portugues,
          }),
        )
        .timeout(const Duration(seconds: 15));

    final dados = jsonDecode(resposta.body);

    if (resposta.statusCode == 201) {
      return dados['mensagem'];
    }

    throw Exception(
      dados['erro'] ?? 'Não foi possível enviar a pergunta.',
    );
  }
}