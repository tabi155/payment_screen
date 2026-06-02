import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:test_project/core/theme/app_theme.dart';
import 'package:test_project/domain/entities/payment_method.dart';
import 'package:test_project/presentation/bloc/payment_bloc.dart';

class PaymentMethodsSheet extends StatelessWidget {
  const PaymentMethodsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<PaymentBloc>();

    return BlocBuilder<PaymentBloc, PaymentState>(
      builder: (context, state) {
        final selected = state is PaymentReadyState ? state.method : PaymentMethod.mbank;
        final accountBalance = state is PaymentReadyState ? state.account?.balance : null;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Метод оплаты', style: AppTextStyles.s16w600),
                  IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
                ],
              ),
              const Divider(),

              ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: PaymentMethod.values.length,
                itemBuilder: (context, index) {
                  final method = PaymentMethod.values[index];
                  final isAccount = method == PaymentMethod.account;
                  return ListTile(
                    contentPadding: EdgeInsets.zero,

                    leading: SvgPicture.asset(method.icon),

                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(method.title),

                        if (isAccount && accountBalance != null)
                          Text('$accountBalance с', style: AppTextStyles.s12w400),
                      ],
                    ),
                    trailing: Radio<PaymentMethod>(
                      value: method,
                      groupValue: selected,
                      onChanged: (value) {
                        bloc.add(PaymentMethodSelected(value!));
                        Navigator.pop(context);
                      },
                    ),
                    onTap: () {
                      bloc.add(PaymentMethodSelected(method));
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

String methodTitle(PaymentMethod method) {
  switch (method) {
    case PaymentMethod.account:
      return 'Внутренний кошелек';
    case PaymentMethod.cash:
      return 'Наличные';
    case PaymentMethod.mbank:
      return 'MBank';
    case PaymentMethod.oDengi:
      return 'O!Dengi';
  }
}

bool showPhoneField(PaymentMethod? method) {
  return method == PaymentMethod.mbank || method == PaymentMethod.oDengi;
}
