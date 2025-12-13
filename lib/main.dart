import 'package:flutter/material.dart';
import 'package:projetoviacep/pages/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Via Cep',
      theme: ThemeData(scaffoldBackgroundColor: Color(0xff008000)),
      home: HomePage(),
    );
  }
}
