import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../repositories/photo_repository.dart';
import 'home_event.dart';
import 'home_state.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc(this._repository) : super(const HomeInitial()) {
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

  final PhotoRepository _repository;

  Future<void> _onLoad(LoadPhotos event, Emitter<HomeState> emit) async {
    // Повторные нажатия во время загрузки не создают параллельных загрузок.
    if (state is HomeLoading) return;
    emit(const HomeLoading());
    try {
      final photos = await _repository.getPhotos();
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
