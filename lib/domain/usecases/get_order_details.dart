import 'package:injectable/injectable.dart';

import '../../core/types/result_types.dart';
import '../entities/order_details_entity.dart';
import '../repositories/payment_repository.dart';

@injectable
class GetOrderDetails {
  const GetOrderDetails(this._repository);

  final PaymentRepository _repository;

  FutureResult<OrderDetailsEntity> call(String orderId) {
    return _repository.getOrderDetails(orderId);
  }
}
