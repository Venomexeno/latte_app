import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latte_shop_app/core/styles/app_colors.dart';
import 'package:latte_shop_app/features/order/view/form_values/order_form_values.dart';

class DonutSelectionTitle extends StatelessWidget {
  const DonutSelectionTitle({
    super.key,
    required this.formValues,
  });

  final OrderFormValues formValues;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: formValues.orderNotifier,
      builder: (context, order, child) {
        return Text(
          order.drink.name,
          style: GoogleFonts.playfairDisplay(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            height: 1.15,
            color: AppColors.title,
          ),
        );
      },
    );
  }
}
