import 'package:flutter/material.dart';
import 'package:latte_shop_app/features/order/data/models/donut.dart';

class DonutImageWidget extends StatelessWidget {
  final Donut donut;
  final double? height;
  final BoxFit fit;

  const DonutImageWidget({
    super.key,
    required this.donut,
    this.height,
    this.fit = BoxFit.contain,
  });

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: donut.heroTag,
      child: Image.asset(
        donut.assetPath,
        fit: fit,
        height: height,
        alignment: Alignment.center,
        filterQuality: FilterQuality.high,
      ),
    );
  }
}
