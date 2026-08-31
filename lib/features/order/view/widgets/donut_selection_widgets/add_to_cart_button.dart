import 'package:flutter/material.dart';
import 'package:latte_shop_app/core/styles/app_colors.dart';
import 'package:latte_shop_app/features/order/view/form_values/order_form_values.dart';

class AddToCartButton extends StatelessWidget {
  const AddToCartButton({
    super.key,
    required this.formValues,
  });

  final OrderFormValues formValues;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: FilledButton.icon(
        onPressed: () {
          final order = formValues.orderNotifier.value;
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                behavior: SnackBarBehavior.floating,
                backgroundColor: AppColors.espresso,
                content: Text(
                  'Added ${order.drink.name} (${order.sizePrice.size.name})',
                  style: const TextStyle(color: AppColors.foam),
                ),
              ),
            );
        },
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 52),
          padding: const EdgeInsets.symmetric(horizontal: 22),
        ),
        icon: const Icon(Icons.shopping_bag_outlined, size: 18),
        label: const Text('Add to Cart'),
      ),
    );
  }
}
