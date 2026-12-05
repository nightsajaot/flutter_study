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
import 'package:practical_work_8/data/database/app_database.dart' as _i891;
import 'package:practical_work_8/data/drift_photo_repository.dart' as _i671;
import 'package:practical_work_8/pages/home/bloc/home_bloc.dart' as _i44;
import 'package:practical_work_8/repositories/photo_repository.dart' as _i283;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i891.AppDatabase>(
      () => _i891.AppDatabase(),
      dispose: (i) => i.close(),
    );
    gh.lazySingleton<_i283.PhotoRepository>(
      () => _i671.DriftPhotoRepository(gh<_i891.AppDatabase>()),
    );
    gh.factory<_i44.HomeBloc>(() => _i44.HomeBloc(gh<_i283.PhotoRepository>()));
    return this;
  }
}
