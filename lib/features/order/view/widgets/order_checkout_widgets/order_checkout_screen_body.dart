import 'package:flutter/material.dart';
import 'package:latte_shop_app/features/order/view/form_values/order_form_values.dart';
import 'package:latte_shop_app/features/order/view/widgets/order_checkout_widgets/checkout_button.dart';
import 'package:latte_shop_app/features/order/view/widgets/order_checkout_widgets/order_checkout_title.dart';
import 'package:latte_shop_app/features/order/view/widgets/order_checkout_widgets/order_line_items.dart';
import 'package:latte_shop_app/features/order/view/widgets/order_checkout_widgets/order_preview_stack.dart';

class OrderCheckoutScreenBody extends StatelessWidget {
  const OrderCheckoutScreenBody({
    super.key,
    required this.formValues,
  });

  final OrderFormValues formValues;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: formValues.orderNotifier,
      builder: (context, order, child) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const OrderCheckoutTitle(),
              const SizedBox(height: 28),
              OrderLineItems(order: order),
              const Spacer(),
              OrderPreviewStack(order: order),
              const Spacer(),
              CheckoutButton(order: order),
            ],
          ),
        );
      },
    );
  }
}
