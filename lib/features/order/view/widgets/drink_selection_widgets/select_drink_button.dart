import 'package:flutter/material.dart';
import 'package:latte_shop_app/features/order/data/models/drink.dart';
import 'package:latte_shop_app/features/order/data/models/order.dart';
import 'package:latte_shop_app/features/order/view/form_values/order_form_values.dart';
import 'package:latte_shop_app/features/order/view/screens/drink_size_selection_screen.dart';

class SelectDrinkButton extends StatelessWidget {
  const SelectDrinkButton({
    super.key,
    required this.formValues,
  });

  final OrderFormValues formValues;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24, left: 12, right: 24, top: 20),
      child: FilledButton(
        onPressed: () {
          final lastIndex = Drink.catalog.length - 1;
          final index = formValues.drinkPageController.position.round().clamp(0, lastIndex);
          final drink = Drink.catalog[index];

          formValues.sizeNotifier.value = drink.lowestSizePrice;
          
          formValues.orderNotifier.value = Order(
            drink: drink,
            sizePrice: formValues.sizeNotifier.value,
          );

          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => DrinkSizeSelectionScreen(formValues: formValues),
            ),
          );
        },
        child: const Text('Select drink'),
      ),
    );
  }
}
