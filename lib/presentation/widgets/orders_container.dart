import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class OrdersContainer extends StatelessWidget {
  const OrdersContainer({super.key, required this.orderTitle, required this.pieces, required this.summ});
  final String orderTitle;
  final String pieces;
  final String summ;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(orderTitle, style: AppTextStyles.s12w500),
            Text(pieces, style: AppTextStyles.s12w500.copyWith(color: AppColors.color53525F)),
          ],
        ),
        Text(summ, style: AppTextStyles.s12w500),
      ],
    );
  }
}
