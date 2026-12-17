import 'package:drift/drift.dart';

@DataClassName('NaturePhotoRow')
class NaturePhotos extends Table {
  IntColumn get position => integer().autoIncrement()();
  TextColumn get id => text().unique()();
  TextColumn get asset => text()();
  TextColumn get title => text()();
  TextColumn get category => text()();
  TextColumn get shortDescription => text()();
  TextColumn get fullDescription => text()();
}
