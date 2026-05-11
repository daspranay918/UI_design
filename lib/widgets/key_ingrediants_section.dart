import 'package:flutter/material.dart';

class KeyIngredientsSection extends StatelessWidget {
  const KeyIngredientsSection({super.key});

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.only(
        left: 20,
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          /// TITLE
          const Text(
            "Key Ingredients",

            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xFF353947),
              height: 1.4,
            ),
          ),

          const SizedBox(height: 16),

          /// ROW 1
          const Row(
            children: [

              IngredientChip(
                emoji: "🍣",
                title: "Fresh Salmon",
              ),

              SizedBox(width: 6),

              IngredientChip(
                emoji: "⚪",
                title: "Quinoa",
              ),

              SizedBox(width: 6),

              IngredientChip(
                emoji: "🌿",
                title: "Baby Spinach",
              ),
            ],
          ),

          SizedBox(height: 10),

          /// ROW 2
          const Row(
            children: [

              IngredientChip(
                emoji: "🥑",
                title: "Avocado",
              ),

              SizedBox(width: 6),

              IngredientChip(
                emoji: "🍅",
                title: "Cherry Tomatoes",
              ),

              SizedBox(width: 6),

              IngredientChip(
                emoji: "🍋",
                title: "Lemon",
              ),
            ],
          ),

          SizedBox(height: 10),

          /// ROW 3
          const Row(
            children: [

              IngredientChip(
                emoji: "🫙",
                title: "Olive Oil",
              ),

              SizedBox(width: 6),

              IngredientChip(
                emoji: "🌻",
                title: "Sunflower Seeds",
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// =======================================
/// CHIP
/// =======================================

class IngredientChip extends StatelessWidget {

  final String emoji;
  final String title;

  const IngredientChip({
    super.key,
    required this.emoji,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      height: 31,

      padding: const EdgeInsets.symmetric(
        horizontal: 10,
      ),

      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),

        borderRadius:
            BorderRadius.circular(16),

        border: Border.all(
          color: const Color(0xFFF3F4F6),
          width: 1,
        ),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,

        children: [

          Text(
            emoji,

            style: const TextStyle(
              fontSize: 13,
            ),
          ),

          const SizedBox(width: 5),

          Text(
            title,

            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
              color: Color(0xFF353947),
            ),
          ),
        ],
      ),
    );
  }
}