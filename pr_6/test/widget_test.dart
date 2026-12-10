import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:practical_work_6/main.dart';

Future<void> openLogin(WidgetTester tester) async {
  await tester.pumpWidget(const MyApp());
  await tester.pump(const Duration(seconds: 4));
  await tester.pumpAndSettle();
}

Future<void> signIn(WidgetTester tester, String email, String password) async {
  final fields = find.byType(TextFormField);
  await tester.enterText(fields.at(0), email);
  await tester.enterText(fields.at(1), password);
  await tester.tap(find.text('Войти'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Заставка заменяется экраном входа через четыре секунды', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 3999));
    expect(find.text('Моменты природы'), findsOneWidget);
    expect(find.text('Войти'), findsNothing);

    await tester.pump(const Duration(milliseconds: 1));
    await tester.pumpAndSettle();
    final login = tester.element(find.text('Войти'));
    expect(Navigator.of(login).canPop(), isFalse);
  });

  testWidgets('Регистрация возвращает на экран входа и обновляет учётку', (
    tester,
  ) async {
    await openLogin(tester);
    await tester.tap(find.text('Нет аккаунта? Зарегистрируйтесь'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Уже есть аккаунт? Войдите'));
    await tester.pumpAndSettle();
    expect(find.text('Войти'), findsOneWidget);

    await tester.tap(find.text('Нет аккаунта? Зарегистрируйтесь'));
    await tester.pumpAndSettle();
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Иван Иванов');
    await tester.enterText(fields.at(1), 'ivan@example.com');
    await tester.enterText(fields.at(2), 'Ivan123+');
    await tester.enterText(fields.at(3), 'Ivan123+');
    await tester.tap(find.text('Зарегистрироваться'));
    await tester.pumpAndSettle();
    expect(find.text('Войти'), findsOneWidget);
    expect(find.text('ivan@example.com'), findsOneWidget);

    await signIn(tester, 'ivan@example.com', 'Ivan123+');
    expect(find.text('Фотоколлекция'), findsOneWidget);
  });

  testWidgets('Порог 600, детализация и вкладка профиля', (tester) async {
    await tester.binding.setSurfaceSize(const Size(600, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await openLogin(tester);
    await signIn(tester, 'skvortsov@example.com', 'Wrong123+');
    expect(find.text('Неверный email или пароль'), findsOneWidget);
    await signIn(tester, 'skvortsov@example.com', 'Vadim5+');
    expect(find.byType(GridView), findsNothing);

    await tester.binding.setSurfaceSize(const Size(601, 900));
    await tester.pumpAndSettle();
    final grid = tester.widget<GridView>(find.byType(GridView));
    final delegate =
        grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
    expect(delegate.crossAxisCount, 2);

    await tester.tap(find.text('Горное озеро'));
    await tester.pumpAndSettle();
    expect(find.byType(BackButton), findsOneWidget);
    expect(find.byType(GridView), findsNothing);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.byType(GridView), findsOneWidget);

    await tester.tap(find.text('Горное озеро'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Профиль'));
    await tester.pumpAndSettle();
    expect(find.text('Сохранить'), findsOneWidget);
    await tester.tap(find.text('Главная'));
    await tester.pumpAndSettle();
    expect(find.byType(GridView), findsOneWidget);
  });
}
