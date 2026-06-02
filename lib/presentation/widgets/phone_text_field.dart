import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_project/core/theme/app_theme.dart';
import 'package:test_project/presentation/bloc/payment_bloc.dart';

class PhoneTextField extends StatefulWidget {
  const PhoneTextField({super.key});

  @override
  State<PhoneTextField> createState() => _PhoneTextFieldState();
}

class _PhoneTextFieldState extends State<PhoneTextField> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<PaymentBloc>();
    final error = context.select<PaymentBloc, String?>(
      (b) => b.state is PaymentReadyState ? (b.state as PaymentReadyState).phoneError : null,
    );

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Введите номер телефона', style: AppTextStyles.s15w600),
          const SizedBox(height: 8),
          TextFormField(
            controller: _controller,
            maxLength: 9,
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.done,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: (value) => bloc.add(PhoneNumberChanged(value.isEmpty ? '' : '996$value')),
            onFieldSubmitted: (_) => bloc.add(const PhoneSubmitted()),
            decoration: InputDecoration(
              counterText: '',
              errorText: error,
              filled: true,
              fillColor: AppColors.colorF8F8FB,
              contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 12),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.colorCFCFD3),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.colorCFCFD3, width: 1.5),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.colorEF4444),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.colorEF4444, width: 1.5),
              ),
              prefixIcon: Padding(
                padding: const EdgeInsets.only(left: 8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(CupertinoIcons.phone, size: 20),
                    SizedBox(width: 4),
                    Text('+996 ', style: AppTextStyles.s14w500.copyWith(color: AppColors.color53525F)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
