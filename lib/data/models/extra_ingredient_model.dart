import '../../core/error/failures.dart';
import '../../domain/entities/extra_ingredient_entity.dart';

class ExtraIngredientModel {
  const ExtraIngredientModel({
    this.ingredientName,
    this.count,
    this.ingredientPrice,
  });

  final String? ingredientName;
  final int? count;
  final int? ingredientPrice;

  factory ExtraIngredientModel.fromJson(Map<String, dynamic> json) {
    return ExtraIngredientModel(
      ingredientName: json['ingredientName'] as String?,
      count: (json['count'] as int?),
      ingredientPrice: json['ingredientPrice'] as int?,
    );
  }

  ExtraIngredientEntity toEntity() {
    if (ingredientName != null && count != null && ingredientPrice != null) {
      return ExtraIngredientEntity(
        name: ingredientName!,
        count: count!,
        price: ingredientPrice!,
      );
    } else {
      throw const Failure(message: 'Некорректные данные ингредиента');
    }
  }
}
