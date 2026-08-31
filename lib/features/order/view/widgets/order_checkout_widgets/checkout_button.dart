import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latte_shop_app/core/styles/app_colors.dart';
import 'package:latte_shop_app/features/order/data/models/order.dart';

class CheckoutButton extends StatelessWidget {
  const CheckoutButton({
    super.key,
    required this.order,
  });

  final Order order;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: () {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              behavior: SnackBarBehavior.floating,
              backgroundColor: AppColors.espresso,
              content: Text(
                'Checked out ${order.totalPrice.toStringAsFixed(2)}€',
                style: const TextStyle(color: AppColors.foam),
              ),
            ),
          );
      },
      icon: const Icon(Icons.shopping_bag_outlined, size: 20),
      label: Text(
        'Checkout  ${order.totalPrice.toStringAsFixed(2)}€',
        style: GoogleFonts.lato(
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
