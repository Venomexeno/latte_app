import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latte_shop_app/core/styles/app_colors.dart';

class OrderCheckoutTitle extends StatelessWidget {
  const OrderCheckoutTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'My Order',
      style: GoogleFonts.montserrat(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: AppColors.title,
      ),
    );
  }
}
