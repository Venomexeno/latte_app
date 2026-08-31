import 'package:flutter/material.dart';
import 'package:latte_shop_app/features/order/view/form_values/order_form_values.dart';
import 'package:latte_shop_app/features/order/view/widgets/drink_size_selection_widgets/continue_button.dart';
import 'package:latte_shop_app/features/order/view/widgets/drink_size_selection_widgets/drink_size_description.dart';
import 'package:latte_shop_app/features/order/view/widgets/drink_size_selection_widgets/drink_size_hero_image.dart';
import 'package:latte_shop_app/features/order/view/widgets/drink_size_selection_widgets/drink_size_price.dart';
import 'package:latte_shop_app/features/order/view/widgets/drink_size_selection_widgets/drink_size_selector.dart';
import 'package:latte_shop_app/features/order/view/widgets/drink_size_selection_widgets/drink_size_title.dart';

class DrinkSizeSelectionScreenBody extends StatelessWidget {
  const DrinkSizeSelectionScreenBody({
    super.key,
    required this.formValues,
  });

  final OrderFormValues formValues;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DrinkSizeTitle(formValues: formValues),
                  const SizedBox(height: 12),
                  DrinkSizeDescription(formValues: formValues),
                ],
              ),
              const Spacer(),
              DrinkSizePrice(formValues: formValues),
              const SizedBox(height: 16),
              DrinkSizeSelector(formValues: formValues),
              const SizedBox(height: 24),
              ContinueButton(formValues: formValues),
            ],
          ),
        ),
        IgnorePointer(child: DrinkSizeHeroImage(formValues: formValues)),
      ],
    );
  }
}
