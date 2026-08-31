import 'package:flutter/material.dart';
import 'package:latte_shop_app/app/mobile_app_frame.dart';
import 'package:latte_shop_app/core/styles/app_theme.dart';
import 'package:latte_shop_app/features/order/view/screens/drink_selection_screen.dart';

class LatteShopApp extends StatelessWidget {
  const LatteShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Latte Shop',
      theme: AppTheme.light(),
      builder: (context, child) {
        return MobileAppFrame(child: child ?? const SizedBox.shrink());
      },
      home: const DrinkSelectionScreen(),
    );
  }
}
