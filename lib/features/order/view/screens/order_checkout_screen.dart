import 'package:flutter/material.dart';
import 'package:latte_shop_app/features/order/view/form_values/order_form_values.dart';
import 'package:latte_shop_app/features/order/view/widgets/order_checkout_widgets/order_checkout_screen_body.dart';

class OrderCheckoutScreen extends StatelessWidget {
  const OrderCheckoutScreen({
    super.key,
    required this.formValues,
  });

  final OrderFormValues formValues;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      ),
      body: OrderCheckoutScreenBody(formValues: formValues),
    );
  }
}
