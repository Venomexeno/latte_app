import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latte_shop_app/core/styles/app_colors.dart';
import 'package:latte_shop_app/core/widgets/stacked_carousel_widget.dart';
import 'package:latte_shop_app/features/order/data/models/drink.dart';

class DrinkPrice extends StatelessWidget {
  const DrinkPrice({
    super.key,
    required this.controller,
  });

  final StackedCarouselController controller;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final lastIndex = Drink.catalog.length - 1;
        final index = controller.position.round().clamp(0, lastIndex);
        final drink = Drink.catalog[index];
        return Text(
          '${drink.lowestSizePrice.price.toStringAsFixed(2)}€',
          textAlign: TextAlign.center,
          style: GoogleFonts.playfairDisplay(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: AppColors.price,
          ),
        );
      },
    );
  }
}
