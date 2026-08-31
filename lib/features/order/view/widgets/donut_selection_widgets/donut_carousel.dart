import 'package:flutter/material.dart';
import 'package:latte_shop_app/core/widgets/scaled_stack_carousel.dart';
import 'package:latte_shop_app/features/order/data/models/donut.dart';
import 'package:latte_shop_app/features/order/view/widgets/donut_image_widget.dart';

class DonutCarousel extends StatelessWidget {
  const DonutCarousel({
    super.key,
    required this.controller,
  });

  final ScaledStackCarouselController controller;

  @override
  Widget build(BuildContext context) {
    return ScaledStackCarousel(
      controller: controller,
      itemCount: Donut.catalog.length,
      scale: 1.7,
      itemBuilder: (context, index) {
        return DonutImageWidget(
          donut: Donut.catalog[index],
          fit: BoxFit.fitHeight,
        );
      },
    );
  }
}
