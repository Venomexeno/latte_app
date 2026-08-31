import 'package:flutter/material.dart';
import 'package:latte_shop_app/features/order/view/form_values/order_form_values.dart';
import 'package:latte_shop_app/features/order/view/widgets/drink_size_selection_widgets/drink_size_selection_screen_body.dart';

class DrinkSizeSelectionScreen extends StatelessWidget {
  const DrinkSizeSelectionScreen({
    super.key,
    required this.formValues,
  });

  final OrderFormValues formValues;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: DrinkSizeSelectionScreenBody(formValues: formValues),
    );
  }
}
