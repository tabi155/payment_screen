import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../core/config/app_config.dart';
import '../../domain/entities/account_entity.dart';
import '../../domain/entities/order_details_entity.dart';
import '../../domain/entities/payment_method.dart';
import '../../domain/usecases/get_account.dart';
import '../../domain/usecases/get_order_details.dart';
import '../../domain/usecases/pay_order.dart';

part 'payment_event.dart';
part 'payment_state.dart';

@injectable
class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  PaymentBloc({
    required this.getOrderDetails,
    required this.getAccount,
    required this.payOrder,
    required this.config,
  }) : super(const PaymentLoadingState()) {
    on<OrderDetailsRequested>(_onLoad);
    on<PaymentMethodSelected>(_onMethodSelected);
    on<PhoneNumberChanged>(_onPhoneChanged);
    on<PhoneSubmitted>(_onPhoneSubmitted);
    on<PaymentSubmitted>(_onSubmit);
  }

  final GetOrderDetails getOrderDetails;
  final GetAccount getAccount;
  final PayOrder payOrder;
  final AppConfig config;

  static const _phoneError = 'Номер должен начинаться с 996 и содержать 12 цифр';

  OrderDetailsEntity? _order;
  PaymentMethod? _method;
  String _phone = '';
  AccountEntity? _account;
  bool _accountLoading = false;
  String? _accountErrorText;
  String? _phoneErrorText;
  bool _isPaying = false;

  bool get _needsPhone =>
      _method == PaymentMethod.mbank || _method == PaymentMethod.oDengi;

  bool get _phoneValid => _phone.startsWith('996') && _phone.length == 12;

  Future<void> _onLoad(OrderDetailsRequested event, Emitter<PaymentState> emit) async {
    emit(const PaymentLoadingState());

    final result = await getOrderDetails(config.orderId);
    result.fold(
      (failure) => emit(PaymentLoadErrorState(failure.message)),
      (order) {
        _order = order;
        emit(_ready());
      },
    );
  }

  Future<void> _onMethodSelected(PaymentMethodSelected event, Emitter<PaymentState> emit) async {
    _method = event.method;
    _account = null;
    _accountErrorText = null;

    // для оплаты с acc сразу подтягиваем баланс
    if (_method == PaymentMethod.account) {
      _accountLoading = true;
      emit(_ready());

      final result = await getAccount();
      result.fold(
        (failure) => _accountErrorText = failure.message,
        (account) => _account = account,
      );
      _accountLoading = false;
    }

    emit(_ready());
  }

  void _onPhoneChanged(PhoneNumberChanged event, Emitter<PaymentState> emit) {
    _phone = event.phone;
    _phoneErrorText = null;
    emit(_ready());
  }

  void _onPhoneSubmitted(PhoneSubmitted event, Emitter<PaymentState> emit) {
    _phoneErrorText = _phoneValid ? null : _phoneError;
    emit(_ready());
  }

  Future<void> _onSubmit(PaymentSubmitted event, Emitter<PaymentState> emit) async {
    if (_isPaying) return;

    if (_needsPhone && !_phoneValid) {
      _phoneErrorText = _phoneError;
      emit(_ready());
      return;
    }

    _isPaying = true;
    final ready = _ready();
    emit(PaymentProcessingState(ready));

    final result = await payOrder(PayOrderParams(
      orderId: config.orderId,
      method: _method!,
      totalSum: ready.totalSum,
      requisite: _requisite(),
    ));
    result.fold(
      (failure) => emit(PaymentErrorState(failure.message, _ready())),
      (_) => emit(PaymentSuccessState(_ready())),
    );

    _isPaying = false;
  }

  String? _requisite() {
    if (_needsPhone) return _phone;
    if (_method == PaymentMethod.account) return _account?.id;
    return null;
  }

  PaymentReadyState _ready() {
    final products = _order!.products;
    final ingredients = products.expand((p) => p.extraIngredients);

    final productsSum =
        products.fold<int>(0, (sum, p) => sum + (p.price * p.count).toInt());
    final ingredientsSum =
        ingredients.fold<int>(0, (sum, e) => sum + (e.price * e.count).toInt());
    final deliveryCost = _order!.deliveryCost.toInt();

    return PaymentReadyState(
      order: _order!,
      method: _method,
      phone: _phone,
      account: _account,
      accountLoading: _accountLoading,
      accountError: _accountErrorText,
      phoneError: _phoneErrorText,
      productsSum: productsSum,
      ingredientsSum: ingredientsSum,
      totalSum: productsSum + ingredientsSum + deliveryCost,
      productsCount: products.fold<int>(0, (sum, p) => sum + p.count),
      ingredientsCount: ingredients.fold<int>(0, (sum, e) => sum + e.count),
    );
  }
}
