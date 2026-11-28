import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practical_work_5/main.dart';

void main() {
  testWidgets('Gallery scrolls and cards show the selected landscape', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'skvortsov@example.com');
    await tester.enterText(fields.at(1), 'Vadim5+');
    await tester.tap(find.text('Войти'));
    await tester.pumpAndSettle();
    expect(find.text('Скворцов Вадим Владиславович'), findsOneWidget);
    await tester.tap(find.byTooltip('Открыть фотоколлекцию'));
    await tester.pumpAndSettle();

    final gallery = find.byWidgetPredicate(
      (widget) =>
          widget is ListView && widget.scrollDirection == Axis.horizontal,
    );
    await tester.drag(gallery, const Offset(-600, 0));
    await tester.pumpAndSettle();

    expect(
      find
          .descendant(
            of: gallery,
            matching: find.byWidgetPredicate(
              (widget) => widget is Image && widget.semanticLabel == 'Водопад',
            ),
          )
          .hitTestable(),
      findsOneWidget,
    );

    final cards = find.byWidgetPredicate(
      (widget) => widget is ListView && widget.scrollDirection == Axis.vertical,
    );
    await tester.drag(cards, const Offset(0, -340));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Водопад'));
    await tester.pumpAndSettle();
    expect(find.text('Выбрано: Водопад'), findsOneWidget);

    await tester.tap(find.text('Морской горизонт'));
    await tester.pumpAndSettle();
    expect(find.text('Выбрано: Водопад'), findsNothing);
    expect(find.text('Выбрано: Морской горизонт'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Registration validates fields and updates the active account', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Нет аккаунта? Зарегистрируйтесь'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Зарегистрироваться'));
    await tester.pumpAndSettle();
    expect(find.text('Поле не может быть пустым'), findsNWidgets(4));

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Вадим2');
    await tester.testTextInput.receiveAction(TextInputAction.next);
    await tester.pumpAndSettle();
    final editors = find.byType(EditableText);
    expect(
      tester.widget<EditableText>(editors.at(1)).focusNode.hasFocus,
      isTrue,
    );
    await tester.enterText(fields.at(1), 'vadim@example');
    await tester.enterText(fields.at(2), 'Vadim56');
    await tester.testTextInput.receiveAction(TextInputAction.next);
    await tester.pumpAndSettle();
    expect(
      tester.widget<EditableText>(editors.at(3)).focusNode.hasFocus,
      isTrue,
    );
    await tester.enterText(fields.at(3), 'Vadim5+');
    await tester.ensureVisible(find.text('Зарегистрироваться'));
    await tester.tap(find.text('Зарегистрироваться'));
    await tester.pumpAndSettle();
    expect(find.text('Введите только буквы и пробелы'), findsOneWidget);
    expect(find.text('Введите корректный email'), findsOneWidget);
    expect(find.textContaining('От 6 символов'), findsOneWidget);
    expect(find.text('Пароли не совпадают'), findsOneWidget);

    await tester.enterText(fields.at(0), 'Скворцов Вадим Владиславович');
    await tester.enterText(fields.at(1), 'student@example.com');
    await tester.enterText(fields.at(2), 'Vadim5_');
    await tester.enterText(fields.at(3), 'Vadim5_');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.text('Профиль'), findsOneWidget);
    expect(find.text('student@example.com'), findsOneWidget);

    await tester.enterText(fields.at(1), 'profile@example.com');
    await tester.ensureVisible(find.text('Сохранить'));
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();
    expect(find.text('Профиль сохранён'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.enterText(fields.at(0), 'profile@example.com');
    await tester.enterText(fields.at(1), 'Vadim5_');
    await tester.tap(find.byTooltip('Показать пароль'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Скрыть пароль'), findsOneWidget);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.text('Профиль'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
