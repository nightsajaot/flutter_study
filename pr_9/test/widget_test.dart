import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practical_work_9/main.dart';
import 'package:practical_work_9/di/di.dart';
import 'package:practical_work_9/models/nature_photo.dart';
import 'package:practical_work_9/pages/detail/detail_page.dart';
import 'package:practical_work_9/pages/home/bloc/home_bloc.dart';
import 'package:practical_work_9/pages/home/bloc/home_event.dart';
import 'package:practical_work_9/pages/home/home_page.dart';

import 'package:practical_work_9/theme/theme_cubit.dart';

import 'support/test_photo_repository.dart';

Widget homeWith(HomeBloc bloc) => BlocProvider(
  create: (_) => ThemeCubit(),
  child: MaterialApp(
    home: BlocProvider.value(value: bloc, child: const HomePage()),
  ),
);

void main() {
  setUp(() {
    getIt.registerFactory<ThemeCubit>(ThemeCubit.new);
    getIt.registerFactory<HomeBloc>(() => HomeBloc(TestPhotoRepository()));
  });

  tearDown(() => getIt.reset());

  testWidgets('loading, switching, detail, back and refresh', (tester) async {
    final firstLoad = Completer<List<NaturePhoto>>();
    final bloc = HomeBloc(
      TestPhotoRepository(
        () => firstLoad.isCompleted ? testPhotos : firstLoad.future,
      ),
    );
    await getIt.unregister<HomeBloc>();
    getIt.registerFactory<HomeBloc>(() => bloc);
    await tester.pumpWidget(const MyApp());
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    firstLoad.complete(testPhotos);
    await tester.pumpAndSettle();
    expect(find.text('Горное озеро'), findsOneWidget);
    expect(find.text('1 / 5'), findsOneWidget);
    await tester.tap(find.byKey(const Key('photoTapTarget')));
    await tester.pumpAndSettle();
    expect(find.text('Зелёный лес'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const Key('detailButton')));
    await tester.tap(find.byKey(const Key('detailButton')));
    await tester.pumpAndSettle();
    expect(find.byType(DetailPage), findsOneWidget);
    expect(find.text(testPhotos[1].fullDescription), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('2 / 5'), findsOneWidget);
    await tester.tap(find.byTooltip('Обновить коллекцию'));
    await tester.pumpAndSettle();
    expect(find.text('1 / 5'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('initial state can load the collection', (tester) async {
    final bloc = HomeBloc(TestPhotoRepository());
    addTearDown(bloc.close);
    await tester.pumpWidget(homeWith(bloc));
    expect(find.text('Коллекция ещё не загружена'), findsOneWidget);
    await tester.tap(find.text('Показать фотографии'));
    await tester.pumpAndSettle();
    expect(find.text('Горное озеро'), findsOneWidget);
  });

  testWidgets('error has a working retry button', (tester) async {
    var attempts = 0;
    final bloc = HomeBloc(
      TestPhotoRepository(() {
        if (attempts++ == 0) throw StateError('test failure');
        return testPhotos;
      }),
    );
    addTearDown(bloc.close);
    await tester.pumpWidget(homeWith(bloc));
    await tester.tap(find.text('Показать фотографии'));
    await tester.pumpAndSettle();
    expect(find.text('Не удалось загрузить фотоколлекцию.'), findsOneWidget);
    await tester.tap(find.text('Повторить'));
    await tester.pumpAndSettle();
    expect(find.text('1 / 5'), findsOneWidget);
  });

  testWidgets('empty collection shows a message', (tester) async {
    final bloc = HomeBloc(TestPhotoRepository(() => []));
    addTearDown(bloc.close);
    await tester.pumpWidget(homeWith(bloc));
    await tester.tap(find.text('Показать фотографии'));
    await tester.pumpAndSettle();
    expect(find.text('В коллекции пока нет фотографий'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('thumbnail selection and previous button', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    final thumbnail = find.byKey(const ValueKey('thumbnail-3'));
    await tester.ensureVisible(thumbnail);
    await tester.tap(thumbnail);
    await tester.pumpAndSettle();
    expect(find.text('4 / 5'), findsOneWidget);
    await tester.ensureVisible(find.byTooltip('Предыдущее изображение'));
    await tester.tap(find.byTooltip('Предыдущее изображение'));
    await tester.pumpAndSettle();
    expect(find.text('3 / 5'), findsOneWidget);
  });

  testWidgets('small screen and enlarged text remain scrollable', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final bloc = HomeBloc(TestPhotoRepository())..add(const LoadPhotos());
    addTearDown(bloc.close);
    await tester.pumpWidget(
      BlocProvider(
        create: (_) => ThemeCubit(),
        child: MaterialApp(
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(1.5)),
            child: child!,
          ),
          home: BlocProvider.value(value: bloc, child: const HomePage()),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('nextPhotoButton')));
    await tester.tap(find.byKey(const Key('nextPhotoButton')));
    await tester.pumpAndSettle();
    expect(find.text('2 / 5'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('theme changes preserve the route and selected photo', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    ThemeData theme() => Theme.of(tester.element(find.byType(Scaffold).last));
    expect(theme().brightness, Brightness.light);
    await tester.tap(find.byKey(const Key('nextPhotoButton')));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Тёмная тема'));
    await tester.pumpAndSettle();
    expect(theme().brightness, Brightness.dark);
    expect(find.text('2 / 5'), findsOneWidget);
    await tester.tap(find.byKey(const Key('detailButton')));
    await tester.pumpAndSettle();
    expect(theme().brightness, Brightness.dark);
    await tester.tap(find.byTooltip('Светлая тема'));
    await tester.pumpAndSettle();
    expect(theme().brightness, Brightness.light);
    expect(find.text(testPhotos[1].fullDescription), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(theme().brightness, Brightness.light);
    expect(find.text('2 / 5'), findsOneWidget);
  });
}
