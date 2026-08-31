import 'package:flutter/material.dart';
import 'package:latte_shop_app/features/order/data/models/drink.dart';

class DrinkImageWidget extends StatelessWidget {
  final Drink drink;
  final double? height;

  const DrinkImageWidget({super.key, required this.drink, this.height});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: drink.heroTag,
      child: Image.asset(
        drink.assetPath,
        fit: BoxFit.contain,
        height: height,
        alignment: Alignment.center,
        filterQuality: FilterQuality.high,
      ),
    );
  }
}
