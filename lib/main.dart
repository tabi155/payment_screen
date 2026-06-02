import 'package:flutter/material.dart';

import 'core/di/injector.dart';
import 'core/theme/app_theme.dart';
import 'presentation/pages/payment_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  configureDependencies();

  runApp(const DeliveryApp());
}

class DeliveryApp extends StatelessWidget {
  const DeliveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Оплата заказа',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.colorF8F8FB,
        colorSchemeSeed: AppColors.primary,
      ),
      home: const PaymentPage(),
    );
  }
}
