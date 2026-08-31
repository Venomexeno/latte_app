import 'package:latte_shop_app/features/order/data/enums/size_enum.dart';
import 'package:equatable/equatable.dart';

abstract base class SizePrice extends Equatable {
  final SizeEnum size;
  final double scaleFactor;
  final num price;

  const SizePrice({
    required this.size,
    required this.scaleFactor,
    required this.price,
  });

  @override
  List<Object?> get props => [size, price];
}

final class SmallSizePrice extends SizePrice {
  const SmallSizePrice({
    required super.price,
  }) : super(
          size: SizeEnum.small,
          scaleFactor: 0.85,
        );
}

final class MediumSizePrice extends SizePrice {
  const MediumSizePrice({
    required super.price,
  }) : super(
          size: SizeEnum.medium,
          scaleFactor: 1,
        );
}

final class LargeSizePrice extends SizePrice {
  const LargeSizePrice({
    required super.price,
  }) : super(
          size: SizeEnum.large,
          scaleFactor: 1.15,
        );
}

final class ExtraLargeSizePrice extends SizePrice {
  const ExtraLargeSizePrice({
    required super.price,
  }) : super(
          size: SizeEnum.extraLarge,
          scaleFactor: 1.3,
        );
}