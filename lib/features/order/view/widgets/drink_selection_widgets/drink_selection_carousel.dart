import 'package:flutter/material.dart';
import 'package:latte_shop_app/core/widgets/stacked_carousel_widget.dart';
import 'package:latte_shop_app/features/order/data/models/drink.dart';
import 'package:latte_shop_app/features/order/data/models/order.dart';
import 'package:latte_shop_app/features/order/view/form_values/order_form_values.dart';
import 'package:latte_shop_app/features/order/view/screens/drink_size_selection_screen.dart';
import 'package:latte_shop_app/features/order/view/widgets/drink_image_widget.dart';

class DrinkSelectionCarousel extends StatelessWidget {
  const DrinkSelectionCarousel({
    super.key,
    required this.formValues,
  });

  final OrderFormValues formValues;

  @override
  Widget build(BuildContext context) {
    return StackedCarouselWidget(
      controller: formValues.drinkPageController,
      itemCount: Drink.catalog.length,
      itemBuilder: (context, index) {
        final drink = Drink.catalog[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: GestureDetector(
              onTap: () => _onTap(context),
              child: DrinkImageWidget(drink: drink)),
        );
      },
    );
  }

  void _onTap(BuildContext context) {
    final drink = Drink.catalog[formValues.drinkPageController.position.round()];
    formValues.sizeNotifier.value = drink.lowestSizePrice;
    if (formValues.orderNotifier.value.drink != drink) {
      formValues.orderNotifier.value = Order(
        drink: drink,
        sizePrice: formValues.sizeNotifier.value,
      );
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => DrinkSizeSelectionScreen(formValues: formValues),
      ),
    );
  }
}
