import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';

import 'nature_photos.dart';

part 'app_database.g.dart';
part 'initial_photos.dart';

@DriftDatabase(tables: [NaturePhotos])
@lazySingleton
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'nature_gallery'));

  AppDatabase.withExecutor(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) async {
      await transaction(() async {
        await migrator.createAll();
        await batch((batch) => batch.insertAll(naturePhotos, _initialPhotos));
      });
    },
  );

  @override
  @disposeMethod
  Future<void> close() => super.close();
}
