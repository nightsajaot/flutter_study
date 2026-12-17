sealed class HomeEvent {
  const HomeEvent();
}

final class LoadPhotos extends HomeEvent {
  const LoadPhotos();
}

final class NextPhoto extends HomeEvent {
  const NextPhoto();
}

final class PreviousPhoto extends HomeEvent {
  const PreviousPhoto();
}

final class SelectPhoto extends HomeEvent {
  const SelectPhoto(this.index);

  final int index;
}
