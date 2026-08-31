import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latte_shop_app/core/styles/app_colors.dart';
import 'package:latte_shop_app/features/order/data/models/order.dart';

class OrderLineItems extends StatelessWidget {
  const OrderLineItems({
    super.key,
    required this.order,
  });

  final Order order;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      children: [
        _Line(
          name: '${order.drink.name} (${order.sizePrice.size.name})',
          price: order.sizePrice.price,
        ),
        if (order.donut != null)
          _Line(
            name: order.donut!.name,
            price: order.donut!.price,
          ),
         Divider(
          height: 1,
          color: AppColors.mocha.withValues(alpha: 0.2),
        ),
        _Line(
          name: 'Total',
          price: order.totalPrice,
        ),
      ],
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({
    required this.name,
    required this.price,
  });

  final String name;
  final num price;

  @override
  Widget build(BuildContext context) {
    final style = GoogleFonts.lato(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: AppColors.title,
    );

    return Row(
      children: [
        Expanded(child: Text(name, style: style)),
        Text('${price.toStringAsFixed(2)}€', style: style),
      ],
    );
  }
}
