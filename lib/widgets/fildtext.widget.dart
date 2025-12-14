import 'package:flutter/material.dart';
import 'package:projetoviacep/model/cep_model.dart';
import 'package:projetoviacep/repository/consulta_viacep_repository.dart';
import 'package:projetoviacep/services/back4app_service.dart';

class Fildtext extends StatefulWidget {
  final void Function(String message) onShowSnack;
  final void Function(ViaCEPModel cep) onAddCep;
  const Fildtext({
    super.key,
    required this.onShowSnack,
    required this.onAddCep,
  });

  @override
  State<Fildtext> createState() => _FildtextState();
}

class _FildtextState extends State<Fildtext> {
  final TextEditingController cepctrl = TextEditingController();
  final ConsultaViacepRepository viacepRepository = ConsultaViacepRepository();
  final Back4appService back4appService = Back4appService();

  ViaCEPModel viacepModel = ViaCEPModel.empty();
  bool loading = false;

  final Color primaryBrown = const Color(0xffc1916b);
  final Color secundaryWhite = const Color(0xffffffff);

  Future<void> buscarcep() async {
    FocusScope.of(context).unfocus();

    final cep = cepctrl.text.trim().replaceAll(RegExp(r'[^0-9]'), '');

    if (cep.length != 8) {
      widget.onShowSnack("CEP inválido");
      return;
    }

    setState(() => loading = true);

    final result = await viacepRepository.consultarCep(cep);
    if (!mounted) return;
    if (result == null || result.cep.isEmpty) {
      setState(() => loading = false);
      viacepModel = ViaCEPModel.empty();

      widget.onShowSnack(("CEP não Existe"));
      return;
    }

    try {
      final objectId = await back4appService.salvarCepNoBack4app(
        cep: result.cep,
        logradouro: result.logradouro,
        bairro: result.bairro,
        localidade: result.localidade,
        uf: result.uf,
      );
      result.objectId = objectId;
      widget.onAddCep(result);
      setState(() {
        viacepModel = result;
        loading = false;
      });
      widget.onShowSnack("CEP salvo no Back4app");
    } catch (e) {
      setState(() => loading = false);
      widget.onShowSnack("Erro ao salvar no back4app");
    }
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
          keyboardType: TextInputType.number,
          style: TextStyle(color: secundaryWhite),
          decoration: InputDecoration(
            hintText: "CEP",
            hintStyle: TextStyle(color: secundaryWhite),
            prefixIcon: Icon(Icons.location_on, color: secundaryWhite),
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
          ),
        ),

        const SizedBox(height: 30),

        SizedBox(
          width: double.infinity,
          height: 40,
          child: ElevatedButton(
            onPressed: loading ? null : buscarcep,
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryBrown,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Text(
              "Buscar",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: secundaryWhite,
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),

        SizedBox(
          width: double.infinity,
          height: 40,
          child: ElevatedButton(
            onPressed: resetar,
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryBrown,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Text(
              "Resetar",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: secundaryWhite,
              ),
            ),
          ),
        ),

        if (viacepModel.cep.isNotEmpty) ...[
          const SizedBox(height: 30),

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
