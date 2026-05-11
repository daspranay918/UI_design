import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      height: 74,

      decoration: const BoxDecoration(
        color: Colors.white,

        border: Border(
          top: BorderSide(
            color: Color(0xFFE9E9E9),
            width: 1,
          ),
        ),
      ),

      child: SafeArea(
        top: false,

        child: Padding(
          padding: const EdgeInsets.only(
            top: 2,
            bottom: 1,
          ),

          child: Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceAround,

            children: const [

              NavItem(
                icon: Icons.home_outlined,
                title: "Home",
                isActive: true,
              ),

              NavItem(
                icon: Icons.directions_walk,
                title: "Steps",
              ),

              NavItem(
                icon:
                    Icons.local_fire_department_outlined,
                title: "Calorie",
              ),

              NavItem(
                icon: Icons.gps_fixed,
                title: "Goals",
              ),

              NavItem(
                icon: Icons.bar_chart,
                title: "Stats",
              ),

              NavItem(
                icon: Icons.edit_outlined,
                title: "Log",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// =======================================
/// NAV ITEM
/// =======================================

class NavItem extends StatelessWidget {

  final IconData icon;
  final String title;
  final bool isActive;

  const NavItem({
    super.key,
    required this.icon,
    required this.title,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {

    final Color activeColor =
        const Color(0xFF3899FA);

    final Color inactiveColor =
        const Color(0xFF6B7280);

    return Column(
      mainAxisSize: MainAxisSize.min,

      mainAxisAlignment:
          MainAxisAlignment.center,

      children: [

        Icon(
          icon,
          size: 28,

          color: isActive
              ? activeColor
              : inactiveColor,
        ),

        const SizedBox(height: 2),

        Text(
          title,

          style: TextStyle(
            fontSize: 10,

            height: 1,

            textBaseline:
                TextBaseline.alphabetic,

            fontWeight: isActive
                ? FontWeight.w700
                : FontWeight.w500,

            color: isActive
                ? activeColor
                : inactiveColor,
          ),
        ),
      ],
    );
  }
}