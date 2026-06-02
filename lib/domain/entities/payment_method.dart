import 'package:test_project/core/icons/app_icons.dart';

enum PaymentMethod {
  oDengi('O_DENGI', 'О!Деньги', AppIcons.oDengi),
  mbank('MBANK', 'MBank', AppIcons.mbankk),
  account('ACCOUNT', 'Внутренний кошелек', AppIcons.user),
  cash('CASH', 'Наличные', AppIcons.cash);

  const PaymentMethod(this.apiValue, this.title, this.icon);

  final String apiValue;
  final String title;
  final String icon;

  static PaymentMethod? fromApi(String value) {
    return PaymentMethod.values.firstWhere((e) => e.apiValue == value, orElse: () => PaymentMethod.cash);
  }
}
