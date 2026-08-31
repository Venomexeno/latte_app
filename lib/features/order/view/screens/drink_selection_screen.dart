import 'package:flutter/material.dart';
import 'package:latte_shop_app/features/order/view/form_values/order_form_values.dart';
import 'package:latte_shop_app/features/order/view/widgets/drink_selection_widgets/drink_selection_screen_body.dart';

class DrinkSelectionScreen extends StatefulWidget {
  const DrinkSelectionScreen({super.key});

  @override
  State<DrinkSelectionScreen> createState() => DrinkSelectionScreenState();
}

class DrinkSelectionScreenState extends State<DrinkSelectionScreen> {
  late final OrderFormValues formValues;

  @override
  void initState() {
    super.initState();
    formValues = OrderFormValues()..init(this);
  }

  @override
  void dispose() {
    formValues.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: DrinkSelectionScreenBody(formValues: formValues),
    );
  }
}
