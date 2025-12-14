import 'package:flutter/material.dart';
import 'package:projetoviacep/model/cep_model.dart';
import 'package:projetoviacep/services/back4app_service.dart';

class CeplistPage extends StatefulWidget {
  final List<ViaCEPModel> ceps;
  final void Function(ViaCEPModel cep) onRemoveCep;
  const CeplistPage({super.key, required this.ceps, required this.onRemoveCep});

  @override
  State<CeplistPage> createState() => _CeplistPageState();
}

class _CeplistPageState extends State<CeplistPage> {
  final Back4appService back4appService = Back4appService();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xffc19a6b),
        actions: [
          IconButton(
            onPressed: () => setState(() {}),

            icon: Icon(Icons.refresh),
            color: Colors.white,
          ),
        ],

        title: Text("CEPs encontrados", style: TextStyle(color: Colors.white)),
        elevation: 4,
        shadowColor: Colors.brown,
      ),
      body: widget.ceps.isEmpty
          ? Center(
              child: Text(
                "Nenhum CEP Procurado!",
                style: TextStyle(color: Colors.white),
              ),
            )
          : ListView.builder(
              itemCount: widget.ceps.length,
              itemBuilder: (context, index) {
                final cep = widget.ceps[index];
                return ListTile(
                  title: Text(
                    cep.logradouro,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  subtitle: Text(
                    "${cep.cep}-${cep.localidade}/${cep.uf}",
                    style: TextStyle(color: Colors.white),
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),

                    onPressed: () async {
                      final confirm = await showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: Text("Deseja remover este CEP?"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: Text("Cancelar"),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: Text("Remover"),
                            ),
                          ],
                        ),
                      );
                      if (confirm != true) return;

                      if (cep.objectId == null || cep.objectId!.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("CEP não sincronizado")),
                        );
                        return;
                      }

                      try {
                        await back4appService.deletarCep(cep.objectId!);

                        widget.onRemoveCep(cep);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("CEP ${cep.cep} removido!")),
                        );
                      } catch (e) {
                        print('Erro no DELETE: $e');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("ERRO ao remover")),
                        );
                      }
                    },
                  ),
                );
              },
            ),
    );
  }
}
