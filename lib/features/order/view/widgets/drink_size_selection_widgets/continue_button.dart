import 'package:flutter/material.dart';
import 'package:latte_shop_app/features/order/data/models/order.dart';
import 'package:latte_shop_app/features/order/view/form_values/order_form_values.dart';
import 'package:latte_shop_app/features/order/view/screens/donut_selection_screen.dart';

class ContinueButton extends StatelessWidget {
  const ContinueButton({
    super.key,
    required this.formValues,
  });

  final OrderFormValues formValues;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: () {
          formValues.orderNotifier.value = Order(
            drink: formValues.orderNotifier.value.drink,
            sizePrice: formValues.sizeNotifier.value,
          );
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => DonutSelectionScreen(formValues: formValues),
            ),
          );
        },
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 52),
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 22),
        ),
        child: const Text('Continue'),
      ),
    );
  }
}
