part of 'payment_bloc.dart';

sealed class PaymentEvent extends Equatable {
  const PaymentEvent();

  @override
  List<Object?> get props => [];
}

class OrderDetailsRequested extends PaymentEvent {
  const OrderDetailsRequested();
}

class PaymentMethodSelected extends PaymentEvent {
  const PaymentMethodSelected(this.method);

  final PaymentMethod method;

  @override
  List<Object?> get props => [method];
}
class AccountRequested extends PaymentEvent {
  final String phone;

  AccountRequested(this.phone);
}
class PhoneNumberChanged extends PaymentEvent {
  const PhoneNumberChanged(this.phone);

  final String phone;

  @override
  List<Object?> get props => [phone];
}

class PhoneSubmitted extends PaymentEvent {
  const PhoneSubmitted();
}

class PaymentSubmitted extends PaymentEvent {
  const PaymentSubmitted();
}
