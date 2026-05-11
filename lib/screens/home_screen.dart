import 'package:flutter/material.dart';
import 'package:ui_design/widgets/food_banner_card.dart';
import 'package:ui_design/widgets/key_ingrediants_section.dart';
import 'package:ui_design/widgets/stats_card_section.dart';

import '../widgets/header_section.dart';
import '../widgets/category_section.dart';
import '../widgets/nutrition_summary_card.dart';
import '../widgets/macronutrients_section.dart';
import '../widgets/burn_calories_section.dart';
import '../widgets/proceedfit_advice_card.dart';
import '../widgets/disclaimer_text.dart';
import '../widgets/save_journal_button.dart';
import '../widgets/bottom_nav_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      /// FIXED BOTTOM NAV
      bottomNavigationBar:
          const BottomNavBar(),

      /// BODY
      body: SingleChildScrollView(

        child: Column(
          children: const [

            /// HEADER
            HeaderSection(),

            SizedBox(height: 18),

            /// FOOD BANNER
            FoodBanner(),

            SizedBox(height: 18),

            /// CATEGORY SECTION
            CategorySection(),

            SizedBox(height: 22),

            /// NUTRITION SUMMARY
            NutritionSummaryCard(),

            SizedBox(height: 20),

            /// STATS CARDS
            StatsCardsSection(),

            SizedBox(height: 28),

            /// MACRONUTRIENTS
            MacronutrientsSection(),

            SizedBox(height: 28),

            /// KEY INGREDIENTS
            KeyIngredientsSection(),

            SizedBox(height: 34),

            /// BURN CALORIES
            BurnCaloriesSection(),

            SizedBox(height: 28),

            /// PROCEEDFIT ADVICE
            ProceedfitAdviceCard(),

            SizedBox(height: 22),

            /// DISCLAIMER
            DisclaimerText(),

            SizedBox(height: 18),

            /// SAVE BUTTON
            SaveJournalButton(),

            /// BOTTOM SAFE AREA
            SafeArea(
              top: false,
              child: SizedBox(height: 20),
            ),
          ],
        ),
      ),
    );
  }
}