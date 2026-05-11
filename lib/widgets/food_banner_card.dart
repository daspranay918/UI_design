import 'package:flutter/material.dart';

class FoodBanner extends StatelessWidget {
  const FoodBanner({super.key});

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 13,
      ),

      child: Container(
        width: double.infinity,
        height: 269,

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.10),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],

          image: const DecorationImage(
            image: AssetImage(
              'assets/images/Foodes.jpg',
            ),
            fit: BoxFit.cover,
          ),
        ),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),

          child: Stack(
            alignment: Alignment.center,

            children: [

              /// BOWL IMAGE
              Image.asset(
                'assets/images/bowl.jpg',

                width: 240,
                fit: BoxFit.contain,
              ),
            ],
          ),
        ),
      ),
    );
  }
}