import 'package:flutter/material.dart';

class MacronutrientsSection extends StatelessWidget {
  const MacronutrientsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          /// TOP ROW
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              const Text(
                "Macronutrients",

                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF353947),
                  height: 1.4,
                ),
              ),

              Row(
                children: const [
                  Text(
                    "View Full Report",

                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF3088F1),
                    ),
                  ),

                  SizedBox(width: 4),

                  Icon(Icons.chevron_right, color: Color(0xFF3088F1), size: 18),
                ],
              ),
            ],
          ),

          const SizedBox(height: 24),

          /// ITEMS
          const NutrientItem(
            emoji: "🍗",
            title: "Protein",
            amount: "32g",
            percentage: "80%",
            progress: 0.80,
            progressColor: Color(0xFF3088F1),
          ),

          SizedBox(height: 22),

          const NutrientItem(
            emoji: "🍞",
            title: "Carbs",
            amount: "45g",
            percentage: "70%",
            progress: 0.70,
            progressColor: Color(0xFFF0C419),
          ),

          SizedBox(height: 22),

          const NutrientItem(
            emoji: "🥑",
            title: "Fat",
            amount: "18g",
            percentage: "45%",
            progress: 0.45,
            progressColor: Color(0xFFF0C419),
          ),

          SizedBox(height: 22),

          const NutrientItem(
            emoji: "🌿",
            title: "Fiber",
            amount: "9g",
            percentage: "60%",
            progress: 0.60,
            progressColor: Color(0xFF4CB782),
          ),
        ],
      ),
    );
  }
}

/// =======================================
/// NUTRIENT ITEM
/// =======================================

class NutrientItem extends StatelessWidget {
  final String emoji;
  final String title;
  final String amount;
  final String percentage;
  final double progress;
  final Color progressColor;

  const NutrientItem({
    super.key,
    required this.emoji,
    required this.title,
    required this.amount,
    required this.percentage,
    required this.progress,
    required this.progressColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        /// ICON BOX
        Container(
          height: 32,
          width: 32,

          decoration: BoxDecoration(
            color: const Color(0x80F3F4F6),

            borderRadius: BorderRadius.circular(12),
          ),

          child: Center(
            child: Text(emoji, style: const TextStyle(fontSize: 16)),
          ),
        ),

        const SizedBox(width: 12),

        /// TITLE
        SizedBox(
          width: 55,

          child: Text(
            title,

            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF353947),
            ),
          ),
        ),

        const SizedBox(width: 12),

        /// BAR
        Expanded(
          child: Container(
            height: 8,

            decoration: BoxDecoration(
              color: const Color(0x4DF3F4F6),

              borderRadius: BorderRadius.circular(4),
            ),

            child: Align(
              alignment: Alignment.centerLeft,

              child: FractionallySizedBox(
                widthFactor: progress,

                child: Container(
                  decoration: BoxDecoration(
                    color: progressColor,

                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 16),

        /// AMOUNT
        SizedBox(
          width: 36,

          child: Text(
            amount,
            textAlign: TextAlign.right,

            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Color(0xFF353947),
            ),
          ),
        ),

        const SizedBox(width: 12),

        /// PERCENTAGE
        SizedBox(
          width: 30,

          child: Text(
            percentage,

            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: progressColor,
            ),
          ),
        ),
      ],
    );
  }
}
