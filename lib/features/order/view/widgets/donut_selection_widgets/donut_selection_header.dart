import 'package:flutter/material.dart';
import 'package:latte_shop_app/features/order/view/form_values/order_form_values.dart';
import 'package:latte_shop_app/features/order/view/widgets/donut_selection_widgets/donut_selection_prompt.dart';
import 'package:latte_shop_app/features/order/view/widgets/donut_selection_widgets/donut_selection_title.dart';
import 'package:latte_shop_app/features/order/view/widgets/donut_selection_widgets/no_thanks_button.dart';

class DonutSelectionHeader extends StatelessWidget {
  const DonutSelectionHeader({
    super.key,
    required this.formValues,
  });

  final OrderFormValues formValues;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Positioned(
      top: 8,
      left: width * 0.42,
      right: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DonutSelectionTitle(formValues: formValues),
          const SizedBox(height: 10),
          const DonutSelectionPrompt(),
          const SizedBox(height: 12),
          NoThanksButton(formValues: formValues),
        ],
      ),
    );
  }
}
