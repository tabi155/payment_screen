import '../../core/types/result_types.dart';
import '../entities/account_entity.dart';
import '../entities/order_details_entity.dart';
import '../entities/payment_method.dart';

abstract class PaymentRepository {
  FutureResult<OrderDetailsEntity> getOrderDetails(String orderId);

  FutureResult<AccountEntity> getAccount();

  FutureResult<void> pay({
    required String orderId,
    required PaymentMethod method,
    required int totalSum,
    String? requisite,
  });
}
