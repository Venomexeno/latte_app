import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latte_shop_app/core/styles/app_colors.dart';
import 'package:latte_shop_app/core/widgets/stacked_carousel_widget.dart';
import 'package:latte_shop_app/features/order/data/models/drink.dart';

class DrinkName extends StatelessWidget {
  const DrinkName({
    super.key,
    required this.controller,
  });

  final StackedCarouselController controller;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            return SizedBox(
              height: 72,
              width: width,
              child: ClipRect(
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    for (int index = 0; index < Drink.catalog.length; index++)
                      Positioned(
                        left: (index - controller.position) * width,
                        top: 0,
                        width: width,
                        height: 72,
                        child: Text(
                          Drink.catalog[index].name,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            height: 1.15,
                            color: AppColors.title,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
