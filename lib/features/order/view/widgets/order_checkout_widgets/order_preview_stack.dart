import 'package:flutter/material.dart';
import 'package:latte_shop_app/features/order/data/models/order.dart';
import 'package:latte_shop_app/features/order/view/widgets/donut_image_widget.dart';
import 'package:latte_shop_app/features/order/view/widgets/drink_image_widget.dart';

class OrderPreviewStack extends StatelessWidget {
  const OrderPreviewStack({
    super.key,
    required this.order,
  });

  final Order order;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;

    return Center(
      child: SizedBox(
        height: height * 0.55,
        width: double.infinity,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            DrinkImageWidget(
              drink: order.drink,
              height: height * 0.52,
            ),
            if (order.donut != null)
              Positioned(
                right: -20,
                bottom: -25,
                child: DonutImageWidget(
                  donut: order.donut!,
                  height: height * 0.3,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
