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
import 'package:practical_work_9/data/database/app_database.dart' as _i869;
import 'package:practical_work_9/data/drift_photo_repository.dart' as _i338;
import 'package:practical_work_9/pages/home/bloc/home_bloc.dart' as _i752;
import 'package:practical_work_9/repositories/photo_repository.dart' as _i97;
import 'package:practical_work_9/theme/theme_cubit.dart' as _i739;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i739.ThemeCubit>(() => _i739.ThemeCubit());
    gh.lazySingleton<_i869.AppDatabase>(
      () => _i869.AppDatabase(),
      dispose: (i) => i.close(),
    );
    gh.lazySingleton<_i97.PhotoRepository>(
      () => _i338.DriftPhotoRepository(gh<_i869.AppDatabase>()),
    );
    gh.factory<_i752.HomeBloc>(
      () => _i752.HomeBloc(gh<_i97.PhotoRepository>()),
    );
    return this;
  }
}
