import '../../domain/entities/payment_method.dart';
import '../models/account_model.dart';
import '../models/order_details_model.dart';

abstract interface class PaymentDataSource {
  Future<OrderDetailsModel> getOrderDetails(String orderId);

  Future<AccountModel> getAccount();

  Future<void> pay({
    required String orderId,
    required PaymentMethod method,
    required int totalSum,
    String? requisite,
  });
}
