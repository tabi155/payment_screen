import 'package:equatable/equatable.dart';

class ExtraIngredientEntity extends Equatable {
  const ExtraIngredientEntity({
    required this.name,
    required this.count,
    required this.price,
  });

  final String name;
  final int count;
  final int price;

  @override
  List<Object?> get props => [name, count, price];
}
