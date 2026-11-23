// flutter run -d chrome

import 'dart:convert';
import 'package:http/http.dart' as http;

// API 
class GithubApi {
  static Future<List<dynamic>> carregarFrases() async {
    final url = Uri.parse(
      'https://api.github.com/gists/f525db0edebf340c97a8f2bc173e0261',
    );

    final resposta = await http.get(url);

    if (resposta.statusCode == 200) {
      final dados = jsonDecode(resposta.body);

      final conteudo =
          dados['files']['frases.json']['content'];

      return jsonDecode(conteudo);
    } else {
      throw Exception('Erro ao acessar a API do GitHub');
    }
  }
}