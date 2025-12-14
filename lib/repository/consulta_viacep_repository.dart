import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:projetoviacep/model/cep_model.dart';

class ConsultaViacepRepository {
  Future<ViaCEPModel?> consultarCep(String cep) async {
    final response = await http.get(
      Uri.parse("https://viacep.com.br/ws/$cep/json"),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> json = jsonDecode(response.body);
      print(json);
      if (
      //json.containsKey('erro') &&
      json['erro'] == true) {
        return null;
      }

      return ViaCEPModel.fromJson(json);
    }

    return null;
  }
}
