import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latte_shop_app/core/styles/app_colors.dart';
import 'package:latte_shop_app/features/order/view/form_values/order_form_values.dart';
import 'package:latte_shop_app/features/order/view/screens/order_checkout_screen.dart';

class NoThanksButton extends StatelessWidget {
  const NoThanksButton({
    super.key,
    required this.formValues,
  });

  final OrderFormValues formValues;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => _onPressed(context),
      style: TextButton.styleFrom(
        foregroundColor: AppColors.foam,
        backgroundColor: AppColors.espresso,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text(
        'No, thanks!',
        style: GoogleFonts.lato(
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  void _onPressed(BuildContext context) {
    if(formValues.orderNotifier.value.donut != null) {
      formValues.orderNotifier.value = formValues.orderNotifier.value.removeDonut();
    }
    
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => OrderCheckoutScreen(formValues: formValues),
      ),
    );
  }
}
