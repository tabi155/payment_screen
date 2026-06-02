import 'package:equatable/equatable.dart';

class AccountEntity extends Equatable {
  const AccountEntity({
    required this.id,
    required this.balance,
  });

  final String id;
  final int balance;

  @override
  List<Object?> get props => [id, balance];
}
