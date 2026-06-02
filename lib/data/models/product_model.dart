import '../../core/error/failures.dart';
import '../../domain/entities/product_entity.dart';
import 'extra_ingredient_model.dart';

class ProductModel {
  const ProductModel({
    this.name,
    this.price,
    this.count,
    this.extraIngredients,
  });

  final String? name;
  final int? price;
  final int? count;
  final List<ExtraIngredientModel>? extraIngredients;

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final rawIngredients = json['extraIngredients'] as List<dynamic>?;
    return ProductModel(
      name: json['name'] as String?,
      price: json['price'] as int?,
      count: (json['count'] as int?),
      extraIngredients: rawIngredients
          ?.map((e) => ExtraIngredientModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  ProductEntity toEntity() {
    if (name != null && price != null && count != null) {
      return ProductEntity(
        name: name!,
        price: price!,
        count: count!,
        extraIngredients:
            extraIngredients?.map((e) => e.toEntity()).toList() ?? const [],
      );
    } else {
      throw const Failure(message: 'Некорректные данные');
    }
  }
}
