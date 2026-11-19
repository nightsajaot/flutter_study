import '../../../models/nature_photo.dart';

sealed class HomeState {
  const HomeState();
}

final class HomeInitial extends HomeState {
  const HomeInitial();
}

final class HomeLoading extends HomeState {
  const HomeLoading();
}

final class HomeLoaded extends HomeState {
  HomeLoaded(List<NaturePhoto> photos, {this.selectedIndex = 0})
    : photos = List.unmodifiable(photos);

  final List<NaturePhoto> photos;
  final int selectedIndex;

  NaturePhoto get selectedPhoto => photos[selectedIndex];
}

final class HomeError extends HomeState {
  const HomeError(this.message);

  final String message;
}
