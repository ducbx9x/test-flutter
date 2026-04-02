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

import 'bloc/counter_bloc.dart' as _i442;
import 'bloc/login_bloc.dart' as _i263;
import 'bloc/setting_bloc.dart' as _i20;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.singleton<_i442.CounterBloc>(() => _i442.CounterBloc());
    gh.singleton<_i263.LoginBloc>(() => _i263.LoginBloc());
    gh.singleton<_i20.SettingBloc>(() => _i20.SettingBloc());
    return this;
  }
}
