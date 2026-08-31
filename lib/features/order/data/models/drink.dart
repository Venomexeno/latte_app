import 'package:latte_shop_app/core/helpers/assets_helper.dart';
import 'package:latte_shop_app/features/order/data/models/size_price.dart';
import 'package:equatable/equatable.dart';

abstract base class Drink extends Equatable {
  final int id;
  final String name;
  final String description;
  final String assetPath;
  final List<SizePrice> sizePrices;

  SizePrice get lowestSizePrice => sizePrices.first;

  String get heroTag => 'drink-hero-$id';

  const Drink({
    required this.id,
    required this.name,
    required this.description,
    required this.assetPath,
    required this.sizePrices,
  });

  static const List<Drink> catalog = [
    ClassicLatte(),
    VanillaLatte(),
    HazelnutLatte(),
    PistachioLatte(),
    AlmondLatte(),
    CoconutLatte(),
  ];

  @override
  List<Object?> get props => [name, description, assetPath, sizePrices];
}

final class ClassicLatte extends Drink {
  const ClassicLatte()
      : super(
          id: 1,
          name: 'Classic Latte',
          description:
              'A balanced espresso shot poured over steamed milk, finished with a thin silk of foam. Smooth, warm, and easy to drink from the first sip to the last. The house classic when you just want a proper latte.',
          assetPath: AssetsHelper.classicLatte,
          sizePrices: const [
            SmallSizePrice(price: 4),
            MediumSizePrice(price: 4.75),
            LargeSizePrice(price: 5.5),
          ],
        );
}

final class VanillaLatte extends Drink {
  const VanillaLatte()
      : super(
          id: 2,
          name: 'Vanilla Latte',
          description:
              'Our classic latte lifted with a mellow vanilla syrup that melts into the milk. Sweet without being heavy, with a soft aroma that stays on the finish. A comfort cup if you like dessert notes in your coffee.',
          assetPath: AssetsHelper.vanillaLatte,
          sizePrices: const [
            MediumSizePrice(price: 5.25),
            LargeSizePrice(price: 6),
            ExtraLargeSizePrice(price: 7),
          ],
        );
}

final class HazelnutLatte extends Drink {
  const HazelnutLatte()
      : super(
          id: 3,
          name: 'Hazelnut Latte',
          description:
              'Espresso and steamed milk with toasted hazelnut syrup for a nutty, slightly sweet cup. The roast stays clear under the syrup, so it never tastes candy-like. Best when you want something richer than a plain latte.',
          assetPath: AssetsHelper.hazelnutLatte,
          sizePrices: const [
            SmallSizePrice(price: 4.75),
            MediumSizePrice(price: 5.5),
            LargeSizePrice(price: 6.25),
          ],
        );
}

final class PistachioLatte extends Drink {
  const PistachioLatte()
      : super(
          id: 4,
          name: 'Pistachio Latte',
          description:'Creamy pistachio syrup folded into espresso and milk for a round, almost buttery sip. The nut flavor sits on top of the foam and lingers a little after each drink. A richer latte if you like something a bit more special.',
          assetPath: AssetsHelper.pistachioLatte,
          sizePrices: const [
            SmallSizePrice(price: 5.5),
            MediumSizePrice(price: 6.25),
            LargeSizePrice(price: 7),
          ],
        );
}

final class AlmondLatte extends Drink {
  const AlmondLatte()
      : super(
          id: 5,
          name: 'Almond Latte',
          description:
              'Espresso and milk with a light almond syrup that adds a clean, nutty finish. Less sweet than vanilla, with a dry edge that keeps the coffee in front. Easy to drink if you want flavor without a heavy cup.',
          assetPath: AssetsHelper.almondLatte,
          sizePrices: const [
            SmallSizePrice(price: 5),
            MediumSizePrice(price: 5.75),
            LargeSizePrice(price: 6.5),
          ],
        );
}

final class CoconutLatte extends Drink {
  const CoconutLatte()
      : super(
          id: 6,
          name: 'Coconut Latte',
          description:
              'Espresso, steamed milk, and coconut syrup for a tropical, slightly creamy cup. The coconut comes through on the foam first, then the espresso catches up on the swallow. Light enough for warm days, still full enough to feel like a latte.',
          assetPath: AssetsHelper.coconutLatte,
          sizePrices: const [
            SmallSizePrice(price: 5),
            MediumSizePrice(price: 5.75),
            LargeSizePrice(price: 6.5),
          ],
        );
}
