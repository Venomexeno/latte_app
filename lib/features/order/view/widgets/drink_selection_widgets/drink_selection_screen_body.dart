import 'package:flutter/material.dart';
import 'package:latte_shop_app/features/order/view/form_values/order_form_values.dart';
import 'package:latte_shop_app/features/order/view/widgets/drink_selection_widgets/drink_selection_carousel.dart';
import 'package:latte_shop_app/features/order/view/widgets/drink_selection_widgets/drink_selection_header.dart';

class DrinkSelectionScreenBody extends StatelessWidget {
  const DrinkSelectionScreenBody({
    super.key,
    required this.formValues,
  });

  final OrderFormValues formValues;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DrinkSelectionHeader(controller: formValues.drinkPageController),
        const SizedBox(height: 48),
        Expanded(
          child: DrinkSelectionCarousel(formValues: formValues),
        ),
      ],
    );
  }
}
