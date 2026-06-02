import 'package:injectable/injectable.dart';

import '../../core/types/result_types.dart';
import '../../core/utils/extensions.dart';
import '../../domain/entities/account_entity.dart';
import '../../domain/entities/order_details_entity.dart';
import '../../domain/entities/payment_method.dart';
import '../../domain/repositories/payment_repository.dart';
import '../datasources/payment_data_source.dart';

@LazySingleton(as: PaymentRepository)
class PaymentRepositoryImpl implements PaymentRepository {
  PaymentRepositoryImpl(this._dataSource);

  final PaymentDataSource _dataSource;

  @override
  FutureResult<OrderDetailsEntity> getOrderDetails(String orderId) {
    return _dataSource
        .getOrderDetails(orderId)
        .then((model) => model.toEntity())
        .toEither();
  }

  @override
  FutureResult<AccountEntity> getAccount() {
    return _dataSource.getAccount().then((model) => model.toEntity()).toEither();
  }

  @override
  FutureResult<void> pay({
    required String orderId,
    required PaymentMethod method,
    required int totalSum,
    String? requisite,
  }) {
    return _dataSource
        .pay(
          orderId: orderId,
          method: method,
          totalSum: totalSum,
          requisite: requisite,
        )
        .toEither();
  }
}
