import 'package:flutter/material.dart';

class LogoViacep extends StatelessWidget {
  const LogoViacep({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.only(top: 16, right: 20, left: 30),
          child: SizedBox(
            width: 300,
            height: 300,
            child: Image.asset("lib/images/viacep.png"),
          ),
        ),
      ],
    );
  }
}
