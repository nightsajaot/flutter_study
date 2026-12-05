import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practical_work_8/data/database/app_database.dart';
import 'package:practical_work_8/data/drift_photo_repository.dart';
import 'package:practical_work_8/di/di.dart';
import 'package:practical_work_8/pages/home/bloc/home_bloc.dart';
import 'package:practical_work_8/repositories/photo_repository.dart';

import '../support/test_photo_repository.dart';

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  test('SQLite creates five photos and preserves CRUD across reopen', () async {
    final directory = await Directory.systemTemp.createTemp('nature-gallery-');
    addTearDown(() => directory.delete(recursive: true));
    final file = File('${directory.path}/gallery.sqlite');
    var database = AppDatabase.withExecutor(NativeDatabase(file));
    addTearDown(() => database.close());
    var repository = DriftPhotoRepository(database);

    final original = await repository.getPhotos();
    expect(original.map((photo) => photo.id), [
      'lake',
      'forest',
      'desert',
      'ocean',
      'waterfall',
    ]);
    expect(original.first.asset, 'assets/images/lake.jpg');
    expect(original.first.fullDescription, isNotEmpty);

    await expectLater(repository.addPhoto(testPhotos.first), throwsException);
    expect(await repository.updatePhoto(testPhotos.first), isTrue);
    expect(await repository.deletePhoto('forest'), isTrue);
    expect(await repository.deletePhoto('ocean'), isTrue);
    expect(await repository.deletePhoto('unknown'), isFalse);
    expect(await repository.updatePhoto(testPhotos[1]), isFalse);
    await repository.addPhoto(testPhotos[1]);
    await database.close();

    database = AppDatabase.withExecutor(NativeDatabase(file));
    repository = DriftPhotoRepository(database);
    final persisted = await repository.getPhotos();
    expect(persisted.map((photo) => photo.id), [
      'lake',
      'desert',
      'waterfall',
      'forest',
    ]);
    expect(persisted.first.fullDescription, testPhotos.first.fullDescription);
    expect(persisted.last.asset, testPhotos[1].asset);
  });

  test(
    'generated DI creates shared data dependencies and a fresh BLoC',
    () async {
      final directory = await Directory.systemTemp.createTemp(
        'nature-gallery-di-',
      );
      addTearDown(() => directory.delete(recursive: true));
      const pathProvider = MethodChannel('plugins.flutter.io/path_provider');
      binding.defaultBinaryMessenger.setMockMethodCallHandler(
        pathProvider,
        (_) async => directory.path,
      );
      addTearDown(() {
        binding.defaultBinaryMessenger.setMockMethodCallHandler(
          pathProvider,
          null,
        );
      });
      setupDI();
      addTearDown(() => getIt.reset());
      final firstBloc = getIt<HomeBloc>();
      final secondBloc = getIt<HomeBloc>();
      addTearDown(firstBloc.close);
      addTearDown(secondBloc.close);

      expect(identical(getIt<AppDatabase>(), getIt<AppDatabase>()), isTrue);
      expect(
        identical(getIt<PhotoRepository>(), getIt<PhotoRepository>()),
        isTrue,
      );
      expect(identical(firstBloc, secondBloc), isFalse);
    },
  );
}
