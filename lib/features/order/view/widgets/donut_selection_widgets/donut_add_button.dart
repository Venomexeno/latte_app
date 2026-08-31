import 'package:flutter/material.dart';
import 'package:latte_shop_app/core/styles/app_colors.dart';
import 'package:latte_shop_app/features/order/data/models/donut.dart';
import 'package:latte_shop_app/features/order/view/form_values/order_form_values.dart';
import 'package:latte_shop_app/features/order/view/screens/order_checkout_screen.dart';

class DonutAddButton extends StatelessWidget {
  final OrderFormValues formValues;
  const DonutAddButton({super.key, required this.formValues});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;

    return Positioned(
      right: 60,
      bottom: height * 0.10,
      child: ElevatedButton(
        onPressed: () => _onPressed(context),
        style: ElevatedButton.styleFrom(
          shape: const CircleBorder(),
          elevation: 10,
          backgroundColor: Colors.white,
          padding: const EdgeInsets.all(8),
        ),
        child: const Icon(
          Icons.add,
          color: AppColors.title,
          size: 32,
        ),
      ),
    );
  }

  void _onPressed(BuildContext context) {
    final donut =
        Donut.catalog[formValues.donutCarouselController.selectedIndex];
    formValues.orderNotifier.value =
        formValues.orderNotifier.value.addDonut(donut);
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => OrderCheckoutScreen(formValues: formValues),
      ),
    );
  }
}
