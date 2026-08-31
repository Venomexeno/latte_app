import 'package:flutter/material.dart';
import 'package:latte_shop_app/core/widgets/stacked_carousel_widget.dart';
import 'package:latte_shop_app/features/order/view/widgets/drink_selection_widgets/drink_name.dart';
import 'package:latte_shop_app/features/order/view/widgets/drink_selection_widgets/drink_price.dart';

class DrinkSelectionHeader extends StatelessWidget {
  const DrinkSelectionHeader({
    super.key,
    required this.controller,
  });

  final StackedCarouselController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 48),
      child: Column(
        children: [
          DrinkName(controller: controller),
          const SizedBox(height: 8),
          DrinkPrice(controller: controller),
        ],
      ),
    );
  }
}
