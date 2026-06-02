import 'package:equatable/equatable.dart';

import 'payment_method.dart';
import 'product_entity.dart';

class OrderDetailsEntity extends Equatable {
  const OrderDetailsEntity({
    required this.availablePaymentMethods,
    required this.deliveryCost,
    required this.products,
  });

  final List<PaymentMethod> availablePaymentMethods;
  final int deliveryCost;
  final List<ProductEntity> products;

  @override
  List<Object?> get props => [availablePaymentMethods, deliveryCost, products];
}
