import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practical_work_4/main.dart';

void main() {
  testWidgets('Gallery scrolls and cards show the selected landscape', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());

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
}
