import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latte_shop_app/core/styles/app_colors.dart';
import 'package:latte_shop_app/features/order/data/models/size_price.dart';
import 'package:latte_shop_app/features/order/view/form_values/order_form_values.dart';

class DrinkSizeSelector extends StatelessWidget {
  const DrinkSizeSelector({
    super.key,
    required this.formValues,
  });

  final OrderFormValues formValues;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: formValues.sizeNotifier,
      builder: (context, selectedSize, child) {
        final drink = formValues.orderNotifier.value.drink;
        return Row(
          children: [
            for (final sizePrice in drink.sizePrices) ...[
              _SizeChip(
                sizePrice: sizePrice,
                selected: sizePrice.size == selectedSize.size,
                onTap: () {
                  if (sizePrice.size == selectedSize.size) {
                    return;
                  }
                  formValues.sizeNotifier.value = sizePrice;
                },
              ),
              const SizedBox(width: 10),
            ],
          ],
        );
      },
    );
  }
}

class _SizeChip extends StatelessWidget {
  const _SizeChip({
    required this.sizePrice,
    required this.selected,
    required this.onTap,
  });

  final SizePrice sizePrice;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.espresso : AppColors.foam,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(
          color: selected ? AppColors.espresso : AppColors.roast,
          width: 1.2,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: SizedBox(
          width: 48,
          height: 48,
          child: Center(
            child: Text(
              sizePrice.size.shortName,
              style: GoogleFonts.lato(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: selected ? AppColors.foam : AppColors.title,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
