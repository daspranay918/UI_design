import 'package:flutter/material.dart';

class BurnCaloriesSection extends StatelessWidget {
  const BurnCaloriesSection({super.key});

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
              Row(
                children: const [
                  Icon(
                    Icons.local_fire_department,
                    color: Color(0xFFFF7B72),
                    size: 18,
                  ),

                  SizedBox(width: 8),

                  Text(
                    "Burn Off These Calories",

                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF353947),
                    ),
                  ),
                ],
              ),

              Row(
                children: const [
                  Text(
                    "See All",

                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF3088F1),
                    ),
                  ),

                  SizedBox(width: 2),

                  Icon(Icons.chevron_right, color: Color(0xFF3088F1), size: 18),
                ],
              ),
            ],
          ),

          const SizedBox(height: 16),

          /// CARDS ROW
          Row(
            children: const [
              Expanded(
                child: WorkoutCard(
                  icon: Icons.fitness_center,
                  iconColor: Color(0xFF3088F1),
                  title: "Brisk Walk",
                  duration: "75 min",
                  calories: "-485 kcal",
                  calorieColor: Color(0xFF3088F1),
                ),
              ),

              SizedBox(width: 12),

              Expanded(
                child: WorkoutCard(
                  icon: Icons.local_fire_department,
                  iconColor: Color(0xFF4CB782),
                  title: "Jogging",
                  duration: "40 min",
                  calories: "-485 kcal",
                  calorieColor: Color(0xFF4CB782),
                ),
              ),

              SizedBox(width: 12),

              Expanded(
                child: WorkoutCard(
                  icon: Icons.pedal_bike,
                  iconColor: Color(0xFF8B7CFF),
                  title: "Cycling",
                  duration: "30 min",
                  calories: "-485 kcal",
                  calorieColor: Color(0xFF8B7CFF),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// =======================================
/// WORKOUT CARD
/// =======================================

class WorkoutCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String duration;
  final String calories;
  final Color calorieColor;

  const WorkoutCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.duration,
    required this.calories,
    required this.calorieColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 131,

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),

        borderRadius: BorderRadius.circular(14),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),

            offset: const Offset(0, 4),

            blurRadius: 8,

            spreadRadius: -2,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          /// ICON CIRCLE
          Container(
            height: 32,
            width: 32,

            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),

            child: Icon(icon, color: iconColor, size: 18),
          ),

          const Spacer(),

          /// TITLE
          Text(
            title,

            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Color(0xFF353947),
            ),
          ),

          const SizedBox(height: 6),

          /// DURATION
          Row(
            children: [
              const Icon(Icons.access_time, size: 13, color: Color(0xFF8F95A2)),

              const SizedBox(width: 4),

              Text(
                duration,

                style: const TextStyle(fontSize: 11, color: Color(0xFF8F95A2)),
              ),
            ],
          ),

          const SizedBox(height: 8),

          /// CALORIES
          Text(
            calories,

            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: calorieColor,
            ),
          ),
        ],
      ),
    );
  }
}
