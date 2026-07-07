// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:connectivity_plus/connectivity_plus.dart' as _i895;
import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:hive/hive.dart' as _i979;
import 'package:injectable/injectable.dart' as _i526;
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart'
    as _i161;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../core/network/auth_session_notifier.dart' as _i955;
import '../core/network/dio_client.dart' as _i393;
import '../core/network/interceptors/auth_interceptor.dart' as _i790;
import '../core/network/interceptors/connectivity_interceptor.dart' as _i61;
import '../core/network/interceptors/logging_interceptor.dart' as _i1048;
import '../core/network/network_info.dart' as _i6;
import '../core/storage/secure_storage_service.dart' as _i752;
import '../core/theme/theme_cubit.dart' as _i596;
import '../core/utils/app_logger.dart' as _i769;
import '../features/auth/data/repositories/auth_repository.dart' as _i243;
import '../features/auth/data/repositories/auth_repository_impl.dart' as _i570;
import '../features/auth/data/services/auth_api_service.dart' as _i175;
import '../features/auth/data/services/auth_local_service.dart' as _i719;
import '../features/auth/logic/bloc/auth_bloc.dart' as _i245;
import 'register_module.dart' as _i291;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.sharedPreferences,
      preResolve: true,
    );
    gh.lazySingleton<_i955.AuthSessionNotifier>(
      () => _i955.AuthSessionNotifier(),
    );
    gh.lazySingleton<_i769.AppLogger>(() => _i769.AppLogger());
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => registerModule.secureStorage,
    );
    gh.lazySingleton<_i895.Connectivity>(() => registerModule.connectivity);
    gh.lazySingleton<_i161.InternetConnection>(
      () => registerModule.internetConnection,
    );
    gh.lazySingleton<_i6.NetworkInfo>(
      () => _i6.NetworkInfoImpl(
        gh<_i895.Connectivity>(),
        gh<_i161.InternetConnection>(),
      ),
    );
    gh.lazySingleton<_i596.ThemeCubit>(
      () => _i596.ThemeCubit(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i979.Box<dynamic>>(
      () => registerModule.authBox,
      instanceName: 'authBox',
    );
    gh.lazySingleton<_i979.Box<dynamic>>(
      () => registerModule.ordersCacheBox,
      instanceName: 'ordersCacheBox',
    );
    gh.lazySingleton<_i752.SecureStorageService>(
      () => _i752.SecureStorageService(gh<_i558.FlutterSecureStorage>()),
    );
    gh.factory<_i61.ConnectivityInterceptor>(
      () => _i61.ConnectivityInterceptor(gh<_i6.NetworkInfo>()),
    );
    gh.lazySingleton<_i393.DioClient>(
      () => _i393.DioClient(
        gh<_i6.NetworkInfo>(),
        gh<_i955.AuthSessionNotifier>(),
        gh<_i752.SecureStorageService>(),
        gh<_i769.AppLogger>(),
      ),
    );
    gh.factory<_i1048.LoggingInterceptor>(
      () => _i1048.LoggingInterceptor(gh<_i769.AppLogger>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => registerModule.dio(gh<_i393.DioClient>()),
    );
    gh.factory<_i790.AuthInterceptor>(
      () => _i790.AuthInterceptor(
        gh<_i752.SecureStorageService>(),
        gh<_i955.AuthSessionNotifier>(),
        // baseUrl: gh<String>(),
      ),
    );
    gh.factory<_i719.AuthLocalService>(
      () => _i719.AuthLocalService(
        gh<_i979.Box<dynamic>>(instanceName: 'authBox'),
      ),
    );
    gh.factory<_i175.AuthApiService>(
      () => _i175.AuthApiService(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i243.AuthRepository>(
      () => _i570.AuthRepositoryImpl(
        gh<_i175.AuthApiService>(),
        gh<_i719.AuthLocalService>(),
        gh<_i752.SecureStorageService>(),
        gh<_i6.NetworkInfo>(),
      ),
    );
    gh.factory<_i245.AuthBloc>(
      () => _i245.AuthBloc(
        gh<_i243.AuthRepository>(),
        gh<_i955.AuthSessionNotifier>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
