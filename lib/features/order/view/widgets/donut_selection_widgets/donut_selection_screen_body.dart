import 'package:flutter/material.dart';
import 'package:latte_shop_app/features/order/view/form_values/order_form_values.dart';
import 'package:latte_shop_app/features/order/view/widgets/donut_selection_widgets/donut_selection_header.dart';
import 'package:latte_shop_app/features/order/view/widgets/donut_selection_widgets/donut_selection_hero_image.dart';
import 'package:latte_shop_app/features/order/view/widgets/donut_selection_widgets/donuts_list_view.dart';

class DonutSelectionScreenBody extends StatelessWidget {
  const DonutSelectionScreenBody({
    super.key,
    required this.formValues,
  });

  final OrderFormValues formValues;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        DonutSelectionHeroImage(formValues: formValues),
        Positioned.fill(
          child: DonutsListView(
            formValues: formValues,
          ),
        ),
        DonutSelectionHeader(formValues: formValues),
      ],
    );
  }
}
