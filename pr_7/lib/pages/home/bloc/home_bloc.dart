import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/nature_photos.dart';
import '../../../models/nature_photo.dart';
import 'home_event.dart';
import 'home_state.dart';

typedef PhotoLoader = FutureOr<List<NaturePhoto>> Function();

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc({
    PhotoLoader? loadPhotos,
    this.loadingDelay = const Duration(milliseconds: 400),
  }) : _loadPhotos = loadPhotos ?? (() => naturePhotos),
       super(const HomeInitial()) {
    on<LoadPhotos>(_onLoad);
    on<NextPhoto>((event, emit) => _selectOffset(1, emit));
    on<PreviousPhoto>((event, emit) => _selectOffset(-1, emit));
    on<SelectPhoto>((event, emit) {
      final current = state;
      if (current is HomeLoaded &&
          event.index >= 0 &&
          event.index < current.photos.length) {
        emit(HomeLoaded(current.photos, selectedIndex: event.index));
      }
    });
  }

  final PhotoLoader _loadPhotos;
  final Duration loadingDelay;

  Future<void> _onLoad(LoadPhotos event, Emitter<HomeState> emit) async {
    // Повторные нажатия во время загрузки не создают параллельных загрузок.
    if (state is HomeLoading) return;
    emit(const HomeLoading());
    try {
      // Задержка демонстрирует loading без сетевого запроса.
      await Future<void>.delayed(loadingDelay);
      final photos = await _loadPhotos();
      if (!emit.isDone) emit(HomeLoaded(photos));
    } catch (_) {
      if (!emit.isDone) {
        emit(const HomeError('Не удалось загрузить фотоколлекцию.'));
      }
    }
  }

  void _selectOffset(int offset, Emitter<HomeState> emit) {
    final current = state;
    if (current is HomeLoaded && current.photos.isNotEmpty) {
      final index = (current.selectedIndex + offset) % current.photos.length;
      emit(HomeLoaded(current.photos, selectedIndex: index));
    }
  }
}
