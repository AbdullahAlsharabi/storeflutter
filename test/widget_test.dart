import 'package:flutter_test/flutter_test.dart';

import 'package:omarflutter/main.dart';

void main() {
  testWidgets('Furniture store home screen smoke test', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const FurnitureStoreApp());

    expect(find.text('متجر المفروشات'), findsOneWidget);
    expect(find.text('دار المفروشات'), findsOneWidget);
    expect(find.text('الفئات'), findsOneWidget);
    expect(find.text('غرف نوم'), findsAtLeastNWidgets(1));
    expect(find.text('سرير خشبي فاخر'), findsOneWidget);
  });
}
