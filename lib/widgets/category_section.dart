import 'package:flutter/material.dart';

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
      ),

      child: Container(
        width: double.infinity,
        height: 106,

        padding: const EdgeInsets.symmetric(
          horizontal: 12,
        ),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(24),

          boxShadow: [

            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),

            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),

        child: Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceAround,

          children: const [

            CategoryItem(
              icon: Icons.water_drop_outlined,
              bgColor: Color(0xFF63E69A),
              iconColor: Color(0xFF29B86F),
              title: "Water",
            ),

            CategoryItem(
              icon: Icons.bar_chart,
              bgColor: Color(0xFF8EC5FF),
              iconColor: Color(0xFF1D7CFF),
              title: "Exercise",
            ),

            CategoryItem(
              icon: Icons.nightlight_round,
              bgColor: Color(0xFFF6E27A),
              iconColor: Color(0xFF7E57FF),
              title: "Sleep",
            ),

            CategoryItem(
              icon: Icons.balance,
              bgColor: Color(0xFFF4B3B3),
              iconColor: Colors.white,
              title: "Weight",
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryItem extends StatelessWidget {

  final IconData icon;
  final Color bgColor;
  final Color iconColor;
  final String title;

  const CategoryItem({
    super.key,
    required this.icon,
    required this.bgColor,
    required this.iconColor,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,

      children: [

        Container(
          height: 48,
          width: 48,

          decoration: BoxDecoration(
            color: bgColor,
            shape: BoxShape.circle,
          ),

          child: Icon(
            icon,
            color: iconColor,
            size: 24,
          ),
        ),

        const SizedBox(height: 10),

        Text(
          title,

          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF9E9E9E),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}