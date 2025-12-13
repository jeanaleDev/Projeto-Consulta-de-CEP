import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:projetoviacep/model/cep_model.dart';

class ConsultaViacepRepository {
  Future<ViaCEPModel> consultarCep(String cep) async {
    final response = await http.get(
      Uri.parse("https://viacep.com.br/ws/$cep/json"),
    );
    if (response.statusCode == 200) {
      var json = jsonDecode(response.body);
      return ViaCEPModel.fromJson(json);
    }
    return ViaCEPModel.empty();
  }
}
