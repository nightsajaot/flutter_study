import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../models/nature_photo.dart';
import '../repositories/photo_repository.dart';
import 'database/app_database.dart';

@LazySingleton(as: PhotoRepository)
class DriftPhotoRepository implements PhotoRepository {
  DriftPhotoRepository(this._database);

  final AppDatabase _database;

  @override
  Future<void> addPhoto(NaturePhoto photo) async {
    await _database
        .into(_database.naturePhotos)
        .insert(
          NaturePhotosCompanion.insert(
            id: photo.id,
            asset: photo.asset,
            title: photo.title,
            category: photo.category,
            shortDescription: photo.shortDescription,
            fullDescription: photo.fullDescription,
          ),
        );
  }

  @override
  Future<List<NaturePhoto>> getPhotos() async {
    final query = _database.select(_database.naturePhotos)
      ..orderBy([(table) => OrderingTerm.asc(table.position)]);
    final rows = await query.get();
    return [
      for (final row in rows)
        NaturePhoto(
          id: row.id,
          asset: row.asset,
          title: row.title,
          category: row.category,
          shortDescription: row.shortDescription,
          fullDescription: row.fullDescription,
        ),
    ];
  }

  @override
  Future<bool> updatePhoto(NaturePhoto photo) async {
    final query = _database.update(_database.naturePhotos)
      ..where((table) => table.id.equals(photo.id));
    final updated = await query.write(
      NaturePhotosCompanion(
        asset: Value(photo.asset),
        title: Value(photo.title),
        category: Value(photo.category),
        shortDescription: Value(photo.shortDescription),
        fullDescription: Value(photo.fullDescription),
      ),
    );
    return updated == 1;
  }

  @override
  Future<bool> deletePhoto(String id) async {
    final query = _database.delete(_database.naturePhotos)
      ..where((table) => table.id.equals(id));
    return await query.go() == 1;
  }
}
