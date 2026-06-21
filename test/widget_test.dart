import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:omarflutter/main.dart';

void main() {
  testWidgets('Furniture store home screen smoke test', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const FurnitureStoreApp());
    await tester.pump();

    expect(find.text('متجر المفروشات'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
