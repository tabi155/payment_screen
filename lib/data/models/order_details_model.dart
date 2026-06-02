import '../../core/error/failures.dart';
import '../../domain/entities/order_details_entity.dart';
import '../../domain/entities/payment_method.dart';
import 'product_model.dart';

class OrderDetailsModel {
  const OrderDetailsModel({
    this.availablePaymentMethods,
    this.deliveryCost,
    this.products,
  });

  final List<String>? availablePaymentMethods;
  final int? deliveryCost;
  final List<ProductModel>? products;

  factory OrderDetailsModel.fromJson(Map<String, dynamic> json) {
    final rawMethods = json['availablePaymentMethods'] as List<dynamic>?;
    final rawProducts = json['products'] as List<dynamic>?;
    return OrderDetailsModel(
      availablePaymentMethods: rawMethods?.map((e) => e as String).toList(),
      deliveryCost: json['deliveryCost'] as int?,
      products: rawProducts
          ?.map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  OrderDetailsEntity toEntity() {
    if (availablePaymentMethods != null &&
        deliveryCost != null &&
        products != null) {
      return OrderDetailsEntity(
        availablePaymentMethods: availablePaymentMethods!
            .map(PaymentMethod.fromApi)
            .whereType<PaymentMethod>()
            .toList(),
        deliveryCost: deliveryCost!,
        products: products!.map((e) => e.toEntity()).toList(),
      );
    } else {
      throw const Failure(message: 'Некорректные данные заказа');
    }
  }
}
