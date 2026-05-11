import 'package:flutter/material.dart';

class ProceedfitAdviceCard extends StatelessWidget {
  const ProceedfitAdviceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),

      child: Container(
        width: double.infinity,
        height: 207,

        padding: const EdgeInsets.all(18),

        decoration: BoxDecoration(
          color: const Color(0xFFD8EBFD),

          borderRadius: BorderRadius.circular(12),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.10),

              blurRadius: 4,

              offset: const Offset(0, 2),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// TOP ROW
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                /// ICON
                Container(
                  height: 58,
                  width: 58,

                  decoration: const BoxDecoration(
                    color: Color(0xFF2F80ED),
                    shape: BoxShape.circle,
                  ),

                  child: const Icon(
                    Icons.bolt_rounded,
                    color: Colors.white,
                    size: 30,
                  ),
                ),

                const SizedBox(width: 14),

                /// TEXT AREA
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: const [
                      /// TITLE
                      Text(
                        "ProceedFit Advice",

                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF163B65),
                        ),
                      ),

                      SizedBox(height: 12),

                      /// DESCRIPTION
                      Text(
                        "Excellent balance of protein and\nhealthy fats. To optimize this meal,\nconsider reducing the dressing\nslightly to lower sodium intake by\n~120mg.",

                        style: TextStyle(
                          fontSize: 15,
                          height: 1.55,
                          color: Color(0xFF4A6785),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const Spacer(),

            /// BOTTOM ROW
            const Padding(
              padding: EdgeInsets.only(left: 72),

              child: Row(
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    color: Color(0xFF2F80ED),
                    size: 18,
                  ),

                  SizedBox(width: 8),

                  Text(
                    "High Omega-3 Source",

                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF2F80ED),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
