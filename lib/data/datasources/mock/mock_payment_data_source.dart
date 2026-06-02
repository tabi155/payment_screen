import 'package:injectable/injectable.dart';

import '../../../core/error/failures.dart';
import '../../../domain/entities/payment_method.dart';
import '../../models/account_model.dart';
import '../../models/order_details_model.dart';
import '../payment_data_source.dart';

@Environment('mock')
@Injectable(as: PaymentDataSource)
class MockPaymentDataSource implements PaymentDataSource {
  const MockPaymentDataSource();

  @override
  Future<OrderDetailsModel> getOrderDetails(String orderId) async {
    await Future<void>.delayed(Duration(milliseconds: 600));
    return OrderDetailsModel.fromJson(_orderJson);
  }

  @override
  Future<AccountModel> getAccount() async {
    await Future<void>.delayed(Duration(milliseconds: 600));

    return AccountModel.fromJson(const {
      'id': '18182920202',
      'balance': 300,
    });
  }

  @override
  Future<void> pay({
    required String orderId,
    required PaymentMethod method,
    required int totalSum,
    String? requisite,
  }) async {
    await Future<void>.delayed(Duration(milliseconds: 600));

    if (method == PaymentMethod.account && totalSum > 300) {
      throw const Failure(message: 'Недостаточно средств');
    }
  }

  static const Map<String, dynamic> _orderJson = {
    'availablePaymentMethods': ['O_DENGI', 'MBANK', 'ACCOUNT', 'CASH'],
    'deliveryCost': 190,
    'products': [
      {
        'name': 'Бургер',
        'price': 200,
        'count': 1,
        'extraIngredients': [
          {
            'ingredientName': 'Сыр',
            'count': 1,
            'ingredientPrice': 30,
          }
        ],
      },
      {
        'name': 'Картошка фри',
        'count': 1,
        'price': 150,
      },
    ],
  };
}
