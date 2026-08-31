import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latte_shop_app/core/styles/app_colors.dart';
import 'package:latte_shop_app/features/order/view/form_values/order_form_values.dart';

class DonutSelectionDescription extends StatelessWidget {
  const DonutSelectionDescription({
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
            fontSize: 13,
            height: 1.45,
            color: AppColors.price,
          ),
        );
      },
    );
  }
}
