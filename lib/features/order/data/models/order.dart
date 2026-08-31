import 'package:equatable/equatable.dart';
import 'package:latte_shop_app/features/order/data/models/donut.dart';
import 'package:latte_shop_app/features/order/data/models/drink.dart';
import 'package:latte_shop_app/features/order/data/models/size_price.dart';

class Order extends Equatable {
  final Drink drink;
  final SizePrice sizePrice;
  final Donut? donut;

  const Order({
    required this.drink,
    required this.sizePrice,
    this.donut,
  });

  Order addDonut(Donut donut) => _copyWith(donut: donut);

  Order removeDonut() => _copyWith(donut: null);

  Order _copyWith({
    Drink? drink,
    SizePrice? sizePrice,
    Donut? donut,
  }) => Order(
    drink: drink ?? this.drink,
    sizePrice: sizePrice ?? this.sizePrice,
    donut: donut,
  );

  num get totalPrice => sizePrice.price + (donut?.price ?? 0);

  @override
  List<Object?> get props => [drink, sizePrice, donut];
}
