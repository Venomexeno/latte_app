import 'package:flutter/material.dart';
import 'package:latte_shop_app/features/order/view/form_values/order_form_values.dart';
import 'package:latte_shop_app/features/order/view/widgets/drink_image_widget.dart';

class DonutSelectionHeroImage extends StatelessWidget {
  const DonutSelectionHeroImage({
    super.key,
    required this.formValues,
  });

  final OrderFormValues formValues;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Positioned(
      left: -size.width * 0.5,
      width: size.width,
      height: size.height * 0.5,
      bottom: size.height * 0.25,
      child: Transform.scale(
        scale: 1.36,
        child: DrinkImageWidget(
          drink: formValues.orderNotifier.value.drink,
        ),
      ),
    );
  }
}
