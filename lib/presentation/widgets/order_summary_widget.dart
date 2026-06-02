import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class OrderSummaryWidget extends StatelessWidget {
  const OrderSummaryWidget({
    super.key,
    required this.totalProduct,
    required this.totalProductSumm,
    required this.additionally,
    required this.additionallySumm,
    required this.deliverySumm,
    required this.totalSumm,
    required this.onTap,
    this.enabled = true,
    this.loading = false,
  });
  final int totalProduct;
  final int totalProductSumm;
  final int additionally;
  final int additionallySumm;

  final int deliverySumm;
  final int totalSumm;
  final Function()? onTap;
  final bool enabled;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return Container(
      // alignment: Alignment.bottomCenter,
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 12,
            spreadRadius: 1,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text('Всего товаров ($totalProduct)'), Text('$totalProductSumm с')],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text('Дополнительно: $additionally'), Text('$additionallySumm с')],
          ),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Доставка'), Text('$deliverySumm с')]),
          SizedBox(height: 12),
          Divider(),
          SizedBox(height: 12),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Итого '), Text('$totalSumm с')]),
          SizedBox(height: 16),
          ElevatedButton(
            onPressed: enabled && !loading ? onTap : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.color2738ED,
              foregroundColor: AppColors.surface,
              disabledBackgroundColor: AppColors.colorCFCFD3,
              minimumSize: const Size(double.infinity, 48),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: loading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                  )
                : Text('Заказать', style: AppTextStyles.s16w500),
          ),
          SizedBox(height: 8),
        ],
      ),
    );
  }
}
