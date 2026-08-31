import 'package:flutter/material.dart';
import 'package:latte_shop_app/features/order/view/form_values/order_form_values.dart';
import 'package:latte_shop_app/features/order/view/widgets/drink_image_widget.dart';

class DrinkSizeHeroImage extends StatelessWidget {
  const DrinkSizeHeroImage({
    super.key,
    required this.formValues,
  });

  final OrderFormValues formValues;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height * 0.62;

    return Align(
      alignment: Alignment.bottomRight,
      child: Transform.translate(
        offset: Offset(150, 120),
        child: ValueListenableBuilder(
          valueListenable: formValues.sizeNotifier,
          builder: (context, sizePrice, child) {
            final drink = formValues.orderNotifier.value.drink;
            return AnimatedScale(
              scale: sizePrice.scaleFactor,
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutCubic,
              alignment: Alignment.bottomCenter,
              child: DrinkImageWidget(drink: drink, height: height),
            );
          },
        ),
      ),
    );
  }
}
