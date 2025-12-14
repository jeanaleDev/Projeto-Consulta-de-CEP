import 'dart:convert';
import 'package:http/http.dart' as http;

class Back4appService {
  final String baseUrl = "https://parseapi.back4app.com/classes/ViaCEP";
  final Map<String, String> headers = {
    'X-Parse-Application-Id': 'pvNFZxiJiTMst2TV5oSSLP6QT01hiZwHjF7J4wnx',
    'X-Parse-REST-API-Key': 'UsCXh0e9MDUvQ2fjJd4sJ25AtBphH9Yr1wDeDDnp',
    'Content-Type': 'application/json',
  };

  Future<String> salvarCepNoBack4app({
    required String cep,
    required String logradouro,
    required String bairro,
    required String localidade,
    required String uf,
  }) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: headers,
      body: jsonEncode({
        'cep': cep,
        'logradouro': logradouro,
        'bairro': bairro,
        'localidade': localidade,
        'uf': uf,
      }),
    );

    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return data['objectId'];
    } else {
      throw Exception(
        "Erro ao salvar CEP: ${response.statusCode}|${response.body}",
      );
    }
  }

  Future<void> deletarCep(String objectId) async {
    final url = Uri.parse('$baseUrl/$objectId');
    print("delete back4app");
    print("URL:$url");
    print('ObjectId recebido: $objectId');

    final response = await http.delete(url, headers: headers);

    if (response.statusCode != 200) {
      throw Exception(
        "Erro ao deletar CEP (${response.statusCode})|${response.body}",
      );
    }
  }
}
