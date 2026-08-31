import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latte_shop_app/core/styles/app_colors.dart';
import 'package:latte_shop_app/core/widgets/scaled_stack_carousel.dart';
import 'package:latte_shop_app/features/order/data/models/donut.dart';

class DonutName extends StatelessWidget {
  const DonutName({
    super.key,
    required this.controller,
  });

  final ScaledStackCarouselController controller;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return SizedBox(
          height: 80,
          width: width,
          child: ClipRect(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                for (int index = 0; index < Donut.catalog.length; index++)
                  Positioned(
                    left: (index - controller.visualPosition) * width,
                    top: 0,
                    width: width,
                    height: 80,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 220, right: 20),
                      child: Text(
                        Donut.catalog[index].name,
                        textAlign: TextAlign.right,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.montserrat(
                          fontSize: 24,
                          fontWeight: FontWeight.w500,
                          height: 1.1,
                          color: AppColors.title.withValues(alpha: 0.8),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
