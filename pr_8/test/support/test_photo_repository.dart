import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:practical_work_8/models/nature_photo.dart';
import 'package:practical_work_8/repositories/photo_repository.dart';

class TestPhotoRepository extends Fake implements PhotoRepository {
  TestPhotoRepository([this.loadPhotos]);

  final FutureOr<List<NaturePhoto>> Function()? loadPhotos;

  @override
  Future<List<NaturePhoto>> getPhotos() async =>
      loadPhotos == null ? testPhotos : loadPhotos!();
}

const testPhotos = [
  NaturePhoto(
    id: 'lake',
    asset: 'assets/images/lake.jpg',
    title: 'Горное озеро',
    category: 'Горы и озёра',
    shortDescription: 'Горы на горизонте.',
    fullDescription: 'Гладь озера отражает вершины.',
  ),
  NaturePhoto(
    id: 'forest',
    asset: 'assets/images/forest.jpg',
    title: 'Зелёный лес',
    category: 'Леса',
    shortDescription: 'Свет пробивается сквозь кроны.',
    fullDescription: 'Деревья образуют зелёный свод.',
  ),
  NaturePhoto(
    id: 'desert',
    asset: 'assets/images/desert.jpg',
    title: 'Скалы пустыни',
    category: 'Пустыни',
    shortDescription: 'Красные скалы.',
    fullDescription: 'Свет подчёркивает слои породы.',
  ),
  NaturePhoto(
    id: 'ocean',
    asset: 'assets/images/ocean.jpg',
    title: 'Морской горизонт',
    category: 'Моря и океаны',
    shortDescription: 'Ритм волн.',
    fullDescription: 'Волны достигают берега.',
  ),
  NaturePhoto(
    id: 'waterfall',
    asset: 'assets/images/waterfall.jpg',
    title: 'Водопад',
    category: 'Реки и водопады',
    shortDescription: 'Поток среди скал.',
    fullDescription: 'Вода спускается со скального уступа.',
  ),
];
