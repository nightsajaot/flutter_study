import '../models/nature_photo.dart';

abstract interface class PhotoRepository {
  Future<void> addPhoto(NaturePhoto photo);
  Future<List<NaturePhoto>> getPhotos();
  Future<bool> updatePhoto(NaturePhoto photo);
  Future<bool> deletePhoto(String id);
}
