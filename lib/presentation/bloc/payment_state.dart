part of 'payment_bloc.dart';

sealed class PaymentState extends Equatable {
  const PaymentState();

  @override
  List<Object?> get props => [];
}

class PaymentLoadingState extends PaymentState {
  const PaymentLoadingState();
}

class PaymentLoadErrorState extends PaymentState {
  const PaymentLoadErrorState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class PaymentReadyState extends PaymentState {
  const PaymentReadyState({
    required this.order,
    required this.productsSum,
    required this.ingredientsSum,
    required this.totalSum,
    this.method,
    this.phone = '',
    this.account,
    this.accountLoading = false,
    this.accountError,
    this.phoneError,
    required this.productsCount,
    required this.ingredientsCount,
  });

  final OrderDetailsEntity order;
  final int productsSum;
  final int ingredientsSum;
  final int totalSum;
  final PaymentMethod? method;
  final String phone;
  final AccountEntity? account;
  final bool accountLoading;
  final String? accountError;
  final String? phoneError;
  final int productsCount;
  final int ingredientsCount;

  @override
  List<Object?> get props => [
    order,
    productsSum,
    ingredientsSum,
    totalSum,
    method,
    phone,
    account,
    accountLoading,
    accountError,
    phoneError,
  ];
}

class PaymentProcessingState extends PaymentState {
  const PaymentProcessingState(this.content);

  final PaymentReadyState content;

  @override
  List<Object?> get props => [content];
}

class PaymentSuccessState extends PaymentState {
  const PaymentSuccessState(this.content);

  final PaymentReadyState content;

  @override
  List<Object?> get props => [content];
}

class PaymentErrorState extends PaymentState {
  const PaymentErrorState(this.message, this.content);

  final String message;
  final PaymentReadyState content;

  @override
  List<Object?> get props => [message, content];
}
