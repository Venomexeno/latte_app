import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latte_shop_app/core/styles/app_colors.dart';
import 'package:latte_shop_app/features/order/view/form_values/order_form_values.dart';

class DonutSelectionPrice extends StatelessWidget {
  const DonutSelectionPrice({
    super.key,
    required this.formValues,
  });

  final OrderFormValues formValues;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: formValues.orderNotifier,
      builder: (context, order, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${order.sizePrice.price.toStringAsFixed(2)}€',
              style: GoogleFonts.playfairDisplay(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: AppColors.title,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  order.sizePrice.size.name,
                  style: GoogleFonts.lato(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.price,
                  ),
                ),
                const SizedBox(width: 6),
                const Icon(
                  Icons.local_cafe_outlined,
                  size: 14,
                  color: AppColors.price,
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
