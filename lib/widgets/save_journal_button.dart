import 'package:flutter/material.dart';

class SaveJournalButton extends StatelessWidget {
  const SaveJournalButton({super.key});

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
      ),

      child: Container(
        width: double.infinity,
        height: 50,

        decoration: BoxDecoration(
          color: const Color(0xFF3899FA),

          borderRadius:
              BorderRadius.circular(14),

          boxShadow: [

            BoxShadow(
              color: const Color(0xFF3899FA)
                  .withOpacity(0.20),

              offset: const Offset(0, 4),

              blurRadius: 8,
            ),
          ],
        ),

        child: const Center(
          child: Text(
            "Save to Daily Journal",

            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}