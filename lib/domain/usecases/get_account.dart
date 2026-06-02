import 'package:injectable/injectable.dart';

import '../../core/types/result_types.dart';
import '../entities/account_entity.dart';
import '../repositories/payment_repository.dart';

@injectable
class GetAccount {
  const GetAccount(this._repository);

  final PaymentRepository _repository;

  FutureResult<AccountEntity> call() {
    return _repository.getAccount();
  }
}
