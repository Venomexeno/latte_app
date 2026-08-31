import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latte_shop_app/core/styles/app_colors.dart';

class DonutSelectionPrompt extends StatelessWidget {
  const DonutSelectionPrompt({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Would you like to add some sweet treats?',
      style: GoogleFonts.lato(
        fontSize: 14,
        height: 1.35,
        color: AppColors.price,
      ),
    );
  }
}
