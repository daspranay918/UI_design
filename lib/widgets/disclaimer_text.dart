import 'package:flutter/material.dart';

class DisclaimerText extends StatelessWidget {
  const DisclaimerText({super.key});

  @override
  Widget build(BuildContext context) {

    return const Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 42,
      ),

      child: Text(
        "Proceedfit results are estimates. Consult a healthcare professional before making any dietary changes.",

        textAlign: TextAlign.center,

        style: TextStyle(
          fontSize: 10,
          height: 1.3,
          fontWeight: FontWeight.w600,
          color: Color(0x99565D6D),
        ),
      ),
    );
  }
}