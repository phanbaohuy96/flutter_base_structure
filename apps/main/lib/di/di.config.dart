// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:core/common/constants.dart' as _i965;
import 'package:core/core.dart' as _i494;
import 'package:core/di/core_micro.dart' as _i918;
import 'package:data_source/data_source.dart' as _i541;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:material_ui/material_ui.dart' as _i818;

import '../common/constants/image_constants.dart' as _i835;
import '../data/data_source/datasource_module.dart' as _i737;
import '../data/data_source/local/local_data_manager.dart' as _i655;
import '../data/data_source/local/sqlite/sqlite_database.impl.dart' as _i833;
import '../data/data_source/remote/auth/mock_auth_remote_source.dart' as _i118;
import '../domain/repositories/auth_credential_source.dart' as _i539;
import '../domain/repositories/auth_session_store.dart' as _i625;
import '../domain/usecases/auth/auth_usecase.dart' as _i738;
import '../presentation/modules/auth/signin/bloc/signin_bloc.dart' as _i893;
import '../presentation/modules/auth/signin/sign_in_redirect_resolver.dart'
    as _i844;
import '../presentation/theme/theme_dialog.dart' as _i83;

// initializes the registration of main-scope dependencies inside of GetIt
Future<_i174.GetIt> $initGetIt(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) async {
  final gh = _i526.GetItHelper(getIt, environment, environmentFilter);
  await _i918.CorePackageModule().init(gh);
  await _i541.DataSourcePackageModule().init(gh);
  final appDatasourceModule = _$AppDatasourceModule();
  gh.singleton<_i494.SQLiteDatabase>(() => _i833.SQLiteDatabaseImpl());
  gh.factory<_i539.AuthCredentialSource>(() => _i118.MockAuthRemoteSource());
  gh.lazySingleton<_i655.LocalDataManager>(
    () => _i655.LocalDataManager(
      gh<_i494.SharedPreferences>(),
      gh<_i558.FlutterSecureStorage>(),
    ),
  );
  gh.lazySingleton<_i844.SignInRedirectResolver>(
    () => _i844.DefaultSignInRedirectResolver(),
  );
  gh.singleton<_i965.CoreImageConstant>(() => _i835.ImageConstant());
  gh.factoryParam<_i494.ThemeDialog, _i818.BuildContext, dynamic>(
    (context, _) => _i83.AppThemeDialog(context),
  );
  gh.lazySingleton<_i655.AppPreferenceData>(
    () => appDatasourceModule.appPreferenceData(gh<_i655.LocalDataManager>()),
  );
  gh.lazySingleton<_i625.AuthSessionStore>(
    () => appDatasourceModule.authSessionStore(gh<_i655.LocalDataManager>()),
  );
  gh.lazySingleton<_i494.CoreLocalDataManager>(
    () =>
        appDatasourceModule.coreLocalDataManager(gh<_i655.LocalDataManager>()),
  );
  gh.factory<_i738.AuthUsecase>(
    () => _i738.AuthInteractorImpl(
      gh<_i539.AuthCredentialSource>(),
      gh<_i625.AuthSessionStore>(),
    ),
  );
  gh.factory<_i893.SigninBloc>(() => _i893.SigninBloc(gh<_i738.AuthUsecase>()));
  return getIt;
}

class _$AppDatasourceModule extends _i737.AppDatasourceModule {}
