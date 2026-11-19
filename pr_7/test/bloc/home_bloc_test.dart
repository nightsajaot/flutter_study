import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:practical_work_7/data/nature_photos.dart';
import 'package:practical_work_7/models/nature_photo.dart';
import 'package:practical_work_7/pages/home/bloc/home_bloc.dart';
import 'package:practical_work_7/pages/home/bloc/home_event.dart';
import 'package:practical_work_7/pages/home/bloc/home_state.dart';

Future<HomeLoaded> load(HomeBloc bloc) async {
  final ready = bloc.stream.firstWhere((state) => state is HomeLoaded);
  bloc.add(const LoadPhotos());
  return await ready as HomeLoaded;
}

void main() {
  late HomeBloc bloc;

  setUp(() => bloc = HomeBloc(loadingDelay: Duration.zero));
  tearDown(() => bloc.close());

  test('initial before the first event', () {
    expect(bloc.state, isA<HomeInitial>());
  });

  test('loading then loaded with an immutable collection', () async {
    final states = expectLater(
      bloc.stream,
      emitsInOrder([isA<HomeLoading>(), isA<HomeLoaded>()]),
    );
    final state = await load(bloc);
    expect(state.photos, naturePhotos);
    expect(state.selectedIndex, 0);
    expect(() => state.photos.clear(), throwsUnsupportedError);
    await states;
  });

  test('next wraps from the last photo to the first', () async {
    await load(bloc);
    for (var i = 0; i < naturePhotos.length; i++) {
      final next = bloc.stream.first;
      bloc.add(const NextPhoto());
      final state = await next as HomeLoaded;
      expect(state.selectedIndex, (i + 1) % naturePhotos.length);
    }
  });

  test('previous wraps from the first photo to the last', () async {
    await load(bloc);
    final next = bloc.stream.first;
    bloc.add(const PreviousPhoto());
    expect((await next as HomeLoaded).selectedIndex, 4);
  });

  test('selection works and invalid indices are ignored', () async {
    await load(bloc);
    final next = bloc.stream.first;
    bloc.add(const SelectPhoto(3));
    final selected = await next;
    expect((selected as HomeLoaded).selectedPhoto.id, 'ocean');
    bloc.add(const SelectPhoto(-1));
    bloc.add(const SelectPhoto(99));
    await Future<void>.delayed(Duration.zero);
    expect(identical(bloc.state, selected), isTrue);
  });

  test('loader error and successful retry', () async {
    await bloc.close();
    var attempts = 0;
    bloc = HomeBloc(
      loadingDelay: Duration.zero,
      loadPhotos: () {
        if (attempts++ == 0) throw StateError('test failure');
        return naturePhotos;
      },
    );
    final error = bloc.stream.firstWhere((state) => state is HomeError);
    bloc.add(const LoadPhotos());
    expect(
      (await error as HomeError).message,
      'Не удалось загрузить фотоколлекцию.',
    );
    expect((await load(bloc)).photos.length, 5);
    expect(attempts, 2);
  });

  test('empty collection does not break navigation', () async {
    await bloc.close();
    bloc = HomeBloc(loadingDelay: Duration.zero, loadPhotos: () => []);
    await load(bloc);
    bloc.add(const NextPhoto());
    bloc.add(const PreviousPhoto());
    await Future<void>.delayed(Duration.zero);
    expect((bloc.state as HomeLoaded).photos, isEmpty);
  });

  test('duplicate load is ignored while the first is running', () async {
    await bloc.close();
    final result = Completer<List<NaturePhoto>>();
    var calls = 0;
    bloc = HomeBloc(
      loadingDelay: Duration.zero,
      loadPhotos: () {
        calls++;
        return result.future;
      },
    );
    final loading = bloc.stream.first;
    bloc.add(const LoadPhotos());
    await loading;
    bloc.add(const LoadPhotos());
    await Future<void>.delayed(const Duration(milliseconds: 10));
    final ready = bloc.stream.firstWhere((state) => state is HomeLoaded);
    result.complete(naturePhotos);
    await ready;
    expect(calls, 1);
  });
}
