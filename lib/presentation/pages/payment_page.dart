import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_project/core/di/injector.dart';
import 'package:test_project/core/theme/app_theme.dart';
import 'package:test_project/domain/entities/payment_method.dart';
import 'package:test_project/presentation/bloc/payment_bloc.dart';
import 'package:test_project/presentation/widgets/app_dialogs.dart';
import 'package:test_project/presentation/widgets/order_product_card.dart';
import 'package:test_project/presentation/widgets/order_summary_widget.dart';
import 'package:test_project/presentation/widgets/payment_method.dart';
import 'package:test_project/presentation/widgets/payment_methods_sheet.dart';
import 'package:test_project/presentation/widgets/phone_text_field.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.colorF8F8FB,
      appBar: AppBar(
        title: Text('Оплата заказа', style: AppTextStyles.s18w600),
        backgroundColor: AppColors.surface,
      ),
      body: BlocProvider<PaymentBloc>(
        create: (context) => getIt<PaymentBloc>()..add(OrderDetailsRequested()),
        child: BlocConsumer<PaymentBloc, PaymentState>(
          listener: (context, state) {
            if (state is PaymentProcessingState) {
              AppDialogs.showLoading(context);
            }

            if (state is PaymentErrorState) {
              Navigator.pop(context);
              AppDialogs.showError(context, state.message);
            }

            if (state is PaymentSuccessState) {
              Navigator.pop(context);
              AppDialogs.showSuccess(context);
            }
          },
          buildWhen: (previous, current) =>
              current is PaymentReadyState || current is PaymentLoadingState || current is PaymentLoadErrorState,
          builder: (context, state) {
            if (state is PaymentReadyState) {
              return Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(height: 24),
                          PaymentMethodTile(
                            onTap: () => PaymentPageActions.openMethods(context),
                            title: state.method?.title ?? 'Выберите метод оплаты',
                            iconPath: state.method?.icon ?? '',
                            showSubtitle: state.method == PaymentMethod.account,
                            subtitle: state.account != null ? '${state.account!.balance} c' : null,
                          ),
                          SizedBox(height: 8),
                          if (showPhoneField(state.method)) PhoneTextField(),
                          SizedBox(height: 8),
                          OrderProductCard(products: state.order.products),
                        ],
                      ),
                    ),
                  ),
                  OrderSummaryWidget(
                    totalProduct: state.productsCount,
                    totalProductSumm: state.productsSum,
                    additionally: state.ingredientsCount,
                    additionallySumm: state.ingredientsSum,
                    deliverySumm: state.order.deliveryCost,
                    totalSumm: state.totalSum,
                    onTap: state.method == null
                        ? null
                        : () {
                            context.read<PaymentBloc>().add(PaymentSubmitted());
                          },
                  ),
                ],
              );
            } else if (state is PaymentLoadErrorState) {
              return Center(child: Text(state.message));
            } else {
              return Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
    );
  }
}

extension PaymentPageActions on PaymentPage {
  static void openMethods(BuildContext context) {
    final bloc = context.read<PaymentBloc>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (_) => BlocProvider.value(value: bloc, child: const PaymentMethodsSheet()),
    );
  }
}
