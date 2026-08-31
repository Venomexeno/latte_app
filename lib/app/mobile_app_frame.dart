import 'package:flutter/material.dart';
import 'package:latte_shop_app/core/styles/app_colors.dart';

class MobileAppFrame extends StatelessWidget {
  const MobileAppFrame({
    super.key,
    required this.child,
  });

  static const Size phoneSize = Size(390, 844);
  static const double _maxPhoneWidth = 480;
  static const double _maxPhoneHeight = 950;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final size = mediaQuery.size;
    final isPhone =
        size.width <= _maxPhoneWidth && size.height <= _maxPhoneHeight;

    if (isPhone) return child;

    return ColoredBox(
      color: AppColors.espresso,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: FittedBox(
            child: Container(
              width: phoneSize.width,
              height: phoneSize.height,
              decoration: BoxDecoration(
                color: AppColors.scaffold,
                borderRadius: BorderRadius.circular(40),
                border: Border.all(
                  color: AppColors.roast,
                  width: 3,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.35),
                    blurRadius: 40,
                    offset: const Offset(0, 18),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: MediaQuery(
                  data: mediaQuery.copyWith(size: phoneSize),
                  child: child,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
