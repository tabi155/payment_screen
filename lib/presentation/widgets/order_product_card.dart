import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../domain/entities/product_entity.dart';
import 'orders_container.dart';

class OrderProductCard extends StatelessWidget {
  const OrderProductCard({super.key, required this.products});
  final List<ProductEntity> products;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(16)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Продукты', style: AppTextStyles.s15w600),
          const SizedBox(height: 8),

          ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];

              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: AppColors.colorF8F8FB, borderRadius: BorderRadius.circular(8)),
                child: Column(
                  children: [
                    OrdersContainer(
                      orderTitle: product.name,
                      pieces: '${product.count} шт',
                      summ: '${product.price * product.count}',
                    ),

                    if (product.extraIngredients.isNotEmpty)
                      ListView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: product.extraIngredients.length,
                        itemBuilder: (context, i) {
                          final ingredient = product.extraIngredients[i];

                          return Column(
                            children: [
                              const Divider(),
                              OrdersContainer(
                                orderTitle: 'Доп : ${ingredient.name}',
                                pieces: '${ingredient.count} шт',
                                summ: '${ingredient.price * ingredient.count}',
                              ),
                            ],
                          );
                        },
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
