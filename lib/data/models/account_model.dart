import '../../core/error/failures.dart';
import '../../domain/entities/account_entity.dart';

class AccountModel {
  const AccountModel({
    this.id,
    this.balance,
  });

  final String? id;
  final int? balance;

  factory AccountModel.fromJson(Map<String, dynamic> json) {
    return AccountModel(
      id: json['id'] as String?,
      balance: json['balance'] as int?,
    );
  }

  AccountEntity toEntity() {
    if (id != null && balance != null) {
      return AccountEntity(id: id!, balance: balance!);
    } else {
      throw const Failure(message: 'Некорректные данные аккаунта');
    }
  }
}
