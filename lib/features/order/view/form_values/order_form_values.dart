import 'package:flutter/material.dart';
import 'package:latte_shop_app/core/models/form_values.dart';
import 'package:latte_shop_app/core/widgets/scaled_stack_carousel.dart';
import 'package:latte_shop_app/core/widgets/stacked_carousel_widget.dart';
import 'package:latte_shop_app/features/order/data/models/donut.dart';
import 'package:latte_shop_app/features/order/data/models/drink.dart';
import 'package:latte_shop_app/features/order/data/models/order.dart';
import 'package:latte_shop_app/features/order/data/models/size_price.dart';
import 'package:latte_shop_app/features/order/view/screens/drink_selection_screen.dart';

final class OrderFormValues extends FormValues {
  late final ValueNotifier<Order> orderNotifier;
  late final StackedCarouselController drinkPageController;
  late final ScaledStackCarouselController donutCarouselController;
  late final ValueNotifier<SizePrice> sizeNotifier;

  @override
  Set<Object?> get encapsulatedObjects => {
        drinkPageController,
        donutCarouselController,
        orderNotifier,
        sizeNotifier,
      };

  @override
  void init(covariant DrinkSelectionScreenState screenState) {
    drinkPageController = StackedCarouselController();
    donutCarouselController = ScaledStackCarouselController(
      itemCount: Donut.catalog.length,
      initialIndex: 0,
    );

    final drink = Drink.catalog[drinkPageController.position.floor()];

    sizeNotifier = ValueNotifier(drink.lowestSizePrice);

    orderNotifier = ValueNotifier(
      Order(
        drink: drink,
        sizePrice: sizeNotifier.value,
      ),
    );
  }
}
