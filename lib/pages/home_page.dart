import 'package:flutter/material.dart';
import 'package:projetoviacep/model/cep_model.dart';
import 'package:projetoviacep/pages/ceplist_page.dart';
import 'package:projetoviacep/widgets/fildtext.widget.dart';
import 'package:projetoviacep/widgets/logo_viacep.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Color primaryBrown = const Color(0xffc1916b);
  final Color secundaryWhite = const Color(0xffffffff);
  List<ViaCEPModel> cepsEncontados = [];
  void showSnack(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void addCep(ViaCEPModel cep) {
    setState(() {
      if (!cepsEncontados.any((c) => c.cep == cep.cep)) {
        cepsEncontados.add(cep);
      }
    });
  }

  void removeCep(ViaCEPModel cep) {
    setState(() {
      cepsEncontados.removeWhere((c) => c.cep == cep.cep);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryBrown,

        title: Text("Buscar CEPs", style: TextStyle(color: secundaryWhite)),
        elevation: 4,
        shadowColor: primaryBrown,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 26),
        child: Column(
          children: [
            LogoViacep(),
            Fildtext(onShowSnack: showSnack, onAddCep: addCep),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryBrown,
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CeplistPage(
                        ceps: cepsEncontados,
                        onRemoveCep: removeCep,
                      ),
                    ),
                  );
                },
                child: Text(
                  "CEPs encontrados",
                  style: TextStyle(
                    color: secundaryWhite,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
