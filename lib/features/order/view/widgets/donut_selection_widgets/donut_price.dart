import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latte_shop_app/core/styles/app_colors.dart';
import 'package:latte_shop_app/core/widgets/scaled_stack_carousel.dart';
import 'package:latte_shop_app/features/order/data/models/donut.dart';

class DonutPrice extends StatelessWidget {
  const DonutPrice({
    super.key,
    required this.controller,
  });

  final ScaledStackCarouselController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final item = Donut.catalog[controller.selectedIndex];
        return Padding(
          padding: const EdgeInsets.only(right: 20),
          child: Text(
            '${item.price.toStringAsFixed(2)}€',
            style: GoogleFonts.montserrat(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              height: 1,
              color: AppColors.title,
            ),
            textAlign: TextAlign.right,
          ),
        );
      },
    );
  }
}
