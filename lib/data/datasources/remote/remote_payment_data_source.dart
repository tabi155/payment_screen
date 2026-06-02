import 'package:injectable/injectable.dart';

import '../../../core/error/failures.dart';
import '../../../core/network/http_client.dart';
import '../../../domain/entities/payment_method.dart';
import '../../models/account_model.dart';
import '../../models/order_details_model.dart';
import '../payment_data_source.dart';

@Environment('remote')
@Injectable(as: PaymentDataSource)
class RemotePaymentDataSource implements PaymentDataSource {
  const RemotePaymentDataSource(this._client);

  final HttpClient _client;

  @override
  Future<OrderDetailsModel> getOrderDetails(String orderId) async {
    final response = await _client.get('order/details/$orderId');
    return OrderDetailsModel.fromJson(response.data);
  }

  @override
  Future<AccountModel> getAccount() async {
    final response = await _client.get('user/account');

    final hasBalance = response.data.containsKey('balance') && response.data.containsKey('id');
    if (response.statusCode == 404 || !hasBalance) {
      throw Failure(message: response.data['message'] as String? ?? 'Аккаунт отсутствует');
    }
    return AccountModel.fromJson(response.data);
  }

  @override
  Future<void> pay({
    required String orderId,
    required PaymentMethod method,
    required int totalSum,
    String? requisite,
  }) async {
    final body = <String, dynamic>{'totalSum': totalSum};

    if (method != PaymentMethod.cash) {
      body['requisite'] = requisite;
    }

    final path = switch (method) {
      PaymentMethod.oDengi => 'order-payment/by-odengi/$orderId',
      PaymentMethod.mbank => 'order-payment/by-mbank/$orderId',
      PaymentMethod.account => 'order-payment/by-account/$orderId',
      PaymentMethod.cash => 'order-payment/by-cash/$orderId',
    };
    final response = await _client.post<dynamic>(path, data: body);
    if (response.statusCode == 200) {
      return;
    } else {
      throw Failure(message: 'Ошибка платежа');
    }
  }
}
