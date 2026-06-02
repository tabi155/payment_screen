// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:test_project/core/config/app_config.dart' as _i721;
import 'package:test_project/core/di/register_module.dart' as _i344;
import 'package:test_project/core/network/http_client.dart' as _i423;
import 'package:test_project/data/datasources/mock/mock_payment_data_source.dart'
    as _i871;
import 'package:test_project/data/datasources/payment_data_source.dart'
    as _i1055;
import 'package:test_project/data/datasources/remote/remote_payment_data_source.dart'
    as _i196;
import 'package:test_project/data/repositories/payment_repository_impl.dart'
    as _i594;
import 'package:test_project/domain/repositories/payment_repository.dart'
    as _i409;
import 'package:test_project/domain/usecases/get_account.dart' as _i754;
import 'package:test_project/domain/usecases/get_order_details.dart' as _i476;
import 'package:test_project/domain/usecases/pay_order.dart' as _i3;
import 'package:test_project/presentation/bloc/payment_bloc.dart' as _i363;

const String _mock = 'mock';
const String _remote = 'remote';

extension GetItInjectableX on _i174.GetIt {
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i721.AppConfig>(() => registerModule.config);
    gh.factory<_i1055.PaymentDataSource>(
      () => const _i871.MockPaymentDataSource(),
      registerFor: {_mock},
    );
    gh.lazySingleton<_i423.HttpClient>(
      () => registerModule.httpClient(gh<_i721.AppConfig>()),
    );
    gh.factory<_i1055.PaymentDataSource>(
      () => _i196.RemotePaymentDataSource(gh<_i423.HttpClient>()),
      registerFor: {_remote},
    );
    gh.lazySingleton<_i409.PaymentRepository>(
      () => _i594.PaymentRepositoryImpl(gh<_i1055.PaymentDataSource>()),
    );
    gh.factory<_i754.GetAccount>(
      () => _i754.GetAccount(gh<_i409.PaymentRepository>()),
    );
    gh.factory<_i476.GetOrderDetails>(
      () => _i476.GetOrderDetails(gh<_i409.PaymentRepository>()),
    );
    gh.factory<_i3.PayOrder>(() => _i3.PayOrder(gh<_i409.PaymentRepository>()));
    gh.factory<_i363.PaymentBloc>(
      () => _i363.PaymentBloc(
        getOrderDetails: gh<_i476.GetOrderDetails>(),
        getAccount: gh<_i754.GetAccount>(),
        payOrder: gh<_i3.PayOrder>(),
        config: gh<_i721.AppConfig>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i344.RegisterModule {}
