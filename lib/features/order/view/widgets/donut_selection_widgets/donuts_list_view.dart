import 'package:flutter/material.dart';
import 'package:latte_shop_app/features/order/view/form_values/order_form_values.dart';
import 'package:latte_shop_app/features/order/view/widgets/donut_selection_widgets/donut_add_button.dart';
import 'package:latte_shop_app/features/order/view/widgets/donut_selection_widgets/donut_carousel.dart';
import 'package:latte_shop_app/features/order/view/widgets/donut_selection_widgets/donut_name.dart';
import 'package:latte_shop_app/features/order/view/widgets/donut_selection_widgets/donut_price.dart';

class DonutsListView extends StatelessWidget {
  final OrderFormValues formValues;
  
  const DonutsListView({
    super.key,
    required this.formValues,
  });


  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        IgnorePointer(
          child: Align(
            alignment: Alignment.bottomCenter + const Alignment(0, -1.2),
            child: SizedBox(
              width: width,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  DonutPrice(controller: formValues.donutCarouselController),
                  const SizedBox(height: 15),
                  DonutName(controller: formValues.donutCarouselController),
                ],
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: DonutCarousel(controller: formValues.donutCarouselController),
        ),
        DonutAddButton(formValues: formValues),
      ],
    );
  }
}
