import 'package:equatable/equatable.dart';
import 'package:latte_shop_app/core/helpers/assets_helper.dart';

abstract base class Donut extends Equatable {
  final int id;
  final String name;
  final String assetPath;
  final num price;

  String get heroTag => 'donut-hero-$id';

  const Donut({
    required this.id,
    required this.name,
    required this.assetPath,
    required this.price,
  });

  static const List<Donut> catalog = [
    StrawberrySprinkle(),
    ChocolateJelly(),
    BlueSprinkle(),
    DoubleChocolate(),
    RainbowStack(),
  ];

  @override
  List<Object?> get props => [id, name, assetPath, price];
}

final class StrawberrySprinkle extends Donut {
  const StrawberrySprinkle()
      : super(
          id: 1,
          name: 'Strawberry Sprinkle',
          assetPath: AssetsHelper.strawberrySprinkle,
          price: 2.5,
        );
}

final class ChocolateJelly extends Donut {
  const ChocolateJelly()
      : super(
          id: 2,
          name: 'Chocolate Jelly',
          assetPath: AssetsHelper.chocolateJelly,
          price: 2.75,
        );
}

final class BlueSprinkle extends Donut {
  const BlueSprinkle()
      : super(
          id: 3,
          name: 'Blue Sprinkle',
          assetPath: AssetsHelper.blueSprinkle,
          price: 2.5,
        );
}

final class DoubleChocolate extends Donut {
  const DoubleChocolate()
      : super(
          id: 4,
          name: 'Double Chocolate',
          assetPath: AssetsHelper.doubleChocolate,
          price: 3,
        );
}

final class RainbowStack extends Donut {
  const RainbowStack()
      : super(
          id: 5,
          name: 'Rainbow Stack',
          assetPath: AssetsHelper.rainbowStack,
          price: 3.25,
        );
}
