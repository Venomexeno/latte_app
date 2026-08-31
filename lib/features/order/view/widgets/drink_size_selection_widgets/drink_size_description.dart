import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latte_shop_app/core/styles/app_colors.dart';
import 'package:latte_shop_app/features/order/view/form_values/order_form_values.dart';

class DrinkSizeDescription extends StatelessWidget {
  const DrinkSizeDescription({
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
          order.drink.description,
          style: GoogleFonts.lato(
            fontSize: 14,
            height: 1.45,
            color: AppColors.price,
          ),
        );
      },
    );
  }
}
