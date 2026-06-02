import 'package:equatable/equatable.dart';

import 'extra_ingredient_entity.dart';

class ProductEntity extends Equatable {
  const ProductEntity({
    required this.name,
    required this.price,
    required this.count,
    this.extraIngredients = const [],
  });

  final String name;
  final int price;
  final int count;
  final List<ExtraIngredientEntity> extraIngredients;

  @override
  List<Object?> get props => [name, price, count, extraIngredients];
}
