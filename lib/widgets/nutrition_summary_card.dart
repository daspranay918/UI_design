import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class NutritionSummaryCard extends StatelessWidget {
  const NutritionSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 13),

      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(10),

          boxShadow: [
            BoxShadow(
              color: const Color(0xFF171A1F).withOpacity(0.08),

              blurRadius: 2,
            ),

            BoxShadow(
              color: const Color(0xFF171A1F).withOpacity(0.07),

              blurRadius: 2.5,
              offset: const Offset(0, 1),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// TITLE
            Row(
              children: const [
                Icon(Icons.restaurant, color: Color(0xFF3ED598), size: 22),

                SizedBox(width: 8),

                Text(
                  "Nutrition Summary",

                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1E1E1E),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 22),

            /// CONTENT
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                /// CIRCLE
                CircularPercentIndicator(
                  radius: screenWidth * 0.17,

                  lineWidth: 16,

                  percent: 0.65,

                  startAngle: 220,

                  progressColor: const Color(0xFF3B82F6),

                  backgroundColor: const Color(0xFFE9E9E9),

                  circularStrokeCap: CircularStrokeCap.butt,

                  center: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Text(
                        "950",

                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E1E1E),
                        ),
                      ),

                      SizedBox(height: 4),

                      Text(
                        "Left of 2400",

                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF6B7280),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 18),

                /// RIGHT SIDE
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      /// EATEN
                      _progressItem(
                        title: "Eaten",
                        value: "1,450",
                        percent: 0.62,
                        icon: Icons.local_fire_department,
                      ),

                      const SizedBox(height: 18),

                      /// REMAINING
                      _progressItem(
                        title: "Remaining",
                        value: "950",
                        percent: 0.32,
                        icon: Icons.bolt,
                      ),

                      const SizedBox(height: 22),

                      /// BUTTON
                      Container(
                        height: 44,
                        width: double.infinity,

                        decoration: BoxDecoration(
                          color: const Color(0xFFE5F7EC),

                          borderRadius: BorderRadius.circular(10),
                        ),

                        child: const Center(
                          child: Text(
                            "Log Food",

                            style: TextStyle(
                              color: Color(0xFF22C55E),
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _progressItem({
    required String title,
    required String value,
    required double percent,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Row(
          children: [
            Icon(icon, size: 16, color: const Color(0xFF6B7280)),

            const SizedBox(width: 6),

            Text(
              title,

              style: const TextStyle(fontSize: 15, color: Color(0xFF6B7280)),
            ),

            const Spacer(),

            Text(
              value,

              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E1E1E),
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        LinearPercentIndicator(
          padding: EdgeInsets.zero,
          lineHeight: 8,

          percent: percent,

          barRadius: const Radius.circular(10),

          progressColor: const Color(0xFF3B82F6),

          backgroundColor: const Color(0xFFEAEAEA),
        ),
      ],
    );
  }
}
