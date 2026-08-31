import 'package:flutter/widgets.dart';

final class AssetsHelper {
  static const String classicLatte = 'assets/images/classic_latte.png';
  static const String vanillaLatte = 'assets/images/vanilla_latte.png';
  static const String hazelnutLatte = 'assets/images/hazelnut_latte.png';
  static const String pistachioLatte = 'assets/images/pistachio_latte.png';
  static const String almondLatte = 'assets/images/almond_latte.png';
  static const String coconutLatte = 'assets/images/coconut_latte.png';
  static const String strawberrySprinkle = 'assets/images/donut_1.png';
  static const String chocolateJelly = 'assets/images/donut_2.png';
  static const String blueSprinkle = 'assets/images/donut_3.png';
  static const String doubleChocolate = 'assets/images/donut_4.png';
  static const String rainbowStack = 'assets/images/donut_5.png';

  static const List<String> all = [
    classicLatte,
    vanillaLatte,
    hazelnutLatte,
    pistachioLatte,
    almondLatte,
    coconutLatte,
    strawberrySprinkle,
    chocolateJelly,
    blueSprinkle,
    doubleChocolate,
    rainbowStack,
  ];

  static Future<void> precacheAll(BuildContext context) async {
    await Future.wait([
      for (final path in all) precacheImage(AssetImage(path), context),
    ]);
  }
}
