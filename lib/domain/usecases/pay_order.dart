import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../core/types/result_types.dart';
import '../entities/payment_method.dart';
import '../repositories/payment_repository.dart';

@injectable
class PayOrder {
  const PayOrder(this._repository);

  final PaymentRepository _repository;

  FutureResult<void> call(PayOrderParams params) {
    return _repository.pay(
      orderId: params.orderId,
      method: params.method,
      totalSum: params.totalSum,
      requisite: params.requisite,
    );
  }
}

class PayOrderParams extends Equatable {
  const PayOrderParams({required this.orderId, required this.method, required this.totalSum, this.requisite});

  final String orderId;
  final PaymentMethod method;
  final int totalSum;
  final String? requisite;

  @override
  List<Object?> get props => [orderId, method, totalSum, requisite];
}
