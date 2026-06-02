import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../core/theme/app_theme.dart';

class PaymentMethodTile extends StatelessWidget {
  const PaymentMethodTile({
    super.key,
    required this.title,
    required this.onTap,
    required this.iconPath,
    this.subtitle,
    this.showSubtitle = false,
  });

  final String title;
  final Function() onTap;
  final String iconPath;
  final String? subtitle;
  final bool showSubtitle;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(16)),
        child: Row(
          children: [
            SvgPicture.asset(iconPath),
            const SizedBox(width: 8),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.s15w600),

                if (showSubtitle && subtitle != null) Text(subtitle!, style: AppTextStyles.s12w400),
              ],
            ),

            const Spacer(),
            const Icon(Icons.arrow_right_rounded),
          ],
        ),
      ),
    );
  }
}
