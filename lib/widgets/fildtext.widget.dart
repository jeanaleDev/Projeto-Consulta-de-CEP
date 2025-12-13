import 'package:flutter/material.dart';
import 'package:projetoviacep/model/cep_model.dart';
import 'package:projetoviacep/repository/consulta_viacep_repository.dart';

class Fildtext extends StatefulWidget {
  const Fildtext({super.key});

  @override
  State<Fildtext> createState() => _FildtextState();
}

class _FildtextState extends State<Fildtext> {
  final cepctrl = TextEditingController(text: "");
  var viaceprepository = ConsultaViacepRepository();
  var viacepModel = ViaCEPModel.empty();
  bool loading = false;
  var primaryBrown = Color(0xffc1916b);
  var secundaryWhite = Color(0xffffffff);

  Future<void> buscarcep() async {
    FocusScope.of(context).unfocus();
    final cep = cepctrl.text.trim().replaceAll(RegExp(r'[^0-9]'), '');
    if (cep.length != 8) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("CEP inválido")));
      return;
    }
    setState(() => loading = true);
    viacepModel = await viaceprepository.consultarCep(cep);
    setState(() => loading = true);
  }

  void resetar() {
    FocusScope.of(context).unfocus();
    setState(() {
      cepctrl.clear();
      viacepModel = ViaCEPModel.empty();
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: cepctrl,
          style: TextStyle(color: secundaryWhite),
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            prefixIcon: Icon(Icons.location_on, color: secundaryWhite),
            hintText: "CEP",
            hintStyle: TextStyle(color: secundaryWhite),
          ),
        ),
        SizedBox(height: 30),
        SizedBox(
          width: double.infinity,
          height: 40,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryBrown,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(14),
              ),
            ),
            onPressed: loading ? null : buscarcep,
            child: Text(
              "Buscar",
              style: TextStyle(
                color: secundaryWhite,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
        ),
        SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          height: 40,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryBrown,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(14),
              ),
            ),
            onPressed: resetar,
            child: Text(
              "Resetar",
              style: TextStyle(
                color: secundaryWhite,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        if (viacepModel.cep.isNotEmpty) ...[
          SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            child: Card(
              color: primaryBrown,
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      viacepModel.logradouro,
                      style: TextStyle(fontSize: 18, color: secundaryWhite),
                    ),
                    SizedBox(height: 6),
                    Text(
                      viacepModel.localidade,
                      style: TextStyle(color: secundaryWhite),
                    ),
                    Text(
                      viacepModel.uf,
                      style: TextStyle(color: secundaryWhite),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
