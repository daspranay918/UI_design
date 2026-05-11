import 'package:flutter/material.dart';

class StatsCardsSection extends StatelessWidget {
  const StatsCardsSection({super.key});

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 17,
      ),

      child: Row(
        children: const [

          Expanded(
            child: CaloriesCard(),
          ),

          SizedBox(width: 16),

          Expanded(
            child: HealthScoreCard(),
          ),
        ],
      ),
    );
  }
}

/// ===============================
/// CALORIES CARD
/// ===============================

class CaloriesCard extends StatelessWidget {
  const CaloriesCard({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      // height: 145,

      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),

      decoration: BoxDecoration(
        color: const Color(0xFFD7EBFE),

        borderRadius: BorderRadius.circular(12),

        boxShadow: [

          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.center,

        children: [

          const Text(
            "CALORIES",

            style: TextStyle(
              color: Color(0xFF5B9BFF),
              fontSize: 13,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
          ),

          const SizedBox(height: 14),

          Row(
            mainAxisAlignment:
                MainAxisAlignment.center,

            crossAxisAlignment:
                CrossAxisAlignment.end,

            children: const [

              Text(
                "485",

                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3B82F6),
                  height: 1,
                ),
              ),

              SizedBox(width: 4),

              Padding(
                padding: EdgeInsets.only(bottom: 7),

                child: Text(
                  "kcal",

                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF5B9BFF),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Container(
            height: 28,

            padding: const EdgeInsets.symmetric(
              horizontal: 12,
            ),

            decoration: BoxDecoration(
              color: const Color(0xFFB9D8FC),

              borderRadius:
                  BorderRadius.circular(20),
            ),

            child: const Row(
              mainAxisSize: MainAxisSize.min,

              children: [

                Icon(
                  Icons.local_fire_department,
                  size: 16,
                  color: Colors.black87,
                ),

                SizedBox(width: 4),

                Text(
                  "Typical Portion",

                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// ===============================
/// HEALTH SCORE CARD
/// ===============================

class HealthScoreCard extends StatelessWidget {
  const HealthScoreCard({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      // height: 145,

      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),

      decoration: BoxDecoration(
        color: const Color(0xFFF0FCFE),

        borderRadius: BorderRadius.circular(12),

        boxShadow: [

          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),

      child: Column(
        children: const [

          Text(
            "HEALTH SCORE",

            style: TextStyle(
              color: Color(0xFF1E1E1E),
              fontSize: 13,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
          ),

          SizedBox(height: 14),

          Row(
            mainAxisAlignment:
                MainAxisAlignment.center,

            crossAxisAlignment:
                CrossAxisAlignment.end,

            children: [

              Text(
                "88",

                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF111827),
                  height: 1,
                ),
              ),

              Padding(
                padding: EdgeInsets.only(bottom: 7),

                child: Text(
                  "/100",

                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF111827),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 18),

          Text(
            "GOOD CHOICE",

            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1E1E1E),
            ),
          ),
        ],
      ),
    );
  }
}