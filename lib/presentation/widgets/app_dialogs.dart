import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/icons/app_icons.dart';
import '../../core/theme/app_theme.dart';

class AppDialogs {
  static void showLoading(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );
  }

  static void showError(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        icon: SvgPicture.asset(AppIcons.error, height: 72, width: 72),
        title: const Text('Ошибка', textAlign: TextAlign.center),
        content: Text(message, textAlign: TextAlign.center, style: AppTextStyles.s12w400),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.colorEF4444,
              foregroundColor: AppColors.surface,
              minimumSize: const Size(double.infinity, 48),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            child: const Text('Ок', style: AppTextStyles.s12w500),
          ),
        ],
      ),
    );
  }

  static void showSuccess(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Успех', textAlign: TextAlign.center),
        content: const Text('Оплата успешно прошла', textAlign: TextAlign.center),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.surface,
              minimumSize: const Size(double.infinity, 48),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            child: const Text('Ок'),
          ),
        ],
      ),
    );
  }
}


