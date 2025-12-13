import 'package:flutter/material.dart';
import 'package:projetoviacep/widgets/fildtext.widget.dart';
import 'package:projetoviacep/widgets/logo_viacep.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xffc19a6b),

        title: Text("Buscar CEPs", style: TextStyle(color: Colors.white)),
        elevation: 4,
        shadowColor: Colors.brown,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 26),
        child: Column(children: [LogoViacep(), Fildtext()]),
      ),
    );
  }
}
