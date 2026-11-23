
import 'dart:io';
import 'dart:convert';
import 'package:csv/csv.dart';

void main() async {
  // Ler o arquivo CSV
  final arquivo = File('data/frases.csv');
  final conteudo = await arquivo.readAsString();

  // Converter CSV em lista
  final linhas = CsvDecoder().convert(conteudo);

  // Organizar os dados
  final frases = [];

  for (final linha in linhas) {
    if (linha.length < 3) continue;

    frases.add({
      'ingles': linha[0].toString().trim(),
      'espanhol': linha[1].toString().trim(),
      'portugues': linha[2].toString().trim(),
    });
  }

  // Transformar em JSON
  final json = const JsonEncoder.withIndent('  ').convert(frases);

  // Criar arquivo JSON
  final novoArquivo = File('data/frases.json');
  await novoArquivo.writeAsString(json);

  print('Arquivo JSON criado com sucesso!');
}
